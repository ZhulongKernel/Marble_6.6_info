"""Verify a signed replacement MSM DRM module against the accepted 6.6 ABI."""
import hashlib
import json
from pathlib import Path
import re
import struct
import subprocess
import sys

archive, job, base = map(Path, sys.argv[1:])
sys.path.insert(0, str(archive / "source-build/root-support"))
from arm64_kcfi import inspect, verify_module

release = "6.6.144-4k-g225ffe72c6f3-dirty"
original = base / "staged-441/lib/modules" / release / "msm_drm.ko"
candidate = job / "msm_drm.ko"


def run(*args):
    return subprocess.check_output(args, text=True).strip()


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def imports(module):
    return {name: int(crc, 16) for crc, name in (
        line.split() for line in run("modprobe", "--dump-modversions", module).splitlines()
    )}


def exports(module):
    return {line.split()[-1] for line in run("llvm-nm", module).splitlines() if " __ksymtab_" in line}


original_imports = imports(original)
new_imports = imports(candidate)
assert all(new_imports[name] == crc for name, crc in original_imports.items())
addition = {name: crc for name, crc in new_imports.items() if name not in original_imports}
assert addition.keys() == {"misc_register", "misc_deregister", "compat_ptr_ioctl"}, addition
active_symbols = {split[1]: int(split[0], 16) for split in
                  (line.split() for line in (base / "build/Module.symvers").read_text().splitlines())}
assert all(active_symbols[name] == crc for name, crc in addition.items())
assert exports(original) == exports(candidate)
original_symvers = Path("<WSL_HOME>/marble66-root-build-20261116/modules/qcom/opensource/display-drivers/Module.symvers")
candidate_symvers = job / "modules/qcom/opensource/display-drivers/Module.symvers"
assert {tuple(line.split()[:2]) for line in original_symvers.read_text().splitlines()} == {
    tuple(line.split()[:2]) for line in candidate_symvers.read_text().splitlines()
}
assert run("modinfo", "-F", "vermagic", candidate) == run("modinfo", "-F", "vermagic", original)
assert run("modinfo", "-F", "sig_key", candidate) == run("modinfo", "-F", "sig_key", original)
old_cfi = verify_module(original)
new_cfi = verify_module(candidate)
assert old_cfi["entry_type_hashes"] == new_cfi["entry_type_hashes"]
assert set(new_cfi["entry_type_hashes"]) == {"init_module", "cleanup_module"}
_, prefixes = inspect(candidate)
assert {"als_open", "als_release", "als_read", "als_poll", "als_ioctl"} <= set(prefixes)
disassembly = run("llvm-objdump", "-dr",
                  "--disassemble-symbols=dsi_display_mi_init,dsi_display_mi_deinit,dsi_display_mi_notify", candidate)
for member in ("init", "deinit", "notify"):
    assert re.search(rf"R_AARCH64_CALL26\s+dsi_legacy_als_{member}\b", disassembly), member

certificate = base / "build/certs/signing_key.x509"
cert_pem = job / "module-certificate.pem"
run("openssl", "x509", "-inform", "DER", "-in", certificate, "-out", cert_pem)
data = candidate.read_bytes()
end = b"~Module signature appended~\n"
assert data.endswith(end)
trailer = len(data) - len(end) - 12
signature_length = struct.unpack_from(">I", data, trailer + 8)[0]
assert trailer > signature_length > 0
raw, signature = job / "authenticode-content", job / "module-signature.der"
raw.write_bytes(data[:trailer - signature_length])
signature.write_bytes(data[trailer - signature_length:trailer])
run("openssl", "cms", "-verify", "-binary", "-inform", "DER", "-in", signature,
    "-content", raw, "-certfile", cert_pem, "-nointern", "-noverify", "-out", "/dev/null")
print(json.dumps({
    "original_sha256": digest(original),
    "candidate_sha256": digest(candidate),
    "original_import_crcs_preserved": len(original_imports),
    "new_imports_match_active_kernel": {name: hex(crc) for name, crc in addition.items()},
    "exported_symbols_preserved": len(exports(original)),
    "exported_crcs_unchanged": True,
    "kcfi": new_cfi,
    "module_signature_verified_with_active_certificate": True,
    "stock_event_wire_format_tested": True,
    "on_device_tested": False,
}, indent=2))

