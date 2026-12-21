# Dulaglutide whole-body PBPK/PD model

Model `dulaglutide_body`, SBML Level 3 Version 2, read from dulaglutide\_body\_flat.xml, written by sbmlsim-core 0.100.0.

The definition of the dulaglutide model on the PBPK library of pkpdsim.

Dulaglutide is a GLP-1 receptor agonist, a dimeric GLP-1 analogue fused to an IgG4 Fc fragment of 59.7 kDa, given once a week under the skin. Its pharmacokinetics is simple - a slow absorption from the depot and a catabolic clearance - and what the studies measure is its effect: the fasting plasma glucose, the HbA1c and the weight a treated subject loses.

The substance. Dulaglutide (dul) is not bound in the plasma (fu\_dul 1): no plasma protein binds a protein of 59.7 kDa, and the hand-written model had no binding either. It distributes little (Kp\_dul 0.087), and slowly (ftissue\_dul), which is what a protein of this size does: it leaves the plasma through the lymph. It is not filtered by the kidney, not excreted in the bile and not found intact in the urine or the feces (the FDA clinical pharmacology review of BLA 125469); it is taken apart by the peptidases of the body into amino acids.

The route. A dose under the skin drains into the depot of the library and is absorbed with ka\_sc\_dul, slowly enough for a peak at 24 to 72 hr; the fraction f\_sc\_dul (0.47 fitted, the absolute bioavailability is 44 % after 1.5 mg) reaches the circulation and the rest is degraded at the injection site.

The pharmacodynamics. Two PD components of the package read the arm vein concentration (models/component.py): the HbA1c model, which lowers the baseline of the fasting plasma glucose and glycates hemoglobin with it, and the body weight model, whose body weight replaces the body weight of the whole-body model, so the organ volumes and the blood flows follow the weight a treated subject loses. The trial effect stays inside the HbA1c model (HBA1C\_\_f\_trial\_fpg), a fitted fraction of the effect on the fasting plasma glucose and not a switch of the body.

What the port changed.

Every rate reads the concentration of its part, where the hand-written model read the venous plasma concentration and scaled by BW/BW\_ref; the library carries the scaling in the volume of the organ.

The catabolic clearance, which the hand-written model wrote out of the venous plasma, is a process of the muscle: the library carries a process in an organ and not in the blood, and the muscle is the largest perfused tissue. The clearance of the whole-body model is the same.

The exchange with the tissue is over the tissue of every organ instead of the rest of the body.

The two PD submodels, which the factory merged into the whole-body model and which read glp1 out of the flattened namespace, are PD components with declared ports; the body weight is an output port, where the flattening made the two BW one parameter.

The content of this model has been carefully created in a manual research effort.

Terms of use

Copyright © 2026 Matthias König.

This work is licensed under a Creative Commons Attribution-ShareAlike 4.0 International License.

Redistribution and use of any part of this model, with or without modification, are permitted provided that the following conditions are met:

Redistributions of this SBML file must retain the above copyright notice, this list of conditions and the following disclaimer.

Redistributions in a different form must reproduce the above copyright notice, this list of conditions and the following disclaimer in the documentation and/or other materials provided with the distribution.

This model is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

## Units

| Time | Substance | Extent | Volume | Area | Length |
| --- | --- | --- | --- | --- | --- |
| min | mmol | mmol | l | m<sup>2</sup> | m |

## Compartments

| Symbol | Id | Name | Size | Unit | Constant |
| --- | --- | --- | --- | --- | :---: |
| $\mathrm{Var}_{\mathrm{pl}}$ | `Var_pl` | arterial plasma |  | l |  |
| $\mathrm{Var}_{\mathrm{bc}}$ | `Var_bc` | arterial blood cells |  | l |  |
| $\mathrm{Vve}_{\mathrm{pl}}$ | `Vve_pl` | venous plasma |  | l |  |
| $\mathrm{Vve}_{\mathrm{bc}}$ | `Vve_bc` | venous blood cells |  | l |  |
| $\mathrm{Vpo}_{\mathrm{pl}}$ | `Vpo_pl` | portal plasma |  | l |  |
| $\mathrm{Vpo}_{\mathrm{bc}}$ | `Vpo_bc` | portal blood cells |  | l |  |
| $\mathrm{Vurine}$ | `Vurine` | urine | $1$ | l | ✓ |
| $\mathrm{Vfeces}$ | `Vfeces` | feces | $1$ | l | ✓ |
| $\mathrm{Vbile}$ | `Vbile` | bile | $0.058$ | l | ✓ |
| $\mathrm{Vsc}$ | `Vsc` | subcutaneous depot | $1$ | l | ✓ |
| $\mathrm{LU}_{\mathrm{\_Vpl}}$ | `LU__Vpl` | plasma lung |  | l |  |
| $\mathrm{LU}_{\mathrm{\_Vti}}$ | `LU__Vti` | tissue lung |  | l |  |
| $\mathrm{HE}_{\mathrm{\_Vpl}}$ | `HE__Vpl` | plasma heart |  | l |  |
| $\mathrm{HE}_{\mathrm{\_Vti}}$ | `HE__Vti` | tissue heart |  | l |  |
| $\mathrm{BR}_{\mathrm{\_Vpl}}$ | `BR__Vpl` | plasma brain |  | l |  |
| $\mathrm{BR}_{\mathrm{\_Vti}}$ | `BR__Vti` | tissue brain |  | l |  |
| $\mathrm{LI}_{\mathrm{\_Vpl}}$ | `LI__Vpl` | plasma liver |  | l |  |
| $\mathrm{LI}_{\mathrm{\_Vti}}$ | `LI__Vti` | tissue liver |  | l |  |
| $\mathrm{KI}_{\mathrm{\_Vpl}}$ | `KI__Vpl` | plasma kidney |  | l |  |
| $\mathrm{KI}_{\mathrm{\_Vti}}$ | `KI__Vti` | tissue kidney |  | l |  |
| $\mathrm{ST}_{\mathrm{\_Vpl}}$ | `ST__Vpl` | plasma stomach |  | l |  |
| $\mathrm{ST}_{\mathrm{\_Vti}}$ | `ST__Vti` | tissue stomach |  | l |  |
| $\mathrm{GU}_{\mathrm{\_Vpl}}$ | `GU__Vpl` | plasma small intestine |  | l |  |
| $\mathrm{GU}_{\mathrm{\_Vti}}$ | `GU__Vti` | tissue small intestine |  | l |  |
| $\mathrm{GU}_{\mathrm{\_Vlumen\_st}}$ | `GU__Vlumen_st` | lumen stomach | $0.028$ | l | ✓ |
| $\mathrm{GU}_{\mathrm{\_Vlumen\_du}}$ | `GU__Vlumen_du` | lumen duodenum | $0.007819$ | l | ✓ |
| $\mathrm{GU}_{\mathrm{\_Vlumen\_jej1}}$ | `GU__Vlumen_jej1` | lumen upper jejunum | $0.01955$ | l | ✓ |
| $\mathrm{GU}_{\mathrm{\_Vlumen\_jej2}}$ | `GU__Vlumen_jej2` | lumen lower jejunum | $0.01955$ | l | ✓ |
| $\mathrm{GU}_{\mathrm{\_Vlumen\_ile1}}$ | `GU__Vlumen_ile1` | lumen upper ileum | $0.02904$ | l | ✓ |
| $\mathrm{GU}_{\mathrm{\_Vlumen\_ile2}}$ | `GU__Vlumen_ile2` | lumen lower ileum | $0.02904$ | l | ✓ |
| $\mathrm{GU}_{\mathrm{\_Vlumen\_cae}}$ | `GU__Vlumen_cae` | lumen caecum | $0.002093$ | l | ✓ |
| $\mathrm{GU}_{\mathrm{\_Vlumen\_asc}}$ | `GU__Vlumen_asc` | lumen colon ascendens | $0.002093$ | l | ✓ |
| $\mathrm{GU}_{\mathrm{\_Vlumen\_tra}}$ | `GU__Vlumen_tra` | lumen colon transversum | $0.002111$ | l | ✓ |
| $\mathrm{GU}_{\mathrm{\_Vlumen\_des}}$ | `GU__Vlumen_des` | lumen colon descendens | $0.002111$ | l | ✓ |
| $\mathrm{GU}_{\mathrm{\_Vlumen\_sig}}$ | `GU__Vlumen_sig` | lumen colon sigmoid | $0.002296$ | l | ✓ |
| $\mathrm{GU}_{\mathrm{\_Vlumen\_rec}}$ | `GU__Vlumen_rec` | lumen rectum | $0.002296$ | l | ✓ |
| $\mathrm{SP}_{\mathrm{\_Vpl}}$ | `SP__Vpl` | plasma spleen |  | l |  |
| $\mathrm{SP}_{\mathrm{\_Vti}}$ | `SP__Vti` | tissue spleen |  | l |  |
| $\mathrm{PA}_{\mathrm{\_Vpl}}$ | `PA__Vpl` | plasma pancreas |  | l |  |
| $\mathrm{PA}_{\mathrm{\_Vti}}$ | `PA__Vti` | tissue pancreas |  | l |  |
| $\mathrm{MU}_{\mathrm{\_Vpl}}$ | `MU__Vpl` | plasma muscle |  | l |  |
| $\mathrm{MU}_{\mathrm{\_Vti}}$ | `MU__Vti` | tissue muscle |  | l |  |
| $\mathrm{SK}_{\mathrm{\_Vpl}}$ | `SK__Vpl` | plasma skin |  | l |  |
| $\mathrm{SK}_{\mathrm{\_Vti}}$ | `SK__Vti` | tissue skin |  | l |  |
| $\mathrm{AD}_{\mathrm{\_Vpl}}$ | `AD__Vpl` | plasma adipose |  | l |  |
| $\mathrm{AD}_{\mathrm{\_Vti}}$ | `AD__Vti` | tissue adipose |  | l |  |
| $\mathrm{BO}_{\mathrm{\_Vpl}}$ | `BO__Vpl` | plasma bone |  | l |  |
| $\mathrm{BO}_{\mathrm{\_Vti}}$ | `BO__Vti` | tissue bone |  | l |  |
| $\mathrm{GO}_{\mathrm{\_Vpl}}$ | `GO__Vpl` | plasma gonads |  | l |  |
| $\mathrm{GO}_{\mathrm{\_Vti}}$ | `GO__Vti` | tissue gonads |  | l |  |
| $\mathrm{HBA1C}_{\mathrm{\_Vext}}$ | `HBA1C__Vext` | plasma | $1.5$ | l | ✓ |

## Species

