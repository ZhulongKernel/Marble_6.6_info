"""Verify the QSEECom candidate against the prior Widevine package."""
from hashlib import sha256
import json
from pathlib import Path
import runpy
import subprocess
import sys
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
PREVIOUS = HERE.parent / "Marble-HyperOS-r30-Widevine-OFFLINE-TEST.zip"
PACKAGE = HERE / "Marble-HyperOS-r30-Widevine-QSEECom-OFFLINE-TEST.zip"
suite = runpy.run_path(str(HERE.parent / "verify.py"))
verify = suite["verify"]
check_widevine = suite["check_fixes"]
check_overwrite = verify.__globals__["check_overwrite"]


def check_qseecom(base, source_vendor, images, package):
    check_widevine(base, source_vendor, images, package)
    module = "lib/modules/qseecom_dlkm.ko"
    dump = base / "erofs-tools/root/usr/bin/dump.erofs"
    data = subprocess.check_output([dump, "--cat", "--path=/" + module, images / "vendor_dlkm.img"])
    with ZipFile(package) as archive:
        expected = json.loads(archive.read("overwrite.json"))["vendor_dlkm"][module]
    if sha256(data).hexdigest() != expected:
        raise ValueError("QSEECom rebuilt module hash mismatch")


def check_existing_widevine(*args, patch_vendor):
    # The source and destination packages have the same Widevine vendor recipe.
    return check_overwrite(*args, patch_vendor=False)


verify.__globals__["check_fixes"] = check_qseecom
verify.__globals__["check_overwrite"] = check_existing_widevine
main = suite["main"]
main.__globals__["PACKAGE"] = PACKAGE
main.__globals__["PREVIOUS"] = PREVIOUS
sys.argv = [sys.argv[0], "hypert", "--overwrite", "--variant", "nova", "--output", str(HERE / "hypert")]
main()
