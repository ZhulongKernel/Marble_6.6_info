import argparse
from pathlib import Path
import runpy
import sys

here = Path(__file__).resolve().parent
r31 = here.parent / "r31-group-e"
sys.path.insert(0, str(r31))
previous = runpy.run_path(str(r31 / "verify-release.py"))
old = previous["OLD"]
verify = old["verify"]
verify.__globals__["CODE"] = (*old["CODE"], "module_deps.py")
verify.__globals__["check_fixes"] = previous["check_staged"]
verify(argparse.Namespace(base=previous["ANALYSIS"], package=here/"Marble-r31-Group-E-AutoDeps-offline.zip",
                          output=here/sys.argv[1], scratch=Path("/var/tmp"),
                          installer_fixture=previous["SUITE"]/"verify-installer.py", rollback_to=None, variant=None,
                          disabled_source_fixture=False, hypert_clean=None, os2_images=None,
                          hypert_capture=None, overwrite_from=None))

