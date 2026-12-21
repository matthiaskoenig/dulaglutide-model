"""The values of the hand-written dulaglutide model and their conversion.

The hand-written model is replaced by a `PBPKDefinition` of the PBPK library
of pkpdsim. This module records every value of the hand-written model, so the
conversion can be read and checked, and holds the values the library fixes.

The rate laws differ:

- the hand-written model read the total plasma concentration and scaled the
  rate of a process by `BW/BW_ref`; the library reads the unbound
  concentration of the part and carries the scaling in the volume of the
  organ. Dulaglutide is not bound in the plasma, so `FU` is 1.
- the exchange with the tissue was over the rest of the body (`Vre`, 64 l at
  the reference body weight); the library exchanges with the tissue of every
  organ (`Vti_total_ref`, 62.73 l), which is the factor of `ftissue`.
"""

__all__ = ["FIXED", "FU", "MR", "OLD", "OLD_FIXED"]

#: the molecular weight of dulaglutide [g/mole]: the dimeric GLP-1
#: analogue-IgG4 Fc fusion protein of 59.7 kDa (Barrington2011a, the FDA
#: clinical pharmacology review of BLA 125469)
MR = 59670.0

#: the unbound fraction of dulaglutide in the plasma: a protein of 59.7 kDa
#: which no plasma protein binds, so everything in the plasma is free. The
#: hand-written model had no binding either.
FU = 1.0

#: the tissue of the reference body of the library [l]
VTI_REF = 62.7281724463884
#: the rest of the body of the hand-written model at the reference body
#: weight [l]
VRE_OLD = 64.0

#: the fitted values of the hand-written model
#: (`PK_20261211_210120__54848`, `PD_20261211_213651__845eb`)
OLD: dict[str, float] = {
    # the catabolic clearance out of the venous plasma [l/min]
    "DULCAT_k": 0.0015377878891197478,
    # the partition between the rest of the body and the plasma
    "Kp_dul": 0.08675288330833947,
    # the exchange with the rest of the body [l/min]
    "ftissue_dul": 0.014986287115024276,
    # the absorption out of the subcutaneous depot [1/min]
    "Ksc_dul": 0.0004959556613830123,
    # the fraction of a subcutaneous dose which reaches the plasma
    "Fsc_dul": 0.4718739547440965,
}

#: the values the hand-written model fixed
OLD_FIXED: dict[str, float] = {
    # the reference body weight of the hand-written model [kg]
    "BW_ref": 75.0,
}


def ftissue(value: float, kp: float) -> float:
    """Get the exchange of the library from the exchange of the hand-written model.

    The hand-written model wrote `ftissue * BW/BW_ref * (Cpl*Kp - Cti)` over
    the rest of the body; the library writes `PS * fu * (Cpl - Cti/Kp)` over
    the tissue of every organ, so the rate carries the partition, the unbound
    fraction and the ratio of the two volumes.

    Args:
        value: the exchange of the hand-written model [l/min].
        kp: the partition between the tissues and the plasma.

    Returns:
        The exchange of the library [l/min].
    """
    return value * kp / FU * VTI_REF / VRE_OLD


#: the values which the library fixes
FIXED: dict[str, float] = {
    # the catabolism in the muscle [1/min], calibrated numerically so that the
    # clearance of the whole-body model is the `DULCAT_k` of the hand-written
    # model (see the notes of `CHEMISTRY` in `definition.py`); the start value
    # of the fit, `fitting/parameters.py`
    "k_catabolism": 0.000650053,
}


#: the values which no adopted fit holds yet, because the library renames the
#: parameters of the model: they seed the first fit of the library model and
