import hashlib
import io
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

folder, package = map(Path, sys.argv[1:])
sys.path.insert(0, str(folder.parents[2] / "kernel"))
from verify_drivers import certificate_in_vmlinux, exp, meta, module_exports, split_signature, unpack_sections, verify_module, versions, LOCAL_PATH

kernel = Path("<WSL_HOME>/marble-release-clean/kernel")
outputs = {label: kernel / (label + "-cold01/out") for label in ("rootless", "nova")}
cert = outputs["rootless"] / "certs/signing_key.x509"
assert all((out / "certs/signing_key.x509").read_bytes() == cert.read_bytes() for out in outputs.values())
trusted = {label: certificate_in_vmlinux(out / "vmlinux", cert) for label, out in outputs.items()}
providers = {label: exp([out / "Module.symvers"]) for label, out in outputs.items()}

def run(*args):
    return subprocess.check_output(args, stderr=subprocess.STDOUT)

def module_content(path):
    return split_signature(path.read_bytes())

with zipfile.ZipFile(package) as archive, zipfile.ZipFile(io.BytesIO(archive.read("components.zip"))) as components, tempfile.TemporaryDirectory() as tmp:
    tmp = Path(tmp)
    cert_pem = tmp / "signer.pem"
    cert_pem.write_bytes(run("openssl", "x509", "-inform", "DER", "-in", cert))
    baseline = {}
    report = {}
    manifest = json.loads(archive.read("module-layout.json"))
    for name in ("ufs-qcom.ko", "qcom_ice.ko"):
        path = tmp / name
        recipe = json.loads(components.read("recipe.json"))
        module_path = "lib/modules/" + name
        pairs = [recipe["vendor_boot"]["paths"][module_path]["payload"],
                 recipe["filesystem"]["vendor_dlkm"][module_path]["payload"]]
        parts = [part for part, files in manifest.items() if any(key.endswith("/" + name) for key in files)]
        assert set(parts) == {"vendor_boot", "vendor_dlkm"}, (name, parts)
        old = [components.read(entry) for entry in pairs]
        assert all(blob == old[0] for blob in old)
        path.write_bytes(old[0])
        baseline[name] = path
    for label in ("pm-stock", "pm-level2"):
        for name, old in baseline.items():
            candidate = folder / label / name
            old_imports, new_imports = versions(old), versions(candidate)
            assert all(new_imports.get(symbol) == crc for symbol, crc in old_imports.items()), (label, name, "import removed or CRC changed")
            for kernel_name, symbols in providers.items():
                assert all(symbol in symbols and symbols[symbol][0] == crc for symbol, crc in new_imports.items()), (label, name, kernel_name)
            assert module_exports(old) == module_exports(candidate), (label, name, "exports")
            for field in ("name", "depends", "softdep", "alias", "firmware", "parm", "license", "vermagic"):
                assert meta(old, field) == meta(candidate, field), (label, name, field)
            cf = verify_module(candidate)
            body, sig = module_content(candidate)
            assert sig and not LOCAL_PATH.search(body)
            for section, content in unpack_sections(body):
                assert not LOCAL_PATH.search(content), section
            (tmp / "body").write_bytes(body)
            (tmp / "sig").write_bytes(sig)
            run("openssl", "cms", "-verify", "-binary", "-inform", "DER", "-in", tmp / "sig", "-content", tmp / "body", "-certfile", cert_pem, "-nointern", "-noverify", "-out", os.devnull)
            key = f"{label}/{name}"
            additional = sorted(new_imports.keys() - old_imports.keys())
            report[key] = {"sha256": hashlib.sha256(candidate.read_bytes()).hexdigest(), "release": meta(candidate, "vermagic")[0], "imports": len(new_imports), "additional_imports": additional, "typed_functions": cf["typed_functions"], "placements": ["vendor_boot", "vendor_dlkm"], "signed": True}
            print("PASS", key, len(new_imports), "imports", additional, flush=True)
(folder / "verified.json").write_text(json.dumps({"modules": report, "embedded_trust": trusted, "device_tested": False}, indent=2) + "\n")


