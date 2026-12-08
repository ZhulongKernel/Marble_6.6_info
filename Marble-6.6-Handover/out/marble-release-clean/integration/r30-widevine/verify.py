"""Run the existing dynamic installer tests and read back the Widevine changes."""

import argparse
from hashlib import sha256
import json
from pathlib import Path
import runpy
import subprocess
from zipfile import ZipFile


HERE = Path(__file__).resolve().parent
CARDZIP = HERE.parent / "r30-standby-sixzone/cardzip"
ANALYSIS = HERE.parents[2] / "marble-66-analysis-20261115"
PACKAGE = HERE / "Marble-HyperOS-r30-Widevine-OFFLINE-TEST.zip"
PREVIOUS = HERE.parent / "r30-cwb-combined/Marble-HyperOS-r30-UFS-Sixzone-CWB.zip"
base_code = runpy.run_path(str(CARDZIP / "verify_candidate.py"))
previous_checks = base_code["check_fixes"]
verify = base_code["verify"]


def check_fixes(base, previous_vendor, images, package):
    previous_checks(base, previous_vendor, images, package)
    dump = base / "erofs-tools/root/usr/bin/dump.erofs"

    def digest(image, path):
        data = subprocess.check_output([dump, "--cat", "--path=/" + path, image])
        return sha256(data).hexdigest()

    vendor = images / "vendor.img"
    if not vendor.exists():
        vendor = previous_vendor
    with ZipFile(package) as archive:
        manifest = json.loads(archive.read("widevine-vendor.json"))
        overwrite = json.loads(archive.read("overwrite.json"))
    module = "lib/modules/smcinvoke_dlkm.ko"
    actual = {
        "crypto_new": digest(vendor, "lib64/liboemcrypto.so"),
        "tal_new": digest(vendor, "lib64/libwidevine_ta_port.so"),
        "mink": digest(vendor, "lib64/libminkdescriptor.so"),
        "tal": digest(vendor, "lib64/libtrustedapploader.so"),
    }
    base_code["checked"](all(value == manifest[name] for name, value in actual.items()),
                         "Widevine vendor payload or preserved libraries differ after rebuilding")
    native_path = "lib64/libmink_marble_66.so"
    base_code["checked"](digest(vendor, native_path) == overwrite["vendor"][native_path],
                         "Existing native Mink provider differs")
    base_code["checked"](digest(images / "vendor_dlkm.img", module) == overwrite["vendor_dlkm"][module],
                         "Signed SMCInvoke ACK module differs after rebuilding")


verify.__globals__["check_fixes"] = check_fixes
verify.__globals__["CODE"] = (*base_code["CODE"], "standby.py", "compat.py")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("rom", choices=("os2", "os3", "hypert"))
    parser.add_argument("--overwrite", action="store_true")
    parser.add_argument("--output", type=Path)
    parser.add_argument("--variant", choices=("rootless", "nova"))
    args = parser.parse_args()
    verify(argparse.Namespace(
        package=PACKAGE, base=ANALYSIS,
        output=args.output or HERE / (args.rom + ("-overwrite" if args.overwrite else "")),
        scratch=Path("/var/tmp"),
        installer_fixture=CARDZIP / "verify-installer.py", rollback_to=None,
        overwrite_from=PREVIOUS if args.overwrite else None, variant=args.variant, disabled_source_fixture=False,
        hypert_capture=HERE.parent / "hypert-readonly" if args.rom == "hypert" else None,
        hypert_clean=None,
        os2_images=Path("<WSL_HOME>/marble-release-clean/os2-source-check/images") if args.rom == "os2" else None,
    ))


if __name__ == "__main__":
    main()
