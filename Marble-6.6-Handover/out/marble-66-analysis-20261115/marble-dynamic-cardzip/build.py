"""Build the distributable ZIP on WSL ext4 from verified Marble components."""

import argparse
from pathlib import Path
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import zipfile
from audit_build_privacy import audit

here = Path(__file__).resolve().parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("base", type=Path)
parser.add_argument("output", type=Path)
parser.add_argument("--components", type=Path)
parser.add_argument("--kernels", type=Path)
parser.add_argument("--recovery", type=Path)
parser.add_argument("--release-audit", type=Path)
parser.add_argument("--release")
parser.add_argument("--disable-avb", action="store_true",
                    help="build a separately labelled package that disables runtime AVB after local verification")
parser.add_argument("--rom-profile", action="append", type=Path, default=[],
                    help="include a verified compatibility profile directory")
parser.add_argument("--module-layout", type=Path, help="replace old module sets using audited target metadata")
args = parser.parse_args()
release_inputs = (args.components, args.kernels, args.recovery, args.release_audit, args.release)
if any(release_inputs) and not all(release_inputs):
    parser.error("new release requires --components, --kernels, --recovery, --release-audit and --release")
if args.disable_avb and (not all(release_inputs) or "AVB-OFF" not in args.output.name):
    parser.error("--disable-avb requires audited release inputs and AVB-OFF in the ZIP name")
if (args.rom_profile or args.module_layout) and not args.disable_avb:
    parser.error("custom ROM profiles require the separate AVB-OFF release")
base, output = args.base.resolve(), args.output.resolve()
if output.exists():
    parser.error(f"refusing to overwrite {output}")
sys.path.insert(0, str(base / "tools"))
import avbtool

