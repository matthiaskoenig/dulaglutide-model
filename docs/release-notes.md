# Release notes

## Release notes for dulaglutide-model 0.9.0

Made from pkdb_models c778e08d88 with pkpdsim 0.79.1.

App: <https://matthiaskoenig.github.io/dulaglutide-model/dulaglutide_app.html>

The changes since 0.8.0.

### Core libraries

pkpdsim 0.11.0 → 0.79.1 (latest 5 of 428):

- A unit of a submodel which the flattening merges into another, and whose
- **The reactions of a substance in the plasma of the blood** (`PlasmaReaction` of `pkpdsim.pbpk.plasma`).
- **The saturable slow pool of a tissue.**
- **The sublingual route** (`Route.sublingual`).
- **The transdermal and the vaginal route, drug delivery devices.**

sbmlsim 0.13.0 → 0.87.0 (latest 5 of 790):

- `sbmlsim[reports]` renders HTML reports and `sbmlsim[pdf]` adds Typst PDF compilation.
- `sbmlsim[io]` reads and writes netCDF and HDF5.
- `sbmlsim[pk]` adds non-compartmental analysis with pkpdutils 2.1.1, `sbmlsim[sciml]` includes HDF5 weights and `sbmlsim[release]` adds Antimony export and release templates.
- `sbmlsim[full]` includes all the features above.
- Evaluate priors, whiten correlated priors and compute density estimates, clustering and interpolation envelopes in Rust.

sbmlutils 0.17.0 → 0.30.1 (latest 5 of 95):

