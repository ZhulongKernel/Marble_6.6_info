import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys

archive = Path(sys.argv[1])
variant = sys.argv[2]
assert variant in ("rootless", "nova")
job = Path((archive / f"{variant}-wsl-path.txt").read_text().strip())
base = Path("<WSL_HOME>/marble-repair-xFkjqa/out")
out = job / "out"
image = archive / f"Image-{variant}-OFFLINE"
cert = "certs/signing_key.x509"

def digest(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()

def kernel_symbols(path):
    return {tuple(line.split()[1:3]): (line.split()[0], *line.split()[3:]) for line in path.read_text().splitlines() if line.strip()}

assert digest(base / cert) == digest(out / cert)
assert digest(image) == digest(out / "arch/arm64/boot/Image")
release = (out / "include/config/kernel.release").read_text().strip()
baseline_release = (base / "include/config/kernel.release").read_text().strip()
expected_release = sys.argv[3] if len(sys.argv) > 3 else baseline_release
assert release == expected_release
if release != baseline_release:
    assert release == "6.6.144-4k-marble-r1"
base_exports = {k:v for k,v in kernel_symbols(base / "Module.symvers").items() if k[1] == "vmlinux"}
new_exports = {k:v for k,v in kernel_symbols(out / "Module.symvers").items() if k[1] == "vmlinux"}
base_modules = kernel_symbols(base / "Module.symvers")
new_modules = kernel_symbols(out / "Module.symvers")
missing = [k[0] for k in base_exports if k not in new_exports]
changed = [k[0] for k in base_exports if k in new_exports and base_exports[k] != new_exports[k]]
module_changes = [k for k in base_modules if k[1] != "vmlinux" and base_modules[k] != new_modules.get(k)]
(archive / f"{variant}-abi-delta.json").write_text(json.dumps({"missing":missing, "changed":changed, "module_changes":module_changes},indent=2) + "\n")
assert not missing and not changed and not module_changes, "Unsafe KMI difference, see ABI delta"
config = (out / ".config").read_text().splitlines()
assert "# CONFIG_KSU is not set" in config if variant == "rootless" else "CONFIG_KSU=y" in config
assert not any(x.startswith(("CONFIG_KSU_SUSFS=", "CONFIG_KPM=", "CONFIG_KSU_KPM=")) for x in config)
nm = "<WSL_HOME>/marble66-toolchain-r510928/bin/llvm-nm"
symbols = subprocess.check_output([nm, "--defined-only", str(out / "vmlinux")], text=True)
for blocked in ("ksu_set_spoof_version", "ksu_extension_cpu_spoof_io", "ksu_selinux_hide_init", "ksu_avc_spoof_init"):
    assert blocked not in symbols
if variant == "rootless":
    assert "ksu_init" not in symbols
version = " ".join((out / "include/generated/compile.h").read_text().split())
assert 'LINUX_COMPILE_BY "build"' in version and 'LINUX_COMPILE_HOST "marble"' in version
build_id = (archive / f"{variant}-build-id.txt").read_text().split()[-1]
image_bytes = image.read_bytes()
version_banner = re.search(
    rb"Linux version " + re.escape(release.encode()) + rb" \(build@marble\)[^\x00\r\n]+",
    image_bytes,
)
assert version_banner, "Could not identify truthful runtime kernel build banner"
uts = re.search(r'^#define UTS_VERSION "([^"]+)"', (out / "include/generated/utsversion.h").read_text())[1]
assert uts.encode() in image_bytes
banner = version_banner[0].decode("ascii").split(" #3", 1)[0] + " " + uts
(archive / f"{variant}-expected-proc-version.txt").write_text(banner + "\n")
report = {
    "variant": variant,
    "status": "offline_verified",
    "release": release,
    "build_id": build_id,
    "compiled_image_sha256": digest(image),
    "preserved_kernel_exports": len(base_exports),
    "module_exports_compared": len(base_modules) - len(base_exports),
    "module_signing_certificate": digest(out / cert),
    "test_boot_pending": True,
}
if release != baseline_release:
    old_config = (Path(__file__).resolve().parent / f"{variant}.config").read_text().splitlines()
    added = set(config) - set(old_config)
    removed = set(old_config) - set(config)
    assert added == {'CONFIG_LOCALVERSION="-4k-marble-r1"', "# CONFIG_LOCALVERSION_AUTO is not set"}
    assert removed == {'CONFIG_LOCALVERSION="-4k"', "CONFIG_LOCALVERSION_AUTO=y", "CONFIG_MODULE_SCMVERSION=y"}
    module_audit = json.loads((archive / "retained-modules-audit.json").read_text())
    assert module_audit["baseline_release"] == baseline_release
    assert module_audit["candidate_release"] == release
    built_module = next(out.rglob("*.ko"))
    magic = subprocess.check_output(["modinfo", "-F", "vermagic", str(built_module)], text=True).strip()
    module_release, _, attributes = magic.partition(" ")
    assert module_release == release
    for name in ("early", "vendor_dlkm"):
        retained = module_audit[name]
        assert not retained["modules_without_symbol_versions_or_attributes"]
        assert retained["vermagic_attributes"] == {attributes: retained["modules"]}
    report["retained_modules_inspected"] = {
        name: module_audit[name]["modules"] for name in ("early", "vendor_dlkm")
    }
    report["build_config_changes"] = sorted(added)
    report["main_source_revision"] = (archive / f"{variant}-kernel-source-revision.txt").read_text().strip()
(archive / f"{variant}-offline-verification.json").write_text(json.dumps(report, indent=2)+"\n")
print(json.dumps(report, indent=2))

