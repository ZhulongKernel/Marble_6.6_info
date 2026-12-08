"""Check the package's upgrade allowlist against previously captured A-slot images."""
from hashlib import file_digest, sha256
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

from assemble import MODULES, PACKAGE

HERE = Path(__file__).resolve().parent
ANALYSIS = HERE.parents[4] / "marble-66-analysis-20261115"
SOURCE = {
    "vendor_dlkm": (HERE.parent / "device-test/vendor_dlkm_a-qsee-test.img",
                    "38c200db6aa308a2d0f3b646238b134f42544ec101fc853f7003a7f0809236a5"),
    "vendor_boot": (HERE.parents[1] / "device-test/rollback-a/vendor_boot_a.img",
                    "81b4593c5232269f841f83f4527d1c414df0b212d22aee72602a11a751b25698"),
}

with TemporaryDirectory(prefix="marble-qsee128-slot-") as tmp, ZipFile(PACKAGE) as archive:
    stage = Path(tmp)
    (stage / "image_layout.py").write_bytes(archive.read("stage/image_layout.py"))
    sys.path.insert(0, str(stage))
    from image_layout import parse_cpio, raw_cpio, vendor_parts

    manifest = json.loads(archive.read("overwrite.json"))
    for part, (image, digest) in SOURCE.items():
        with image.open("rb") as src:
            assert file_digest(src, "sha256").hexdigest() == digest
        if part == "vendor_boot":
            _, ramdisk, _, _, _ = vendor_parts(image.read_bytes())
            entries = parse_cpio(raw_cpio(ramdisk))
        for module in MODULES[part]:
            if part == "vendor_boot":
                data = entries[module][1]
            else:
                dump = ANALYSIS / "erofs-tools/root/usr/bin/dump.erofs"
                data = subprocess.check_output([dump, "--cat", "--path=/" + module, image])
            actual = sha256(data).hexdigest()
            assert actual in manifest["prior"][part][module], (part, module, actual)
            print(f"PASS captured {part}_a {module} {actual}")