| Symbol | Id | Name | Compartment | Value | Unit | Properties |
| --- | --- | --- | --- | --- | --- | --- |
| $\mathrm{Car}_{\mathrm{dul}}$ | `Car_dul` | dulaglutide (arterial plasma) | $\mathrm{Var}_{\mathrm{pl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{Cve}_{\mathrm{dul}}$ | `Cve_dul` | dulaglutide (venous plasma) | $\mathrm{Vve}_{\mathrm{pl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{Cpo}_{\mathrm{dul}}$ | `Cpo_dul` | dulaglutide (portal plasma) | $\mathrm{Vpo}_{\mathrm{pl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{Aurine}_{\mathrm{dul}}$ | `Aurine_dul` | dulaglutide (urine) | $\mathrm{Vurine}$ | $0$ | mmol | amount |
| $\mathrm{Afeces}_{\mathrm{dul}}$ | `Afeces_dul` | dulaglutide (feces) | $\mathrm{Vfeces}$ | $0$ | mmol | amount |
| $\mathrm{Cbile}_{\mathrm{dul}}$ | `Cbile_dul` | dulaglutide (bile) | $\mathrm{Vbile}$ | $0$ | mmol/l | concentration |
| $\mathrm{Asc}_{\mathrm{dul}}$ | `Asc_dul` | dulaglutide (subcutaneous depot) | $\mathrm{Vsc}$ | $0$ | mmol | amount |
| $\mathrm{Aloss}_{\mathrm{sc\_dul}}$ | `Aloss_sc_dul` | dulaglutide (subcutaneous depot, not absorbed) | $\mathrm{Vsc}$ | $0$ | mmol | amount |
| $\mathrm{LU}_{\mathrm{\_Cpl\_dul}}$ | `LU__Cpl_dul` | dulaglutide (plasma, lung) | $\mathrm{LU}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{LU}_{\mathrm{\_Cti\_dul}}$ | `LU__Cti_dul` | dulaglutide (tissue, lung) | $\mathrm{LU}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{HE}_{\mathrm{\_Cpl\_dul}}$ | `HE__Cpl_dul` | dulaglutide (plasma, heart) | $\mathrm{HE}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{HE}_{\mathrm{\_Cti\_dul}}$ | `HE__Cti_dul` | dulaglutide (tissue, heart) | $\mathrm{HE}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{BR}_{\mathrm{\_Cpl\_dul}}$ | `BR__Cpl_dul` | dulaglutide (plasma, brain) | $\mathrm{BR}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{BR}_{\mathrm{\_Cti\_dul}}$ | `BR__Cti_dul` | dulaglutide (tissue, brain) | $\mathrm{BR}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{LI}_{\mathrm{\_Cpl\_dul}}$ | `LI__Cpl_dul` | dulaglutide (plasma, liver) | $\mathrm{LI}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{LI}_{\mathrm{\_Cti\_dul}}$ | `LI__Cti_dul` | dulaglutide (tissue, liver) | $\mathrm{LI}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{KI}_{\mathrm{\_Cpl\_dul}}$ | `KI__Cpl_dul` | dulaglutide (plasma, kidney) | $\mathrm{KI}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{KI}_{\mathrm{\_Cti\_dul}}$ | `KI__Cti_dul` | dulaglutide (tissue, kidney) | $\mathrm{KI}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{ST}_{\mathrm{\_Cpl\_dul}}$ | `ST__Cpl_dul` | dulaglutide (plasma, stomach) | $\mathrm{ST}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{ST}_{\mathrm{\_Cti\_dul}}$ | `ST__Cti_dul` | dulaglutide (tissue, stomach) | $\mathrm{ST}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{GU}_{\mathrm{\_Cpl\_dul}}$ | `GU__Cpl_dul` | dulaglutide (plasma, small intestine) | $\mathrm{GU}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{GU}_{\mathrm{\_Cti\_dul}}$ | `GU__Cti_dul` | dulaglutide (tissue, small intestine) | $\mathrm{GU}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{SP}_{\mathrm{\_Cpl\_dul}}$ | `SP__Cpl_dul` | dulaglutide (plasma, spleen) | $\mathrm{SP}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{SP}_{\mathrm{\_Cti\_dul}}$ | `SP__Cti_dul` | dulaglutide (tissue, spleen) | $\mathrm{SP}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{PA}_{\mathrm{\_Cpl\_dul}}$ | `PA__Cpl_dul` | dulaglutide (plasma, pancreas) | $\mathrm{PA}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{PA}_{\mathrm{\_Cti\_dul}}$ | `PA__Cti_dul` | dulaglutide (tissue, pancreas) | $\mathrm{PA}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{MU}_{\mathrm{\_Cpl\_dul}}$ | `MU__Cpl_dul` | dulaglutide (plasma, muscle) | $\mathrm{MU}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{MU}_{\mathrm{\_Cti\_dul}}$ | `MU__Cti_dul` | dulaglutide (tissue, muscle) | $\mathrm{MU}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{SK}_{\mathrm{\_Cpl\_dul}}$ | `SK__Cpl_dul` | dulaglutide (plasma, skin) | $\mathrm{SK}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{SK}_{\mathrm{\_Cti\_dul}}$ | `SK__Cti_dul` | dulaglutide (tissue, skin) | $\mathrm{SK}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{AD}_{\mathrm{\_Cpl\_dul}}$ | `AD__Cpl_dul` | dulaglutide (plasma, adipose) | $\mathrm{AD}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{AD}_{\mathrm{\_Cti\_dul}}$ | `AD__Cti_dul` | dulaglutide (tissue, adipose) | $\mathrm{AD}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{BO}_{\mathrm{\_Cpl\_dul}}$ | `BO__Cpl_dul` | dulaglutide (plasma, bone) | $\mathrm{BO}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{BO}_{\mathrm{\_Cti\_dul}}$ | `BO__Cti_dul` | dulaglutide (tissue, bone) | $\mathrm{BO}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{GO}_{\mathrm{\_Cpl\_dul}}$ | `GO__Cpl_dul` | dulaglutide (plasma, gonads) | $\mathrm{GO}_{\mathrm{\_Vpl}}$ | $0$ | mmol/l | concentration |
| $\mathrm{GO}_{\mathrm{\_Cti\_dul}}$ | `GO__Cti_dul` | dulaglutide (tissue, gonads) | $\mathrm{GO}_{\mathrm{\_Vti}}$ | $0$ | mmol/l | concentration |
| $\mathrm{HBA1C}_{\mathrm{\_hba1c}}$ | `HBA1C__hba1c` | HbA1c | $\mathrm{HBA1C}_{\mathrm{\_Vext}}$ | $0.05$ | \- | amount |
| $\mathrm{HBA1C}_{\mathrm{\_fpg}}$ | `HBA1C__fpg` | fasting plasma glucose (FPG) | $\mathrm{HBA1C}_{\mathrm{\_Vext}}$ |  | mmol/l | concentration |
| $\mathrm{HBA1C}_{\mathrm{\_hb}}$ | `HBA1C__hb` | Hb | $\mathrm{HBA1C}_{\mathrm{\_Vext}}$ | $0.95$ | \- | amount |
| $\mathrm{HBA1C}_{\mathrm{\_hb\_total}}$ | `HBA1C__hb_total` | Hb total | $\mathrm{HBA1C}_{\mathrm{\_Vext}}$ |  | \- | amount |

## Parameters

| Symbol | Id | Name | Value | Unit | Constant |
| --- | --- | --- | --- | --- | :---: |
| $\mathrm{HEIGHT}$ | `HEIGHT` | height \[cm\] | $176$ | cm | ✓ |
| $f_{\mathrm{Qhe}}$ | `f_Qhe` | blood flow factor heart | $1$ | \- | ✓ |
| $f_{\mathrm{Qbr}}$ | `f_Qbr` | blood flow factor brain | $1$ | \- | ✓ |
| $f_{\mathrm{Qli}}$ | `f_Qli` | blood flow factor liver | $1$ | \- | ✓ |
| $f_{\mathrm{Qki}}$ | `f_Qki` | blood flow factor kidney | $1$ | \- | ✓ |
| $f_{\mathrm{Qst}}$ | `f_Qst` | blood flow factor stomach | $1$ | \- | ✓ |
| $f_{\mathrm{Qsi}}$ | `f_Qsi` | blood flow factor small intestine | $1$ | \- | ✓ |
| $f_{\mathrm{Qla}}$ | `f_Qla` | blood flow factor large intestine | $1$ | \- | ✓ |
| $f_{\mathrm{Qsp}}$ | `f_Qsp` | blood flow factor spleen | $1$ | \- | ✓ |
| $f_{\mathrm{Qpa}}$ | `f_Qpa` | blood flow factor pancreas | $1$ | \- | ✓ |
| $f_{\mathrm{Qmu}}$ | `f_Qmu` | blood flow factor muscle | $1$ | \- | ✓ |
| $f_{\mathrm{Qsk}}$ | `f_Qsk` | blood flow factor skin | $1$ | \- | ✓ |
| $f_{\mathrm{Qad}}$ | `f_Qad` | blood flow factor adipose | $1$ | \- | ✓ |
| $f_{\mathrm{Qbo}}$ | `f_Qbo` | blood flow factor bone | $1$ | \- | ✓ |
| $f_{\mathrm{Qgo}}$ | `f_Qgo` | blood flow factor gonads | $1$ | \- | ✓ |
| $f_{\mathrm{renal\_function}}$ | `f_renal_function` | renal function | $1$ | \- | ✓ |
| $f_{\mathrm{cardiac\_function}}$ | `f_cardiac_function` | cardiac function | $1$ | \- | ✓ |
| $f_{\mathrm{shunt}}$ | `f_shunt` | portosystemic shunt | $0$ | \- | ✓ |
| $f_{\mathrm{functional}}$ | `f_functional` | functional liver fraction | $1$ | \- | ✓ |
| $\mathrm{BW}_{\mathrm{ref}}$ | `BW_ref` | reference body weight \[kg\] | $73$ | kg | ✓ |
| $\mathrm{HEIGHT}_{\mathrm{ref}}$ | `HEIGHT_ref` | reference height \[cm\] | $176$ | cm | ✓ |
| $\mathrm{BSA}_{\mathrm{ref}}$ | `BSA_ref` | reference body surface area \[m2\] |  | m<sup>2</sup> | ✓ |
| $\mathrm{fage}_{\mathrm{FFM}}$ | `fage_FFM` | age factor fat-free mass | $1$ | \- | ✓ |
| $\mathrm{FFM}_{\mathrm{ref}}$ | `FFM_ref` | reference fat-free mass \[kg\] |  | kg | ✓ |
| $\mathrm{CO}_{\mathrm{ref}}$ | `CO_ref` | reference cardiac output \[l/min\] | $6.5$ | l/min | ✓ |
| $\mathrm{GFR}_{\mathrm{ref}}$ | `GFR_ref` | reference glomerular filtration rate \[l/min\] | $0.125$ | l/min | ✓ |
| $\mathrm{Vblood}_{\mathrm{ref}}$ | `Vblood_ref` | reference blood volume \[l\] | $5.3$ | l | ✓ |
| $\mathrm{fage}_{\mathrm{HCT}}$ | `fage_HCT` | age factor hematocrit | $1$ | \- | ✓ |
| $\mathrm{HCT}_{\mathrm{ref}}$ | `HCT_ref` | reference hematocrit |  | \- | ✓ |
| $\mathrm{HCT}$ | `HCT` | hematocrit |  | \- | ✓ |
| $\mathrm{Mlu}_{\mathrm{ref}}$ | `Mlu_ref` | reference tissue mass lung \[kg\] | $0.5$ | kg | ✓ |
| $\mathrm{Mhe}_{\mathrm{ref}}$ | `Mhe_ref` | reference tissue mass heart \[kg\] | $0.33$ | kg | ✓ |
| $\mathrm{Mbr}_{\mathrm{ref}}$ | `Mbr_ref` | reference tissue mass brain \[kg\] | $1.45$ | kg | ✓ |
| $\mathrm{Mli}_{\mathrm{ref}}$ | `Mli_ref` | reference tissue mass liver \[kg\] | $1.8$ | kg | ✓ |
| $\mathrm{Mki}_{\mathrm{ref}}$ | `Mki_ref` | reference tissue mass kidney \[kg\] | $0.31$ | kg | ✓ |
| $\mathrm{Mst}_{\mathrm{ref}}$ | `Mst_ref` | reference tissue mass stomach \[kg\] | $0.15$ | kg | ✓ |
| $\mathrm{Msi}_{\mathrm{ref}}$ | `Msi_ref` | reference tissue mass small intestine \[kg\] | $0.65$ | kg | ✓ |
| $\mathrm{Mla}_{\mathrm{ref}}$ | `Mla_ref` | reference tissue mass large intestine \[kg\] | $0.37$ | kg | ✓ |
| $\mathrm{Msp}_{\mathrm{ref}}$ | `Msp_ref` | reference tissue mass spleen \[kg\] | $0.15$ | kg | ✓ |
| $\mathrm{Mpa}_{\mathrm{ref}}$ | `Mpa_ref` | reference tissue mass pancreas \[kg\] | $0.14$ | kg | ✓ |
| $\mathrm{Mmu}_{\mathrm{ref}}$ | `Mmu_ref` | reference tissue mass muscle \[kg\] | $29$ | kg | ✓ |
| $\mathrm{Msk}_{\mathrm{ref}}$ | `Msk_ref` | reference tissue mass skin \[kg\] | $3.3$ | kg | ✓ |
| $\mathrm{Mbo}_{\mathrm{ref}}$ | `Mbo_ref` | reference tissue mass bone \[kg\] | $10.5$ | kg | ✓ |
| $\mathrm{Mgo}_{\mathrm{ref}}$ | `Mgo_ref` | reference tissue mass gonads \[kg\] | $0.035$ | kg | ✓ |
| $\mathrm{fage}_{\mathrm{Qbr}}$ | `fage_Qbr` | age factor brain flow | $1$ | \- | ✓ |
| $\mathrm{fage}_{\mathrm{Qli}}$ | `fage_Qli` | age factor liver flow | $1$ | \- | ✓ |
| $\mathrm{fage}_{\mathrm{Qki}}$ | `fage_Qki` | age factor kidney flow | $1$ | \- | ✓ |
| $\mathrm{fage}_{\mathrm{Qrest}}$ | `fage_Qrest` | age factor of the organs besides the brain |  | \- | ✓ |
| $\mathrm{fage}_{\mathrm{Qother}}$ | `fage_Qother` | age factor of the organs without a factor of their own |  | \- | ✓ |
| $\mathrm{fQhe}$ | `fQhe` | blood flow fraction heart |  | \- | ✓ |
| $\mathrm{fQbr}$ | `fQbr` | blood flow fraction brain |  | \- | ✓ |
| $\mathrm{fQli}$ | `fQli` | blood flow fraction liver |  | \- | ✓ |
| $\mathrm{fQki}$ | `fQki` | blood flow fraction kidney |  | \- | ✓ |
| $\mathrm{fQst}$ | `fQst` | blood flow fraction stomach |  | \- | ✓ |
| $\mathrm{fQsi}$ | `fQsi` | blood flow fraction small intestine |  | \- | ✓ |
| $\mathrm{fQla}$ | `fQla` | blood flow fraction large intestine |  | \- | ✓ |
| $\mathrm{fQsp}$ | `fQsp` | blood flow fraction spleen |  | \- | ✓ |
| $\mathrm{fQpa}$ | `fQpa` | blood flow fraction pancreas |  | \- | ✓ |
| $\mathrm{fQmu}$ | `fQmu` | blood flow fraction muscle |  | \- | ✓ |
| $\mathrm{fQsk}$ | `fQsk` | blood flow fraction skin |  | \- | ✓ |
| $\mathrm{fQad}$ | `fQad` | blood flow fraction adipose |  | \- | ✓ |
| $\mathrm{fQbo}$ | `fQbo` | blood flow fraction bone |  | \- | ✓ |
| $\mathrm{fQgo}$ | `fQgo` | blood flow fraction gonads |  | \- | ✓ |
| $\mathrm{fVar}$ | `fVar` | blood fraction arterial pool | $0.105$ | \- | ✓ |
| $\mathrm{fVve}$ | `fVve` | blood fraction venous pool | $0.246772$ | \- | ✓ |
| $\mathrm{fVpo}$ | `fVpo` | blood fraction portal pool | $0.000828$ | \- | ✓ |
| $\mathrm{BMI}$ | `BMI` | body mass index \[kg/m2\] |  | kg/m<sup>2</sup> |  |
| $\mathrm{BSA}$ | `BSA` | body surface area \[m2\] |  | m<sup>2</sup> |  |
| $\mathrm{FFM}$ | `FFM` | fat-free mass \[kg\] |  | kg |  |
| $\mathrm{SV}_{\mathrm{tis}}$ | `SV_tis` | scaling factor of the lean tissues |  | \- |  |
| $\mathrm{Vblood}$ | `Vblood` | blood volume \[l\] |  | l |  |
| $\mathrm{Mlu}$ | `Mlu` | tissue mass lung \[kg\] |  | kg |  |
| $\mathrm{Mhe}$ | `Mhe` | tissue mass heart \[kg\] |  | kg |  |
| $\mathrm{Mbr}$ | `Mbr` | tissue mass brain \[kg\] |  | kg | ✓ |
| $\mathrm{Mli}$ | `Mli` | tissue mass liver \[kg\] |  | kg |  |
| $\mathrm{Mki}$ | `Mki` | tissue mass kidney \[kg\] |  | kg |  |
| $\mathrm{Mst}$ | `Mst` | tissue mass stomach \[kg\] |  | kg |  |
| $\mathrm{Msi}$ | `Msi` | tissue mass small intestine \[kg\] |  | kg |  |
| $\mathrm{Mla}$ | `Mla` | tissue mass large intestine \[kg\] |  | kg |  |
| $\mathrm{Msp}$ | `Msp` | tissue mass spleen \[kg\] |  | kg |  |
| $\mathrm{Mpa}$ | `Mpa` | tissue mass pancreas \[kg\] |  | kg |  |
| $\mathrm{Mmu}$ | `Mmu` | tissue mass muscle \[kg\] |  | kg |  |
| $\mathrm{Msk}$ | `Msk` | tissue mass skin \[kg\] |  | kg |  |
| $\mathrm{Mbo}$ | `Mbo` | tissue mass bone \[kg\] |  | kg |  |
| $\mathrm{Mgo}$ | `Mgo` | tissue mass gonads \[kg\] |  | kg |  |
| $\mathrm{Mlean}$ | `Mlean` | mass of the lean organ tissues \[kg\] |  | kg |  |
| $\mathrm{Mad}$ | `Mad` | tissue mass adipose \[kg\] |  | kg |  |
| $\mathrm{Vlu}$ | `Vlu` | volume lung \[l\] |  | l |  |
| $\mathrm{Vhe}$ | `Vhe` | volume heart \[l\] |  | l |  |
| $\mathrm{Vbr}$ | `Vbr` | volume brain \[l\] |  | l |  |
| $\mathrm{Vli}$ | `Vli` | volume liver \[l\] |  | l |  |
| $\mathrm{Vki}$ | `Vki` | volume kidney \[l\] |  | l |  |
| $\mathrm{Vst}$ | `Vst` | volume stomach \[l\] |  | l |  |
| $\mathrm{Vsi}$ | `Vsi` | volume small intestine \[l\] |  | l |  |
| $\mathrm{Vla}$ | `Vla` | volume large intestine \[l\] |  | l |  |
| $\mathrm{Vsp}$ | `Vsp` | volume spleen \[l\] |  | l |  |
| $\mathrm{Vpa}$ | `Vpa` | volume pancreas \[l\] |  | l |  |
| $\mathrm{Vmu}$ | `Vmu` | volume muscle \[l\] |  | l |  |
| $\mathrm{Vsk}$ | `Vsk` | volume skin \[l\] |  | l |  |
| $\mathrm{Vad}$ | `Vad` | volume adipose \[l\] |  | l |  |
| $\mathrm{Vbo}$ | `Vbo` | volume bone \[l\] |  | l |  |
| $\mathrm{Vgo}$ | `Vgo` | volume gonads \[l\] |  | l |  |
| $\mathrm{Var}$ | `Var` | volume arterial blood \[l\] |  | l |  |
| $\mathrm{Vve}$ | `Vve` | volume venous blood \[l\] |  | l |  |
| $\mathrm{Vpo}$ | `Vpo` | volume portal blood \[l\] |  | l |  |
| $f_{\mathrm{vas\_lu}}$ | `f_vas_lu` | vascular fraction lung |  | \- |  |
| $f_{\mathrm{int\_lu}}$ | `f_int_lu` | interstitial fraction lung |  | \- |  |
| $f_{\mathrm{vas\_he}}$ | `f_vas_he` | vascular fraction heart |  | \- |  |
| $f_{\mathrm{int\_he}}$ | `f_int_he` | interstitial fraction heart |  | \- |  |
| $f_{\mathrm{vas\_br}}$ | `f_vas_br` | vascular fraction brain |  | \- |  |
| $f_{\mathrm{int\_br}}$ | `f_int_br` | interstitial fraction brain |  | \- |  |
| $f_{\mathrm{vas\_li}}$ | `f_vas_li` | vascular fraction liver |  | \- |  |
| $f_{\mathrm{int\_li}}$ | `f_int_li` | interstitial fraction liver |  | \- |  |
| $f_{\mathrm{vas\_ki}}$ | `f_vas_ki` | vascular fraction kidney |  | \- |  |
| $f_{\mathrm{int\_ki}}$ | `f_int_ki` | interstitial fraction kidney |  | \- |  |
| $f_{\mathrm{vas\_st}}$ | `f_vas_st` | vascular fraction stomach |  | \- |  |
| $f_{\mathrm{int\_st}}$ | `f_int_st` | interstitial fraction stomach |  | \- |  |
| $f_{\mathrm{vas\_si}}$ | `f_vas_si` | vascular fraction small intestine |  | \- |  |
| $f_{\mathrm{int\_si}}$ | `f_int_si` | interstitial fraction small intestine |  | \- |  |
| $f_{\mathrm{vas\_la}}$ | `f_vas_la` | vascular fraction large intestine |  | \- |  |
| $f_{\mathrm{int\_la}}$ | `f_int_la` | interstitial fraction large intestine |  | \- |  |
| $f_{\mathrm{vas\_sp}}$ | `f_vas_sp` | vascular fraction spleen |  | \- |  |
| $f_{\mathrm{int\_sp}}$ | `f_int_sp` | interstitial fraction spleen |  | \- |  |
| $f_{\mathrm{vas\_pa}}$ | `f_vas_pa` | vascular fraction pancreas |  | \- |  |
| $f_{\mathrm{int\_pa}}$ | `f_int_pa` | interstitial fraction pancreas |  | \- |  |
| $f_{\mathrm{vas\_mu}}$ | `f_vas_mu` | vascular fraction muscle |  | \- |  |
| $f_{\mathrm{int\_mu}}$ | `f_int_mu` | interstitial fraction muscle |  | \- |  |
| $f_{\mathrm{vas\_sk}}$ | `f_vas_sk` | vascular fraction skin |  | \- |  |
| $f_{\mathrm{int\_sk}}$ | `f_int_sk` | interstitial fraction skin |  | \- |  |
| $f_{\mathrm{vas\_ad}}$ | `f_vas_ad` | vascular fraction adipose |  | \- |  |
| $f_{\mathrm{int\_ad}}$ | `f_int_ad` | interstitial fraction adipose |  | \- |  |
| $f_{\mathrm{vas\_bo}}$ | `f_vas_bo` | vascular fraction bone |  | \- |  |
| $f_{\mathrm{int\_bo}}$ | `f_int_bo` | interstitial fraction bone |  | \- |  |
| $f_{\mathrm{vas\_go}}$ | `f_vas_go` | vascular fraction gonads |  | \- |  |
| $f_{\mathrm{int\_go}}$ | `f_int_go` | interstitial fraction gonads |  | \- |  |
| $\mathrm{CO}_{\mathrm{base}}$ | `CO_base` | cardiac output without impairment \[l/min\] |  | l/min |  |
| $\mathrm{CO}$ | `CO` | cardiac output \[l/min\] |  | l/min |  |
| $\mathrm{Qlu}$ | `Qlu` | blood flow lung \[l/min\] |  | l/min |  |
| $\mathrm{Qhe}$ | `Qhe` | blood flow heart \[l/min\] |  | l/min |  |
| $\mathrm{Qbr}$ | `Qbr` | blood flow brain \[l/min\] |  | l/min |  |
| $\mathrm{Qli}$ | `Qli` | blood flow liver \[l/min\] |  | l/min |  |
| $\mathrm{Qki}$ | `Qki` | blood flow kidney \[l/min\] |  | l/min |  |
| $\mathrm{Qst}$ | `Qst` | blood flow stomach \[l/min\] |  | l/min |  |
| $\mathrm{Qsi}$ | `Qsi` | blood flow small intestine \[l/min\] |  | l/min |  |
| $\mathrm{Qla}$ | `Qla` | blood flow large intestine \[l/min\] |  | l/min |  |
| $\mathrm{Qsp}$ | `Qsp` | blood flow spleen \[l/min\] |  | l/min |  |
| $\mathrm{Qpa}$ | `Qpa` | blood flow pancreas \[l/min\] |  | l/min |  |
| $\mathrm{Qmu}$ | `Qmu` | blood flow muscle \[l/min\] |  | l/min |  |
| $\mathrm{Qsk}$ | `Qsk` | blood flow skin \[l/min\] |  | l/min |  |
| $\mathrm{Qad}$ | `Qad` | blood flow adipose \[l/min\] |  | l/min |  |
| $\mathrm{Qbo}$ | `Qbo` | blood flow bone \[l/min\] |  | l/min |  |
| $\mathrm{Qgo}$ | `Qgo` | blood flow gonads \[l/min\] |  | l/min |  |
| $\mathrm{Qha}$ | `Qha` | hepatic arterial blood flow \[l/min\] |  | l/min |  |
| $\mathrm{Qpo}$ | `Qpo` | portal venous blood flow \[l/min\] |  | l/min |  |
| $\mathrm{Qh}$ | `Qh` | liver blood flow \[l/min\] |  | l/min |  |
| $\mathrm{fage}_{\mathrm{GFR}}$ | `fage_GFR` | age factor GFR | $1$ | \- | ✓ |
| $\mathrm{GFR}_{\mathrm{base}}$ | `GFR_base` | glomerular filtration rate at renal function 1 \[l/min\] |  | l/min |  |
| $\mathrm{GFR}$ | `GFR` | glomerular filtration rate \[l/min\] |  | l/min |  |
| $\mathrm{CP}_{\mathrm{severity}}$ | `CP_severity` | severity of liver cirrhosis | $0$ | \- | ✓ |
| $\mathrm{HF}_{\mathrm{severity}}$ | `HF_severity` | severity of heart failure | $0$ | \- | ✓ |
| $\mathrm{CA}_{\mathrm{severity}}$ | `CA_severity` | severity of cancer | $0$ | \- | ✓ |
| $\mathrm{CKD}_{\mathrm{hepatic}}$ | `CKD_hepatic` | hepatic changes of chronic kidney disease | $0$ | \- | ✓ |
| $\mathrm{fcp}_{\mathrm{functional\_liver}}$ | `fcp_functional_liver` | cirrhosis factor functional\_liver |  | \- | ✓ |
| $\mathrm{fcp}_{\mathrm{hepatic\_artery\_flow}}$ | `fcp_hepatic_artery_flow` | cirrhosis factor hepatic\_artery\_flow |  | \- | ✓ |
| $\mathrm{fcp}_{\mathrm{kidney\_flow}}$ | `fcp_kidney_flow` | cirrhosis factor kidney\_flow |  | \- | ✓ |
| $\mathrm{fcp}_{\mathrm{cardiac\_index}}$ | `fcp_cardiac_index` | cirrhosis factor cardiac\_index |  | \- | ✓ |
| $\mathrm{fcp}_{\mathrm{gfr}}$ | `fcp_gfr` | cirrhosis factor gfr |  | \- | ✓ |
| $\mathrm{fcp}_{\mathrm{albumin}}$ | `fcp_albumin` | cirrhosis factor albumin |  | \- | ✓ |
| $\mathrm{fcp}_{\mathrm{agp}}$ | `fcp_agp` | cirrhosis factor agp |  | \- | ✓ |
| $\mathrm{fcp}_{\mathrm{hematocrit}}$ | `fcp_hematocrit` | cirrhosis factor hematocrit |  | \- | ✓ |
| $\mathrm{fcp}_{\mathrm{shunt}}$ | `fcp_shunt` | cirrhosis factor shunt |  | \- | ✓ |
| $f_{\mathrm{resection}}$ | `f_resection` | resected fraction of the liver | $0$ | \- | ✓ |
| $\mathrm{fcp}_{\mathrm{rest\_flow}}$ | `fcp_rest_flow` | cirrhosis factor flow of the other organs |  | \- | ✓ |
| $\mathrm{eGFR}$ | `eGFR` | GFR per 1.73 m2 of the renal function \[l/min\] |  | l/min | ✓ |
| $\mathrm{fckd}_{\mathrm{plasma\_protein}}$ | `fckd_plasma_protein` | CKD factor plasma\_protein |  | \- | ✓ |
| $\mathrm{fckd}_{\mathrm{hematocrit}}$ | `fckd_hematocrit` | CKD factor hematocrit |  | \- | ✓ |
| $\mathrm{fckd}_{\mathrm{kidney\_volume}}$ | `fckd_kidney_volume` | CKD factor kidney\_volume |  | \- | ✓ |
| $\mathrm{fckd}_{\mathrm{kidney\_flow}}$ | `fckd_kidney_flow` | CKD factor kidney\_flow |  | \- | ✓ |
| $\mathrm{fckd}_{\mathrm{gastric\_emptying\_time}}$ | `fckd_gastric_emptying_time` | CKD factor gastric\_emptying\_time |  | \- | ✓ |
| $\mathrm{fckd}_{\mathrm{si\_transit\_time}}$ | `fckd_si_transit_time` | CKD factor si\_transit\_time |  | \- | ✓ |
| $\mathrm{fhf}_{\mathrm{liver\_flow}}$ | `fhf_liver_flow` | heart failure factor liver flow |  | \- | ✓ |
| $\mathrm{fhf}_{\mathrm{kidney\_flow}}$ | `fhf_kidney_flow` | heart failure factor kidney flow |  | \- | ✓ |
| $\mathrm{fhf}_{\mathrm{peripheral\_flow}}$ | `fhf_peripheral_flow` | heart failure factor peripheral flow |  | \- | ✓ |
| $\mathrm{fca}_{\mathrm{albumin}}$ | `fca_albumin` | cancer factor albumin |  | \- | ✓ |
| $\mathrm{fca}_{\mathrm{agp}}$ | `fca_agp` | cancer factor agp |  | \- | ✓ |
| $\mathrm{fca}_{\mathrm{hematocrit}}$ | `fca_hematocrit` | cancer factor hematocrit |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qhe}}$ | `fimp_Qhe` | impairment factor Qhe |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qbr}}$ | `fimp_Qbr` | impairment factor Qbr |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qli}}$ | `fimp_Qli` | impairment factor Qli |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qki}}$ | `fimp_Qki` | impairment factor Qki |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qst}}$ | `fimp_Qst` | impairment factor Qst |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qsi}}$ | `fimp_Qsi` | impairment factor Qsi |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qla}}$ | `fimp_Qla` | impairment factor Qla |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qsp}}$ | `fimp_Qsp` | impairment factor Qsp |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qpa}}$ | `fimp_Qpa` | impairment factor Qpa |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qmu}}$ | `fimp_Qmu` | impairment factor Qmu |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qsk}}$ | `fimp_Qsk` | impairment factor Qsk |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qad}}$ | `fimp_Qad` | impairment factor Qad |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qbo}}$ | `fimp_Qbo` | impairment factor Qbo |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Qgo}}$ | `fimp_Qgo` | impairment factor Qgo |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{CO}}$ | `fimp_CO` | impairment factor cardiac output |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{GFR}}$ | `fimp_GFR` | impairment factor GFR |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{HCT}}$ | `fimp_HCT` | impairment factor HCT |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{Mki}}$ | `fimp_Mki` | impairment factor Mki |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{albumin}}$ | `fimp_albumin` | impairment factor albumin |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{agp}}$ | `fimp_agp` | impairment factor agp |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{plasma\_protein}}$ | `fimp_plasma_protein` | impairment factor plasma\_protein |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{t\_stomach}}$ | `fimp_t_stomach` | impairment factor t\_stomach |  | \- | ✓ |
| $\mathrm{fimp}_{\mathrm{t\_si}}$ | `fimp_t_si` | impairment factor t\_si |  | \- | ✓ |
| $\mathrm{Mr}_{\mathrm{dul}}$ | `Mr_dul` | molecular weight dul \[g/mole\] | $59670$ | g/mol | ✓ |
| $\mathrm{fu}_{\mathrm{ref\_dul}}$ | `fu_ref_dul` | reference fraction unbound dul | $1$ | \- | ✓ |
| $\mathrm{fu}_{\mathrm{dul}}$ | `fu_dul` | fraction unbound dul |  | \- | ✓ |
| $\mathrm{Kp}_{\mathrm{dul}}$ | `Kp_dul` | tissue to plasma coefficient dul | $0.0361633472098357$ | \- | ✓ |
| $\mathrm{ftissue}_{\mathrm{dul}}$ | `ftissue_dul` | whole-body exchange dul \[l/min\] | $0.00107156128015152$ | l/min | ✓ |
| $\mathrm{Vti}_{\mathrm{total\_ref\_dul}}$ | `Vti_total_ref_dul` | reference tissue volume of the organs dul enters \[l\] | $62.7281724463884$ | l | ✓ |
| $\mathrm{BP}_{\mathrm{dul}}$ | `BP_dul` | blood to plasma ratio dul |  | \- | ✓ |
| $k_{\mathrm{bile}}$ | `k_bile` | transit bile to intestinal lumen \[1/min\] | $0.01$ | 1/min | ✓ |
| $\mathrm{ka}_{\mathrm{dul}}$ | `ka_dul` | absorption dul \[1/hr\] | $0$ | 1/hr | ✓ |
| $\mathrm{FED}$ | `FED` | fed state (0 fasted, 1 fed) | $0$ | \- | ✓ |
| $\mathrm{IVDOSE}_{\mathrm{dul}}$ | `IVDOSE_dul` | intravenous dose dul \[mg\] | $0$ | mg |  |
| $\mathrm{ti}_{\mathrm{dul}}$ | `ti_dul` | injection time dul \[s\] | $10$ | s | ✓ |
| $\mathrm{Kiv}_{\mathrm{dul}}$ | `Kiv_dul` | injection rate dul \[1/min\] |  | 1/min |  |
| $\mathrm{Ri}_{\mathrm{dul}}$ | `Ri_dul` | infusion rate dul \[mg/min\] | $0$ | mg/min | ✓ |
| $\mathrm{Ainfused}_{\mathrm{dul}}$ | `Ainfused_dul` | infused amount dul \[mg\] | $0$ | mg |  |
| $\mathrm{SCDOSE}_{\mathrm{dul}}$ | `SCDOSE_dul` | subcutaneous dose dul \[mg\] | $0$ | mg |  |
| $\mathrm{ti}_{\mathrm{sc\_dul}}$ | `ti_sc_dul` | application time dul (subcutaneous) \[s\] | $10$ | s | ✓ |
| $\mathrm{ka}_{\mathrm{sc\_dul}}$ | `ka_sc_dul` | absorption rate dul (subcutaneous) \[1/hr\] | $0.0344979103868403$ | 1/hr | ✓ |
| $f_{\mathrm{sc\_dul}}$ | `f_sc_dul` | fraction absorbed dul (subcutaneous) | $0.471243564331766$ | \- | ✓ |
| $w_{\mathrm{arm\_sk}}$ | `w_arm_sk` | weight of venous outflow of the skin in the arm vein | $0.7$ | \- | ✓ |
| $w_{\mathrm{arm\_mu}}$ | `w_arm_mu` | weight of venous outflow of the muscle in the arm vein | $0.3$ | \- | ✓ |
| $\mathrm{Car}_{\mathrm{free\_dul}}$ | `Car_free_dul` | unbound plasma concentration dul arterial \[mM\] |  | mmol/l |  |
| $\mathrm{Car}_{\mathrm{blood\_dul}}$ | `Car_blood_dul` | blood concentration dul arterial \[mM\] |  | mmol/l |  |
| $\mathrm{Cve}_{\mathrm{free\_dul}}$ | `Cve_free_dul` | unbound plasma concentration dul venous \[mM\] |  | mmol/l |  |
| $\mathrm{Cve}_{\mathrm{blood\_dul}}$ | `Cve_blood_dul` | blood concentration dul venous \[mM\] |  | mmol/l |  |
| $\mathrm{Cpo}_{\mathrm{free\_dul}}$ | `Cpo_free_dul` | unbound plasma concentration dul portal \[mM\] |  | mmol/l |  |
| $\mathrm{Cpo}_{\mathrm{blood\_dul}}$ | `Cpo_blood_dul` | blood concentration dul portal \[mM\] |  | mmol/l |  |
| $\mathrm{Chv}_{\mathrm{dul}}$ | `Chv_dul` | hepatic vein plasma concentration dul \[mM\] |  | mmol/l |  |
| $\mathrm{Chv}_{\mathrm{free\_dul}}$ | `Chv_free_dul` | hepatic vein unbound plasma concentration dul \[mM\] |  | mmol/l |  |
| $\mathrm{Chv}_{\mathrm{blood\_dul}}$ | `Chv_blood_dul` | hepatic vein blood concentration dul \[mM\] |  | mmol/l |  |
| $\mathrm{Carm}_{\mathrm{dul}}$ | `Carm_dul` | arm vein plasma concentration dul \[mM\] |  | mmol/l |  |
| $\mathrm{Carm}_{\mathrm{free\_dul}}$ | `Carm_free_dul` | arm vein unbound plasma concentration dul \[mM\] |  | mmol/l |  |
| $\mathrm{Carm}_{\mathrm{blood\_dul}}$ | `Carm_blood_dul` | arm vein blood concentration dul \[mM\] |  | mmol/l |  |
| $\mathrm{Cout}_{\mathrm{lu\_dul}}$ | `Cout_lu_dul` | outflow plasma concentration dul lung \[mM\] |  | mmol/l |  |
| $\mathrm{LU}_{\mathrm{\_PS\_dul}}$ | `LU__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{LU}_{\mathrm{\_Cu\_ti\_dul}}$ | `LU__Cu_ti_dul` | unbound concentration dul tissue lung \[mM\] |  | mmol/l |  |
| $\mathrm{Cout}_{\mathrm{he\_dul}}$ | `Cout_he_dul` | outflow plasma concentration dul heart \[mM\] |  | mmol/l |  |
| $\mathrm{HE}_{\mathrm{\_PS\_dul}}$ | `HE__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{HE}_{\mathrm{\_Cu\_ti\_dul}}$ | `HE__Cu_ti_dul` | unbound concentration dul tissue heart \[mM\] |  | mmol/l |  |
| $\mathrm{Cout}_{\mathrm{br\_dul}}$ | `Cout_br_dul` | outflow plasma concentration dul brain \[mM\] |  | mmol/l |  |
| $\mathrm{BR}_{\mathrm{\_PS\_dul}}$ | `BR__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{BR}_{\mathrm{\_Cu\_ti\_dul}}$ | `BR__Cu_ti_dul` | unbound concentration dul tissue brain \[mM\] |  | mmol/l |  |
| $\mathrm{Cout}_{\mathrm{li\_dul}}$ | `Cout_li_dul` | outflow plasma concentration dul liver \[mM\] |  | mmol/l |  |
| $\mathrm{LI}_{\mathrm{\_kps\_dul}}$ | `LI__kps_dul` | exchange per volume plasma and tissue dul \[1/min\] | $100$ | 1/min | ✓ |
| $\mathrm{LI}_{\mathrm{\_PS\_dul}}$ | `LI__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{LI}_{\mathrm{\_Cu\_ti\_dul}}$ | `LI__Cu_ti_dul` | unbound concentration dul tissue liver \[mM\] |  | mmol/l |  |
| $\mathrm{LI}_{\mathrm{\_DULCAT\_k}}$ | `LI__DULCAT_k` | clearance per volume DULCAT \[1/min\] | $0.000320022381929504$ | 1/min | ✓ |
| $\mathrm{Cout}_{\mathrm{ki\_dul}}$ | `Cout_ki_dul` | outflow plasma concentration dul kidney \[mM\] |  | mmol/l |  |
| $\mathrm{KI}_{\mathrm{\_PS\_dul}}$ | `KI__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{KI}_{\mathrm{\_Cu\_ti\_dul}}$ | `KI__Cu_ti_dul` | unbound concentration dul tissue kidney \[mM\] |  | mmol/l |  |
| $\mathrm{Cout}_{\mathrm{st\_dul}}$ | `Cout_st_dul` | outflow plasma concentration dul stomach \[mM\] |  | mmol/l |  |
| $\mathrm{ST}_{\mathrm{\_PS\_dul}}$ | `ST__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{ST}_{\mathrm{\_Cu\_ti\_dul}}$ | `ST__Cu_ti_dul` | unbound concentration dul tissue stomach \[mM\] |  | mmol/l |  |
| $\mathrm{GU}_{\mathrm{\_Vgu}}$ | `GU__Vgu` | volume intestine \[l\] |  | l |  |
| $\mathrm{GU}_{\mathrm{\_f\_vas\_gu}}$ | `GU__f_vas_gu` | vascular fraction intestine |  | \- |  |
| $\mathrm{GU}_{\mathrm{\_T\_st}}$ | `GU__T_st` | transit time stomach \[min\] | $22.79$ | min | ✓ |
| $\mathrm{GU}_{\mathrm{\_T\_du}}$ | `GU__T_du` | transit time duodenum \[min\] | $14.3$ | min | ✓ |
| $\mathrm{GU}_{\mathrm{\_f\_area\_du}}$ | `GU__f_area_du` | absorption area factor duodenum | $1$ | \- | ✓ |
| $\mathrm{GU}_{\mathrm{\_T\_jej1}}$ | `GU__T_jej1` | transit time upper jejunum \[min\] | $35.74$ | min | ✓ |
| $\mathrm{GU}_{\mathrm{\_f\_area\_jej1}}$ | `GU__f_area_jej1` | absorption area factor upper jejunum | $1$ | \- | ✓ |
| $\mathrm{GU}_{\mathrm{\_T\_jej2}}$ | `GU__T_jej2` | transit time lower jejunum \[min\] | $35.74$ | min | ✓ |
| $\mathrm{GU}_{\mathrm{\_f\_area\_jej2}}$ | `GU__f_area_jej2` | absorption area factor lower jejunum | $1$ | \- | ✓ |
| $\mathrm{GU}_{\mathrm{\_T\_ile1}}$ | `GU__T_ile1` | transit time upper ileum \[min\] | $53.11$ | min | ✓ |
| $\mathrm{GU}_{\mathrm{\_f\_area\_ile1}}$ | `GU__f_area_ile1` | absorption area factor upper ileum | $1$ | \- | ✓ |
| $\mathrm{GU}_{\mathrm{\_T\_ile2}}$ | `GU__T_ile2` | transit time lower ileum \[min\] | $53.11$ | min | ✓ |
| $\mathrm{GU}_{\mathrm{\_f\_area\_ile2}}$ | `GU__f_area_ile2` | absorption area factor lower ileum | $1$ | \- | ✓ |
| $\mathrm{GU}_{\mathrm{\_T\_cae}}$ | `GU__T_cae` | transit time caecum \[min\] | $339$ | min | ✓ |
| $\mathrm{GU}_{\mathrm{\_f\_area\_cae}}$ | `GU__f_area_cae` | absorption area factor caecum | $0.0362$ | \- | ✓ |
| $\mathrm{GU}_{\mathrm{\_T\_asc}}$ | `GU__T_asc` | transit time colon ascendens \[min\] | $339$ | min | ✓ |
| $\mathrm{GU}_{\mathrm{\_f\_area\_asc}}$ | `GU__f_area_asc` | absorption area factor colon ascendens | $0.0362$ | \- | ✓ |
| $\mathrm{GU}_{\mathrm{\_T\_tra}}$ | `GU__T_tra` | transit time colon transversum \[min\] | $342$ | min | ✓ |
| $\mathrm{GU}_{\mathrm{\_f\_area\_tra}}$ | `GU__f_area_tra` | absorption area factor colon transversum | $0.0362$ | \- | ✓ |
| $\mathrm{GU}_{\mathrm{\_T\_des}}$ | `GU__T_des` | transit time colon descendens \[min\] | $342$ | min | ✓ |
| $\mathrm{GU}_{\mathrm{\_f\_area\_des}}$ | `GU__f_area_des` | absorption area factor colon descendens | $0.0362$ | \- | ✓ |
| $\mathrm{GU}_{\mathrm{\_T\_sig}}$ | `GU__T_sig` | transit time colon sigmoid \[min\] | $372$ | min | ✓ |
| $\mathrm{GU}_{\mathrm{\_f\_area\_sig}}$ | `GU__f_area_sig` | absorption area factor colon sigmoid | $0.0362$ | \- | ✓ |
| $\mathrm{GU}_{\mathrm{\_T\_rec}}$ | `GU__T_rec` | transit time rectum \[min\] | $372$ | min | ✓ |
| $\mathrm{GU}_{\mathrm{\_f\_area\_rec}}$ | `GU__f_area_rec` | absorption area factor rectum | $0.0362$ | \- | ✓ |
| $\mathrm{GU}_{\mathrm{\_T\_st\_fed}}$ | `GU__T_st_fed` | transit time stomach fed \[min\] | $63.48$ | min | ✓ |
| $\mathrm{Cout}_{\mathrm{si\_dul}}$ | `Cout_si_dul` | outflow plasma concentration dul small intestine \[mM\] |  | mmol/l |  |
| $\mathrm{GU}_{\mathrm{\_Qgu}}$ | `GU__Qgu` | blood flow intestine \[l/min\] |  | l/min |  |
| $\mathrm{GU}_{\mathrm{\_PS\_dul}}$ | `GU__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{GU}_{\mathrm{\_Cu\_ti\_dul}}$ | `GU__Cu_ti_dul` | unbound concentration dul tissue small intestine \[mM\] |  | mmol/l |  |
| $T_{\mathrm{st\_eff}}$ | `T_st_eff` | transit time stomach \[min\] |  | min | ✓ |
| $\mathrm{Cout}_{\mathrm{sp\_dul}}$ | `Cout_sp_dul` | outflow plasma concentration dul spleen \[mM\] |  | mmol/l |  |
| $\mathrm{SP}_{\mathrm{\_PS\_dul}}$ | `SP__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{SP}_{\mathrm{\_Cu\_ti\_dul}}$ | `SP__Cu_ti_dul` | unbound concentration dul tissue spleen \[mM\] |  | mmol/l |  |
| $\mathrm{Cout}_{\mathrm{pa\_dul}}$ | `Cout_pa_dul` | outflow plasma concentration dul pancreas \[mM\] |  | mmol/l |  |
| $\mathrm{PA}_{\mathrm{\_PS\_dul}}$ | `PA__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{PA}_{\mathrm{\_Cu\_ti\_dul}}$ | `PA__Cu_ti_dul` | unbound concentration dul tissue pancreas \[mM\] |  | mmol/l |  |
| $\mathrm{Cout}_{\mathrm{mu\_dul}}$ | `Cout_mu_dul` | outflow plasma concentration dul muscle \[mM\] |  | mmol/l |  |
| $\mathrm{MU}_{\mathrm{\_PS\_dul}}$ | `MU__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{MU}_{\mathrm{\_Cu\_ti\_dul}}$ | `MU__Cu_ti_dul` | unbound concentration dul tissue muscle \[mM\] |  | mmol/l |  |
| $\mathrm{Cout}_{\mathrm{sk\_dul}}$ | `Cout_sk_dul` | outflow plasma concentration dul skin \[mM\] |  | mmol/l |  |
| $\mathrm{SK}_{\mathrm{\_PS\_dul}}$ | `SK__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{SK}_{\mathrm{\_Cu\_ti\_dul}}$ | `SK__Cu_ti_dul` | unbound concentration dul tissue skin \[mM\] |  | mmol/l |  |
| $\mathrm{Cout}_{\mathrm{ad\_dul}}$ | `Cout_ad_dul` | outflow plasma concentration dul adipose \[mM\] |  | mmol/l |  |
| $\mathrm{AD}_{\mathrm{\_PS\_dul}}$ | `AD__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{AD}_{\mathrm{\_Cu\_ti\_dul}}$ | `AD__Cu_ti_dul` | unbound concentration dul tissue adipose \[mM\] |  | mmol/l |  |
| $\mathrm{Cout}_{\mathrm{bo\_dul}}$ | `Cout_bo_dul` | outflow plasma concentration dul bone \[mM\] |  | mmol/l |  |
| $\mathrm{BO}_{\mathrm{\_PS\_dul}}$ | `BO__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{BO}_{\mathrm{\_Cu\_ti\_dul}}$ | `BO__Cu_ti_dul` | unbound concentration dul tissue bone \[mM\] |  | mmol/l |  |
| $\mathrm{Cout}_{\mathrm{go\_dul}}$ | `Cout_go_dul` | outflow plasma concentration dul gonads \[mM\] |  | mmol/l |  |
| $\mathrm{GO}_{\mathrm{\_PS\_dul}}$ | `GO__PS_dul` | exchange plasma and tissue dul \[l/min\] |  | l/min |  |
| $\mathrm{GO}_{\mathrm{\_Cu\_ti\_dul}}$ | `GO__Cu_ti_dul` | unbound concentration dul tissue gonads \[mM\] |  | mmol/l |  |
| $\mathrm{HBA1C}_{\mathrm{\_cf\_units\_per\_mmole}}$ | `HBA1C__cf_units_per_mmole` | conversion factor for dimensionless species | $1$ | 1/mmol | ✓ |
| $\mathrm{HBA1C}_{\mathrm{\_hba1c0}}$ | `HBA1C__hba1c0` | HbA1c | $0.05$ | \- | ✓ |
| $\mathrm{HBA1C}_{\mathrm{\_hba1c\_change}}$ | `HBA1C__hba1c_change` | HbA1c change |  | \- |  |
| $\mathrm{HBA1C}_{\mathrm{\_hba1c\_ratio}}$ | `HBA1C__hba1c_ratio` | HbA1c ratio |  | \- |  |
| $\mathrm{HBA1C}_{\mathrm{\_hba1c\_relchange}}$ | `HBA1C__hba1c_relchange` | HbA1c relative change |  | \- |  |
| $\mathrm{HBA1C}_{\mathrm{\_fpg0}}$ | `HBA1C__fpg0` | fasting plasma glucose (FPG) | $5$ | mmol/l | ✓ |
| $\mathrm{HBA1C}_{\mathrm{\_fpg\_change}}$ | `HBA1C__fpg_change` | fasting plasma glucose (FPG) change |  | mmol/l |  |
| $\mathrm{HBA1C}_{\mathrm{\_fpg\_ratio}}$ | `HBA1C__fpg_ratio` | fasting plasma glucose (FPG) ratio |  | \- |  |
| $\mathrm{HBA1C}_{\mathrm{\_fpg\_relchange}}$ | `HBA1C__fpg_relchange` | fasting plasma glucose (FPG) relative change |  | \- |  |
| $\mathrm{HBA1C}_{\mathrm{\_hb0}}$ | `HBA1C__hb0` | Hb (baseline) |  | \- |  |
| $\mathrm{HBA1C}_{\mathrm{\_fpg\_baseline}}$ | `HBA1C__fpg_baseline` | target fasting plasma glucose |  | mmol/l |  |
| $\mathrm{HBA1C}_{\mathrm{\_fpg\_norm}}$ | `HBA1C__fpg_norm` | normal fasting plasma glucose | $5$ | mmol/l | ✓ |
| $\mathrm{HBA1C}_{\mathrm{\_k\_fpg}}$ | `HBA1C__k_fpg` | rate normalization FPG with GLP-1 agonist | $0.00026662598644617$ | l/min | ✓ |
| $\mathrm{HBA1C}_{\mathrm{\_Emax\_glp1\_fpg}}$ | `HBA1C__Emax_glp1_fpg` | maximal effect of the GLP-1 agonist on the excess FPG (fraction) | $0.622034100410192$ | \- | ✓ |
| $\mathrm{HBA1C}_{\mathrm{\_EC50\_glp1\_fpg}}$ | `HBA1C__EC50_glp1_fpg` | EC50 of the GLP-1 agonist on the excess FPG | $3.65834288016858 \times 10^{-7}$ | mmol/l | ✓ |
| $\mathrm{HBA1C}_{\mathrm{\_f\_trial\_fpg}}$ | `HBA1C__f_trial_fpg` | trial effect on the excess FPG (fraction) | $0.0427437666641032$ | \- | ✓ |
| $\mathrm{HBA1C}_{\mathrm{\_k\_hb\_deg}}$ | `HBA1C__k_hb_deg` | hb degradation rate | $2.26406400400963 \times 10^{-5}$ | mmol/min | ✓ |
| $\mathrm{HBA1C}_{\mathrm{\_k\_hb\_syn}}$ | `HBA1C__k_hb_syn` | hb synthesis rate |  | mmol/min |  |
| $\mathrm{HBA1C}_{\mathrm{\_G\_off\_fpg}}$ | `HBA1C__G_off_fpg` | glucose offset of the glycation | $2.59$ | mmol/l | ✓ |
| $\mathrm{HBA1C}_{\mathrm{\_k\_hb\_gly}}$ | `HBA1C__k_hb_gly` | hb glycation rate | $\mathrm{NaN}$ | l/min | ✓ |
| $\mathrm{BW}$ | `BW` | body weight |  | kg |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_BW0}}$ | `BODYWEIGHT__BW0` | bodyweight | $75$ | kg | ✓ |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_BW\_change}}$ | `BODYWEIGHT__BW_change` | bodyweight change |  | kg |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_BW\_ratio}}$ | `BODYWEIGHT__BW_ratio` | bodyweight ratio |  | \- |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_BW\_relchange}}$ | `BODYWEIGHT__BW_relchange` | bodyweight relative change |  | \- |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_FAT}}$ | `BODYWEIGHT__FAT` | additional fat to LBM \[kg\] |  | kg |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_FVad}}$ | `BODYWEIGHT__FVad` | adipose tissue volume |  | l/kg |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_DSAT}}$ | `BODYWEIGHT__DSAT` | change in additional fat to LBM \[kg\] | $0$ | kg |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_SEX}}$ | `BODYWEIGHT__SEX` | sex | $0$ | \- | ✓ |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_conversion\_cm\_per\_m}}$ | `BODYWEIGHT__conversion_cm_per_m` | Conversion factor cm to m | $100$ | cm/m | ✓ |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_Emax\_SAT\_glp1}}$ | `BODYWEIGHT__Emax_SAT_glp1` | maximal effect of the GLP-1 agonist on the subcutaneous fat (fraction) | $0.355322720362123$ | \- | ✓ |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_gamma\_SAT\_glp1}}$ | `BODYWEIGHT__gamma_SAT_glp1` | gamma for GLP-1 agonist on fat loss | $1$ | \- | ✓ |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_EC50\_SAT\_glp1}}$ | `BODYWEIGHT__EC50_SAT_glp1` | EC50 for GLP-1 agonist on fat loss | $1.20727008984746 \times 10^{-6}$ | mmol/l | ✓ |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_k\_SAT\_glp1}}$ | `BODYWEIGHT__k_SAT_glp1` | rate of the change of the subcutaneous fat | $1.65499518244066 \times 10^{-5}$ | 1/min | ✓ |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_LBW0}}$ | `BODYWEIGHT__LBW0` | lean body weight at time zero |  | kg |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_VAT0}}$ | `BODYWEIGHT__VAT0` | visceral adipose tissue at time zero |  | kg |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_FAT0}}$ | `BODYWEIGHT__FAT0` | fat mass at time zero |  | kg |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_SAT0}}$ | `BODYWEIGHT__SAT0` | subcutaneous adipose tissue at time zero |  | kg |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_LBW}}$ | `BODYWEIGHT__LBW` | lean body weight |  | kg |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_VAT}}$ | `BODYWEIGHT__VAT` | visceral adipose tissue |  | kg |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_SAT}}$ | `BODYWEIGHT__SAT` | subcutaneous adipose tissue |  | kg |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_BSA}}$ | `BODYWEIGHT__BSA` | body surface area |  | m<sup>2</sup> |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_BMI}}$ | `BODYWEIGHT__BMI` | body mass index |  | kg/m<sup>2</sup> |  |
| $\mathrm{BODYWEIGHT}_{\mathrm{\_BFF}}$ | `BODYWEIGHT__BFF` | body fat fraction |  | \- |  |

## Initial values and assignment rules

The model starts with these values at $t = 0$.

$$
\begin{aligned}
\mathrm{Car}_{\mathrm{dul}} &= 0 \\[1ex]
\mathrm{Cve}_{\mathrm{dul}} &= 0 \\[1ex]
\mathrm{Cpo}_{\mathrm{dul}} &= 0 \\[1ex]
\mathrm{Afeces}_{\mathrm{dul}} &= 0 \\[1ex]
\mathrm{Cbile}_{\mathrm{dul}} &= 0 \\[1ex]
\mathrm{Asc}_{\mathrm{dul}} &= 0 \\[1ex]
\mathrm{Aloss}_{\mathrm{sc\_dul}} &= 0 \\[1ex]
\mathrm{LU}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{LU}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{HE}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{HE}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{BR}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{BR}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{LI}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{LI}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{KI}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{KI}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{ST}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{ST}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{GU}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{GU}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{SP}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{SP}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{PA}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{PA}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{MU}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{MU}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{SK}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{SK}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{AD}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{AD}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{BO}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{BO}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{GO}_{\mathrm{\_Cpl\_dul}} &= 0 \\[1ex]
\mathrm{GO}_{\mathrm{\_Cti\_dul}} &= 0 \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_hba1c}} &= \mathrm{HBA1C}_{\mathrm{\_hba1c0}} \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_fpg}} &= \mathrm{HBA1C}_{\mathrm{\_fpg0}} \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_hb}} &= 1 - \mathrm{HBA1C}_{\mathrm{\_hba1c0}} \\[1ex]
\mathrm{BSA}_{\mathrm{ref}} &= 0.007184 \cdot \mathopen{}\left(\frac{\mathrm{BW}_{\mathrm{ref}}}{1}\right)^{0.425} \cdot \mathopen{}\left(\frac{\mathrm{HEIGHT}_{\mathrm{ref}}}{1}\right)^{0.725} \\[1ex]
\mathrm{FFM}_{\mathrm{ref}} &= \frac{\mathrm{BW}_{\mathrm{ref}} \cdot 9270}{6680 + \frac{216 \cdot \frac{\mathrm{BW}_{\mathrm{ref}}}{1}}{\mathopen{}\left(\frac{\mathrm{HEIGHT}_{\mathrm{ref}}}{100}\right)^{2}}} \cdot \mathrm{fage}_{\mathrm{FFM}} \\[1ex]
\mathrm{HCT}_{\mathrm{ref}} &= 0.43 \cdot \mathrm{fage}_{\mathrm{HCT}} \\[1ex]
\mathrm{fage}_{\mathrm{Qrest}} &= \frac{1 - 0.129659643435981 \cdot \mathrm{fage}_{\mathrm{Qbr}}}{0.870340356564019} \\[1ex]
\mathrm{fage}_{\mathrm{Qother}} &= \frac{1 - 0.129659643435981 - 0.0702323068611561 \cdot \mathrm{fage}_{\mathrm{Qli}} - 0.0432198811453268 \cdot \mathrm{fage}_{\mathrm{Qli}} - 0.0108049702863317 \cdot \mathrm{fage}_{\mathrm{Qli}} - 0.108049702863317 \cdot \mathrm{fage}_{\mathrm{Qli}} - 0.0324149108589951 \cdot \mathrm{fage}_{\mathrm{Qli}} - 0.0108049702863317 \cdot \mathrm{fage}_{\mathrm{Qli}} - 0.205294435440303 \cdot \mathrm{fage}_{\mathrm{Qki}}}{0.389519178822258} \\[1ex]
\mathrm{fQhe} &= 0.0432198811453268 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qother}} \\[1ex]
\mathrm{fQbr} &= 0.129659643435981 \cdot \mathrm{fage}_{\mathrm{Qbr}} \\[1ex]
\mathrm{fQli} &= 0.0702323068611561 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qli}} \\[1ex]
\mathrm{fQki} &= 0.205294435440303 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qki}} \\[1ex]
\mathrm{fQst} &= 0.0108049702863317 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qli}} \\[1ex]
\mathrm{fQsi} &= 0.108049702863317 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qli}} \\[1ex]
\mathrm{fQla} &= 0.0432198811453268 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qli}} \\[1ex]
\mathrm{fQsp} &= 0.0324149108589951 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qli}} \\[1ex]
\mathrm{fQpa} &= 0.0108049702863317 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qli}} \\[1ex]
\mathrm{fQmu} &= 0.183684494867639 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qother}} \\[1ex]
\mathrm{fQsk} &= 0.0540248514316586 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qother}} \\[1ex]
\mathrm{fQad} &= 0.0540248514316586 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qother}} \\[1ex]
\mathrm{fQbo} &= 0.0540248514316586 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qother}} \\[1ex]
\mathrm{fQgo} &= 0.000540248514316586 \cdot \mathrm{fage}_{\mathrm{Qrest}} \cdot \mathrm{fage}_{\mathrm{Qother}} \\[1ex]
\mathrm{Mbr} &= \mathrm{Mbr}_{\mathrm{ref}} \\[1ex]
\mathrm{fcp}_{\mathrm{functional\_liver}} &= \begin{cases} 1 & \text{if } \mathrm{CP}_{\mathrm{severity}} \leq 0 \\ 1 - 0.1018 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 1 \\ 0.8982 - 0.1128 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 1\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 2 \\ 0.7854 - 0.1199 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 2\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 3 \\ 0.6655 & \text{otherwise} \end{cases} \\[1ex]
f_{\mathrm{functional}} &= \mathrm{fcp}_{\mathrm{functional\_liver}} \cdot \mathopen{}\left(1 - f_{\mathrm{resection}}\right) \\[1ex]
\mathrm{fcp}_{\mathrm{hepatic\_artery\_flow}} &= \begin{cases} 1 & \text{if } \mathrm{CP}_{\mathrm{severity}} \leq 0 \\ 1 + 0.3 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 1 \\ 1.3 + 1 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 1\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 2 \\ 2.3 + 1.1 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 2\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 3 \\ 3.4 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fcp}_{\mathrm{kidney\_flow}} &= \begin{cases} 1 & \text{if } \mathrm{CP}_{\mathrm{severity}} \leq 0 \\ 1 - 0.12 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 1 \\ 0.88 - 0.23 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 1\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 2 \\ 0.65 - 0.17 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 2\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 3 \\ 0.48 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fcp}_{\mathrm{cardiac\_index}} &= \begin{cases} 1 & \text{if } \mathrm{CP}_{\mathrm{severity}} \leq 0 \\ 1 + 0.099 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 1 \\ 1.099 + 0.111 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 1\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 2 \\ 1.21 + 0.15 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 2\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 3 \\ 1.36 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fcp}_{\mathrm{gfr}} &= \begin{cases} 1 & \text{if } \mathrm{CP}_{\mathrm{severity}} \leq 0 \\ 1 + 0 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 1 \\ 1 - 0.3 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 1\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 2 \\ 0.7 - 0.34 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 2\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 3 \\ 0.36 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fcp}_{\mathrm{albumin}} &= \begin{cases} 1 & \text{if } \mathrm{CP}_{\mathrm{severity}} \leq 0 \\ 1 - 0.1355 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 1 \\ 0.8645 - 0.1847 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 1\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 2 \\ 0.6798 - 0.1906 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 2\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 3 \\ 0.4892 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fcp}_{\mathrm{agp}} &= \begin{cases} 1 & \text{if } \mathrm{CP}_{\mathrm{severity}} \leq 0 \\ 1 - 0.4 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 1 \\ 0.6 - 0.0399999999999999 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 1\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 2 \\ 0.56 - 0.26 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 2\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 3 \\ 0.3 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fcp}_{\mathrm{hematocrit}} &= \begin{cases} 1 & \text{if } \mathrm{CP}_{\mathrm{severity}} \leq 0 \\ 1 - 0.0768 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 1 \\ 0.9232 - 0.1821 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 1\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 2 \\ 0.7411 - 0.0179 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 2\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 3 \\ 0.7232 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fcp}_{\mathrm{shunt}} &= \begin{cases} 0 & \text{if } \mathrm{CP}_{\mathrm{severity}} \leq 0 \\ 0 + 0.399489795918367 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 1 \\ 0.399489795918367 + 0.298469387755102 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 1\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 2 \\ 0.697959183673469 + 0.114795918367347 \cdot \mathopen{}\left(\mathrm{CP}_{\mathrm{severity}} - 2\right) & \text{if } \mathrm{CP}_{\mathrm{severity}} < 3 \\ 0.812755102040816 & \text{otherwise} \end{cases} \\[1ex]
f_{\mathrm{shunt}} &= \mathrm{fcp}_{\mathrm{shunt}} \\[1ex]
\mathrm{fcp}_{\mathrm{rest\_flow}} &= 1 + \frac{\mathrm{fcp}_{\mathrm{cardiac\_index}} - 1 - \mathrm{fQli} \cdot \mathopen{}\left(\mathrm{fcp}_{\mathrm{hepatic\_artery\_flow}} - 1\right) - \mathrm{fQki} \cdot \mathopen{}\left(\mathrm{fcp}_{\mathrm{kidney\_flow}} - 1\right)}{\mathrm{fQhe} + \mathrm{fQmu} + \mathrm{fQsk} + \mathrm{fQad} + \mathrm{fQbo} + \mathrm{fQgo}} \\[1ex]
\mathrm{eGFR} &= 0.114467156025102 \cdot f_{\mathrm{renal\_function}} \\[1ex]
\mathrm{fckd}_{\mathrm{plasma\_protein}} &= \begin{cases} 1 & \text{if } \mathrm{eGFR} \geq 0.09 \\ 1 & \text{if } \mathrm{eGFR} \geq 0.075 \\ 1 + \frac{0.45 \cdot \mathopen{}\left(0.075 - \mathrm{eGFR}\right)}{0.03} & \text{if } \mathrm{eGFR} \geq 0.045 \\ 1.45 + \frac{0.75 \cdot \mathopen{}\left(0.045 - \mathrm{eGFR}\right)}{0.0225} & \text{if } \mathrm{eGFR} \geq 0.0225 \\ 2.2 + \frac{0.3 \cdot \mathopen{}\left(0.0225 - \mathrm{eGFR}\right)}{0.015} & \text{if } \mathrm{eGFR} \geq 0.0075 \\ 2.5 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fckd}_{\mathrm{hematocrit}} &= \begin{cases} 1 & \text{if } \mathrm{eGFR} \geq 0.09 \\ 1 + \frac{-0.0651 \cdot \mathopen{}\left(0.09 - \mathrm{eGFR}\right)}{0.015} & \text{if } \mathrm{eGFR} \geq 0.075 \\ 0.9349 + \frac{-0.0491999999999999 \cdot \mathopen{}\left(0.075 - \mathrm{eGFR}\right)}{0.03} & \text{if } \mathrm{eGFR} \geq 0.045 \\ 0.8857 + \frac{-0.0948 \cdot \mathopen{}\left(0.045 - \mathrm{eGFR}\right)}{0.0225} & \text{if } \mathrm{eGFR} \geq 0.0225 \\ 0.7909 + \frac{-0.0803 \cdot \mathopen{}\left(0.0225 - \mathrm{eGFR}\right)}{0.015} & \text{if } \mathrm{eGFR} \geq 0.0075 \\ 0.7106 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fckd}_{\mathrm{kidney\_volume}} &= \begin{cases} 1 & \text{if } \mathrm{eGFR} \geq 0.09 \\ 1 & \text{if } \mathrm{eGFR} \geq 0.075 \\ 1 & \text{if } \mathrm{eGFR} \geq 0.045 \\ 1 & \text{if } \mathrm{eGFR} \geq 0.0225 \\ 1 & \text{if } \mathrm{eGFR} \geq 0.0075 \\ 1 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fckd}_{\mathrm{kidney\_flow}} &= \begin{cases} 1 & \text{if } \mathrm{eGFR} \geq 0.09 \\ 1 + \frac{-0.2288 \cdot \mathopen{}\left(0.09 - \mathrm{eGFR}\right)}{0.015} & \text{if } \mathrm{eGFR} \geq 0.075 \\ 0.7712 + \frac{-0.2145 \cdot \mathopen{}\left(0.075 - \mathrm{eGFR}\right)}{0.03} & \text{if } \mathrm{eGFR} \geq 0.045 \\ 0.5567 + \frac{-0.1384 \cdot \mathopen{}\left(0.045 - \mathrm{eGFR}\right)}{0.0225} & \text{if } \mathrm{eGFR} \geq 0.0225 \\ 0.4183 + \frac{-0.0839 \cdot \mathopen{}\left(0.0225 - \mathrm{eGFR}\right)}{0.015} & \text{if } \mathrm{eGFR} \geq 0.0075 \\ 0.3344 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fckd}_{\mathrm{gastric\_emptying\_time}} &= \begin{cases} 1 & \text{if } \mathrm{eGFR} \geq 0.09 \\ 1 & \text{if } \mathrm{eGFR} \geq 0.075 \\ 1 & \text{if } \mathrm{eGFR} \geq 0.045 \\ 1 + \frac{0.6 \cdot \mathopen{}\left(0.045 - \mathrm{eGFR}\right)}{0.0225} & \text{if } \mathrm{eGFR} \geq 0.0225 \\ 1.6 & \text{if } \mathrm{eGFR} \geq 0.0075 \\ 1.6 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fckd}_{\mathrm{si\_transit\_time}} &= \begin{cases} 1 & \text{if } \mathrm{eGFR} \geq 0.09 \\ 1 & \text{if } \mathrm{eGFR} \geq 0.075 \\ 1 & \text{if } \mathrm{eGFR} \geq 0.045 \\ 1 + \frac{0.4 \cdot \mathopen{}\left(0.045 - \mathrm{eGFR}\right)}{0.0225} & \text{if } \mathrm{eGFR} \geq 0.0225 \\ 1.4 & \text{if } \mathrm{eGFR} \geq 0.0075 \\ 1.4 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fhf}_{\mathrm{liver\_flow}} &= \begin{cases} 1 & \text{if } \mathrm{HF}_{\mathrm{severity}} \leq 0 \\ 1 - 0.1272 \cdot \mathopen{}\left(\mathrm{HF}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{HF}_{\mathrm{severity}} < 1 \\ 0.8728 - 0.1272 \cdot \mathopen{}\left(\mathrm{HF}_{\mathrm{severity}} - 1\right) & \text{if } \mathrm{HF}_{\mathrm{severity}} < 2 \\ 0.7456 - 0.2189 \cdot \mathopen{}\left(\mathrm{HF}_{\mathrm{severity}} - 2\right) & \text{if } \mathrm{HF}_{\mathrm{severity}} < 3 \\ 0.5267 - 0.0604999999999999 \cdot \mathopen{}\left(\mathrm{HF}_{\mathrm{severity}} - 3\right) & \text{if } \mathrm{HF}_{\mathrm{severity}} < 4 \\ 0.4662 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fhf}_{\mathrm{kidney\_flow}} &= \begin{cases} 1 & \text{if } \mathrm{HF}_{\mathrm{severity}} \leq 0 \\ 1 - 0.1208 \cdot \mathopen{}\left(\mathrm{HF}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{HF}_{\mathrm{severity}} < 1 \\ 0.8792 - 0.1208 \cdot \mathopen{}\left(\mathrm{HF}_{\mathrm{severity}} - 1\right) & \text{if } \mathrm{HF}_{\mathrm{severity}} < 2 \\ 0.7584 - 0.2092 \cdot \mathopen{}\left(\mathrm{HF}_{\mathrm{severity}} - 2\right) & \text{if } \mathrm{HF}_{\mathrm{severity}} < 3 \\ 0.5492 + 0.0806 \cdot \mathopen{}\left(\mathrm{HF}_{\mathrm{severity}} - 3\right) & \text{if } \mathrm{HF}_{\mathrm{severity}} < 4 \\ 0.6298 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fhf}_{\mathrm{peripheral\_flow}} &= \begin{cases} 1 & \text{if } \mathrm{HF}_{\mathrm{severity}} \leq 0 \\ 1 - 0.1756 \cdot \mathopen{}\left(\mathrm{HF}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{HF}_{\mathrm{severity}} < 1 \\ 0.8244 - 0.1756 \cdot \mathopen{}\left(\mathrm{HF}_{\mathrm{severity}} - 1\right) & \text{if } \mathrm{HF}_{\mathrm{severity}} < 2 \\ 0.6488 - 0.0779000000000001 \cdot \mathopen{}\left(\mathrm{HF}_{\mathrm{severity}} - 2\right) & \text{if } \mathrm{HF}_{\mathrm{severity}} < 3 \\ 0.5709 - 0.1055 \cdot \mathopen{}\left(\mathrm{HF}_{\mathrm{severity}} - 3\right) & \text{if } \mathrm{HF}_{\mathrm{severity}} < 4 \\ 0.4654 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fca}_{\mathrm{albumin}} &= \begin{cases} 1 & \text{if } \mathrm{CA}_{\mathrm{severity}} \leq 0 \\ 1 - 0.2 \cdot \mathopen{}\left(\mathrm{CA}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{CA}_{\mathrm{severity}} < 1 \\ 0.8 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fca}_{\mathrm{agp}} &= \begin{cases} 1 & \text{if } \mathrm{CA}_{\mathrm{severity}} \leq 0 \\ 1 + 0.77 \cdot \mathopen{}\left(\mathrm{CA}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{CA}_{\mathrm{severity}} < 1 \\ 1.77 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fca}_{\mathrm{hematocrit}} &= \begin{cases} 1 & \text{if } \mathrm{CA}_{\mathrm{severity}} \leq 0 \\ 1 - 0.1 \cdot \mathopen{}\left(\mathrm{CA}_{\mathrm{severity}} - 0\right) & \text{if } \mathrm{CA}_{\mathrm{severity}} < 1 \\ 0.9 & \text{otherwise} \end{cases} \\[1ex]
\mathrm{fimp}_{\mathrm{Qhe}} &= \mathrm{fcp}_{\mathrm{rest\_flow}} \cdot f_{\mathrm{Qhe}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qbr}} &= f_{\mathrm{Qbr}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qli}} &= \mathrm{fcp}_{\mathrm{hepatic\_artery\_flow}} \cdot \mathrm{fhf}_{\mathrm{liver\_flow}} \cdot f_{\mathrm{Qli}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qki}} &= \mathrm{fcp}_{\mathrm{kidney\_flow}} \cdot \mathrm{fckd}_{\mathrm{kidney\_flow}} \cdot \mathrm{fhf}_{\mathrm{kidney\_flow}} \cdot f_{\mathrm{Qki}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qst}} &= \mathrm{fhf}_{\mathrm{liver\_flow}} \cdot f_{\mathrm{Qst}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qsi}} &= \mathrm{fhf}_{\mathrm{liver\_flow}} \cdot f_{\mathrm{Qsi}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qla}} &= \mathrm{fhf}_{\mathrm{liver\_flow}} \cdot f_{\mathrm{Qla}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qsp}} &= \mathrm{fhf}_{\mathrm{liver\_flow}} \cdot f_{\mathrm{Qsp}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qpa}} &= \mathrm{fhf}_{\mathrm{liver\_flow}} \cdot f_{\mathrm{Qpa}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qmu}} &= \mathrm{fcp}_{\mathrm{rest\_flow}} \cdot \mathrm{fhf}_{\mathrm{peripheral\_flow}} \cdot f_{\mathrm{Qmu}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qsk}} &= \mathrm{fcp}_{\mathrm{rest\_flow}} \cdot \mathrm{fhf}_{\mathrm{peripheral\_flow}} \cdot f_{\mathrm{Qsk}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qad}} &= \mathrm{fcp}_{\mathrm{rest\_flow}} \cdot \mathrm{fhf}_{\mathrm{peripheral\_flow}} \cdot f_{\mathrm{Qad}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qbo}} &= \mathrm{fcp}_{\mathrm{rest\_flow}} \cdot f_{\mathrm{Qbo}} \\[1ex]
\mathrm{fimp}_{\mathrm{Qgo}} &= \mathrm{fcp}_{\mathrm{rest\_flow}} \cdot f_{\mathrm{Qgo}} \\[1ex]
\mathrm{fimp}_{\mathrm{CO}} &= 1 + \mathrm{fQhe} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qhe}} - 1\right) + \mathrm{fQbr} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qbr}} - 1\right) + \mathrm{fQli} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qli}} - 1\right) \\
&\quad {} + \mathrm{fQki} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qki}} - 1\right) + \mathrm{fQst} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qst}} - 1\right) + \mathrm{fQsi} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qsi}} - 1\right) + \mathrm{fQla} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qla}} - 1\right) \\
&\quad {} + \mathrm{fQsp} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qsp}} - 1\right) + \mathrm{fQpa} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qpa}} - 1\right) + \mathrm{fQmu} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qmu}} - 1\right) + \mathrm{fQsk} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qsk}} - 1\right) \\
&\quad {} + \mathrm{fQad} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qad}} - 1\right) + \mathrm{fQbo} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qbo}} - 1\right) + \mathrm{fQgo} \cdot \mathopen{}\left(\mathrm{fimp}_{\mathrm{Qgo}} - 1\right) \\[1ex]
\mathrm{fimp}_{\mathrm{GFR}} &= \mathrm{fcp}_{\mathrm{gfr}} \cdot \mathrm{fhf}_{\mathrm{kidney\_flow}} \\[1ex]
\mathrm{fimp}_{\mathrm{HCT}} &= \mathrm{fcp}_{\mathrm{hematocrit}} \cdot \mathrm{fckd}_{\mathrm{hematocrit}} \cdot \mathrm{fca}_{\mathrm{hematocrit}} \\[1ex]
\mathrm{HCT} &= \mathrm{HCT}_{\mathrm{ref}} \cdot \mathrm{fimp}_{\mathrm{HCT}} \\[1ex]
\mathrm{fimp}_{\mathrm{Mki}} &= \mathrm{fckd}_{\mathrm{kidney\_volume}} \\[1ex]
\mathrm{fimp}_{\mathrm{albumin}} &= \mathrm{fcp}_{\mathrm{albumin}} \cdot \mathrm{fca}_{\mathrm{albumin}} \\[1ex]
\mathrm{fimp}_{\mathrm{agp}} &= \mathrm{fcp}_{\mathrm{agp}} \cdot \mathrm{fca}_{\mathrm{agp}} \\[1ex]
\mathrm{fimp}_{\mathrm{plasma\_protein}} &= \mathrm{fckd}_{\mathrm{plasma\_protein}} \\[1ex]
\mathrm{fimp}_{\mathrm{t\_stomach}} &= \mathrm{fckd}_{\mathrm{gastric\_emptying\_time}} \\[1ex]
\mathrm{fimp}_{\mathrm{t\_si}} &= \mathrm{fckd}_{\mathrm{si\_transit\_time}} \\[1ex]
\mathrm{fu}_{\mathrm{dul}} &= \mathrm{fu}_{\mathrm{ref\_dul}} \\[1ex]
\mathrm{BP}_{\mathrm{dul}} &= 1 - \mathrm{HCT} \\[1ex]
\mathrm{IVDOSE}_{\mathrm{dul}} &= 0 \\[1ex]
\mathrm{Ainfused}_{\mathrm{dul}} &= 0 \\[1ex]
\mathrm{SCDOSE}_{\mathrm{dul}} &= 0 \\[1ex]
T_{\mathrm{st\_eff}} &= \mathopen{}\left(\mathrm{GU}_{\mathrm{\_T\_st}} + \mathrm{FED} \cdot \mathopen{}\left(\mathrm{GU}_{\mathrm{\_T\_st\_fed}} - \mathrm{GU}_{\mathrm{\_T\_st}}\right)\right) \cdot \mathrm{fimp}_{\mathrm{t\_stomach}} \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_k\_hb\_gly}} &= \frac{\mathrm{HBA1C}_{\mathrm{\_k\_hb\_deg}} \cdot \mathrm{HBA1C}_{\mathrm{\_hba1c0}}}{\mathopen{}\left(1 - \mathrm{HBA1C}_{\mathrm{\_hba1c0}}\right) \cdot \mathopen{}\left(\mathrm{HBA1C}_{\mathrm{\_fpg0}} + \mathrm{HBA1C}_{\mathrm{\_G\_off\_fpg}}\right)} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_DSAT}} &= 0
\end{aligned}
$$

The assignment rules hold at every time $t$:

$$
\begin{aligned}
\mathrm{Kiv}_{\mathrm{dul}} &= \frac{\ln\mathopen{}\left(2\right)}{\mathrm{ti}_{\mathrm{dul}}} \cdot 60 \\[1ex]
\mathrm{Car}_{\mathrm{free\_dul}} &= \mathrm{fu}_{\mathrm{dul}} \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
\mathrm{Car}_{\mathrm{blood\_dul}} &= \mathrm{BP}_{\mathrm{dul}} \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
\mathrm{Cve}_{\mathrm{free\_dul}} &= \mathrm{fu}_{\mathrm{dul}} \cdot \mathrm{Cve}_{\mathrm{dul}} \\[1ex]
\mathrm{Cve}_{\mathrm{blood\_dul}} &= \mathrm{BP}_{\mathrm{dul}} \cdot \mathrm{Cve}_{\mathrm{dul}} \\[1ex]
\mathrm{Cpo}_{\mathrm{free\_dul}} &= \mathrm{fu}_{\mathrm{dul}} \cdot \mathrm{Cpo}_{\mathrm{dul}} \\[1ex]
\mathrm{Cpo}_{\mathrm{blood\_dul}} &= \mathrm{BP}_{\mathrm{dul}} \cdot \mathrm{Cpo}_{\mathrm{dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{lu\_dul}} &= \mathrm{LU}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{LU}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{LU}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{he\_dul}} &= \mathrm{HE}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{HE}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{HE}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{br\_dul}} &= \mathrm{BR}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{BR}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{BR}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{li\_dul}} &= \mathrm{LI}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{LI}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{LI}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{ki\_dul}} &= \mathrm{KI}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{KI}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{KI}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{st\_dul}} &= \mathrm{ST}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{ST}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{ST}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{si\_dul}} &= \mathrm{GU}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{GU}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{GU}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{sp\_dul}} &= \mathrm{SP}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{SP}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{SP}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{pa\_dul}} &= \mathrm{PA}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{PA}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{PA}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{mu\_dul}} &= \mathrm{MU}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{MU}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{MU}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{sk\_dul}} &= \mathrm{SK}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{Carm}_{\mathrm{dul}} &= w_{\mathrm{arm\_sk}} \cdot \mathrm{Cout}_{\mathrm{sk\_dul}} + w_{\mathrm{arm\_mu}} \cdot \mathrm{Cout}_{\mathrm{mu\_dul}} \\[1ex]
\mathrm{Carm}_{\mathrm{free\_dul}} &= \mathrm{fu}_{\mathrm{dul}} \cdot \mathrm{Carm}_{\mathrm{dul}} \\[1ex]
\mathrm{Carm}_{\mathrm{blood\_dul}} &= \mathrm{BP}_{\mathrm{dul}} \cdot \mathrm{Carm}_{\mathrm{dul}} \\[1ex]
\mathrm{SK}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{SK}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{ad\_dul}} &= \mathrm{AD}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{AD}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{AD}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{bo\_dul}} &= \mathrm{BO}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{BO}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{BO}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{Cout}_{\mathrm{go\_dul}} &= \mathrm{GO}_{\mathrm{\_Cpl\_dul}} \\[1ex]
\mathrm{GO}_{\mathrm{\_Cu\_ti\_dul}} &= \frac{\mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{GO}_{\mathrm{\_Cti\_dul}} \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_hba1c\_change}} &= \mathrm{HBA1C}_{\mathrm{\_hba1c}} - \mathrm{HBA1C}_{\mathrm{\_hba1c0}} \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_hba1c\_ratio}} &= \frac{\mathrm{HBA1C}_{\mathrm{\_hba1c}}}{\mathrm{HBA1C}_{\mathrm{\_hba1c0}}} \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_hba1c\_relchange}} &= \frac{\mathrm{HBA1C}_{\mathrm{\_hba1c}} - \mathrm{HBA1C}_{\mathrm{\_hba1c0}}}{\mathrm{HBA1C}_{\mathrm{\_hba1c0}}} \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_fpg\_change}} &= \mathrm{HBA1C}_{\mathrm{\_fpg}} - \mathrm{HBA1C}_{\mathrm{\_fpg0}} \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_fpg\_ratio}} &= \frac{\mathrm{HBA1C}_{\mathrm{\_fpg}}}{\mathrm{HBA1C}_{\mathrm{\_fpg0}}} \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_fpg\_relchange}} &= \frac{\mathrm{HBA1C}_{\mathrm{\_fpg}} - \mathrm{HBA1C}_{\mathrm{\_fpg0}}}{\mathrm{HBA1C}_{\mathrm{\_fpg0}}} \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_hb0}} &= 1 - \mathrm{HBA1C}_{\mathrm{\_hba1c0}} \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_hb\_total}} &= \mathrm{HBA1C}_{\mathrm{\_hb}} + \mathrm{HBA1C}_{\mathrm{\_hba1c}} \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_fpg\_baseline}} &= \mathrm{HBA1C}_{\mathrm{\_fpg0}} - \max\mathopen{}\left(\mathrm{HBA1C}_{\mathrm{\_fpg0}} - \mathrm{HBA1C}_{\mathrm{\_fpg\_norm}}, 0\right) \cdot \mathopen{}\left(1 - \mathopen{}\left(1 - \mathrm{HBA1C}_{\mathrm{\_f\_trial\_fpg}}\right) \cdot \mathopen{}\left(1 - \frac{\mathrm{HBA1C}_{\mathrm{\_Emax\_glp1\_fpg}} \cdot \mathrm{Carm}_{\mathrm{dul}}}{\mathrm{HBA1C}_{\mathrm{\_EC50\_glp1\_fpg}} + \mathrm{Carm}_{\mathrm{dul}}}\right)\right) \\[1ex]
\mathrm{HBA1C}_{\mathrm{\_k\_hb\_syn}} &= \mathrm{HBA1C}_{\mathrm{\_k\_hb\_deg}} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_LBW0}} &= \begin{cases} 0.407 \cdot \mathrm{BODYWEIGHT}_{\mathrm{\_BW0}} + 0.267 \cdot \mathrm{HEIGHT} - 19.2 & \text{if } \mathrm{BODYWEIGHT}_{\mathrm{\_SEX}} = 0 \\ 0.252 \cdot \mathrm{BODYWEIGHT}_{\mathrm{\_BW0}} + 0.473 \cdot \mathrm{HEIGHT} - 48.3 & \text{if } \mathrm{BODYWEIGHT}_{\mathrm{\_SEX}} = 1 \\ \mathrm{NaN} & \text{otherwise} \end{cases} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_VAT0}} &= \begin{cases} \min\mathopen{}\left(\mathrm{BODYWEIGHT}_{\mathrm{\_BW0}} - \mathrm{BODYWEIGHT}_{\mathrm{\_LBW0}}, 0.2 \cdot \mathrm{BODYWEIGHT}_{\mathrm{\_LBW0}}\right) & \text{if } \mathrm{BODYWEIGHT}_{\mathrm{\_SEX}} = 0 \\ \min\mathopen{}\left(\mathrm{BODYWEIGHT}_{\mathrm{\_BW0}} - \mathrm{BODYWEIGHT}_{\mathrm{\_LBW0}}, 0.1 \cdot \mathrm{BODYWEIGHT}_{\mathrm{\_LBW0}}\right) & \text{if } \mathrm{BODYWEIGHT}_{\mathrm{\_SEX}} = 1 \\ \mathrm{NaN} & \text{otherwise} \end{cases} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_FAT0}} &= \mathrm{BODYWEIGHT}_{\mathrm{\_BW0}} - \mathrm{BODYWEIGHT}_{\mathrm{\_LBW0}} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_SAT0}} &= \mathrm{BODYWEIGHT}_{\mathrm{\_FAT0}} - \mathrm{BODYWEIGHT}_{\mathrm{\_VAT0}} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_LBW}} &= \mathrm{BODYWEIGHT}_{\mathrm{\_LBW0}} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_VAT}} &= \mathrm{BODYWEIGHT}_{\mathrm{\_VAT0}} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_SAT}} &= \mathrm{BODYWEIGHT}_{\mathrm{\_SAT0}} + \mathrm{BODYWEIGHT}_{\mathrm{\_DSAT}} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_FAT}} &= \mathrm{BODYWEIGHT}_{\mathrm{\_VAT}} + \mathrm{BODYWEIGHT}_{\mathrm{\_SAT}} \\[1ex]
\mathrm{BW} &= \mathrm{BODYWEIGHT}_{\mathrm{\_LBW}} + \mathrm{BODYWEIGHT}_{\mathrm{\_FAT}} \\[1ex]
\mathrm{BMI} &= \frac{\frac{\mathrm{BW}}{1}}{\mathopen{}\left(\frac{\mathrm{HEIGHT}}{100}\right)^{2}} \cdot 1 \\[1ex]
\mathrm{BSA} &= 0.007184 \cdot \mathopen{}\left(\frac{\mathrm{BW}}{1}\right)^{0.425} \cdot \mathopen{}\left(\frac{\mathrm{HEIGHT}}{1}\right)^{0.725} \\[1ex]
\mathrm{FFM} &= \frac{\mathrm{BW} \cdot 9270}{6680 + \frac{216 \cdot \mathrm{BMI}}{1}} \cdot \mathrm{fage}_{\mathrm{FFM}} \\[1ex]
\mathrm{Msk} &= \frac{\mathrm{Msk}_{\mathrm{ref}} \cdot \mathrm{BSA}}{\mathrm{BSA}_{\mathrm{ref}}} \\[1ex]
\mathrm{SV}_{\mathrm{tis}} &= \frac{\mathrm{FFM} - \mathrm{Mbr} - \mathrm{Msk}}{\mathrm{FFM}_{\mathrm{ref}} - \mathrm{Mbr}_{\mathrm{ref}} - \mathrm{Msk}_{\mathrm{ref}}} \\[1ex]
\mathrm{Vblood} &= \mathrm{Vblood}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \\[1ex]
\mathrm{Mlu} &= \mathrm{Mlu}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \\[1ex]
\mathrm{Mhe} &= \mathrm{Mhe}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \\[1ex]
\mathrm{Mli} &= \mathrm{Mli}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \\[1ex]
\mathrm{Mki} &= \mathrm{Mki}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \cdot \mathrm{fimp}_{\mathrm{Mki}} \\[1ex]
\mathrm{Mst} &= \mathrm{Mst}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \\[1ex]
\mathrm{Msi} &= \mathrm{Msi}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \\[1ex]
\mathrm{Mla} &= \mathrm{Mla}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \\[1ex]
\mathrm{Msp} &= \mathrm{Msp}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \\[1ex]
\mathrm{Mpa} &= \mathrm{Mpa}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \\[1ex]
\mathrm{Mmu} &= \mathrm{Mmu}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \\[1ex]
\mathrm{Mbo} &= \mathrm{Mbo}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \\[1ex]
\mathrm{Mgo} &= \mathrm{Mgo}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \\[1ex]
\mathrm{Mlean} &= \mathrm{Mlu} + \mathrm{Mhe} + \mathrm{Mbr} + \mathrm{Mli} \\
&\quad {} + \mathrm{Mki} + \mathrm{Mst} + \mathrm{Msi} + \mathrm{Mla} \\
&\quad {} + \mathrm{Msp} + \mathrm{Mpa} + \mathrm{Mmu} + \mathrm{Msk} \\
&\quad {} + \mathrm{Mbo} + \mathrm{Mgo} \\[1ex]
\mathrm{Mad} &= \mathrm{BW} - \mathrm{Mlean} - \mathrm{Vblood} \cdot 1.06 \\[1ex]
\mathrm{Vlu} &= \frac{\mathrm{Mlu}}{1} + 0.125 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vhe} &= \frac{\mathrm{Mhe}}{1} + 0.01 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vbr} &= \frac{\mathrm{Mbr}}{1.04} + 0.012 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vli} &= \frac{\mathrm{Mli}}{1} + 0.1 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vki} &= \frac{\mathrm{Mki}}{1.05} + 0.02 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vst} &= \frac{\mathrm{Mst}}{1.045} + 0.01 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vsi} &= \frac{\mathrm{Msi}}{1.045} + 0.038 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vla} &= \frac{\mathrm{Mla}}{1.045} + 0.022 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vsp} &= \frac{\mathrm{Msp}}{1.06} + 0.014 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vpa} &= \frac{\mathrm{Mpa}}{1} + 0.006 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vmu} &= \frac{\mathrm{Mmu}}{1} + 0.14 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vsk} &= \frac{\mathrm{Msk}}{1.1} + 0.03 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vad} &= \frac{\mathrm{Mad}}{1} + 0.05 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vbo} &= \frac{\mathrm{Mbo}}{1.3} + 0.07 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vgo} &= \frac{\mathrm{Mgo}}{1.04} + 0.0004 \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Var} &= \mathrm{fVar} \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vve} &= \mathrm{fVve} \cdot \mathrm{Vblood} \\[1ex]
\mathrm{Vpo} &= \mathrm{fVpo} \cdot \mathrm{Vblood} \\[1ex]
f_{\mathrm{vas\_lu}} &= \frac{0.125 \cdot \mathrm{Vblood}}{\mathrm{Vlu}} \\[1ex]
f_{\mathrm{int\_lu}} &= 0.2 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_lu}}\right) \\[1ex]
f_{\mathrm{vas\_he}} &= \frac{0.01 \cdot \mathrm{Vblood}}{\mathrm{Vhe}} \\[1ex]
f_{\mathrm{int\_he}} &= 0.25 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_he}}\right) \\[1ex]
f_{\mathrm{vas\_br}} &= \frac{0.012 \cdot \mathrm{Vblood}}{\mathrm{Vbr}} \\[1ex]
f_{\mathrm{int\_br}} &= 0.00500015684306283 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_br}}\right) \\[1ex]
f_{\mathrm{vas\_li}} &= \frac{0.1 \cdot \mathrm{Vblood}}{\mathrm{Vli}} \\[1ex]
f_{\mathrm{int\_li}} &= 0.230032362459547 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_li}}\right) \\[1ex]
f_{\mathrm{vas\_ki}} &= \frac{0.02 \cdot \mathrm{Vblood}}{\mathrm{Vki}} \\[1ex]
f_{\mathrm{int\_ki}} &= 0.164990486545257 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_ki}}\right) \\[1ex]
f_{\mathrm{vas\_st}} &= \frac{0.01 \cdot \mathrm{Vblood}}{\mathrm{Vst}} \\[1ex]
f_{\mathrm{int\_st}} &= 0.0960016431603451 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_st}}\right) \\[1ex]
f_{\mathrm{vas\_si}} &= \frac{0.038 \cdot \mathrm{Vblood}}{\mathrm{Vsi}} \\[1ex]
f_{\mathrm{int\_si}} &= 0.0960021180831348 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_si}}\right) \\[1ex]
f_{\mathrm{vas\_la}} &= \frac{0.022 \cdot \mathrm{Vblood}}{\mathrm{Vla}} \\[1ex]
f_{\mathrm{int\_la}} &= 0.0959989365944437 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_la}}\right) \\[1ex]
f_{\mathrm{vas\_sp}} &= \frac{0.014 \cdot \mathrm{Vblood}}{\mathrm{Vsp}} \\[1ex]
f_{\mathrm{int\_sp}} &= 0.255030487804878 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_sp}}\right) \\[1ex]
f_{\mathrm{vas\_pa}} &= \frac{0.006 \cdot \mathrm{Vblood}}{\mathrm{Vpa}} \\[1ex]
f_{\mathrm{int\_pa}} &= 0.095999509142226 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_pa}}\right) \\[1ex]
f_{\mathrm{vas\_mu}} &= \frac{0.14 \cdot \mathrm{Vblood}}{\mathrm{Vmu}} \\[1ex]
f_{\mathrm{int\_mu}} &= 0.150043587508333 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_mu}}\right) \\[1ex]
f_{\mathrm{vas\_sk}} &= \frac{0.03 \cdot \mathrm{Vblood}}{\mathrm{Vsk}} \\[1ex]
f_{\mathrm{int\_sk}} &= 0.599997894005286 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_sk}}\right) \\[1ex]
f_{\mathrm{vas\_ad}} &= \frac{0.05 \cdot \mathrm{Vblood}}{\mathrm{Vad}} \\[1ex]
f_{\mathrm{int\_ad}} &= 0.140013237615193 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_ad}}\right) \\[1ex]
f_{\mathrm{vas\_bo}} &= \frac{0.07 \cdot \mathrm{Vblood}}{\mathrm{Vbo}} \\[1ex]
f_{\mathrm{int\_bo}} &= 0.100002091875157 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_bo}}\right) \\[1ex]
f_{\mathrm{vas\_go}} &= \frac{0.0004 \cdot \mathrm{Vblood}}{\mathrm{Vgo}} \\[1ex]
f_{\mathrm{int\_go}} &= 0.0959988944873185 \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_go}}\right) \\[1ex]
\mathrm{CO}_{\mathrm{base}} &= \mathrm{CO}_{\mathrm{ref}} \cdot \mathrm{SV}_{\mathrm{tis}} \cdot f_{\mathrm{cardiac\_function}} \\[1ex]
\mathrm{CO} &= \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{CO}} \\[1ex]
\mathrm{Qlu} &= \mathrm{CO} \\[1ex]
\mathrm{Qhe} &= \mathrm{fQhe} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qhe}} \\[1ex]
\mathrm{Qbr} &= \mathrm{fQbr} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qbr}} \\[1ex]
\mathrm{Qli} &= \mathrm{fQli} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qli}} \\[1ex]
\mathrm{Qki} &= \mathrm{fQki} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qki}} \\[1ex]
\mathrm{Qst} &= \mathrm{fQst} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qst}} \\[1ex]
\mathrm{Qsi} &= \mathrm{fQsi} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qsi}} \\[1ex]
\mathrm{Qla} &= \mathrm{fQla} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qla}} \\[1ex]
\mathrm{Qsp} &= \mathrm{fQsp} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qsp}} \\[1ex]
\mathrm{Qpa} &= \mathrm{fQpa} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qpa}} \\[1ex]
\mathrm{Qmu} &= \mathrm{fQmu} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qmu}} \\[1ex]
\mathrm{Qsk} &= \mathrm{fQsk} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qsk}} \\[1ex]
\mathrm{Qad} &= \mathrm{fQad} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qad}} \\[1ex]
\mathrm{Qbo} &= \mathrm{fQbo} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qbo}} \\[1ex]
\mathrm{Qgo} &= \mathrm{fQgo} \cdot \mathrm{CO}_{\mathrm{base}} \cdot \mathrm{fimp}_{\mathrm{Qgo}} \\[1ex]
\mathrm{Qha} &= \mathrm{Qli} \\[1ex]
\mathrm{Qpo} &= \mathrm{Qst} + \mathrm{Qsi} + \mathrm{Qla} + \mathrm{Qsp} \\
&\quad {} + \mathrm{Qpa} \\[1ex]
\mathrm{Qh} &= \mathrm{Qha} + \mathrm{Qpo} \\[1ex]
\mathrm{Chv}_{\mathrm{dul}} &= \frac{\mathopen{}\left(1 - f_{\mathrm{shunt}}\right) \cdot \mathrm{Qh} \cdot \mathrm{Cout}_{\mathrm{li\_dul}} + f_{\mathrm{shunt}} \cdot \mathopen{}\left(\mathrm{Qha} \cdot \mathrm{Car}_{\mathrm{dul}} + \mathrm{Qpo} \cdot \mathrm{Cpo}_{\mathrm{dul}}\right)}{\mathrm{Qh}} \\[1ex]
\mathrm{Chv}_{\mathrm{free\_dul}} &= \mathrm{fu}_{\mathrm{dul}} \cdot \mathrm{Chv}_{\mathrm{dul}} \\[1ex]
\mathrm{Chv}_{\mathrm{blood\_dul}} &= \mathrm{BP}_{\mathrm{dul}} \cdot \mathrm{Chv}_{\mathrm{dul}} \\[1ex]
\mathrm{GFR}_{\mathrm{base}} &= \frac{\mathrm{GFR}_{\mathrm{ref}} \cdot \mathrm{BSA}}{1.88918819606715} \cdot \mathrm{fage}_{\mathrm{GFR}} \cdot \mathrm{fimp}_{\mathrm{GFR}} \\[1ex]
\mathrm{GFR} &= \mathrm{GFR}_{\mathrm{base}} \cdot f_{\mathrm{renal\_function}} \\[1ex]
\mathrm{Var}_{\mathrm{pl}} &= \mathrm{Var} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{Var}_{\mathrm{bc}} &= \mathrm{Var} \cdot \mathrm{HCT} \\[1ex]
\mathrm{Vve}_{\mathrm{pl}} &= \mathrm{Vve} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{Vve}_{\mathrm{bc}} &= \mathrm{Vve} \cdot \mathrm{HCT} \\[1ex]
\mathrm{Vpo}_{\mathrm{pl}} &= \mathrm{Vpo} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{Vpo}_{\mathrm{bc}} &= \mathrm{Vpo} \cdot \mathrm{HCT} \\[1ex]
\mathrm{LU}_{\mathrm{\_Vpl}} &= \mathrm{Vlu} \cdot f_{\mathrm{vas\_lu}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{LU}_{\mathrm{\_Vti}} &= \mathrm{Vlu} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_lu}}\right) \\[1ex]
\mathrm{LU}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{Vlu} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_lu}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{HE}_{\mathrm{\_Vpl}} &= \mathrm{Vhe} \cdot f_{\mathrm{vas\_he}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{HE}_{\mathrm{\_Vti}} &= \mathrm{Vhe} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_he}}\right) \\[1ex]
\mathrm{HE}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{Vhe} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_he}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{BR}_{\mathrm{\_Vpl}} &= \mathrm{Vbr} \cdot f_{\mathrm{vas\_br}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{BR}_{\mathrm{\_Vti}} &= \mathrm{Vbr} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_br}}\right) \\[1ex]
\mathrm{BR}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{Vbr} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_br}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{LI}_{\mathrm{\_Vpl}} &= \mathrm{Vli} \cdot f_{\mathrm{vas\_li}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{LI}_{\mathrm{\_Vti}} &= \mathrm{Vli} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_li}}\right) \cdot f_{\mathrm{functional}} \\[1ex]
\mathrm{LI}_{\mathrm{\_PS\_dul}} &= \mathrm{LI}_{\mathrm{\_kps\_dul}} \cdot \mathrm{Vli} \cdot f_{\mathrm{functional}} \\[1ex]
\mathrm{KI}_{\mathrm{\_Vpl}} &= \mathrm{Vki} \cdot f_{\mathrm{vas\_ki}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{KI}_{\mathrm{\_Vti}} &= \mathrm{Vki} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_ki}}\right) \\[1ex]
\mathrm{KI}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{Vki} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_ki}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{ST}_{\mathrm{\_Vpl}} &= \mathrm{Vst} \cdot f_{\mathrm{vas\_st}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{ST}_{\mathrm{\_Vti}} &= \mathrm{Vst} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_st}}\right) \\[1ex]
\mathrm{ST}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{Vst} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_st}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{GU}_{\mathrm{\_Vgu}} &= \mathrm{Vsi} + \mathrm{Vla} \\[1ex]
\mathrm{GU}_{\mathrm{\_f\_vas\_gu}} &= \frac{\mathrm{Vsi} \cdot f_{\mathrm{vas\_si}} + \mathrm{Vla} \cdot f_{\mathrm{vas\_la}}}{\mathrm{GU}_{\mathrm{\_Vgu}}} \\[1ex]
\mathrm{GU}_{\mathrm{\_Vpl}} &= \mathrm{GU}_{\mathrm{\_Vgu}} \cdot \mathrm{GU}_{\mathrm{\_f\_vas\_gu}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{GU}_{\mathrm{\_Vti}} &= \mathrm{GU}_{\mathrm{\_Vgu}} \cdot \mathopen{}\left(1 - \mathrm{GU}_{\mathrm{\_f\_vas\_gu}}\right) \\[1ex]
\mathrm{GU}_{\mathrm{\_Qgu}} &= \mathrm{Qsi} + \mathrm{Qla} \\[1ex]
\mathrm{GU}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{GU}_{\mathrm{\_Vgu}} \cdot \mathopen{}\left(1 - \mathrm{GU}_{\mathrm{\_f\_vas\_gu}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{SP}_{\mathrm{\_Vpl}} &= \mathrm{Vsp} \cdot f_{\mathrm{vas\_sp}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{SP}_{\mathrm{\_Vti}} &= \mathrm{Vsp} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_sp}}\right) \\[1ex]
\mathrm{SP}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{Vsp} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_sp}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{PA}_{\mathrm{\_Vpl}} &= \mathrm{Vpa} \cdot f_{\mathrm{vas\_pa}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{PA}_{\mathrm{\_Vti}} &= \mathrm{Vpa} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_pa}}\right) \\[1ex]
\mathrm{PA}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{Vpa} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_pa}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{MU}_{\mathrm{\_Vpl}} &= \mathrm{Vmu} \cdot f_{\mathrm{vas\_mu}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{MU}_{\mathrm{\_Vti}} &= \mathrm{Vmu} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_mu}}\right) \\[1ex]
\mathrm{MU}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{Vmu} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_mu}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{SK}_{\mathrm{\_Vpl}} &= \mathrm{Vsk} \cdot f_{\mathrm{vas\_sk}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{SK}_{\mathrm{\_Vti}} &= \mathrm{Vsk} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_sk}}\right) \\[1ex]
\mathrm{SK}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{Vsk} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_sk}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{AD}_{\mathrm{\_Vpl}} &= \mathrm{Vad} \cdot f_{\mathrm{vas\_ad}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{AD}_{\mathrm{\_Vti}} &= \mathrm{Vad} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_ad}}\right) \\[1ex]
\mathrm{AD}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{Vad} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_ad}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{BO}_{\mathrm{\_Vpl}} &= \mathrm{Vbo} \cdot f_{\mathrm{vas\_bo}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{BO}_{\mathrm{\_Vti}} &= \mathrm{Vbo} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_bo}}\right) \\[1ex]
\mathrm{BO}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{Vbo} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_bo}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{GO}_{\mathrm{\_Vpl}} &= \mathrm{Vgo} \cdot f_{\mathrm{vas\_go}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \\[1ex]
\mathrm{GO}_{\mathrm{\_Vti}} &= \mathrm{Vgo} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_go}}\right) \\[1ex]
\mathrm{GO}_{\mathrm{\_PS\_dul}} &= \frac{\mathrm{ftissue}_{\mathrm{dul}} \cdot \mathrm{Vgo} \cdot \mathopen{}\left(1 - f_{\mathrm{vas\_go}}\right)}{\mathrm{Vti}_{\mathrm{total\_ref\_dul}}} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_BW\_change}} &= \mathrm{BW} - \mathrm{BODYWEIGHT}_{\mathrm{\_BW0}} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_BW\_ratio}} &= \frac{\mathrm{BW}}{\mathrm{BODYWEIGHT}_{\mathrm{\_BW0}}} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_BW\_relchange}} &= \frac{\mathrm{BW} - \mathrm{BODYWEIGHT}_{\mathrm{\_BW0}}}{\mathrm{BODYWEIGHT}_{\mathrm{\_BW0}}} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_BSA}} &= 0.024265 \cdot \mathopen{}\left(\frac{\mathrm{BW}}{1}\right)^{0.5378} \cdot \mathopen{}\left(\frac{\mathrm{HEIGHT}}{1}\right)^{0.3964} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_BMI}} &= \frac{\mathrm{BW}}{\frac{\frac{\mathrm{HEIGHT}}{\mathrm{BODYWEIGHT}_{\mathrm{\_conversion\_cm\_per\_m}}} \cdot \mathrm{HEIGHT}}{\mathrm{BODYWEIGHT}_{\mathrm{\_conversion\_cm\_per\_m}}}} \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_FVad}} &= \frac{\mathrm{BODYWEIGHT}_{\mathrm{\_FAT}}}{\mathrm{BW}} \cdot 1 \\[1ex]
\mathrm{BODYWEIGHT}_{\mathrm{\_BFF}} &= \frac{\mathrm{BODYWEIGHT}_{\mathrm{\_FAT}}}{\mathrm{BW}}
\end{aligned}
$$

## Reactions

| Rate | Id | Name | Equation | Modifiers |
| --- | --- | --- | --- | --- |
| $v_{\mathrm{J\_iv\_dul}}$ | `J_iv_dul` | intravenous application dul | $\varnothing \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{J\_sc\_dul}}$ | `J_sc_dul` | subcutaneous application dul | $\varnothing \longrightarrow \mathrm{Asc}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{J\_sc\_abs\_dul}}$ | `J_sc_abs_dul` | subcutaneous absorption dul | $\mathrm{Asc}_{\mathrm{dul}} \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{J\_sc\_loss\_dul}}$ | `J_sc_loss_dul` | subcutaneous depot not absorbed dul | $\mathrm{Asc}_{\mathrm{dul}} \longrightarrow \mathrm{Aloss}_{\mathrm{sc\_dul}}$ |  |
| $v_{\mathrm{LU\_\_J\_in\_ve\_pl\_dul}}$ | `LU__J_in_ve_pl_dul` | inflow dul from venous pool | $\mathrm{Cve}_{\mathrm{dul}} \longrightarrow \mathrm{LU}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{LU\_\_J\_out\_pl\_dul}}$ | `LU__J_out_pl_dul` | outflow dul into arterial pool | $\mathrm{LU}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Car}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{LU\_\_J\_ti\_dul}}$ | `LU__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{LU}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{LU}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{HE\_\_J\_in\_ar\_pl\_dul}}$ | `HE__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{HE}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{HE\_\_J\_out\_pl\_dul}}$ | `HE__J_out_pl_dul` | outflow dul into venous pool | $\mathrm{HE}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{HE\_\_J\_ti\_dul}}$ | `HE__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{HE}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{HE}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{BR\_\_J\_in\_ar\_pl\_dul}}$ | `BR__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{BR}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{BR\_\_J\_out\_pl\_dul}}$ | `BR__J_out_pl_dul` | outflow dul into venous pool | $\mathrm{BR}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{BR\_\_J\_ti\_dul}}$ | `BR__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{BR}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{BR}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{LI\_\_J\_in\_ar\_pl\_dul}}$ | `LI__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{LI}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{LI\_\_J\_shunt\_ar\_pl\_dul}}$ | `LI__J_shunt_ar_pl_dul` | shunt dul from arterial pool past the liver into venous pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{LI\_\_J\_in\_po\_pl\_dul}}$ | `LI__J_in_po_pl_dul` | inflow dul from portal pool | $\mathrm{Cpo}_{\mathrm{dul}} \longrightarrow \mathrm{LI}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{LI\_\_J\_shunt\_po\_pl\_dul}}$ | `LI__J_shunt_po_pl_dul` | shunt dul from portal pool past the liver into venous pool | $\mathrm{Cpo}_{\mathrm{dul}} \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{LI\_\_J\_out\_pl\_dul}}$ | `LI__J_out_pl_dul` | outflow dul into venous pool | $\mathrm{LI}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{LI\_\_J\_ti\_dul}}$ | `LI__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{LI}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{LI}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{LI\_\_DULCAT}}$ | `LI__DULCAT` | dul -&gt; elimination | $\mathrm{LI}_{\mathrm{\_Cti\_dul}} \longrightarrow \varnothing$ |  |
| $v_{\mathrm{KI\_\_J\_in\_ar\_pl\_dul}}$ | `KI__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{KI}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{KI\_\_J\_out\_pl\_dul}}$ | `KI__J_out_pl_dul` | outflow dul into venous pool | $\mathrm{KI}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{KI\_\_J\_ti\_dul}}$ | `KI__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{KI}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{KI}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{ST\_\_J\_in\_ar\_pl\_dul}}$ | `ST__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{ST}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{ST\_\_J\_out\_pl\_dul}}$ | `ST__J_out_pl_dul` | outflow dul into portal pool | $\mathrm{ST}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cpo}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{ST\_\_J\_ti\_dul}}$ | `ST__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{ST}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{ST}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{GU\_\_J\_in\_ar\_pl\_dul}}$ | `GU__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{GU}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{GU\_\_J\_out\_pl\_dul}}$ | `GU__J_out_pl_dul` | outflow dul into portal pool | $\mathrm{GU}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cpo}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{GU\_\_J\_ti\_dul}}$ | `GU__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{GU}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{GU}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{GU\_\_J\_bile\_dul}}$ | `GU__J_bile_dul` | transit dul bile to feces (no lumen species) | $\mathrm{Cbile}_{\mathrm{dul}} \longrightarrow \mathrm{Afeces}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{SP\_\_J\_in\_ar\_pl\_dul}}$ | `SP__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{SP}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{SP\_\_J\_out\_pl\_dul}}$ | `SP__J_out_pl_dul` | outflow dul into portal pool | $\mathrm{SP}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cpo}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{SP\_\_J\_ti\_dul}}$ | `SP__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{SP}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{SP}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{PA\_\_J\_in\_ar\_pl\_dul}}$ | `PA__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{PA}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{PA\_\_J\_out\_pl\_dul}}$ | `PA__J_out_pl_dul` | outflow dul into portal pool | $\mathrm{PA}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cpo}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{PA\_\_J\_ti\_dul}}$ | `PA__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{PA}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{PA}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{MU\_\_J\_in\_ar\_pl\_dul}}$ | `MU__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{MU}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{MU\_\_J\_out\_pl\_dul}}$ | `MU__J_out_pl_dul` | outflow dul into venous pool | $\mathrm{MU}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{MU\_\_J\_ti\_dul}}$ | `MU__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{MU}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{MU}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{SK\_\_J\_in\_ar\_pl\_dul}}$ | `SK__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{SK}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{SK\_\_J\_out\_pl\_dul}}$ | `SK__J_out_pl_dul` | outflow dul into venous pool | $\mathrm{SK}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{SK\_\_J\_ti\_dul}}$ | `SK__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{SK}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{SK}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{AD\_\_J\_in\_ar\_pl\_dul}}$ | `AD__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{AD}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{AD\_\_J\_out\_pl\_dul}}$ | `AD__J_out_pl_dul` | outflow dul into venous pool | $\mathrm{AD}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{AD\_\_J\_ti\_dul}}$ | `AD__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{AD}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{AD}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{BO\_\_J\_in\_ar\_pl\_dul}}$ | `BO__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{BO}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{BO\_\_J\_out\_pl\_dul}}$ | `BO__J_out_pl_dul` | outflow dul into venous pool | $\mathrm{BO}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{BO\_\_J\_ti\_dul}}$ | `BO__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{BO}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{BO}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{GO\_\_J\_in\_ar\_pl\_dul}}$ | `GO__J_in_ar_pl_dul` | inflow dul from arterial pool | $\mathrm{Car}_{\mathrm{dul}} \longrightarrow \mathrm{GO}_{\mathrm{\_Cpl\_dul}}$ |  |
| $v_{\mathrm{GO\_\_J\_out\_pl\_dul}}$ | `GO__J_out_pl_dul` | outflow dul into venous pool | $\mathrm{GO}_{\mathrm{\_Cpl\_dul}} \longrightarrow \mathrm{Cve}_{\mathrm{dul}}$ |  |
| $v_{\mathrm{GO\_\_J\_ti\_dul}}$ | `GO__J_ti_dul` | exchange dul plasma and tissue | $\mathrm{GO}_{\mathrm{\_Cpl\_dul}} \rightleftharpoons \mathrm{GO}_{\mathrm{\_Cti\_dul}}$ |  |
| $v_{\mathrm{HBA1C\_\_FPGC}}$ | `HBA1C__FPGC` | fpg change | $\mathrm{HBA1C}_{\mathrm{\_fpg}} \longrightarrow \varnothing$ |  |
| $v_{\mathrm{HBA1C\_\_HBSYN}}$ | `HBA1C__HBSYN` | HB synthesis | $\varnothing \longrightarrow \mathrm{HBA1C}_{\mathrm{\_hb}}$ |  |
| $v_{\mathrm{HBA1C\_\_HBDEG}}$ | `HBA1C__HBDEG` | HB degradation | $\mathrm{HBA1C}_{\mathrm{\_hb}} \longrightarrow \varnothing$ |  |
| $v_{\mathrm{HBA1C\_\_HBA1CDEG}}$ | `HBA1C__HBA1CDEG` | HBA1C degradation | $\mathrm{HBA1C}_{\mathrm{\_hba1c}} \longrightarrow \varnothing$ |  |
| $v_{\mathrm{HBA1C\_\_HBGLYC}}$ | `HBA1C__HBGLYC` | HB glycation | $\mathrm{HBA1C}_{\mathrm{\_hb}} \longrightarrow \mathrm{HBA1C}_{\mathrm{\_hba1c}}$ | $\mathrm{HBA1C}_{\mathrm{\_fpg}}$ |

