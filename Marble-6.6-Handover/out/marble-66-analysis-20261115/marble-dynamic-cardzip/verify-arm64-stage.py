"""Run the exact packaged ARM64 stages on raw official images, without a phone."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib
import json
import os
import subprocess
import sys
import zipfile

base, package, work = map(Path, sys.argv[1:])
runtime = work / "verify-runtime"
runtime.mkdir(exist_ok=True)
with zipfile.ZipFile(package) as archive:
    for name in archive.namelist():
        if name.startswith(("runtime/", "stage/", "tools/")):
            archive.extract(name, runtime)
for binary in (runtime / "runtime/bin").iterdir():
    data = binary.read_bytes()
    if data.startswith(b"#!/system/bin/sh"):
        binary.write_bytes(data.replace(b"#!/system/bin/sh", b"#!/bin/sh", 1))
    binary.chmod(0o700)
(runtime / "runtime/lib/ld-linux-aarch64.so.1").chmod(0o700)
for binary in (runtime / "tools").iterdir():
    binary.chmod(0o700)

stock = Path(os.environ.get("MARBLE_TEST_STOCK", base / "stock"))
caps = {"dtbo": 25165824, "vbmeta": 131072, "vbmeta_system": 131072}
names = ("vendor_dlkm", "vendor", "dtbo", "vendor_boot", "boot", "recovery", "vbmeta",
         "vbmeta_system", "system", "system_ext", "product", "odm", "mi_ext")
sources = runtime / "partitions"
with sources.open("w") as manifest:
    for name in names:
        fs = stock / f"{name}.img"
        assert fs.is_file()
        manifest.write(f"{name} {caps.get(name, fs.stat().st_size)} {fs}\n")
env = {**os.environ, "MARBLE_RUNTIME": str(runtime / "runtime"),
       "PATH": f"{runtime}/runtime/bin:{os.environ['PATH']}"}
mkfs = runtime / "runtime/bin/mkfs.erofs"
small = work / "erofs-arm64"
small.mkdir(exist_ok=True)
(small / "path").write_bytes(b"ARM64 EROFS Recovery test\n" * 100)
source_folder = small / "source"
source_folder.mkdir(exist_ok=True)
(small / "path").replace(source_folder / "path")
subprocess.run(["tar", "-C", source_folder, "-cf", small / "sample.tar", "."], check=True)
subprocess.run([mkfs, "--quiet", "--tar=f", "-zlz4hc,level=12", "-T", "1230768000",
                "--mkfs-time", "--preserve-mtime", "--mount-point=/vendor", small / "test.img",
                small / "sample.tar"], env=env, check=True)
mountpoint = small / "mounted"
mountpoint.mkdir(exist_ok=True)
subprocess.run(["mount", "-t", "erofs", "-o", "loop,ro", small / "test.img", mountpoint], check=True)
try:
    assert (mountpoint / "path").read_bytes() == (source_folder / "path").read_bytes()
finally:
    subprocess.run(["umount", mountpoint], check=True)
print("Packaged ARM64 mkfs.erofs: tar -> EROFS -> mount readback PASS", flush=True)
if os.environ.get("MARBLE_TEST_NATIVE_MKFS") == "yes":
    # QEMU compression is slow. Keep the production ARM Python, AVB, OpenSSL and LZ4.
    mkfs.write_text("#!/bin/sh\nexec " + str(base / "erofs-tools/root/usr/bin/mkfs.erofs") +
                    " --workers=2 \"$@\"\n")
    print("Full-image tests use host-native mkfs.erofs (same EROFS version).", flush=True)
python = runtime / "runtime/bin/marble-python"
subprocess.run([python, "-Bc", "import ssl, hashlib, zipfile, zlib, tarfile, ctypes"], env=env, check=True)
if os.environ.get("MARBLE_TEST_NATIVE_STAGE") == "yes":
    python = Path(sys.executable)
    env["PATH"] = str(work / "host-tools") + ":" + os.environ["PATH"]
    print("Running the packaged stage code with WSL-native tools on full images.", flush=True)
def test(variant):
    output = work / f"checked-{variant}"
    state = work / f"state-{variant}"
    output.mkdir()
    state.mkdir()
    with (work / f"{variant}.log").open("w") as log:
        subprocess.run([python, "-Bu", runtime / "stage/stage.py", package, variant,
                        sources, output, state], env=env, stdout=log, stderr=subprocess.STDOUT, check=True)
    targets = []
    for row in (state / "targets").read_text().splitlines():
        name, size, digest = row.split()
        image = output / f"{name}.img"
        assert image.stat().st_size == int(size)
        with image.open("rb") as stream:
            assert hashlib.file_digest(stream, "sha256").hexdigest() == digest
        targets.append({"name": name, "size": int(size), "sha256": digest})
    assert len(targets) == 7 and not (state / "avb-signing.pem").exists()
    print(variant, "PASS", flush=True)
    return targets

with ThreadPoolExecutor(max_workers=1) as pool:
    variants = dict(zip(("rootless", "nova"), pool.map(test, ("rootless", "nova"))))
(work / "arm64-stage-verification.json").write_text(json.dumps(variants, indent=2) + "\n")

