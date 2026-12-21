"""Scatter plots of the baseline values and their change under dulaglutide."""

from pathlib import Path

import numpy as np
import pandas as pd
from pymetadata.console import console
from sbmlsim.engine import import_core
from sbmlsim.plot.chart import Chart, ChartAxis, ChartPlot

from pkdb_models.models.dulaglutide.baseline_viz.fit_curves import (
    fit_weighted_linear_regression,
    linear_func,
    linear_func_intercept,
    saturation_func,
)

AXIS_LABELS = {
    "fpg_init": "Initial FPG",
    "fpg_low": "Lowest FPG",
    "fpg_delta": "Change in FPG",
    "hba1c_init": "Initial HbA1c",
    "hba1c_low": "Lowest HbA1c",
    "hba1c_delta": "Change in HbA1c",
    "bw_init": "Initial bodyweight",
    "bw_low": "Lowest bodyweight",
    "bw_delta": "Change in bodyweight",
    "dose_mg": "Dose",
}

UNITS = {
    "HBA1C__fpg": "mM",
    "HBA1C__hba1c": "%",
    "bw": "kg",
    "dose_mg": "mg",
}


def _label_with_unit(var: str) -> str:
    label = AXIS_LABELS.get(var, var)
    unit = UNITS.get(var) or UNITS.get(var.split("_")[0])
    return f"{label} ({unit})" if unit else label


MARKERS = {"T2DM": "circle", "Healthy": "square"}

AXIS_LIMITS = {
    "fpg_delta": (-5, 1),
    "hba1c_delta": (-2.5, 0.5),
    "bw_delta": (-5, 2),
}

# marker area (points^2) mapped to sample size n
MARKER_SIZE_RANGE = (20, 300)

#: the colormap of the doses and the dose of its upper end [mg]; a higher dose
#: has the color of the upper end
DOSE_COLORMAP = "viridis"
DOSE_MAX = 2.00

#: the margins of an axis without limits, a share of its data range on each
#: side
MARGIN = 0.05


def n_to_size(n: float, n_min: float, n_max: float) -> float:
    """Sqrt-scale sample size n to marker area so visual area ~ n."""
    frac = (np.sqrt(n) - np.sqrt(n_min)) / (np.sqrt(n_max) - np.sqrt(n_min))
    return MARKER_SIZE_RANGE[0] + frac * (MARKER_SIZE_RANGE[1] - MARKER_SIZE_RANGE[0])


def _prepare_pair_df(
    df: pd.DataFrame, x: str, y: str, error_key: str = "sd"
) -> pd.DataFrame:
    if x == "dose_mg" or y == "dose_mg":
        df = df[
            [
                "study",
                "sid",
                "intervention",
                "health",
                "n",
                x,
                f"{x}_{error_key}",
                y,
                f"{y}_{error_key}",
            ]
        ]
    else:
        df = df[
            [
                "study",
                "sid",
                "intervention",
                "health",
                "n",
                "dose_mg",
                x,
                f"{x}_{error_key}",
                y,
                f"{y}_{error_key}",
            ]
        ]
    return df.dropna(subset=[x, y]).reset_index(drop=True)


def _same_endpoint(x: str, y: str) -> bool:
    """Get whether x and y are values of one endpoint, none of them a change."""
    return (
        x.split("_")[0] == y.split("_")[0]
        and x.split("_")[1] != "delta"
        and y.split("_")[1] != "delta"
    )


def _range(values: pd.Series, errors: pd.Series) -> tuple[float, float]:
    """Get the range of values with their errors."""
    errors = pd.to_numeric(errors, errors="coerce").fillna(0.0)
    values = pd.to_numeric(values, errors="coerce")
    return float((values - errors).min()), float((values + errors).max())


def _with_margins(low: float, high: float) -> tuple[float, float]:
    """Get the limits of an axis of a range with the margins."""
    margin = MARGIN * (high - low) if high > low else 0.5
    return low - margin, high + margin


def axis_limits(
    df: pd.DataFrame, x: str, y: str, error_key: str
) -> tuple[tuple[float, float], tuple[float, float]]:
    """Get the limits of the axes of a scatter of y against x.

    The limits of `AXIS_LIMITS`, for the values of one endpoint the range of
    both with 0.5 on each side, else the range of the values with their errors
    and the margins.
    """
    limits = {
        name: _with_margins(*_range(df[name], df[f"{name}_{error_key}"]))
        for name in (x, y)
    }
    if _same_endpoint(x, y):
        all_vals = pd.concat([df[x], df[y]])
        lim = (float(all_vals.min()) - 0.5, float(all_vals.max()) + 0.5)
        limits = {x: lim, y: lim}
    for name in (x, y):
        if name in AXIS_LIMITS:
            limits[name] = AXIS_LIMITS[name]
    return limits[x], limits[y]


