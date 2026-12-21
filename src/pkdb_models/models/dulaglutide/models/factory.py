"""Liraglutide model factory.

Builds the model of the definition with the PBPK library and writes its files
and the COMBINE archive (`pkpdsim.pbpk.create_archive`): the comp model, the
flattened model which is simulated, the ODEs and the antimony of the flat
model, the figure of the model and the license texts. The HbA1c model and the
body weight model of the package are PD components of the definition and are
built with it.
"""

from pathlib import Path
from typing import Any

from pkpdsim.pbpk import create_archive

from pkdb_models.models.dulaglutide import MODEL_BASE_PATH
from pkdb_models.models.dulaglutide.models.definition import DEFINITION


def create_dulaglutide_models(model_output_dir: Path) -> dict[str, dict[str, Any]]:
    """Build the dulaglutide model.

    Args:
        model_output_dir: the folder the models are written into.

    Returns:
        The results of the build by model id, as `create_archive` returns them.
    """
    return create_archive(
        DEFINITION,
        model_output_dir,
        model="dulaglutide",
        copyright="2023-2026 Matthias König",
        readme=MODEL_BASE_PATH.parent / "README.md",
    )


if __name__ == "__main__":
    create_dulaglutide_models(MODEL_BASE_PATH)
