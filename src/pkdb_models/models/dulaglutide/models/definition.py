"""The definition of the dulaglutide model on the PBPK library of pkpdsim.

Dulaglutide is a GLP-1 receptor agonist, a dimeric GLP-1 analogue fused to an
IgG4 Fc fragment of 59.7 kDa, given once a week under the skin. Its
pharmacokinetics is simple - a slow absorption from the depot and a catabolic
clearance - and what the studies measure is its effect: the fasting plasma
glucose, the HbA1c and the weight a treated subject loses.

**The substance.** Dulaglutide (`dul`) is not bound in the plasma (`fu_dul`
1): no plasma protein binds a protein of 59.7 kDa, and the hand-written model
had no binding either. It distributes little (`Kp_dul` 0.087), and slowly
(`ftissue_dul`), which is what a protein of this size does: it leaves the
plasma through the lymph. It is not filtered by the kidney, not excreted in
the bile and not found intact in the urine or the feces (the FDA clinical
pharmacology review of BLA 125469); it is taken apart by the peptidases of
the body into amino acids.

**The route.** A dose under the skin drains into the depot of the library and
is absorbed with `ka_sc_dul`, slowly enough for a peak at 24 to 72 hr; the
fraction `f_sc_dul` (0.47 fitted, the absolute bioavailability is 44 % after
1.5 mg) reaches the circulation and the rest is degraded at the injection
site.

**The pharmacodynamics.** Two PD components of the package read the arm vein
concentration (`models/component.py`): the HbA1c model, which lowers the
baseline of the fasting plasma glucose and glycates hemoglobin with it, and
the body weight model, whose body weight replaces the body weight of the
whole-body model, so the organ volumes and the blood flows follow the weight
a treated subject loses. The trial effect stays inside the HbA1c model
(`HBA1C__f_trial_fpg`), a fitted fraction of the effect on the fasting plasma
glucose and not a switch of the body.

**What the port changed.**

- Every rate reads the concentration of its part, where the hand-written
  model read the venous plasma concentration and scaled by `BW/BW_ref`; the
  library carries the scaling in the volume of the organ.
- The catabolic clearance, which the hand-written model wrote out of the
  venous plasma, is a process of the muscle: the library carries a process in
  an organ and not in the blood, and the muscle is the largest perfused
  tissue. The clearance of the whole-body model is the same.
- The exchange with the tissue is over the tissue of every organ instead of
  the rest of the body.
- The two PD submodels, which the factory merged into the whole-body model
  and which read `glp1` out of the flattened namespace, are PD components
  with declared ports; the body weight is an output port, where the
  flattening made the two `BW` one parameter.
"""

from pkpdsim.pbpk import (
    FirstOrder,
    Kp,
    Metabolism,
    Mode,
    Organ,
    PBPKDefinition,
    Route,
    Substance,
    U,
    Value,
    fitted,
)
from pkpdsim.templates import terms_of_use
from sbmlutils.factory import UnitType

from pkdb_models.models.dulaglutide.models import annotations, templates
from pkdb_models.models.dulaglutide.models.component import BODYWEIGHT, HBA1C
from pkdb_models.models.dulaglutide.models.conversion import MR
from pkdb_models.models.dulaglutide.models.fits import FITS

__all__ = ["DEFINITION"]


def _fit(pid: str, unit: UnitType, notes: str) -> Value:
    """Get the value of a fitted parameter from the records of the fits.

    Args:
        pid: the id of the parameter.
        unit: its unit.
        notes: its notes.

    Returns:
        The value, with the uncertainty of its record.
    """
    return fitted(FITS.parameter(pid, unit=unit), notes=notes)


DULAGLUTIDE = Substance(
    "dul",
    name="dulaglutide",
    mr=MR,
    annotations=annotations.species["dul"],
    distribution=Kp(
        value=_fit(
            "Kp_dul",
            U.dimensionless,
            (
                "The partition of dulaglutide between the tissues and the "
                "plasma: a protein of 59.7 kDa stays in the plasma and the "
                "interstitial space it reaches through the lymph."
            ),
        ),
        ftissue=_fit(
            "ftissue_dul",
            U.l_per_min,
            (
                "The exchange of dulaglutide with the tissue: slow, as the "
                "lymphatic transport of a protein of 59.7 kDa is, and what "
                "sets the shape of the profile after the peak."
            ),
        ),
        mode=Mode.TISSUE,
        ps={
            Organ.LIVER: Value(
                100.0,
                U.per_min,
                notes=(
                    "The exchange of dulaglutide with the liver, fast: the "
                    "catabolism sits there, and the slow lymphatic exchange "
                    "of the other organs would limit it instead of the rate "
                    "of the catabolism itself. The liver is 2.33 l of the "
                    "62.73 l of tissue of the reference body, so a fast "
                    "exchange with it hardly changes the distribution."
                ),
            )
        },
    ),
)
"""Dulaglutide, unbound in the plasma and not excreted."""

CHEMISTRY = [
    Metabolism(
        "DULCAT",
        Organ.LIVER,
        "dul",
        {},
        FirstOrder(
            k=_fit(
                "LI__DULCAT_k",
                U.per_min,
                (
                    "The catabolism of dulaglutide into amino acids, its "
                    "only clearance: the intact protein is not filtered by "
                    "the kidney, not excreted in the bile and not found in "
                    "the urine or the feces (the FDA clinical pharmacology "
                    "review of BLA 125469). The library carries a process in "
                    "an organ and not in the blood, so it sits in the "
                    "liver, where the reticuloendothelial system takes an "
                    "Fc-fusion protein apart; the hand-written model wrote "
                    "it out of the venous plasma. The rate was "
                    "calibrated so that the clearance of the whole-body "
                    "model is the `DULCAT_k` of the hand-written model, and "
                    "is then fitted from that start, as the hand-written "
                    "model fitted its `DULCAT_k`."
                ),
            )
        ),
    ),
]
"""The catabolism, the only clearance of dulaglutide."""

ROUTES = [
    Route.iv("dul"),
    Route.sc(
        "dul",
        ka=_fit(
            "ka_sc_dul",
            U.per_hr,
            (
                "The absorption of dulaglutide out of the subcutaneous "
                "depot, which sets the peak at 24 to 72 hr after the "
                "injection: a protein of 59.7 kDa leaves the depot through "
                "the lymph."
            ),
        ),
        fraction=_fit(
            "f_sc_dul",
            U.dimensionless,
            (
                "The fraction of a subcutaneous dose which reaches the "
                "plasma, the rest is degraded at the injection site: the "
                "absolute bioavailability is 44 % after 1.5 mg."
            ),
        ),
    ),
]

DEFINITION = PBPKDefinition(
    sid="dulaglutide_body",
    substances=[DULAGLUTIDE],
    chemistry=CHEMISTRY,
    routes=ROUTES,
    pd=[HBA1C, BODYWEIGHT],
    dynamic=("BW",),
    name="Dulaglutide whole-body PBPK/PD model",
    notes=__doc__ + terms_of_use,
    creators=templates.creators,
)
"""The definition of the dulaglutide model."""
