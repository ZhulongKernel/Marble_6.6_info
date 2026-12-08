"""Run the r30 offline fixture matrix with stricter r31 release assertions."""
import argparse
import re
import hashlib
import json
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

from build import BASE, CONFIG, DEP, DEP_SHA, E, FIX, HERE, OUT, digest

SUITE = HERE.parent / "r30-standby-sixzone/cardzip"
ANALYSIS = HERE.parents[2] / "marble-66-analysis-20261115"
DUMP = ANALYSIS / "erofs-tools/root/usr/bin/dump.erofs"
OLD = runpy.run_path(str(SUITE / "verify_candidate.py"))
E_BUILD = runpy.run_path(str(E / "stage-group-e.py"))
E_BASE = runpy.run_path(str(E / "stage-ab-images.py"))
VENDOR_PARTS = runpy.run_path(str(HERE / "source/image_layout.py"))["vendor_parts"]
CLEAN = {}
exec(CONFIG, CLEAN)


def read_erofs(image, rel):
    return subprocess.check_output([DUMP, "--cat", f"--path=/{rel}", image])


def expected_blobs():
    return {**{rel: digest(E / file) for rel, file in FIX.items()}, DEP: DEP_SHA}


def check_abi():
    """Verify the exact signed modules in the ZIP against both built kernels."""
    check = E_BUILD["CHECK"]
    run = check["run"]
    roots = [check["SOURCES"] / f"{variant}-cold01/out" for variant in ("rootless", "nova")]
    cert = roots[0] / "certs/signing_key.x509"
    assert cert.read_bytes() == (roots[1] / "certs/signing_key.x509").read_bytes()
    sym = E_BUILD["SYMBOL"]
    result = {"package_sha256": digest(OUT), "kernels": {}, "modules": {}}
    with (TemporaryDirectory(prefix="marble-r31-abi-", dir="/var/tmp") as tmp,
          ZipFile(BASE) as base, ZipFile(OUT) as package, ZipFile(package.open("components.zip")) as payload):
        work = Path(tmp)
        recipe = json.loads(payload.read("recipe.json"))["filesystem"]["vendor_dlkm"]
        module_layout = json.loads(package.read("module-layout.json"))
        assert module_layout == json.loads(base.read("module-layout.json"))
        contents = {rel: payload.read(recipe[rel]["payload"]) for rel in expected_blobs()}
        assert {rel: hashlib.sha256(blob).hexdigest() for rel, blob in contents.items()} == expected_blobs()
        paths = {}
        for rel in FIX:
            file = work / Path(rel).name
            file.write_bytes(contents[rel])
            paths[rel] = file
        smci, qsee = paths[E_BASE["MODULE"]], paths[E_BASE["QSEE"]]
        dependent = set(run("modinfo", "-F", "depends", smci).split(","))
        provider = set(run("modinfo", "-F", "depends", qsee).split(","))
        assert "qseecom_dlkm" in dependent and "smcinvoke_dlkm" not in provider
        exports = E_BUILD["symbols"](qsee, "exports")
        assert exports == {sym: 0x3eb297e8} and sym not in E_BUILD["symbols"](smci, "exports")
        pidns = HERE.parent / "r30-wifi-haptics-pidns"
        sources = (
            HERE.parent / "skyward-webview-pidns-20261121/Module.symvers",
            pidns / "nova.Module.symvers",
        )
        provenance = json.loads((pidns / "zip-diff.json").read_text())["images"]
        for variant, root, symvers in zip(("rootless", "nova"), roots, sources, strict=True):
            image = package.read(f"kernels/{variant}")
            selected = hashlib.sha256(image).hexdigest()
            assert selected == provenance[f"kernels/{variant}"]
            assert image[56:60] == b"ARM\x64" and cert.read_bytes() in image
            image_path = work / "Image"
            image_path.write_bytes(image)
            extract = root.parent / "src/scripts/extract-ikconfig"
            embedded = subprocess.check_output([extract, image_path], text=True)
            assert re.search(r"^CONFIG_PID_NS=y$", embedded, re.M)
            assert bool(re.search(r"^CONFIG_KSU=y$", embedded, re.M)) == (variant == "nova")
            release = (root / "include/config/kernel.release").read_text().strip()
            assert b"Linux version " + release.encode() + b" " in image
            assert sorted(symvers.read_text().splitlines()) == sorted(
                (root / "Module.symvers").read_text().splitlines())
            kernel_crcs = {r[1]: int(r[0], 16) for r in map(str.split, symvers.read_text().splitlines())}
            for rel, mod in paths.items():
                assert run("modinfo", "-F", "vermagic", mod).split()[0] == release
                imports = E_BUILD["symbols"](mod, "imports")
                if mod == smci:
                    assert imports.pop(sym) == exports[sym]
                assert all(kernel_crcs.get(name) == crc for name, crc in imports.items())
            result["kernels"][variant] = {"sha256": selected, "release": release, "all_import_crcs_match": True, "embedded_signer": True, "pid_ns": True}
        for rel, mod in paths.items():
            E_BUILD["check_signature"](mod, work, cert)
            result["modules"][rel] = {"sha256": digest(mod), "signature_verified": True,
                                      "imports": len(E_BUILD["symbols"](mod, "imports"))}
        dep_text = contents[DEP].decode()
        rows = {row.split(":", 1)[0]: row.split(":", 1)[1].split() for row in dep_text.splitlines()}
        smci_path, = (path for path in rows if path.endswith("/smcinvoke_dlkm.ko"))
        qsee_path, = (path for path in rows if path.endswith("/qseecom_dlkm.ko"))
        assert qsee_path in rows[smci_path] and smci_path not in rows[qsee_path]
        affected = {path for path, deps in rows.items() if path == smci_path or smci_path in deps}
        assert affected == set(json.loads((E / "e-image-verification.json").read_text())["dependency_rows"])
        for path in affected:
            deps = rows[path]
            assert deps.index(qsee_path) == (0 if path == smci_path else deps.index(smci_path) + 1)
            assert all(deps.index(qsee_path) < deps.index(parent) for parent in rows[qsee_path])
        result["dependencies"] = {"load_first": qsee_path, "consumer": smci_path,
                                  "affected_rows": sorted(affected), "modules_dep_sha256": DEP_SHA}
    (HERE / "module-verification.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


def check_staged(base, source_vendor, images, package):
    OLD["check_fixes"](base, source_vendor, images, package)
    dlkm = images / "vendor_dlkm.img"
    for rel, expected in expected_blobs().items():
        assert hashlib.sha256(read_erofs(dlkm, rel)).hexdigest() == expected, rel
    vendor = images / "vendor.img"
    if not vendor.exists():
        vendor = source_vendor
    for rel, expected in E_BASE["STOCK_FILES"].items():
        assert hashlib.sha256(read_erofs(vendor, rel)).hexdigest() == expected, rel
    listing = subprocess.check_output([DUMP, "--ls", "--path=/lib64", vendor], text=True)
    entries = {match[1] for match in re.finditer(r"^\s*\d+\s+\d+\s+(\S+)$", listing, re.M)}
    assert "liboemcrypto.so" in entries and "libwidevine_ta_port.so" not in entries
    old = VENDOR_PARTS((source_vendor.parent / "vendor_boot.img").read_bytes())
    new = VENDOR_PARTS((images / "vendor_boot.img").read_bytes())
    assert old[0][28:2076] == new[0][28:2076] and old[3][4:] == new[3][4:]
    assert new[4] == CLEAN["quiet_vendor_bootconfig"](old[4])
    assert all(line not in new[4] for line in CLEAN["_E_DIAGNOSTIC_LINES"])


def run_matrix(mode, output):
    """Drive existing regular-file, loop-mounted fixtures through packaged code."""
    verify = OLD["verify"]
    namespace = verify.__globals__
    namespace["check_fixes"] = check_staged
    namespace["CODE"] = (*OLD["CODE"], "standby.py", "compat.py")
    check_overwrite = OLD["check_overwrite"]

    def upgrades(*args, **kwargs):
        # The CWB predecessor already has the same vendor standby settings.
        return check_overwrite(*args, **{**kwargs, "patch_vendor": False})

    namespace["check_overwrite"] = upgrades
    verify(argparse.Namespace(
        base=ANALYSIS, package=OUT, output=output, scratch=Path("/var/tmp"),
        installer_fixture=SUITE / "verify-installer.py", rollback_to=None, variant=None,
        disabled_source_fixture=False, hypert_clean=None,
        os2_images=Path("<WSL_HOME>/marble-release-clean/os2-source-check/images") if mode == "os2" else None,
        hypert_capture=HERE.parent / "hypert-readonly" if mode == "hypert" else None,
        overwrite_from=BASE if mode == "hypert" else None,
    ))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=("abi", "os2", "os3", "hypert"))
    parser.add_argument("output", type=Path, nargs="?")
    args = parser.parse_args()
    if args.mode == "abi":
        check_abi()
    else:
        run_matrix(args.mode, args.output or HERE / args.mode)