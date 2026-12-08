"""Compare the Recovery components relevant to KeyMint, without a device."""
from hashlib import sha256
from pathlib import Path
from zipfile import ZipFile
import sys

report = Path(__file__).resolve().parent
integration = report.parents[1]
analysis = integration.parents[1] / "marble-66-analysis-20261115"
sys.path.insert(0, str(analysis / "final-kernel-pipeline"))
from image_layout import boot_parts, parse_cpio, raw_cpio


def audit(name, image):
    _, _, ramdisk = boot_parts(image)
    print(f"[{name}]")
    for path, (_, data) in parse_cpio(raw_cpio(ramdisk)).items():
        if (path.endswith(("ld.config.txt", "libbinder.so", "libbinder_ndk.so"))
                or path in {"skyward/system-init", "skyward-platform-binder",
                            "skyward-data-readonly", "skyward/device.toml",
                            "system/bin/recovery"}):
            print(f"{sha256(data).hexdigest()} {path}")
            if path.endswith("ld.config.txt"):
                (report / f"{name}.{path.replace('/', '_')}").write_bytes(data)


for revision, directory in (("r29", integration), ("r30", report.parent)):
    package, = directory.glob(f"Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-{revision}*.zip")
    with ZipFile(package) as bundle:
        audit(revision, bundle.read("recovery/skyward-v4"))

verified = integration / "binder-autodetect" / "recovery-skyward-marble-6.6-BINDER-AUTODETECT-TEST.img"
audit("r27-binder-test", verified.read_bytes())