The rates of the reactions are:

$$
\begin{aligned}
v_{\mathrm{J\_iv\_dul}} &= \frac{\mathrm{Kiv}_{\mathrm{dul}} \cdot \mathrm{IVDOSE}_{\mathrm{dul}}}{\mathrm{Mr}_{\mathrm{dul}}} \\[1ex]
v_{\mathrm{J\_sc\_dul}} &= \frac{\frac{\ln\mathopen{}\left(2\right)}{\mathrm{ti}_{\mathrm{sc\_dul}}} \cdot 60 \cdot \mathrm{SCDOSE}_{\mathrm{dul}}}{\mathrm{Mr}_{\mathrm{dul}}} \\[1ex]
v_{\mathrm{J\_sc\_abs\_dul}} &= \frac{f_{\mathrm{sc\_dul}} \cdot \mathrm{ka}_{\mathrm{sc\_dul}}}{60} \cdot \mathrm{Asc}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{J\_sc\_loss\_dul}} &= \frac{\mathopen{}\left(1 - f_{\mathrm{sc\_dul}}\right) \cdot \mathrm{ka}_{\mathrm{sc\_dul}}}{60} \cdot \mathrm{Asc}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{LU\_\_J\_in\_ve\_pl\_dul}} &= \mathrm{Qlu} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cve}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{LU\_\_J\_out\_pl\_dul}} &= \mathrm{Qlu} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{lu\_dul}} \\[1ex]
v_{\mathrm{LU\_\_J\_ti\_dul}} &= \mathrm{LU}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{LU}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{LU}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{HE\_\_J\_in\_ar\_pl\_dul}} &= \mathrm{Qhe} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{HE\_\_J\_out\_pl\_dul}} &= \mathrm{Qhe} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{he\_dul}} \\[1ex]
v_{\mathrm{HE\_\_J\_ti\_dul}} &= \mathrm{HE}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{HE}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{HE}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{BR\_\_J\_in\_ar\_pl\_dul}} &= \mathrm{Qbr} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{BR\_\_J\_out\_pl\_dul}} &= \mathrm{Qbr} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{br\_dul}} \\[1ex]
v_{\mathrm{BR\_\_J\_ti\_dul}} &= \mathrm{BR}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{BR}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{BR}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{LI\_\_J\_in\_ar\_pl\_dul}} &= \mathopen{}\left(1 - f_{\mathrm{shunt}}\right) \cdot \mathrm{Qha} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{LI\_\_J\_shunt\_ar\_pl\_dul}} &= f_{\mathrm{shunt}} \cdot \mathrm{Qha} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{LI\_\_J\_in\_po\_pl\_dul}} &= \mathopen{}\left(1 - f_{\mathrm{shunt}}\right) \cdot \mathrm{Qpo} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cpo}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{LI\_\_J\_shunt\_po\_pl\_dul}} &= f_{\mathrm{shunt}} \cdot \mathrm{Qpo} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cpo}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{LI\_\_J\_out\_pl\_dul}} &= \mathopen{}\left(1 - f_{\mathrm{shunt}}\right) \cdot \mathrm{Qh} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{li\_dul}} \\[1ex]
v_{\mathrm{LI\_\_J\_ti\_dul}} &= \mathrm{LI}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{LI}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{LI}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{LI\_\_DULCAT}} &= \frac{f_{\mathrm{functional}} \cdot \mathrm{LI}_{\mathrm{\_DULCAT\_k}} \cdot \mathrm{Vli} \cdot \mathrm{fu}_{\mathrm{dul}}}{\mathrm{Kp}_{\mathrm{dul}}} \cdot \mathrm{LI}_{\mathrm{\_Cti\_dul}} \\[1ex]
v_{\mathrm{KI\_\_J\_in\_ar\_pl\_dul}} &= \mathrm{Qki} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{KI\_\_J\_out\_pl\_dul}} &= \mathrm{Qki} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{ki\_dul}} \\[1ex]
v_{\mathrm{KI\_\_J\_ti\_dul}} &= \mathrm{KI}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{KI}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{KI}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{ST\_\_J\_in\_ar\_pl\_dul}} &= \mathrm{Qst} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{ST\_\_J\_out\_pl\_dul}} &= \mathrm{Qst} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{st\_dul}} \\[1ex]
v_{\mathrm{ST\_\_J\_ti\_dul}} &= \mathrm{ST}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{ST}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{ST}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{GU\_\_J\_in\_ar\_pl\_dul}} &= \mathrm{GU}_{\mathrm{\_Qgu}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{GU\_\_J\_out\_pl\_dul}} &= \mathrm{GU}_{\mathrm{\_Qgu}} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{si\_dul}} \\[1ex]
v_{\mathrm{GU\_\_J\_ti\_dul}} &= \mathrm{GU}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{GU}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{GU}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{GU\_\_J\_bile\_dul}} &= k_{\mathrm{bile}} \cdot \mathrm{Vbile} \cdot \mathrm{Cbile}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{SP\_\_J\_in\_ar\_pl\_dul}} &= \mathrm{Qsp} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{SP\_\_J\_out\_pl\_dul}} &= \mathrm{Qsp} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{sp\_dul}} \\[1ex]
v_{\mathrm{SP\_\_J\_ti\_dul}} &= \mathrm{SP}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{SP}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{SP}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{PA\_\_J\_in\_ar\_pl\_dul}} &= \mathrm{Qpa} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{PA\_\_J\_out\_pl\_dul}} &= \mathrm{Qpa} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{pa\_dul}} \\[1ex]
v_{\mathrm{PA\_\_J\_ti\_dul}} &= \mathrm{PA}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{PA}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{PA}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{MU\_\_J\_in\_ar\_pl\_dul}} &= \mathrm{Qmu} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{MU\_\_J\_out\_pl\_dul}} &= \mathrm{Qmu} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{mu\_dul}} \\[1ex]
v_{\mathrm{MU\_\_J\_ti\_dul}} &= \mathrm{MU}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{MU}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{MU}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{SK\_\_J\_in\_ar\_pl\_dul}} &= \mathrm{Qsk} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{SK\_\_J\_out\_pl\_dul}} &= \mathrm{Qsk} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{sk\_dul}} \\[1ex]
v_{\mathrm{SK\_\_J\_ti\_dul}} &= \mathrm{SK}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{SK}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{SK}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{AD\_\_J\_in\_ar\_pl\_dul}} &= \mathrm{Qad} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{AD\_\_J\_out\_pl\_dul}} &= \mathrm{Qad} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{ad\_dul}} \\[1ex]
v_{\mathrm{AD\_\_J\_ti\_dul}} &= \mathrm{AD}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{AD}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{AD}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{BO\_\_J\_in\_ar\_pl\_dul}} &= \mathrm{Qbo} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{BO\_\_J\_out\_pl\_dul}} &= \mathrm{Qbo} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{bo\_dul}} \\[1ex]
v_{\mathrm{BO\_\_J\_ti\_dul}} &= \mathrm{BO}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{BO}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{BO}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{GO\_\_J\_in\_ar\_pl\_dul}} &= \mathrm{Qgo} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Car}_{\mathrm{dul}} \\[1ex]
v_{\mathrm{GO\_\_J\_out\_pl\_dul}} &= \mathrm{Qgo} \cdot \mathopen{}\left(1 - \mathrm{HCT}\right) \cdot \mathrm{Cout}_{\mathrm{go\_dul}} \\[1ex]
v_{\mathrm{GO\_\_J\_ti\_dul}} &= \mathrm{GO}_{\mathrm{\_PS\_dul}} \cdot \mathrm{fu}_{\mathrm{dul}} \cdot \mathopen{}\left(\mathrm{GO}_{\mathrm{\_Cpl\_dul}} - \frac{\mathrm{GO}_{\mathrm{\_Cti\_dul}}}{\mathrm{Kp}_{\mathrm{dul}}}\right) \\[1ex]
v_{\mathrm{HBA1C\_\_FPGC}} &= \mathrm{HBA1C}_{\mathrm{\_k\_fpg}} \cdot \mathopen{}\left(\mathrm{HBA1C}_{\mathrm{\_fpg}} - \mathrm{HBA1C}_{\mathrm{\_fpg\_baseline}}\right) \\[1ex]
v_{\mathrm{HBA1C\_\_HBSYN}} &= \mathrm{HBA1C}_{\mathrm{\_k\_hb\_syn}} \\[1ex]
v_{\mathrm{HBA1C\_\_HBDEG}} &= \mathrm{HBA1C}_{\mathrm{\_k\_hb\_deg}} \cdot \mathrm{HBA1C}_{\mathrm{\_hb}} \\[1ex]
v_{\mathrm{HBA1C\_\_HBA1CDEG}} &= \mathrm{HBA1C}_{\mathrm{\_k\_hb\_deg}} \cdot \mathrm{HBA1C}_{\mathrm{\_hba1c}} \\[1ex]
v_{\mathrm{HBA1C\_\_HBGLYC}} &= \mathrm{HBA1C}_{\mathrm{\_k\_hb\_gly}} \cdot \mathopen{}\left(\mathrm{HBA1C}_{\mathrm{\_fpg}} + \mathrm{HBA1C}_{\mathrm{\_G\_off\_fpg}}\right) \cdot \mathrm{HBA1C}_{\mathrm{\_hb}}
\end{aligned}
$$

