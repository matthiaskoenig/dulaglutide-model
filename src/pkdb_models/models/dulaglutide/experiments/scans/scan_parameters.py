"""Parameter scans of the dulaglutide model.

The dose and the body weight are scanned after a single subcutaneous dose of
dulaglutide, followed for six weeks (about ten half-lives). The renal and
hepatic function are not scanned: the model has no renal or hepatic mechanism
of the elimination of dulaglutide (protein catabolism). The figures, charts of sbmlsim,
show the timecourses of the scans and the pharmacokinetic parameters of
dulaglutide (`dulaglutide_pk`).

In a run over the draws of the fitted parameters (`run_simulation
pkdb_models.models.dulaglutide --uncertainty`) every point of a scan is
simulated for every draw; the figures draw the median of the draws with the
band of their quantiles. The timecourses draw the bands of the reference and
of the two ends of a scan only, the bands of all points would hide the curves.
"""

from typing import ClassVar, Literal, TypedDict, override

import numpy as np
import pandas as pd
from sbmlsim import Q
from sbmlsim.engine import import_core
from sbmlsim.plot.chart import Chart, ChartAxis
from sbmlsim.result import ScanResult
from sbmlsim.result.scan import (
    point_band,
    point_timecourse,
    scan_dimensions,
    start_values,
)
from sbmlsim.simulation import Dimension, Scan, Simulation
from sbmlsim.units import Quantity

from pkdb_models.models.dulaglutide import MODEL
from pkdb_models.models.dulaglutide.dulaglutide_pk import summarize
from pkdb_models.models.dulaglutide.experiments.base_experiment import (
    DulaglutideSimulationExperiment,
)


class ScanSpec(TypedDict):
    """Definition of a single parameter scan."""

    parameter: str
    #: value of the reference simulation
    default: float
    range: np.ndarray
    scale: Literal["linear", "log"]
    colormap: str
    units: str
    label: str


