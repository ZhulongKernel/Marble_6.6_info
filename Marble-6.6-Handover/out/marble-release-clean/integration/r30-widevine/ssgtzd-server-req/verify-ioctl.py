"""Pin the SERVER_REQ layout in the exact two libraries used by the control."""
from importlib.machinery import SourceFileLoader
from importlib.util import module_from_spec, spec_from_loader
import json
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
spec = spec_from_loader("control", SourceFileLoader("control", str(HERE / "assemble-control.py")))
control = module_from_spec(spec)
spec.loader.exec_module(control)
with TemporaryDirectory(prefix="marble-ssgtzd-ioctl-") as tmp, ZipFile(control.PACKAGE) as zip, \
        ZipFile(zip.open("components.zip")) as components:
    manifest = json.loads(zip.read("widevine-vendor.json"))["ssgtzd"]
    stock = control.extract(control.ANALYSIS / "stock/vendor.img", "lib64/" + control.MINK)
    native = components.read("files/" + manifest["provider"])
    for name, data, upper in ((control.MINK, stock, "c004"), (control.MINK_NATIVE, native, "c010")):
        lib = Path(tmp) / name
        lib.write_bytes(data)
        lines = subprocess.check_output(["llvm-objdump", "-d", lib], text=True).splitlines()
        sites = []
        for pos, line in enumerate(lines):
            if "ioctl@plt>" not in line or not re.search(r"\bbl\b", line):
                continue
            context = "\n".join(lines[max(0, pos - 12):pos + 1])
            if re.search(r"mov\s+w1, #0x9803\b", context) and re.search(
                    rf"movk\s+w1, #0x{upper}, lsl #16\b", context):
                sites.append(context)
        if not sites:
            raise AssertionError(f"SERVER_REQ call site not found in {name}")
        print(f"PASS {name} SERVER_REQ=0x{upper}9803, bytes={int(upper, 16) & 0x3fff}")
        print(sites[0])
