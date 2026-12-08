import hashlib
import json
from pathlib import Path
import stat
import subprocess
import sys
import tempfile
import zipfile

here = Path(__file__).resolve().parent
root = here.parent
archive, = here.glob("Marble-*.zip")
legacy = root / "recovery-flash-incremental-20261116/recovery-fixture"
r16 = root / "als-wallet-verified-20261119/rollback/recovery-skyward-marble-6.6-fastbootd-r16-OFFLINE.img"
sys.path.insert(0, str(root / "final-kernel-pipeline"))
from image_layout import boot_parts, parse_cpio, raw_cpio


def read_r16(output):
    entries = parse_cpio(raw_cpio(boot_parts(r16.read_bytes())[2]))
    for name, (fields, contents) in entries.items():
        if not (name.startswith("system/lib64/") or name in ("system/bin/linker64", "system/bin/ziptool")):
            continue
        path = output / name
        if stat.S_ISDIR(fields[1]):
            path.mkdir(parents=True, exist_ok=True)
        elif stat.S_ISREG(fields[1]):
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(contents)
            path.chmod(fields[1] & 0o777)
        elif stat.S_ISLNK(fields[1]):
            path.parent.mkdir(parents=True, exist_ok=True)
            path.symlink_to(contents.decode())


def read_entry(recovery, name):
    cmd = ["qemu-aarch64", "-E", f"LD_LIBRARY_PATH={recovery}/system/lib64",
           str(recovery / "system/bin/linker64"), str(recovery / "system/bin/ziptool"),
           "unzip", "-p", str(archive), name]
    with subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL) as process:
        value = hashlib.file_digest(process.stdout, "sha256").hexdigest()
        assert process.wait(timeout=30) == 0, (recovery, name)
    return value


names = ("META-INF/com/google/android/update-binary", "install.sh", "plan.txt", "tools/marble-tool",
         "delta/shared/vendor", "delta/shared/recovery", "delta/rootless/boot", "delta/nova/boot")
with tempfile.TemporaryDirectory(prefix="marble-r16-reader-") as temp, zipfile.ZipFile(archive) as package:
    new = Path(temp)
    read_r16(new)
    report = {"status": "PASS", "entries": {}}
    identical = (legacy / "system/bin/ziptool").read_bytes() == (new / "system/bin/ziptool").read_bytes()
    for name in names:
        with package.open(name) as stream:
            value = hashlib.file_digest(stream, "sha256").hexdigest()
        assert read_entry(legacy, name) == value
        if name != "delta/shared/vendor" or not identical:
            assert read_entry(new, name) == value
        report["entries"][name] = value
    report["ziptool_binary_is_identical"] = identical
    (here / "recovery-readers.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2))