## ODE system

The states change in time with the rates of the reactions and the rate rules:

$$
\begin{aligned}
\frac{\mathrm{d} \,\mathrm{Afeces}_{\mathrm{dul}}}{\mathrm{d} t} &= v_{\mathrm{GU\_\_J\_bile\_dul}} \\[1ex]
\frac{\mathrm{d} \,\mathrm{Cbile}_{\mathrm{dul}}}{\mathrm{d} t} &= \frac{-v_{\mathrm{GU\_\_J\_bile\_dul}}}{\mathrm{Vbile}} \\[1ex]
\frac{\mathrm{d} \,\mathrm{Asc}_{\mathrm{dul}}}{\mathrm{d} t} &= v_{\mathrm{J\_sc\_dul}} - v_{\mathrm{J\_sc\_abs\_dul}} - v_{\mathrm{J\_sc\_loss\_dul}} \\[1ex]
\frac{\mathrm{d} \,\mathrm{Aloss}_{\mathrm{sc\_dul}}}{\mathrm{d} t} &= v_{\mathrm{J\_sc\_loss\_dul}} \\[1ex]
\frac{\mathrm{d} \,\mathrm{HBA1C}_{\mathrm{\_hba1c}}}{\mathrm{d} t} &= -\mathrm{HBA1C}_{\mathrm{\_cf\_units\_per\_mmole}} \cdot v_{\mathrm{HBA1C\_\_HBA1CDEG}} + \mathrm{HBA1C}_{\mathrm{\_cf\_units\_per\_mmole}} \cdot v_{\mathrm{HBA1C\_\_HBGLYC}} \\[1ex]
\frac{\mathrm{d} \,\mathrm{HBA1C}_{\mathrm{\_fpg}}}{\mathrm{d} t} &= \frac{-v_{\mathrm{HBA1C\_\_FPGC}}}{\mathrm{HBA1C}_{\mathrm{\_Vext}}} \\[1ex]
\frac{\mathrm{d} \,\mathrm{HBA1C}_{\mathrm{\_hb}}}{\mathrm{d} t} &= \mathrm{HBA1C}_{\mathrm{\_cf\_units\_per\_mmole}} \cdot v_{\mathrm{HBA1C\_\_HBSYN}} - \mathrm{HBA1C}_{\mathrm{\_cf\_units\_per\_mmole}} \cdot v_{\mathrm{HBA1C\_\_HBDEG}} - \mathrm{HBA1C}_{\mathrm{\_cf\_units\_per\_mmole}} \cdot v_{\mathrm{HBA1C\_\_HBGLYC}} \\[1ex]
\frac{\mathrm{d} \,\mathrm{IVDOSE}_{\mathrm{dul}}}{\mathrm{d} t} &= -v_{\mathrm{J\_iv\_dul}} \cdot \mathrm{Mr}_{\mathrm{dul}} + \mathrm{Ri}_{\mathrm{dul}} \qquad \text{(rate rule)} \\[1ex]
\frac{\mathrm{d} \,\mathrm{Ainfused}_{\mathrm{dul}}}{\mathrm{d} t} &= \mathrm{Ri}_{\mathrm{dul}} \qquad \text{(rate rule)} \\[1ex]
\frac{\mathrm{d} \,\mathrm{SCDOSE}_{\mathrm{dul}}}{\mathrm{d} t} &= -v_{\mathrm{J\_sc\_dul}} \cdot \mathrm{Mr}_{\mathrm{dul}} \qquad \text{(rate rule)} \\[1ex]
\frac{\mathrm{d} \,\mathrm{BODYWEIGHT}_{\mathrm{\_DSAT}}}{\mathrm{d} t} &= \mathrm{BODYWEIGHT}_{\mathrm{\_k\_SAT\_glp1}} \cdot \mathopen{}\left(\frac{-\mathrm{BODYWEIGHT}_{\mathrm{\_SAT0}} \cdot \mathrm{BODYWEIGHT}_{\mathrm{\_Emax\_SAT\_glp1}} \cdot \mathrm{Carm}_{\mathrm{dul}}^{\mathrm{BODYWEIGHT}_{\mathrm{\_gamma\_SAT\_glp1}}}}{\mathrm{Carm}_{\mathrm{dul}}^{\mathrm{BODYWEIGHT}_{\mathrm{\_gamma\_SAT\_glp1}}} + \mathrm{BODYWEIGHT}_{\mathrm{\_EC50\_SAT\_glp1}}^{\mathrm{BODYWEIGHT}_{\mathrm{\_gamma\_SAT\_glp1}}}} - \mathrm{BODYWEIGHT}_{\mathrm{\_DSAT}}\right) \qquad \text{(rate rule)}
\end{aligned}
$$