def sha(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()

def footer(data):
    return avbtool.AvbFooter(data[-64:])

def raw(path):
    content = path.read_bytes()
    return content[:footer(content).original_image_size]

def add_text(archive, path, source):
    archive.writestr(path, source.read_bytes().replace(b"\r\n", b"\n"))

runtime = Path("/var/tmp/marble-runtime-arm64-20261119/root/usr")
libs = runtime / "lib/aarch64-linux-gnu"
loader = libs / "ld-linux-aarch64.so.1"
python = runtime / "bin/python3.14"
old = base / "marble-510-to-66-cardzip"
binaries = base / "anykernel3-source"
components = args.components.resolve(strict=True) if args.components else base / "marble-510-to-66-cardzip-r17/Marble-6.6-driver-components-OFFLINE.zip"
kernels = args.kernels.resolve(strict=True) if args.kernels else base / "als-wallet-verified-20261119/repair-20261119/marble-release-r1"
recovery = args.recovery.resolve(strict=True) if args.recovery else base / "skyward-marble-20261117/build/marble-ota-r20/recovery-skyward-marble-6.6-ota-r20-AOSP-CHAIN-OFFLINE.img"
dtbo = base / "stable-20261116-brightness-camera/stable/dtbo_a.img"
old_dtbo = raw(base / "stock/dtbo.img")
assert subprocess.check_output(["findmnt", "-T", output.parent, "-no", "FSTYPE"], text=True).strip() == "ext4"
assert sha(recovery) == next(line.split()[0] for line in (recovery.parent / "SHA256SUMS").read_text().splitlines()
                              if line.split()[-1] == recovery.name)
data = recovery.read_bytes()
end = footer(data).vbmeta_offset + footer(data).vbmeta_size
assert len(data) == 104857600 and not any(data[end:-64])
bins = {"python3.14": python, **{str(name): runtime / "bin" / name for name in ("mkfs.erofs", "lz4", "openssl")}}
for binary in bins.values():
    listing = subprocess.check_output([loader, "--library-path", libs, "--list", binary], text=True)
    assert "not found" not in listing, listing
subprocess.run([loader, "--library-path", libs, runtime / "bin/mkfs.erofs", "-V"], check=True)
subprocess.run([loader, "--library-path", libs, python, "-Bc", "import ssl, hashlib, zlib, tarfile, zipfile"],
               env={**os.environ, "PYTHONHOME": str(runtime)}, check=True)
assert subprocess.check_output([runtime / "bin/busybox", "unzip", "--help"], stderr=subprocess.STDOUT).count(b"Usage")

wrappers = {
    "marble-python": '''#!/system/bin/sh
export PYTHONHOME="$MARBLE_RUNTIME" PYTHONDONTWRITEBYTECODE=1
export MARBLE_PYTHON="$MARBLE_RUNTIME/bin/marble-python"
exec "$MARBLE_RUNTIME/lib/ld-linux-aarch64.so.1" --library-path "$MARBLE_RUNTIME/lib" "$MARBLE_RUNTIME/bin/python3.14" "$@"
''',
}
for name in ("mkfs.erofs", "lz4", "openssl"):
    wrappers[name] = ('#!/system/bin/sh\nexport OPENSSL_CONF=/dev/null\n'
                      'exec "$MARBLE_RUNTIME/lib/ld-linux-aarch64.so.1" --library-path "$MARBLE_RUNTIME/lib" '
                      f'"$MARBLE_RUNTIME/bin/{name}.real" ' + 
                      ('--workers=2 ' if name == "mkfs.erofs" else "") + '"$@"\n')

compiler = Path("<WSL_HOME>/ndk-r29/android-ndk-r29/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android23-clang")
launcher = output.parent / "marble-update-binary"
menu = output.parent / "marble-volume-menu"
header = output.parent / "bootstrap-script.h"
script = (here / "update-binary").read_bytes().replace(b"\r\n", b"\n").decode("ascii")
header.write_text("static const char script[] = " + json.dumps(script) + ";\n")
privacy_flags = [f"-ffile-prefix-map={here}=marble-installer/src",
                 f"-ffile-prefix-map={header.parent}=marble-installer/build"]
subprocess.run([compiler, "-static", "-Os", "-Wall", "-Werror", *privacy_flags, "-I", header.parent,
                here / "bootstrap.c", "-o", launcher], check=True)
subprocess.run([compiler, "-static", "-Os", "-Wall", "-Wextra", "-Werror", *privacy_flags,
                here / "marble-tool.c", "-o", menu], check=True)

staging = tempfile.TemporaryDirectory(dir=output.parent, prefix=".marble-release-")
candidate = Path(staging.name) / output.name
with zipfile.ZipFile(candidate, "x", compression=zipfile.ZIP_DEFLATED, compresslevel=3, allowZip64=False) as archive:
    directory = "META-INF/com/google/android"
    archive.write(launcher, directory + "/update-binary")
    archive.writestr(directory + "/updater-script", "# Executed by the contained update-binary\n")
    add_text(archive, "install.sh", here / "install.sh")
    archive.write(binaries / "verified/LICENSE", "LICENSE.AnyKernel3")
    archive.write(binaries / "zipstore", "tools/zipstore")
    archive.write(binaries / "verified/tools/lptools_static", "tools/lptools")
    archive.write(menu, "tools/marble-tool")
    archive.write(runtime / "bin/busybox", "tools/busybox")
    add_text(archive, "stage/stage.py", here / "stage.py")
    add_text(archive, "stage/recipes.py", base / "marble-510-to-66-cardzip-r17/partition-recipes.py")
    add_text(archive, "stage/image_layout.py", base / "final-kernel-pipeline/image_layout.py")
    add_text(archive, "stage/avbtool.py", base / "tools/avbtool.py")
    archive.writestr("profile.json", json.dumps({
        "dtbo_base_sha256": hashlib.sha256(old_dtbo).hexdigest(),
        "dtbo_base_size": len(old_dtbo),
        "dlkm_max": 512 * 1024**2,
        "recovery_sha256": sha(recovery),
        **({"disable_avb": True} if args.disable_avb else {}),
        **({"replace_module_sets": True} if args.module_layout else {}),
    }, indent=2))
    archive.write(components, "components.zip", compress_type=zipfile.ZIP_STORED)
    archive.writestr("hardware/dtbo", raw(dtbo))
    archive.writestr("recovery/skyward-v4", data[:end])
    archive.writestr("recovery/skyward-avb-footer", data[-64:])
    if args.module_layout:
        archive.write(args.module_layout, "module-layout.json")
    profile_ids = set()
    for folder in args.rom_profile:
        profile = json.loads((folder / "profile.json").read_text())
        identity = profile["id"]
        if not re.fullmatch(r"[a-z0-9-]+", identity) or identity in profile_ids:
            raise ValueError("Invalid or duplicate ROM profile ID")
        profile_ids.add(identity)
        prefix = f"profiles/{identity}/"
        archive.writestr(prefix + "profile.json", json.dumps(profile, indent=2, sort_keys=True))
        for name in ("dtb", "dtbo"):
            tree = folder / name
            if sha(tree) != profile["trees"][name]:
                raise ValueError(f"{identity}: incompatible {name} payload")
            archive.write(tree, prefix + name)
    for variant in ("rootless", "nova"):
        kernel = kernels / f"Image-{variant}-OFFLINE"
        if args.release_audit:
            # This ZIP is the input to full two-variant AVB reconstruction, not yet a verified deliverable.
            proof = json.loads((kernels / f"{variant}-release-build.json").read_text())
            if (proof.get("variant") != variant or proof.get("release") != args.release or
                    proof.get("ksu") is not (variant == "nova") or proof.get("sha256") != sha(kernel)):
                raise ValueError(f"{variant}: compiled kernel provenance mismatch")
        else:
            proof = json.loads((kernels / f"{variant}-boot-offline/verification.json").read_text())
            assert proof["status"] == "SIGNATURE_AND_PAYLOAD_VERIFIED_OFFLINE"
            boot = kernels / f"{variant}-boot-offline/boot_a.img"
            assert sha(boot) == proof["outputs"][boot.name]["sha256"]
            with boot.open("rb") as tested:
                tested.seek(4096)
                assert tested.read(kernel.stat().st_size) == kernel.read_bytes()
        archive.write(kernel, f"kernels/{variant}")
    for name, content in wrappers.items():
        archive.writestr("runtime/bin/" + name, content)
    for name, file in bins.items():
        dest = name if name == "python3.14" else name + ".real"
        archive.write(file, "runtime/bin/" + dest)
    for file in sorted(libs.iterdir()):
        if file.is_file() and (".so." in file.name or file.name.endswith(".so")):
            archive.write(file, "runtime/lib/" + file.name)
    stdlib = runtime / "lib/python3.14"
    for file in sorted(stdlib.rglob("*")):
        if file.is_file() and not file.name.endswith(".pyc") and "__pycache__" not in file.parts:
            archive.write(file, "runtime/lib/python3.14/" + str(file.relative_to(stdlib)))
    for file in sorted((runtime / "share/doc").glob("*/copyright")):
        if file.is_file():
            archive.write(file, "notices/" + file.parent.name + ".txt")

with zipfile.ZipFile(candidate) as archive:
    assert archive.testzip() is None
    assert len(set(archive.namelist())) == len(archive.namelist())
    assert not any(name.endswith((".pem", ".img")) or name.startswith("delta/") for name in archive.namelist())
    assert all(name in archive.namelist() for name in (directory + "/update-binary", "components.zip",
                                                       "recovery/skyward-avb-footer", "runtime/bin/marble-python"))
leaks = audit(candidate)
if leaks:
    raise SystemExit("Local build identity found in:\n" + "\n".join(leaks))
if args.release_audit:
    subprocess.run([sys.executable, "-B", args.release_audit.resolve(strict=True), candidate, "--base", base,
                    "--release", args.release, "--report", staging.name + "/release-audit.json"], check=True)
os.link(candidate, output)
staging.cleanup()
print(f"{sha(output)}  {output.name}", flush=True)