class DulaglutideParameterScan(DulaglutideSimulationExperiment):
    """Scan the effect of parameters on pharmacokinetics."""

    #: pharmacokinetic parameters of the scans by simulation key, set by
    #: `charts()`
    pk_dfs: dict[str, pd.DataFrame]

    tend = 6 * 7 * 24 * 60  # 6 weeks [min]
    dose_dul = 1.5  # [mg]
    #: the quantiles of the bands of the draws of the fitted parameters
    quantiles = (0.05, 0.95)
    #: the opacity of the bands of the draws of the fitted parameters
    band_alpha = 0.15

    num_points = 10
    scan_map: ClassVar[dict[str, ScanSpec]] = {
        "dose_scan": {
            "parameter": "SCDOSE_dul",
            "default": 1.5,
            "range": np.array([0.1, 0.25, 0.5, 0.75, 1.5, 3.0, 4.5, 6.0, 12.0]),
            "scale": "log",
            "colormap": "seismic_r",
            "units": "mg",
            "label": "dulaglutide dose [mg]",
        },
        "bodyweight_scan": {
            "parameter": "BODYWEIGHT__BW0",
            "default": 75.0,
            "range": np.sort(np.append(np.linspace(50, 150, num=num_points), [75])),
            "scale": "linear",
            "colormap": "seismic_r",
            "units": "kg",
            "label": "bodyweight [kg]",
        },
    }

    @override
    def simulations(self) -> dict[str, Scan]:
        scans = {}

        for scan_key, scan_data in self.scan_map.items():
            scans[f"scan_{scan_key}"] = Scan(
                simulation=Simulation(
                    time_unit="min",
                    end=self.tend,
                    preinit_changes={
                        **self.default_changes(),
                        # the dose scan scans the dose itself
                        **(
                            {}
                            if scan_key == "dose_scan"
                            else {"SCDOSE_dul": Q(self.dose_dul, "mg")}
                        ),
                    },
                ),
                dimensions=[
                    Dimension(
                        "dim_scan",
                        values={
                            scan_data["parameter"]: Q(
                                scan_data["range"], scan_data["units"]
                            )
                        },
                    ),
                ],
            )

        return scans

    def _across(self) -> str | None:
        """Get the dimension of the draws of the fitted parameters, `None` without."""
        return None if self.uncertainty is None else self.uncertainty.id

    def _scanned(self, res: ScanResult, parameter_id: str) -> Quantity:
        """Get the values of the scanned parameter at the points of the scan."""
        values = start_values(res, parameter_id)
        across = self._across()
        if across is not None:
            values = values.isel({across: 0})
        return Q(values.values, res.units[parameter_id])

    @override
    def charts(self) -> dict[str, Chart]:
        """Get the figures of the scans, charts of sbmlsim."""
        # calculate pharmacokinetic parameters
        self.pk_dfs = self.calculate_dulaglutide_pk()

        return {
            **self.charts_timecourses(),
            **self.charts_pharmacokinetics(),
        }

    def charts_timecourses(self) -> dict[str, Chart]:
        """Timecourses of the plasma concentration and the mass balance in the scans."""
        sids = [
            "Carm_dul",
            "Asc_dul",
        ]

        figures = {}

        for scan_key, scan_data in self.scan_map.items():
            values = scan_data["range"]
            rmin, rmax = float(values[0]), float(values[-1])

            chart = Chart(
                6 * 72 * len(sids),
                6 * 72,
                title=f"Scan {scan_data['label']}",
                columns=len(sids),
                fonts={
                    "title": self.suptitle_font_size,
                    "title_weight": "normal",
                    "label": self.font["size"],
                    "label_weight": self.font["weight"],
                    "tick": self.tick_font_size,
                    "legend": 10,
                },
            )

            res = self.results[f"task_scan_{scan_key}"]
            units = res.units
            across = self._across()
            scandim = scan_dimensions(res, across)[0]
            par_vec = self._scanned(res, scan_data["parameter"])
            time_unit = "day"
            # red lower values, blue higher values, the reference black
            colors = [
                "black" if np.isclose(scan_data["default"], par) else color
                for par, color in zip(
                    par_vec.magnitude,
                    import_core().color_scale(
                        scan_data["colormap"],
                        rmin,
                        rmax,
                        [float(v) for v in par_vec.magnitude],
                        log=scan_data["scale"] == "log",
                    ),
                    strict=True,
                )
            ]

            for kcol, sid in enumerate(sids):
                plot = chart.plot(
                    0,
                    kcol,
                    x=ChartAxis(label=f"{self.label_time} [{time_unit}]"),
                    y=ChartAxis(label=f"{self.labels[sid]} [{self.units[sid]}]"),
                    legend=kcol == 0,
                )
                default = None

                for k_par, par in enumerate(par_vec):
                    band = None
                    with_band = k_par in (0, len(par_vec.magnitude) - 1) or np.isclose(
                        scan_data["default"], par.magnitude
                    )
                    if across is None:
                        time, values = point_timecourse(res, sid, **{scandim: k_par})
                    else:
                        time, lower, values, upper = point_band(
                            res,
                            sid,
                            across=across,
                            quantiles=self.quantiles,
                            **{scandim: k_par},
                        )
                        if with_band:
                            band = (
                                Q(lower, units[sid]).to(self.units[sid]).magnitude,
                                Q(upper, units[sid]).to(self.units[sid]).magnitude,
                            )
                    t_vec = Q(time, units["time"]).to(time_unit).magnitude
                    c_vec = Q(values, units[sid]).to(self.units[sid]).magnitude
                    if np.isclose(scan_data["default"], par.magnitude):
                        default = (t_vec, c_vec)

                    if band is not None:
                        plot.band(
                            t_vec,
                            *band,
                            color=colors[k_par],
                            fill_opacity=self.band_alpha,
                            line="none",
                        )
                    plot.curve(
                        t_vec,
                        c_vec,
                        color=colors[k_par],
                        width=2.0,
                        label=f"{par.m:.2f}",
                    )

                # plot the reference line in black on top
                if default is not None:
                    plot.curve(*default, color="black", width=2.0)

            figures[f"timecourse__{scan_key}"] = chart

        return figures

    def charts_pharmacokinetics(self) -> dict[str, Chart]:
        """Pharmacokinetic parameters depending on the scanned parameters."""
        figures = {}

        parameters_info = [
            ("dulaglutide", "auc_inf_obs"),
            ("dulaglutide", "cmax"),
            ("dulaglutide", "thalf"),
            ("dulaglutide", "cl_f"),
        ]

        for scan_key, scan_data in self.scan_map.items():
            chart = Chart(
                6 * 72 * len(parameters_info),
                6 * 72,
                title=f"Pharmacokinetics {scan_data['label']}",
                columns=len(parameters_info),
                fonts={
                    "title": self.suptitle_font_size,
                    "title_weight": "normal",
                    "label": self.scan_font["size"],
                    "label_weight": self.scan_font["weight"],
                    "tick": 10,
                    "legend": 10,
                },
            )

            sim_key = f"scan_{scan_key}"
            res = self.results[f"task_{sim_key}"]
            # the scanned parameter
            x = self._scanned(res, scan_data["parameter"]).magnitude

            for k, (substance, pk_key) in enumerate(parameters_info):
                df = self.pk_dfs[sim_key]
                df = df[df.substance == substance]  # get PK for substance
                unit = df[f"{pk_key}_unit"].values[0]
                band = None
                if self._across() is None:
                    y = Q(df[pk_key].to_numpy(), unit).to(self.pk_units[pk_key])
                    top = float(np.nanmax(y.magnitude))
                else:
                    stats = summarize(df, pk_key, self.quantiles)
                    y = Q(stats["median"].to_numpy(), unit).to(self.pk_units[pk_key])
                    band = tuple(
                        Q(stats[column].to_numpy(), unit)
                        .to(self.pk_units[pk_key])
                        .magnitude
                        for column in ("lower", "upper")
                    )
                    top = max(float(np.nanmax(band[1])), float(np.nanmax(y.magnitude)))

                plot = chart.plot(
                    0,
                    k,
                    x=ChartAxis(label=scan_data["label"], scale=scan_data["scale"]),
                    y=ChartAxis(
                        label=f"{self.pk_labels[pk_key]} ({substance}) "
                        f"[{self.pk_units[pk_key]}]",
                        min=0.0,
                        max=1.1 * top,
                    ),
                )
                plot.rule(
                    scan_data["default"],
                    orientation="vertical",
                    color="grey",
                    line="dashed",
                    width=1.5,
                )
                if band is not None:
                    plot.band(
                        x,
                        *band,
                        color="tab:blue",
                        fill_opacity=self.band_alpha,
                        line="none",
                    )
                plot.curve(
                    x,
                    y.magnitude,
                    marker="circle",
                    color="black",
                    width=1.5,
                    marker_edge="black",
                    marker_fill="tab:blue",
                    size=10.0,
                    label=f"{pk_key} {substance}",
                )

            figures[f"pk_{scan_key}"] = chart

        return figures


if __name__ == "__main__":
    MODEL.run_experiments(
        DulaglutideParameterScan, output_dir=DulaglutideParameterScan.__name__
    )
