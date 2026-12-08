"""Run the existing boot collector with lockscreen and storage event filters."""
from importlib.machinery import SourceFileLoader
from importlib.util import module_from_spec, spec_from_loader
from pathlib import Path
import re


here = Path(__file__).resolve().parent
original = here.parents[1] / "tee-listener-fix/session128-diag/capture-next-boot.py"
loader = SourceFileLoader("boot_capture", str(original))
spec = spec_from_loader(loader.name, loader)
capture = module_from_spec(spec)
loader.exec_module(capture)
capture.FOCUS = re.compile(
    capture.FOCUS.pattern + r"|LockSettingsService|SyntheticPassword|GateKeeper|"
    r"Weaver|unlockUser|vold|AndroidRuntime.*Drm|errno.?=.?25|vintf", re.I
)
capture.main()