def dose_color(dose: float, low: float) -> str | None:
    """Get the color of a dose: grey for placebo, `None` for an unknown dose."""
    if dose == 0:
        return "grey"
    if not np.isfinite(dose):
        return None
    (color,) = import_core().color_scale(
        DOSE_COLORMAP, low, DOSE_MAX, [min(float(dose), DOSE_MAX)]
    )
    return color


def scatter_on_ax(
    plot: ChartPlot,
    df: pd.DataFrame,
    x: str,
    y: str,
    low: float,
    n_min: float,
    n_max: float,
    error_key: str,
    per_pixel: tuple[float, float] | None = None,
) -> None:
    """Draw the scatter of y against x into a plot, colored by dose and sized by n.

    Args:
        plot: the plot of a chart.
        df: the pairs of the values.
        x: the variable of the x axis.
        y: the variable of the y axis.
        low: the lowest dose above zero, the lower end of the colors.
        n_min: the smallest count, the smallest marker.
        n_max: the largest count, the largest marker.
        error_key: the column suffix of the errors.
        per_pixel: the units of x and y in a pixel of the plot, which places
            the study and the intervention right above every point; `None` for
            no annotation.
    """
    # zero lines only make sense as a reference when zero is a meaningful value
    # for that axis (dose=0 is placebo, delta=0 is no change); baseline values
    # (e.g. fpg_init, hba1c_init) are never near zero, so skip them there and
    # let the axes frame the actual data range instead.
    if x == "dose_mg" or x.endswith("_delta"):
        plot.rule(0, orientation="vertical", color="black", line="dashed", width=1)
    if y == "dose_mg" or y.endswith("_delta"):
        plot.rule(0, color="black", line="dashed", width=1)

    if _same_endpoint(x, y):
        all_vals = pd.concat([df[x], df[y]])
        lim = [float(all_vals.min()) - 0.5, float(all_vals.max()) + 0.5]
        plot.curve(lim, lim, color="black", line="dashed", width=1, opacity=0.6)

    colors = [dose_color(dose, low) for dose in df["dose_mg"]]
    # the error bars below the markers; an unknown dose has no color, its
    # error bars are not drawn
    for (_, row), color in zip(df.iterrows(), colors, strict=True):
        xerr = row[f"{x}_{error_key}"] if pd.notna(row[f"{x}_{error_key}"]) else None
        yerr = row[f"{y}_{error_key}"] if pd.notna(row[f"{y}_{error_key}"]) else None
        if color is not None and (xerr is not None or yerr is not None):
            plot.curve(
                [row[x]],
                [row[y]],
                xerr=None if xerr is None else [xerr],
                yerr=None if yerr is None else [yerr],
                line="none",
                color=color,
                error_width=0.8,
                error_cap=3,
            )
    for (_, row), color in zip(df.iterrows(), colors, strict=True):
        plot.curve(
            [row[x]],
            [row[y]],
            line="none",
            marker=MARKERS[row["health"]],
            size=float(np.sqrt(n_to_size(row["n"], n_min, n_max))),
            color="black" if color is None else color,
            marker_fill="none" if color is None else color,
            marker_edge="black",
            marker_edge_width=0.5,
        )
        if per_pixel is not None:
            # 3 pixels right of and above the point, the two lines of 5.5
            # pixels from their start and their bottom
            plot.text(
                row[x] + 3 * per_pixel[0],
                row[y] + (3 + 1.2 * 5.5) * per_pixel[1],
                f"{row['study']}\n({row['intervention']})",
                size=5.5,
                color="black",
            )


def dose_range(df: pd.DataFrame) -> tuple[float, float]:
    """Get the doses of the color scale: the lowest dose above zero up to 2 mg."""
    nonzero_doses = [d for d in df["dose_mg"].unique() if d > 0]
    return float(min(nonzero_doses)), DOSE_MAX


def dose_colorbar(
    plot: ChartPlot,
    low: float,
    length: float | None = None,
    rows: int | None = None,
) -> None:
    """Add the color bar of the doses right of a plot.

    A dose above 2 mg has the color of 2 mg, the triangle at the upper end
    (`extend="max"`); the bar spans `rows` rows of the grid from the row of
    the plot.
    """
    ticks = [t for t in np.arange(0.25, DOSE_MAX + 0.01, 0.25) if t >= low]
    plot.colorbar(
        DOSE_COLORMAP,
        low,
        DOSE_MAX,
        label="Dulaglutide dose (mg)",
        ticks=ticks,
        tick_labels=[f"{t:.2f}" for t in ticks],
        length=length,
        extend="max",
        rows=rows,
    )


