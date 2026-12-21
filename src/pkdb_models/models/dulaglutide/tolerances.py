"""The absolute tolerances of the integrator for the dulaglutide model.

The species of dulaglutide have amounts far below the states of the
pharmacodynamics, so they get tolerances of their own scale.
"""

from sbmlsim.model.tolerances import AbsoluteTolerance

#: the pools and the organs of the library
_POOLS: tuple[str, ...] = ("ar", "ve", "po")
_ORGANS: tuple[str, ...] = (
    "LU",
    "HE",
    "BR",
    "LI",
    "KI",
    "ST",
    "GU",
    "SP",
    "PA",
    "MU",
    "SK",
    "AD",
    "BO",
    "GO",
)

#: the species of dulaglutide: the plasma of the pools and the organs, the
#: interstitial space of the tissues, the depot and the amounts which left
#: the body. A dose of 0.75 mg is 1.3e-5 mmole (59.7 kDa), the
#: amounts in the plasma of the small organs go down to 1e-12 mmole at the end
#: of the studies, far below the default tolerance of 1e-10 and the states of
#: the pharmacodynamics (glucose up to 10 mmole, body fat in kg)
DULAGLUTIDE_STATES: tuple[str, ...] = (
    *(f"C{cid}_dul" for cid in _POOLS),
    *(f"{organ}__Cpl_dul" for organ in _ORGANS),
    *(f"{organ}__Cti_dul" for organ in _ORGANS),
    "Asc_dul",
    "Aloss_sc_dul",
    "Aurine_dul",
    "Afeces_dul",
    "Ainfused_dul",
)


def absolute_tolerance(value: float, dulaglutide: float) -> AbsoluteTolerance:
    """Get the absolute tolerance of the integrator for the dulaglutide model.

    Args:
        value: tolerance of every state but the dulaglutide states (the doses
            and the depot in mg, the pharmacodynamics).
        dulaglutide: tolerance of the amounts of the dulaglutide states [mmole].

    Returns:
        The absolute tolerance per state.
    """
    return AbsoluteTolerance(
        amount=value,
        concentration=value,
        other=value,
        ids=dict.fromkeys(DULAGLUTIDE_STATES, dulaglutide),
    )


#: the absolute tolerance of the simulation experiments
ABSOLUTE_TOLERANCE = absolute_tolerance(1e-10, dulaglutide=1e-18)
