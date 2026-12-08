import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys

baseline, job, archive, clang_bin = map(Path, sys.argv[1:])
build = job / "out"
source = job / "src"

def digest(file):
    with file.open("rb") as handle:
        return hashlib.file_digest(handle, "sha256").hexdigest()

def symbols(path):
    return {tuple(line.split()) for line in path.read_text().splitlines() if line.split()}

reference_settings = (baseline / ".config").read_bytes()
assert (build / ".config").read_bytes() == reference_settings
assert (build / "include/config/kernel.release").read_bytes() == (baseline / "include/config/kernel.release").read_bytes()
assert digest(baseline / "certs/signing_key.x509") == digest(build / "certs/signing_key.x509")
assert symbols(baseline / "Module.symvers") == symbols(build / "Module.symvers")
kernel = build / "vmlinux"
requested = ("disable_seccomp", "seccomp_filter_release", "seccomp_release_detached_filter")
symbols_text = subprocess.check_output(["readelf", "-sW", str(kernel)], text=True)
ranges = {}
for line in symbols_text.splitlines():
    fields = line.split()
    if len(fields) == 8 and fields[3] == "FUNC" and fields[7] in requested:
        ranges[fields[7]] = int(fields[1], 16), int(fields[2])
assert set(ranges) == set(requested), ranges
bodies = {}
for name, (address, length) in ranges.items():
    assert length > 0, name
    bodies[name] = subprocess.check_output([
        str(clang_bin / "llvm-objdump"), "-d",
        f"--start-address={address:#x}", f"--stop-address={address + length:#x}",
        str(kernel),
    ], text=True)
caller = bodies["disable_seccomp"]
normal_exit = bodies["seccomp_filter_release"]
for routine in (caller, normal_exit):
    assert routine.index("<_raw_spin_lock_irq>") < routine.index("<_raw_spin_unlock_irq>")
    assert routine.index("<_raw_spin_unlock_irq>") < routine.index("<seccomp_release_detached_filter>")
assert "<seccomp_filter_release>" not in caller
pattern = r"void seccomp_filter_release\(struct task_struct \*tsk\)\n\{(.*?)spin_lock_irq"
current_guard = re.search(pattern, (source / "kernel/seccomp.c").read_text(), re.S)[1]
baseline_guard = re.search(pattern, (baseline.parent / "sm8450/kernel/seccomp.c").read_text(), re.S)[1]
assert current_guard == baseline_guard and "WARN_ON" in current_guard and "PF_EXITING" in current_guard
assert re.search(r"\b(?:tbz|tbnz)\b", normal_exit[:normal_exit.index("<_raw_spin_lock_irq>")])
(archive / "seccomp-candidate-disassembly.txt").write_text("\n".join(bodies.values()))
head = subprocess.check_output(["readelf", "-n", str(kernel)], text=True)
build_id = re.search(r"Build ID: ([0-9a-f]+)", head)[1]
image = build / "arch/arm64/boot/Image"
output = {
    "status": "offline_verified",
    "release": (build / "include/config/kernel.release").read_text().strip(),
    "build_id": build_id,
    "compiled_image_sha256": digest(image),
    "config_identical": True,
    "module_abi_symbols_identical": len(symbols(build / "Module.symvers")),
    "trusted_module_certificate_identical": True,
    "kernel_exit_guard_unchanged": True,
    "verified_detached_filter_cleanup_call": True,
    "device_booted": False,
}
(archive / "seccomp-offline-verification.json").write_text(json.dumps(output, indent=2) + "\n")
print(json.dumps(output, indent=2))