def plot_scatter(
    df: pd.DataFrame,
    output_dir: Path,
    x: str,
    y: str,
    error_key: str = "sd",
    weighted_fit: bool = False,
    fit_intercept: bool = False,
) -> Chart:
    """Scatter: initial FPG (x) vs lowest FPG achieved (y).

    Parameters
    ----------
    df: pd.DataFrame
        pandas DataFrame generated from data_preprocessing.py
    x, y: str ("fpg_init", "fpg_low", "hba1c_init", "hba1c_low", "bw_init", "bw_low")
        string argument that indicates each axis data type
    weighted_fit: bool
        if True, fit and draw a weighted linear regression of `y` ~ `x`
        (see fit_curves.fit_weighted_linear_regression)
    fit_intercept: bool
        if True, fit y = m*x + c (with intercept c). If False (default),
        fit the zero-intercept model y = m*x. Only used when weighted_fit=True.

    Returns:
    -------
    The figure, a chart of sbmlsim, which is written to
    `<x>_vs_<y>_scatter.svg` of the output directory.
    """
    n_min, n_max = df["n"].min(), df["n"].max()

    fit = None
    if weighted_fit:
        fit = fit_weighted_linear_regression(df, x, y, fit_intercept=fit_intercept)
        m, m_se = fit.params[0], fit.bse[0]
        if fit_intercept:
            c, c_se = fit.params[1], fit.bse[1]
            console.print(
                f"[weighted fit] {y} = {m:.4g} (+/- {m_se:.4g}) * {x} "
                f"+ {c:.4g} (+/- {c_se:.4g})   (tau^2 = {fit.tau2:.4g})"
            )
        else:
            console.print(
                f"[weighted fit] {y} = {m:.4g} (+/- {m_se:.4g}) * {x}   "
                f"(tau^2 = {fit.tau2:.4g})"
            )

    df = _prepare_pair_df(df, x, y, error_key=error_key)
    console.print(df.to_string())

    low, _ = dose_range(df)
    xlim, ylim = axis_limits(df, x, y, error_key)
    width, height = 11 * 72, 9 * 72
    chart = Chart(
        width,
        height,
        fonts={
            "label": 12,
            "label_weight": "bold",
            "tick": 10,
            "legend": 10,
            "colorbar_label": 11,
        },
    )
    plot = chart.plot(
        x=ChartAxis(label=_label_with_unit(x), min=xlim[0], max=xlim[1]),
        y=ChartAxis(label=_label_with_unit(y), min=ylim[0], max=ylim[1]),
        legend_loc="upper left",
    )
    # the health of the studies and the fit in the legend
    for health, marker in MARKERS.items():
        plot.curve(
            [],
            [],
            line="none",
            marker=marker,
            size=9.0,
            color="gray",
            marker_edge="black",
            label=health,
        )
    # the panel takes about 0.8 of the width (the color bar the rest) and 0.9
    # of the height
    per_pixel = (
        (xlim[1] - xlim[0]) / (0.8 * width),
        (ylim[1] - ylim[0]) / (0.9 * height),
    )
    scatter_on_ax(plot, df, x, y, low, n_min, n_max, error_key, per_pixel)

    if fit is not None:
        xeval = np.linspace(df[x].min(), df[x].max(), 100)
        fit_func = linear_func_intercept if fit_intercept else linear_func
        yeval = fit_func(xeval, *fit.params)
        plot.curve(xeval, yeval, color="tab:red", width=2, label="weighted fit")

    # Colorbar for dose
    dose_colorbar(plot, low)

    out_path = output_dir / f"{x}_vs_{y}_scatter.svg"
    chart.save(out_path)
    print(f"Saved: {out_path}")
    return chart


