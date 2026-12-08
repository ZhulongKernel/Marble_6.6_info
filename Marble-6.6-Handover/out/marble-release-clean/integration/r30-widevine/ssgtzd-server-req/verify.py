"""Use the existing HyperT staging and AVB tests for the ssgtzd control."""
from importlib.machinery import SourceFileLoader
from importlib.util import module_from_spec, spec_from_loader
import json
from pathlib import Path
import runpy
import sys
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
spec = spec_from_loader("control", SourceFileLoader("control", str(HERE / "assemble-control.py")))
control = module_from_spec(spec)
spec.loader.exec_module(control)
suite = runpy.run_path(str(HERE.parent / "verify.py"))
verify = suite["verify"]
baseline_checks = suite["check_fixes"]
QSEE = "lib/modules/qseecom_dlkm.ko"
WATCHDOG = "lib/modules/qcom_wdt_core.ko"


def check_candidate(base, source_vendor, images, package):
    baseline_checks(base, source_vendor, images, package)
    vendor = images / "vendor.img"
    if not vendor.exists():
        vendor = source_vendor
    stage = next(path / "stage" for path in images.parents
                 if (path / "stage/image_layout.py").is_file())
    sys.path.insert(0, str(stage))
    try:
        from image_layout import parse_cpio, raw_cpio, vendor_parts
    finally:
        sys.path.pop(0)
    with ZipFile(package) as archive:
        widevine = json.loads(archive.read("widevine-vendor.json"))
        manifest = json.loads(archive.read("overwrite.json"))
    expected = widevine["ssgtzd"]
    assert control.sha(control.extract(vendor, control.SERVICE)) == expected["new"]
    assert control.sha(control.extract(vendor, control.NATIVE_PATH)) == expected["provider"]
    assert control.sha(control.extract(vendor, "lib64/" + control.MINK)) == widevine["mink"]
    for member in (QSEE, WATCHDOG):
        assert control.sha(control.extract(images / "vendor_dlkm.img", member)) == manifest["vendor_dlkm"][member]
    ramdisk = vendor_parts((images / "vendor_boot.img").read_bytes())[1]
    assert control.sha(parse_cpio(raw_cpio(ramdisk))[WATCHDOG][1]) == manifest["vendor_boot"][WATCHDOG]
    print("Verified ssgtzd binary, both Mink providers and inherited diagnostic modules", flush=True)


verify.__globals__["check_fixes"] = check_candidate
main = suite["main"]
main.__globals__["PACKAGE"] = control.PACKAGE
main.__globals__["PREVIOUS"] = control.PREVIOUS
sys.argv = [sys.argv[0], "hypert", "--overwrite", "--variant", "nova",
            "--output", str(HERE / "hypert")]
main()