The concentration of a species in a compartment whose size changes is diluted by the rate of the size (SBML Level 3 Version 2, section 3.4.6), the amount it holds is kept.

## Unsupported constructs

The model uses constructs which the ODE system does not express:

- rate of an assigned size `Var_pl`
- rate of an assigned size `Vve_pl`
- rate of an assigned size `Vpo_pl`
- rate of an assigned size `LU__Vpl`
- rate of an assigned size `LU__Vti`
- rate of an assigned size `HE__Vpl`
- rate of an assigned size `HE__Vti`
- rate of an assigned size `BR__Vpl`
- rate of an assigned size `BR__Vti`
- rate of an assigned size `LI__Vpl`
- rate of an assigned size `LI__Vti`
- rate of an assigned size `KI__Vpl`
- rate of an assigned size `KI__Vti`
- rate of an assigned size `ST__Vpl`
- rate of an assigned size `ST__Vti`
- rate of an assigned size `GU__Vpl`
- rate of an assigned size `GU__Vti`
- rate of an assigned size `SP__Vpl`
- rate of an assigned size `SP__Vti`
- rate of an assigned size `PA__Vpl`
- rate of an assigned size `PA__Vti`
- rate of an assigned size `MU__Vpl`
- rate of an assigned size `MU__Vti`
- rate of an assigned size `SK__Vpl`
- rate of an assigned size `SK__Vti`
- rate of an assigned size `AD__Vpl`
- rate of an assigned size `AD__Vti`
- rate of an assigned size `BO__Vpl`
- rate of an assigned size `BO__Vti`
- rate of an assigned size `GO__Vpl`
- rate of an assigned size `GO__Vti`