def plot_scatter_grid(
    df: pd.DataFrame,
    output_dir: Path,
    pairs: list[tuple[str, str]],
    ncols: int = 3,
    filename: str = "scatter_grid.svg",
    dose_fits: dict[str, np.ndarray] | None = None,
    weighted_dose_fits: dict[str, np.ndarray] | None = None,
    delta_fits: dict[tuple[str, str], np.ndarray] | None = None,
    weighted_delta_fits: dict[tuple[str, str], np.ndarray] | None = None,
    error_key: str = "sd",
) -> Chart:
    """Lay out multiple (x, y) scatter panels on a shared figure.

    Parameters
    ----------
    df: pd.DataFrame
        pandas DataFrame generated from data_preprocessing.py
    pairs: list of (x, y) tuples
        panels are placed row-major into a grid with `ncols` columns,
        e.g. for a 2x3 grid pass the first 3 pairs for row 1 and the
        next 3 for row 2
    dose_fits: dict mapping a y-variable (e.g. "fpg_delta") to the (v, k)
        popt from fit_curves.fit_dose_dependency; drawn as a saturation
        curve on any panel with x == "dose_mg"
    weighted_dose_fits: dict mapping of dose_fits with weighted regression
    delta_fits: dict mapping an (x, y) pair (e.g. ("fpg_delta", "hba1c_delta"))
        to the (m,) popt from fit_curves.fit_linear_dependency; drawn as a
        zero-intercept regression line on the matching panel
    weighted_delta_fits: dict mapping of delta_fits with weighted regression

    Returns:
    -------
    The figure, a chart of sbmlsim, which is written to `filename` of the
    output directory; the color bar of the doses is right of the grid.
    """
    nrows = -(-len(pairs) // ncols)  # ceil div
    low, _ = dose_range(df)
    n_min, n_max = df["n"].min(), df["n"].max()

    chart = Chart(
        6 * 72 * ncols,
        5.5 * 72 * nrows,
        rows=nrows,
        columns=ncols,
        fonts={
            "label": 12,
            "label_weight": "bold",
            "tick": 10,
            "legend": 9,
            "colorbar_label": 11,
        },
    )

    for idx, (x, y) in enumerate(pairs):
        pair_df = _prepare_pair_df(df, x, y, error_key=error_key)
        xlim, ylim = (
            AXIS_LIMITS.get(x, (None, None)),
            AXIS_LIMITS.get(y, (None, None)),
        )
        if _same_endpoint(x, y):
            xlim, ylim = axis_limits(pair_df, x, y, error_key)
        plot = chart.plot(
            idx // ncols,
            idx % ncols,
            x=ChartAxis(label=_label_with_unit(x), min=xlim[0], max=xlim[1]),
            y=ChartAxis(label=_label_with_unit(y), min=ylim[0], max=ylim[1]),
            legend_loc="lower left",
        )
        # scatter plot
        scatter_on_ax(plot, pair_df, x, y, low, n_min, n_max, error_key)

        fits: list[tuple[np.ndarray, str, str]] = []
        if x == "dose_mg" and (dose_fits or weighted_dose_fits):
            xeval = np.linspace(0, pair_df[x].max(), 100)
            if dose_fits and y in dose_fits:
                fits.append((saturation_func(xeval, *dose_fits[y]), "black", "fit"))
            if weighted_dose_fits and y in weighted_dose_fits:
                fits.append(
                    (
                        saturation_func(xeval, *weighted_dose_fits[y]),
                        "tab:red",
                        "weighted fit",
                    )
                )
        elif (delta_fits and (x, y) in delta_fits) or (
            weighted_delta_fits and (x, y) in weighted_delta_fits
        ):
            xmin = min(0, pair_df[x].min())
            xmax = max(0, pair_df[x].max())
            xeval = np.linspace(xmin, xmax, 100)
            if delta_fits and (x, y) in delta_fits:
                fits.append((linear_func(xeval, *delta_fits[(x, y)]), "black", "fit"))
            if weighted_delta_fits and (x, y) in weighted_delta_fits:
                fits.append(
                    (
                        linear_func(xeval, *weighted_delta_fits[(x, y)]),
                        "tab:red",
                        "weighted fit",
                    )
                )
        for yeval, color, label in fits:
            plot.curve(xeval, yeval, color=color, width=2, label=label)
        if idx == ncols - 1:
            # right of the panels of all rows, 0.8 of their height
            dose_colorbar(plot, low, length=0.8, rows=nrows)

    out_path = output_dir / filename
    chart.save(out_path)
    print(f"Saved: {out_path}")
    return chart


def save_fpg_change_table(df: pd.DataFrame, output_dir: Path) -> None:
    """Print and save FPG change table (init - lowest) per study/dosage."""
    table = df[
        ["study", "intervention", "health", "dose_mg", "fpg_init", "fpg_low"]
    ].copy()
    table["HBA1C__fpg_change"] = (table["fpg_low"] - table["fpg_init"]).round(2)
    table["fpg_init"] = table["fpg_init"].round(2)
    table["fpg_low"] = table["fpg_low"].round(2)
    table = table.sort_values(["dose_mg", "study", "intervention"]).reset_index(
        drop=True
    )

    table.columns = [
        "Study",
        "Intervention",
        "Health",
        "Dose (mg)",
        "Initial FPG (mM)",
        "FPG lowest (mM)",
        "ΔFPG (mM)",
    ]

    print("\n=== FPG change from baseline (initial - lowest) ===")
    print(table.to_string(index=False))

    csv_path = output_dir / "HBA1C__fpg_change.csv"
    table.to_csv(csv_path, index=False)
    print(f"\nSaved: {csv_path}")


if __name__ == "__main__":
    from pkdb_models.models.dulaglutide.baseline_viz.data_preprocessing import (
        build_dataset,
    )
    from pkdb_models.models.dulaglutide.baseline_viz.fit_curves import (
        fit_dose_dependency,
        fit_linear_regression,
        fit_weighted_linear_regression,
        fit_weighted_pd_dose_dependency_function,
    )

    output_dir = Path(__file__).parent / "figures"
    output_dir.mkdir(parents=True, exist_ok=True)
    df = build_dataset()

    # filter dulaglutide and placebo intervention
    mask_dose = df["intervention"].str.startswith(("DUL", "PLAC"))
    df = df[mask_dose]

    # add dose_mg
    df["dose_mg_sd"] = pd.NA
    df["dose_mg_se"] = pd.NA

    error_key = "se"

    # plot_scatter(df, output_dir, y="hba1c_delta", x="fpg_delta", error_key=error_key)
    plot_scatter(df, output_dir, y="bw_delta", x="fpg_delta", error_key=error_key)
    plot_scatter(df, output_dir, y="bw_low", x="fpg_low", error_key=error_key)
    plot_scatter(df, output_dir, y="bw_delta", x="fpg_low", error_key=error_key)
    plot_scatter(df, output_dir, y="fpg_delta", x="fpg_init", error_key=error_key)

    # dose dependency
    plot_scatter(df, output_dir, y="fpg_delta", x="dose_mg", error_key=error_key)
    plot_scatter(df, output_dir, y="hba1c_delta", x="dose_mg", error_key=error_key)
    plot_scatter(df, output_dir, y="bw_delta", x="dose_mg", error_key=error_key)

    dose_fits = {
        "fpg_delta": fit_dose_dependency(df, "HBA1C__fpg"),
        "hba1c_delta": fit_dose_dependency(df, "HBA1C__hba1c"),
        "bw_delta": fit_dose_dependency(df, "bw"),
    }

    weighted_dose_fits = {
        "fpg_delta": fit_weighted_pd_dose_dependency_function(df, "HBA1C__fpg").params,
        "hba1c_delta": fit_weighted_pd_dose_dependency_function(
            df, "HBA1C__hba1c"
        ).params,
        "bw_delta": fit_weighted_pd_dose_dependency_function(df, "bw").params,
    }

    delta_fits = {
        ("fpg_delta", "hba1c_delta"): fit_linear_regression(
            df, "fpg_delta", "hba1c_delta"
        ),
        ("fpg_delta", "bw_delta"): fit_linear_regression(df, "fpg_delta", "bw_delta"),
        ("hba1c_delta", "bw_delta"): fit_linear_regression(
            df, "hba1c_delta", "bw_delta"
        ),
    }

    weighted_delta_fits = {
        ("fpg_delta", "hba1c_delta"): fit_weighted_linear_regression(
            df, "fpg_delta", "hba1c_delta"
        ).params,
        ("fpg_delta", "bw_delta"): fit_weighted_linear_regression(
            df, "fpg_delta", "bw_delta"
        ).params,
        ("hba1c_delta", "bw_delta"): fit_weighted_linear_regression(
            df, "hba1c_delta", "bw_delta"
        ).params,
    }

    plot_scatter_grid(
        df,
        output_dir,
        pairs=[
            # row 1: dose dependency
            ("dose_mg", "fpg_delta"),
            ("dose_mg", "hba1c_delta"),
            ("dose_mg", "bw_delta"),
            # row 2: cross-endpoint deltas
            ("fpg_delta", "hba1c_delta"),
            ("fpg_delta", "bw_delta"),
            ("hba1c_delta", "bw_delta"),
        ],
        ncols=3,
        filename="delta_scatter_grid.svg",
        dose_fits=dose_fits,
        weighted_dose_fits=weighted_dose_fits,
        delta_fits=delta_fits,
        weighted_delta_fits=weighted_delta_fits,
        error_key=error_key,
    )

    plot_scatter(
        df,
        output_dir,
        y="fpg_init",
        x="hba1c_init",
        error_key=error_key,
        weighted_fit=True,
        fit_intercept=True,
    )
