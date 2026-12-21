"""The pharmacodynamic models of dulaglutide as PD components of the library.

Two components read the plasma concentration of the GLP-1 agonist:

- the HbA1c model (`model_hba1c.py`), which lowers the baseline of the fasting
  plasma glucose with the drug and glycates hemoglobin with the glucose. It is
  a readout and has no output;
- the body weight model (`model_bodyweight.py`), which loses subcutaneous fat
  with the drug. Its body weight is the body weight of the whole-body model,
  so the component writes `BW` of the body through its output port: the organ
  volumes, the blood flows and the adipose mass of the library follow the
  weight a treated subject loses, as they followed it in the hand-written
  model, whose two submodels shared the one id `BW` after the flattening.

Both models read the GLP-1 agonist as the id `glp1`, which the hand-written
whole-body model defined with an assignment rule from the venous plasma
concentration. The components declare it as a parameter with an input port,
so the coupling is explicit and the library checks it; the declaration of the
HbA1c model is replaced by the port.

The trial effect stays inside the HbA1c model (`HBA1C__f_trial_fpg`), where
the hand-written model had it: it is a fitted fraction of the effect on the
fasting plasma glucose and not a switch of the body, so no port carries it.
"""

import copy

from pkpdsim.pbpk import PDComponent
from sbmlutils.factory import Model, Parameter, UnitType
from sbmlutils.metadata import SBO

from pkdb_models.models.dulaglutide.models.model_bodyweight import (
    U as U_bodyweight,
)
from pkdb_models.models.dulaglutide.models.model_bodyweight import model_bodyweight
from pkdb_models.models.dulaglutide.models.model_hba1c import U as U_hba1c
from pkdb_models.models.dulaglutide.models.model_hba1c import model_hba1c

__all__ = ["BODYWEIGHT", "HBA1C"]


def _port(sid: str, value: float, unit: UnitType, name: str, notes: str) -> Parameter:
    """Get a parameter of a component which is read through a port.

    Args:
        sid: the id of the parameter.
        value: its value before the port is connected.
        unit: its unit.
        name: its name.
        notes: its notes.

    Returns:
        The parameter, with a port.
    """
    return Parameter(
        sid,
        value,
        unit,
        constant=False,
        name=name,
        sboTerm=SBO.QUANTITATIVE_SYSTEMS_DESCRIPTION_PARAMETER,
        notes=notes,
        port=True,
    )


_GLP1 = (
    "The plasma concentration of the GLP-1 agonist, read through the port "
    "(`Carm_dul` of the body, the arm vein where the studies draw their "
    "samples)."
)


def _hba1c_component() -> Model:
    """Get the HbA1c model as a PD component.

    Returns:
        A copy of the HbA1c model with an input port for the GLP-1 agonist.
        The trial effect stays the model's own (`HBA1C__f_trial_fpg`, a
        fitted fraction and not a switch of the body).
    """
    model = copy.deepcopy(model_hba1c)
    model.sid = "HBA1C"
    model.name = "HbA1c and fasting plasma glucose"
    model.parameters = [
        _port("glp1", 0.0, U_hba1c.mM, "GLP-1 agonist (plasma)", _GLP1),
        *[p for p in model.parameters or [] if str(p.sid) != "glp1"],
    ]
    return model


def _bodyweight_component() -> Model:
    """Get the body weight model as a PD component.

    Returns:
        A copy of the body weight model with input ports for the GLP-1
        agonist and the height of the body, and an output port for the body
        weight. Its own height is dropped, because the body
        holds it; its sex stays its own (`BODYWEIGHT__SEX`), because the
        library carries the sex as a build of its own and not as a parameter.
    """
    model = copy.deepcopy(model_bodyweight)
    model.sid = "BODYWEIGHT"
    model.name = "body weight and its fat"
    kept = [p for p in model.parameters or [] if str(p.sid) not in {"HEIGHT", "BW"}]
    model.parameters = [
        _port("glp1", 0.0, U_bodyweight.mM, "GLP-1 agonist (plasma)", _GLP1),
        _port(
            "HEIGHT",
            170.0,
            U_bodyweight.cm,
            "height",
            "The height of the individual, read through the port (`HEIGHT`).",
        ),
        _port(
            "BW",
            73.0,
            U_bodyweight.kg,
            "body weight",
            (
                "The body weight, the sum of the lean body weight and the "
                "fat, written through the output port: it replaces the body "
                "weight of the whole-body model, so the organ volumes and "
                "the blood flows follow the weight the subject loses."
            ),
        ),
        *kept,
    ]
    return model


HBA1C = PDComponent(
    model=_hba1c_component(),
    inputs={"glp1": "Carm_dul"},
    outputs={},
)
"""The fasting plasma glucose and the HbA1c, from the arm vein concentration."""

BODYWEIGHT = PDComponent(
    model=_bodyweight_component(),
    inputs={"glp1": "Carm_dul", "HEIGHT": "HEIGHT"},
    outputs={"BW": "BW"},
)
"""The body weight and its fat, which the body weight of the model follows."""
