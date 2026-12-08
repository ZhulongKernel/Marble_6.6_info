"""Read vendor_dlkm_a without a device mount and verify its AVB footer and E payload."""
import hashlib
import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZipFile

from build import OUT as PACKAGE, DEP, HERE
DLKM_RAW = HERE / "device-install/vendor-dlkm-readback.tmp"

EVIDENCE = HERE / "device-install"
with TemporaryDirectory(prefix="dlkm-readback-", dir=EVIDENCE) as folder:
    work = Path(folder)
    raw = work / "vendor_dlkm.img"
    raw.hardlink_to(DLKM_RAW)
    baseline = json.loads((EVIDENCE / "verified.json").read_text())["partitions"]["vendor_dlkm"]
    with raw.open("rb") as stream:
        assert hashlib.file_digest(stream, "sha256").hexdigest() == baseline["sha256"]
    assert raw.stat().st_size == baseline["bytes"]

    with ZipFile(PACKAGE) as archive:
        (work / "avbtool.py").write_bytes(archive.read("stage/avbtool.py"))
        expected = json.loads(archive.read("overwrite.json"))["vendor_dlkm"]
    posix = "/mnt/c/" + work.resolve().as_posix()[3:]
    dump = "/mnt/c/" + (
        HERE.parents[2] / "marble-66-analysis-20261115/erofs-tools/root/usr/bin/dump.erofs"
    ).resolve().as_posix()[3:]
    wsl = ["wsl", "-d", "Ubuntu-26.04", "--"]
    signed = subprocess.check_output([*wsl, "python3", "-B", posix + "/avbtool.py",
                                      "verify_image", "--image", posix + "/vendor_dlkm.img"], text=True)
    (EVIDENCE / "vendor-dlkm-avb.log").write_text(signed)
    assert "Successfully verified sha256 hashtree" in signed
    paths = ["lib/modules/smcinvoke_dlkm.ko", "lib/modules/qseecom_dlkm.ko", DEP]
    observed = {}
    for path in paths:
        blob = subprocess.check_output([*wsl, dump, "--cat", "--path=/" + path, posix + "/vendor_dlkm.img"])
        observed[path] = hashlib.sha256(blob).hexdigest()
        assert observed[path] == expected[path], path
    result = {"readback": baseline, "hashtree_verified": True, "module_contents": observed}
    (EVIDENCE / "vendor-dlkm-contents.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
DLKM_RAW.unlink()
