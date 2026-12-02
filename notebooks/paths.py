"""Single place where the notebooks and scripts find their data.

    from paths import SOURCE, PRODUCED, DATABASE, chapter, out

  * inputs: database/csv/ (the Zenon database) and data/ (external data and hand annotations)
  * outputs: outputs/, or the folder named in the environment variable THESIS_OUT
    (use it for a test run that must not overwrite outputs/)
"""
import os
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent          # repository root
SOURCE = ROOT / 'data'
DATABASE = ROOT / 'database' / 'csv'
PRODUCED = Path(os.environ.get('THESIS_OUT', ROOT / 'outputs'))


def chapter(n):
    """(input folder, output folder) of chapter n, e.g. chapter(6)."""
    name = 'chapter%02d' % n
    return SOURCE / name, PRODUCED / name


def out(path):
    """Make sure the folder of an output file exists, and return the path."""
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    return path
