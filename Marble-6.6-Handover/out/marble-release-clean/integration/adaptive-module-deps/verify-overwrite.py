"""Run the published Group E overwrite replay against the dependency-aware ZIP."""
from pathlib import Path
import runpy
import sys

here = Path(__file__).resolve().parent
release = here.parent / "r31-group-e"
sys.path.insert(0, str(release))
replay = runpy.run_path(str(release / "verify-installed-e.py"))["replay"]
environment = replay.__globals__
environment["HERE"] = here
environment["OUT"] = here / "Marble-r31-Group-E-AutoDeps-offline.zip"
environment["PARTS"]["CODE"] = (*environment["PARTS"]["CODE"], "module_deps.py")
replay()