- Open SBML Level 2 Versions 1 through 5 with `sbmlutils.native.open_document`.
- The standard installation now requires sbmlsim-core 0.100.0 or later.
- Run seven editable examples in the [browser scratchpad](https://matthiaskoenig.github.io/sbmlutils/#try-sbmlutils), including the Repressilator.
- Use `model.plot()` to inspect reactions and validation findings in the terminal.
- Build, parse and validate supported Level 3 models through Rust.

### Libraries

| Package | Previous | New |
| --- | --- | --- |
| `markdown-it-py` | 4.2.0 | 4.4.0 |
| `numpy` | 2.5.3 | 2.5.5 |
| `pandas` | 3.0.6 | 3.1.2 |
| `petab` | 0.9.0 | 0.11.0 |
| `pillow` | 12.3.0 | 13.0.0 |
| `pint` | 0.26.1 | 0.26.2 |
| `pkpdsim` | 0.11.0 | 0.79.1 |
| `pkpdutils` | 1.3.0 | 2.1.1 |
| `pymetadata` | 0.8.1 | 0.10.0 |
| `python-libsbml` | 5.21.2 | 5.22.0 |
| `sbmlsim` | 0.13.0 | 0.87.0 |
| `sbmlsim-core` | - | 0.100.0 |
| `sbmlutils` | 0.17.0 | 0.30.1 |
| `typst` | 0.15.0 | 0.15.2 |
| `xarray` | 2026.9.0 | 2026.12.0 |

59 other packages changed.

<details>
<summary>All changed packages</summary>

| Package | Previous | New |
| --- | --- | --- |
| `antimony` | 3.1.3 | 3.3.0 |
| `anyio` | - | 4.16.0 |
| `backoff` | 2.2.1 | - |
| `certifi` | 2026.10.19 | - |
| `chardet` | 7.6.0 | - |
| `charset-normalizer` | 3.5.2 | - |
| `click` | 8.5.0 | 8.5.1 |
| `cloudpickle` | 3.1.2 | 3.1.3 |
| `colorbrewer` | 0.3 | - |
| `colour` | 0.1.5 | - |
| `cycler` | 0.12.1 | - |
| `decorator` | 5.3.1 | - |
| `deepmerge` | 3.0.1 | - |
| `defusedxml` | - | 0.7.1 |
| `dill` | 0.4.1 | - |
| `et-xmlfile` | 2.0.0 | - |
| `fonttools` | 4.66.1 | - |
| `h11` | - | 0.16.0 |
| `h5netcdf` | 1.8.1 | 1.9.0 |
| `httpcore2` | - | 2.18.1 |
| `httpx2` | - | 2.18.1 |
| `httpx2-jsfetch` | - | 1.0 |
| `igraph` | 1.0.0 | - |
| `kiwisolver` | 1.5.1 | - |
| `libroadrunner` | 2.11.0 | - |
| `markdown` | 3.11 | 3.11.3 |
| `markdown-it-py` | 4.2.0 | 4.4.0 |
| `matplotlib` | 3.11.2 | - |
| `multiprocess` | 0.70.19 | - |
| `narwhals` | 2.26.0 | 2.29.0 |
| `networkx` | 3.7 | - |
| `numpy` | 2.5.3 | 2.5.5 |
| `openpyxl` | 3.1.5 | - |
| `packaging` | 26.3 | 26.4 |
| `pandas` | 3.0.6 | 3.1.2 |
| `petab` | 0.9.0 | 0.11.0 |
| `pillow` | 12.3.0 | 13.0.0 |
| `pint` | 0.26.1 | 0.26.2 |
| `pkpdsim` | 0.11.0 | 0.79.1 |
| `pkpdutils` | 1.3.0 | 2.1.1 |
| `pkpdutils-core` | - | 0.8.0 |
| `platformdirs` | 4.12.4 | 4.14.8 |
| `py4cytoscape` | 1.13.0 | - |
| `pydantic` | 2.14.1 | 2.14.4 |
| `pydantic-core` | 2.50.1 | 2.50.5 |
| `pymdown-extensions` | 12.1 | 13.1.2 |
| `pymetadata` | 0.8.1 | 0.10.0 |
| `pymetadata-core` | - | 0.5.0 |
| `pyparsing` | 3.3.3 | - |
| `python-dateutil` | 2.9.0.post0 | 4.0.0 |
| `python-libsbml` | 5.21.2 | 5.22.0 |
| `pyyaml` | 6.0.3 | 6.0.5 |
| `requests` | 2.34.2 | - |
| `salib` | 1.6.0 | - |
| `sbml4humans` | - | 0.20.0 |
| `sbmlmath` | 0.4.1 | 0.6.0 |
| `sbmlode` | 0.3.0 | - |
| `sbmlsim` | 0.13.0 | 0.87.0 |
| `sbmlsim-core` | - | 0.100.0 |
| `sbmlutils` | 0.17.0 | 0.30.1 |
| `seaborn` | 0.13.2 | - |
| `simrun` | - | 0.7.0 |
| `six` | 1.17.0 | - |
| `texttable` | 1.7.0 | - |
| `threadpoolctl` | 3.7.0 | 3.8.0 |
| `truststore` | - | 0.10.5 |
| `typing-inspection` | 0.4.4 | 0.4.5 |
| `typst` | 0.15.0 | 0.15.2 |
| `tzdata` | 2026.5 | 2026.6 |
| `urllib3` | 2.8.0 | - |
| `xarray` | 2026.9.0 | 2026.12.0 |
| `xmltodict` | 1.0.4 | - |
| `zensical` | 0.0.70 | 0.1.3 |
| `zensical-ui` | - | 0.0.43 |

</details>

### Data

- Changed: `dulaglutide/Barrington2011`, `dulaglutide/Barrington2011a`, `dulaglutide/Blonde2015`, `dulaglutide/Chen2018`, `dulaglutide/Dungan2014`, `dulaglutide/Dungan2016`, `dulaglutide/FDAGBCM`, `dulaglutide/FDAGBCN`, `dulaglutide/FDAGBDO`, `dulaglutide/FDAGBDR`, `dulaglutide/Gao2024`, `dulaglutide/Gerstein2019`, `dulaglutide/Giorgino2015`, `dulaglutide/Grunberger2012`, `dulaglutide/Liu2025`, `dulaglutide/Morioka2024`, `dulaglutide/Nauck2014`, `dulaglutide/Pratley2018`, `dulaglutide/Terauchi2014`, `dulaglutide/Umpierrez2011`, `dulaglutide/Umpierrez2014`, `dulaglutide/Wang2019`, `dulaglutide/Weinstock2015`, `dulaglutide/Wysham2014`, `dulaglutide/Xu2022`, `dulaglutide/Zhang2023`

### Analysis

#### Models

- `dulaglutide_body.xml`: added 5 species, 4 reactions, 236 parameters; removed 20 species, 29 reactions, 69 parameters; changed values `BW_ref` 75 → 73, `HEIGHT` 170 → 176, `Kp_dul` 0.0870081 → 0.0361633, `ftissue_dul` 0.0282682 → 0.00107156
- `dulaglutide_body_flat.xml`: new, 40 species, 56 reactions, 358 parameters

#### Experiments

- Changed simulations, data: `DulaglutideParameterScan`
- Changed simulations, data, figures: `Barrington2011`, `Barrington2011a`, `Blonde2015`, `Chen2018`, `DoseDependencyExperiment`, `Dungan2014`, `Dungan2016`, `FDAGBCM`, `FDAGBCN`, `FDAGBDO`, `FDAGBDR`, `Gao2024`, `Gerstein2019`, `Giorgino2015`, `Grunberger2012`, `Liu2025`, `Morioka2024`, `Nauck2014`, `Pratley2018`, `Terauchi2014`, `Umpierrez2011`, `Umpierrez2014`, `Wang2019`, `Weinstock2015`, `Wysham2014`, `Xu2022`, `Zhang2023`

#### Fits

- `PD`: `PD_20261019_103700__c0378` → `PD_20261220_120731__b302b`, moved `BODYWEIGHT__EC50_SAT_glp1` none → 1.20727e-06, `BODYWEIGHT__Emax_SAT_glp1` none → 0.355323, `BODYWEIGHT__k_SAT_glp1` none → 1.655e-05, `EC50_SAT_glp1` 4.24725e-07 → none, `EC50_glp1_fpg` 3.40378e-07 → none, `Emax_SAT_glp1` 0.203822 → none, `Emax_glp1_fpg` 0.61412 → none, `HBA1C__EC50_glp1_fpg` none → 3.65834e-07, `HBA1C__Emax_glp1_fpg` none → 0.622034, `HBA1C__f_trial_fpg` none → 0.0427438, `HBA1C__k_fpg` none → 0.000266626, `HBA1C__k_hb_deg` none → 2.26406e-05, `f_trial_fpg` 0.0424122 → none, `k_SAT_glp1` 2.10877e-05 → none, `k_fpg` 0.0003105 → none, `k_hb_deg` 2.42752e-05 → none
- `PK`: `PK_20261018_102441__faa2d` → `PK_20261220_120136__3212e`, moved `DULCAT_k` 0.00160903 → none, `Fsc_dul` 0.478929 → none, `Kp_dul` 0.0870081 → 0.0361633, `Ksc_dul` 0.000480963 → none, `LI__DULCAT_k` none → 0.000320022, `f_sc_dul` none → 0.471244, `ftissue_dul` 0.0282682 → 0.00107156, `ka_sc_dul` none → 0.0344979, `sigma_s__Carm_dul` none → 0.189711

## Release notes for dulaglutide-model 0.8.0

Made from pkdb_models 3a0b49144b with pkpdsim 0.11.0.

The changes since 0.7.2.

### Core libraries

pkpdsim 0.11.0: not used by the previous release.

sbmlsim 0.3.0 → 0.13.0 (latest 5 of 428):

- **The experiments of a run run in a pool of worker processes** ([#387](https://github.com/matthiaskoenig/sbmlsim/pull/387)).
- **A figure of the serializer is saved without a second drawing** ([#388](https://github.com/matthiaskoenig/sbmlsim/pull/388)).
- **Formulas are parsed without importing the package petab** ([#389](https://github.com/matthiaskoenig/sbmlsim/pull/389)).
- **The points of a PK observable are analysed in padded groups** ([#390](https://github.com/matthiaskoenig/sbmlsim/pull/390)).
- **The derived units of a model are matched without `areIdentical` of libsbml** ([#383](https://github.com/matthiaskoenig/sbmlsim/pull/383)).

sbmlutils 0.9.6 → 0.17.0 (latest 5 of 260):

- `certifi>=2026.10.19` is a dependency: sbmlutils reaches the network through requests, which verifies with the CA bundle of certifi, and certifi 2026.10.19 removes the distrusted emSign root (GHSA-6q48-6c7w-9gw2) (#510)
- continuous integration, the documentation and the release are built with uv 0.13.4, whose bundled CA store removes the emSign root (GHSA-hq85-5cpj-mr62) (#510)
- model creation returns immutable, grouped construction diagnostics separately from the final validation; the opt-in `strict=True` rejects reported input losses, failed checked libSBML operations and undeclared targets of rules and initial assignments before writing, preserving an existing output file; the default continues to create missing target parameters; `ConstructionError` exposes the findings, annotation resources retained verbatim are informational (#509)
- the SBML parser reports grouped known round-trip losses through `Model.preservation_diagnostics`; factory results carry them independently from the construction and validation findings, also after merging models; the opt-in `strict_preservation=True` of parsing or model creation raises `PreservationError`, and a strict write rejects known source losses before touching its destination; default parsing and writing remain permissive (#509)
- `FactoryResult.validation` exposes the validation result of the final file, after annotations; `create_model(raise_on_error=True)` raises on validation errors while leaving the file available for diagnosis (#509)

### Libraries

| Package | Previous | New |
| --- | --- | --- |
| `libroadrunner` | 2.9.0 | 2.11.0 |
| `matplotlib` | 3.10.8 | 3.11.2 |
| `numpy` | 2.4.1 | 2.5.3 |
| `pandas` | 2.3.3 | 3.0.6 |
| `petab` | 0.8.1 | 0.9.0 |
| `pillow` | 12.1.0 | 12.3.0 |
| `pint` | 0.25.2 | 0.26.1 |
| `pkpdsim` | - | 0.11.0 |
| `pkpdutils` | - | 1.3.0 |
| `pymetadata` | 0.5.10 | 0.8.1 |
| `python-libsbml` | 5.21.0 | 5.21.2 |
| `rich` | 14.2.0 | 15.0.0 |
| `sbmlode` | - | 0.3.0 |
| `sbmlsim` | 0.3.0 | 0.13.0 |
| `sbmlutils` | 0.9.6 | 0.17.0 |
| `scikit-learn` | 1.8.0 | 1.9.1 |
| `scipy` | 1.17.0 | 1.18.1 |
| `typst` | 0.14.5 | 0.15.0 |
| `xarray` | 2025.12.0 | 2026.9.0 |

99 other packages changed.

<details>
<summary>All changed packages</summary>

| Package | Previous | New |
| --- | --- | --- |
| `altair` | 6.0.0 | - |
| `annotated-doc` | 0.0.4 | - |
| `annotated-types` | 0.7.0 | 0.8.0 |
| `antimony` | 3.1.1 | 3.1.3 |
| `anyio` | 4.12.1 | - |
| `asttokens` | 3.0.1 | - |
| `attrs` | 25.4.0 | 26.1.0 |
| `bottleneck` | 1.6.0 | - |
| `certifi` | 2026.1.4 | 2026.10.19 |
| `chardet` | 5.2.0 | 7.6.0 |
| `charset-normalizer` | 3.4.4 | 3.5.2 |
| `click` | 8.3.1 | 8.5.0 |
| `cloudpickle` | - | 3.1.2 |
| `coloredlogs` | 15.0.1 | - |
| `contourpy` | 1.3.3 | 1.4.0 |
| `decorator` | 5.2.1 | 5.3.1 |
| `deepmerge` | - | 3.0.1 |
| `depinfo` | 2.2.0 | - |
| `dill` | 0.4.0 | 0.4.1 |
| `elementpath` | 5.1.0 | - |
| `executing` | 2.2.1 | - |
| `fastapi` | 0.128.0 | - |
| `fastobo` | 0.14.1 | - |
| `fonttools` | 4.61.1 | 4.66.1 |
| `google-auth` | 2.47.0 | - |
| `google-auth-oauthlib` | 1.2.2 | - |
| `gspread` | 5.12.4 | - |
| `gspread-pandas` | 3.3.0 | - |
| `h11` | 0.16.0 | - |
| `h5netcdf` | - | 1.8.1 |
| `h5py` | - | 3.16.0 |
| `humanfriendly` | 10.0 | - |
| `idna` | 3.11 | 3.20 |
| `ipython` | 9.9.0 | - |
| `ipython-pygments-lexers` | 1.1.1 | - |
| `jedi` | 0.19.2 | - |
| `joblib` | 1.5.3 | 1.6.0 |
| `kiwisolver` | 1.4.9 | 1.5.1 |
| `latex2mathml` | - | 3.81.1 |
| `libroadrunner` | 2.9.0 | 2.11.0 |
| `lxml` | 6.0.2 | 6.1.3 |
| `markdown` | - | 3.11 |
| `markdown-it-py` | 4.0.0 | 4.2.0 |
| `markupsafe` | 3.0.3 | 3.0.4 |
| `matplotlib` | 3.10.8 | 3.11.2 |
| `matplotlib-inline` | 0.2.1 | - |
| `multiprocess` | 0.70.18 | 0.70.19 |
| `narwhals` | 2.15.0 | 2.26.0 |
| `networkx` | 3.6.1 | 3.7 |
| `numpy` | 2.4.1 | 2.5.3 |
| `oauthlib` | 3.3.1 | - |
| `packaging` | 25.0 | 26.3 |
| `pandas` | 2.3.3 | 3.0.6 |
| `parso` | 0.8.5 | - |
| `pathspec` | - | 1.1.1 |
| `patsy` | 1.0.2 | - |
| `petab` | 0.8.1 | 0.9.0 |
| `pexpect` | 4.9.0 | - |
| `pillow` | 12.1.0 | 12.3.0 |
| `pint` | 0.25.2 | 0.26.1 |
| `pkdb-analysis` | 0.3.1 | - |
| `pkpdsim` | - | 0.11.0 |
| `pkpdutils` | - | 1.3.0 |
| `platformdirs` | 4.5.1 | 4.12.4 |
| `plotly` | 6.5.1 | - |
| `prompt-toolkit` | 3.0.52 | - |
| `pronto` | 2.7.2 | - |
| `psutil` | 7.2.1 | - |
| `ptyprocess` | 0.7.0 | - |
| `pure-eval` | 0.2.3 | - |
| `py4cytoscape` | 1.12.0 | 1.13.0 |
| `pyasn1` | 0.6.1 | - |
| `pyasn1-modules` | 0.4.2 | - |
| `pydantic` | 2.12.5 | 2.14.1 |
| `pydantic-core` | 2.41.5 | 2.50.1 |
| `pydoe` | 0.3.8 | - |
| `pygments` | 2.19.2 | 2.21.0 |
| `pymdown-extensions` | - | 12.1 |
| `pymetadata` | 0.5.10 | 0.8.1 |
| `pyparsing` | 3.3.1 | 3.3.3 |
| `pyreadline3` | 3.5.4 | - |
| `python-libnuml` | 1.1.7 | - |
| `python-libsbml` | 5.21.0 | 5.21.2 |
| `python-libsedml` | 2.0.33 | - |
| `python-multipart` | 0.0.21 | - |
| `pytz` | 2025.2 | - |
| `requests` | 2.32.5 | 2.34.2 |
| `requests-oauthlib` | 2.0.0 | - |
| `rich` | 14.2.0 | 15.0.0 |
| `rpds-py` | 0.30.0 | 2026.9.1 |
| `rsa` | 4.9.1 | - |
| `salib` | 1.5.2 | 1.6.0 |
| `sbmlmath` | - | 0.4.1 |
| `sbmlode` | - | 0.3.0 |
| `sbmlsim` | 0.3.0 | 0.13.0 |
| `sbmlutils` | 0.9.6 | 0.17.0 |
| `scikit-learn` | 1.8.0 | 1.9.1 |
| `scipy` | 1.17.0 | 1.18.1 |
| `setproctitle` | 1.3.7 | - |
| `setuptools` | 80.9.0 | - |
| `stack-data` | 0.6.3 | - |
| `starlette` | 0.50.0 | - |
| `statsmodels` | 0.14.6 | - |
| `threadpoolctl` | 3.6.0 | 3.7.0 |
| `tomli` | - | 2.5.0 |
| `traitlets` | 5.14.3 | - |
| `typing-extensions` | 4.15.0 | 4.16.0 |
| `typing-inspection` | 0.4.2 | 0.4.4 |
| `typst` | 0.14.5 | 0.15.0 |
| `tzdata` | 2025.3 | 2026.5 |
| `urllib3` | 2.6.3 | 2.8.0 |
| `uvicorn` | 0.40.0 | - |
| `wcwidth` | 0.2.14 | - |
| `xarray` | 2025.12.0 | 2026.9.0 |
| `xlsxwriter` | 3.2.9 | - |
| `xmlschema` | 4.3.0 | - |
| `xmltodict` | 1.0.2 | 1.0.4 |
| `zensical` | - | 0.0.70 |

</details>

### Data

- Added: `dulaglutide/Terauchi2014`
- Removed: `dulaglutide/Teraruchi2014`
- Changed: `dulaglutide/Barrington2011a`, `dulaglutide/Blonde2015`, `dulaglutide/Chen2018`, `dulaglutide/Dungan2014`, `dulaglutide/Dungan2016`, `dulaglutide/FDAGBCM`, `dulaglutide/FDAGBCN`, `dulaglutide/FDAGBDO`, `dulaglutide/FDAGBDR`, `dulaglutide/Gao2024`, `dulaglutide/Gerstein2019`, `dulaglutide/Giorgino2015`, `dulaglutide/Grunberger2012`, `dulaglutide/Liu2025`, `dulaglutide/Morioka2024`, `dulaglutide/Nauck2014`, `dulaglutide/Pratley2018`, `dulaglutide/Umpierrez2011`, `dulaglutide/Umpierrez2014`, `dulaglutide/Wang2019`, `dulaglutide/Weinstock2015`, `dulaglutide/Wysham2014`, `dulaglutide/Xu2022`

### Analysis

#### Models

- `dulaglutide_body.xml`: added 10 species, 10 reactions, 31 parameters; removed 13 species, 17 reactions, 19 parameters; changed values `Ksc_dul` 0.000328489 → 0.000480963, `Mr_dul` 3314.6 → 59670, `k_fpg` 1 → 0.0003105
- `dulaglutide_body_flat.xml`: removed
- `dulaglutide_intestine.xml`: removed
- `dulaglutide_kidney.xml`: removed
- `dulaglutide_liver.xml`: removed

#### Experiments

- Added: `Barrington2011`, `Barrington2011a`, `Blonde2015`, `Chen2018`, `DoseDependencyExperiment`, `DulaglutideParameterScan`, `Dungan2014`, `Dungan2016`, `FDAGBCM`, `FDAGBCN`, `FDAGBDO`, `FDAGBDR`, `Gao2024`, `Gerstein2019`, `Giorgino2015`, `Grunberger2012`, `Liu2025`, `Morioka2024`, `Nauck2014`, `Pratley2018`, `Terauchi2014`, `Umpierrez2011`, `Umpierrez2014`, `Wang2019`, `Weinstock2015`, `Wysham2014`, `Xu2022`, `Zhang2023`
- Removed: `all`

#### Fits

- `PD`: `PD_20261019_103700__c0378`, no fit record in the previous release
- `PK`: `PK_20261018_102441__faa2d`, no fit record in the previous release

## Release notes for dulaglutide-model v0.7.2

We are pleased to release a new version of the dulaglutide-model including the 
following changes:

- zenodo integration

Your dulaglutide-model team

## Release notes for dulaglutide-model v0.7.1

We are pleased to release a new version of the dulaglutide-model including the 
following changes:

- initial model release

Your dulaglutide-model team

## Release notes for dulaglutide-model v0.7.0

We are pleased to release a new version of the dulaglutide-model including the 
following changes:

- initial model release

Your dulaglutide-model team

