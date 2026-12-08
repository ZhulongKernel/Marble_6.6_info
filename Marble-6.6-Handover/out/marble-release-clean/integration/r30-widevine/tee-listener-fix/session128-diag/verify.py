"""Rebuild the Nova fixture and both overwrite paths with the diagnostic package."""
from hashlib import sha256
import json
from pathlib import Path
import runpy
import subprocess
import sys
from zipfile import ZipFile

from assemble import MODULES, PACKAGE, PREVIOUS, WATCHDOG

HERE = Path(__file__).resolve().parent
suite = runpy.run_path(str(HERE.parents[1] / "verify.py"))
verify = suite["verify"]
check_widevine = suite["check_fixes"]
check_overwrite = verify.__globals__["check_overwrite"]


def check_diagnostics(base, source_vendor, images, package):
    check_widevine(base, source_vendor, images, package)
    stage = next(parent / "stage" for parent in images.parents
                 if (parent / "stage/image_layout.py").is_file())
    sys.path.insert(0, str(stage))
    try:
        from image_layout import parse_cpio, raw_cpio, vendor_parts
    finally:
        sys.path.pop(0)
    with ZipFile(package) as archive:
        want = json.loads(archive.read("overwrite.json"))
    dump = base / "erofs-tools/root/usr/bin/dump.erofs"
    for path in MODULES["vendor_dlkm"]:
        body = subprocess.check_output([dump, "--cat", "--path=/" + path,
                                        images / "vendor_dlkm.img"])
        assert sha256(body).hexdigest() == want["vendor_dlkm"][path], path
    _, ramdisk, _, _, _ = vendor_parts((images / "vendor_boot.img").read_bytes())
    body = parse_cpio(raw_cpio(ramdisk))[WATCHDOG][1]
    assert sha256(body).hexdigest() == want["vendor_boot"][WATCHDOG]
    print("Verified both diagnostics in vendor_dlkm and first-stage watchdog in vendor_boot", flush=True)


def check_existing_widevine(*args, patch_vendor):
    return check_overwrite(*args, patch_vendor=False)


verify.__globals__["check_fixes"] = check_diagnostics
verify.__globals__["check_overwrite"] = check_existing_widevine
main = suite["main"]
main.__globals__["PACKAGE"] = PACKAGE
main.__globals__["PREVIOUS"] = PREVIOUS
sys.argv = [sys.argv[0], "hypert", "--overwrite", "--variant", "nova", "--output", str(HERE / "hypert")]
main()
