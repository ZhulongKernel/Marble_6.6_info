"""Verify and stage the Marble QSEECom listener-provider fix."""
from io import BytesIO
import json
from pathlib import Path
import runpy
import shutil
import struct
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
BASE = runpy.run_path(str(HERE / "stage-ab-images.py"))
CHECK = BASE["CHECK"]
digest, run = CHECK["digest"], CHECK["run"]
SMCI, QSEE = BASE["MODULE"], BASE["QSEE"]
DEP = "lib/modules/modules.dep"
SYMBOL = "qseecom_process_listener_from_smcinvoke"


def symbols(path, kind):
    out = CHECK["exports"](path) if kind == "exports" else run("modprobe", "--dump-modversions", path)
    return {name: int(crc, 16) for crc, name in map(str.split, out.splitlines())}


def check_signature(module, work, cert):
    raw = module.read_bytes()
    marker = CHECK["MARKER"]
    assert raw.endswith(marker)
    assert not any(fragment in raw for fragment in
                   (b"MarbleD", b"<WSL_HOME>", b"<WIN_HOME>", b"smci-server-ab."))
    end = len(raw) - len(marker) - 12
    header = struct.unpack_from(">8BI", raw, end)
    assert header[2] == 2 and 0 < header[-1] < end
    start = end - header[-1]
    elf, sig, pem = (work / name for name in ("content.ko", "signature.der", "cert.pem"))
    elf.write_bytes(raw[:start])
    sig.write_bytes(raw[start:end])
    run("openssl", "x509", "-inform", "DER", "-in", cert, "-out", pem)
    assert "Verification successful" in run(
        "openssl", "cms", "-verify", "-binary", "-inform", "DER", "-in", sig,
        "-content", elf, "-certfile", pem, "-nointern", "-noverify", "-out", "/dev/null")


def check_modules(layout, work, new):
    old_smci, old_qsee = (layout / name for name in (SMCI, QSEE))
    crc = symbols(old_smci, "exports")[SYMBOL]
    builds = [CHECK["SOURCES"] / (mode + "-cold01/out") for mode in ("rootless", "nova")]
    cert, other = [build / "certs/signing_key.x509" for build in builds]
    assert cert.read_bytes() == other.read_bytes()
    counts = {}
    for rel in (SMCI, QSEE):
        old, candidate = layout / rel, new[rel]
        for field in ("name", "vermagic"):
            assert run("modinfo", "-F", field, candidate) == run("modinfo", "-F", field, old)
        imports = symbols(old, "imports")
        exports = symbols(old, "exports")
        want_imports, want_exports = dict(imports), dict(exports)
        deps = set(run("modinfo", "-F", "depends", old).split(","))
        if rel == SMCI:
            want_imports[SYMBOL] = crc
            del want_exports[SYMBOL]
            deps.add("qseecom_dlkm")
        else:
            assert SYMBOL not in want_exports
            want_exports[SYMBOL] = crc
            assert "smcinvoke_dlkm" not in deps
        assert symbols(candidate, "imports") == want_imports
        assert symbols(candidate, "exports") == want_exports
        assert set(run("modinfo", "-F", "depends", candidate).split(",")) == deps
        for build in builds:
            table = {parts[1]: int(parts[0], 16) for parts in
                     map(str.split, (build / "Module.symvers").read_text().splitlines())}
            assert all(table.get(name) == value for name, value in imports.items())
        check_signature(candidate, work, cert)
        counts[rel] = len(want_imports)
    return counts, hex(crc)


def patch_dep(raw):
    rows = {}
    source = raw.decode("ascii").splitlines(keepends=True)
    for line in source:
        key, rest = line.split(":", 1)
        assert key not in rows
        rows[key] = rest.split()
    smci, = (name for name in rows if name.endswith("/smcinvoke_dlkm.ko"))
    qsee, = (name for name in rows if name.endswith("/qseecom_dlkm.ko"))
    assert smci not in rows[qsee] and qsee not in rows[smci]
    assert set(rows[qsee]) <= set(rows[smci])
    out = []
    changed = []
    for line in source:
        key = line.split(":", 1)[0]
        deps = rows[key]
        if key == smci or smci in deps:
            deps = [dep for dep in deps if dep != qsee]
            deps.insert(0 if key == smci else deps.index(smci) + 1, qsee)
            assert len(set(deps)) == len(deps)
            assert set(rows[qsee]) <= set(deps)
            assert all(deps.index(qsee) < deps.index(dep) for dep in rows[qsee])
            line = key + ": " + " ".join(deps) + "\n"
            changed.append(key)
        out.append(line)
    assert smci in changed and qsee not in changed
    return "".join(out).encode("ascii"), changed


def main():
    row = json.loads((HERE / "c-image-verification.json").read_text())
    original = HERE / row["file"]
    target = HERE / "vendor_dlkm_a-r30-listener10-E.img"
    new = {SMCI: HERE / "smcinvoke-server-E.ko", QSEE: HERE / "qseecom-listener-E.ko"}
    assert digest(original) == row["sha256"] and original.stat().st_size == row["bytes"]
    assert digest(CHECK["PACKAGE"]) == BASE["PACKAGE_SHA"]
    assert digest(CHECK["VBMETA"]) == BASE["VBMETA_SHA"]
    assert not target.exists()
    with TemporaryDirectory(prefix="marble-group-e-stage-", dir="/var/tmp") as td, ZipFile(CHECK["PACKAGE"]) as archive:
        work = Path(td)
        assert run("findmnt", "-T", work, "-no", "FSTYPE") == "ext4"
        for name in ("avbtool.py", "compat.py", "image_layout.py", "recipes.py", "stage.py", "standby.py"):
            (work / name).write_bytes(archive.read("stage/" + name))
        sys.path.insert(0, str(work))
        import stage

        stage.recipes.mounted = stage.mounted
        wrapper = work / "mkfs"
        wrapper.write_text(f'#!/bin/sh\nexec "{CHECK["MKFS"]}" --workers=2 "$@"\n')
        wrapper.chmod(0o700)
        before, candidate = work / "c.img", work / "vendor_dlkm.img"
        shutil.copyfile(original, before)
        assert digest(before) == row["sha256"]
        with stage.mounted(before, work) as layout, ZipFile(BytesIO(), "w") as contents:
            assert digest(layout / SMCI) == row["module_sha256"]
            assert digest(layout / QSEE) == row["qseecom_sha256"]
            counts, crc = check_modules(layout, work, new)
            entries = stage.recipes.inventory(layout)
            assert "lib/modules/modules.dep.bin" not in entries
            dep, updated_rows = patch_dep((layout / DEP).read_bytes())
            blobs = {rel: path.read_bytes() for rel, path in new.items()}
            blobs[DEP] = dep
            recipe = {path: {"old": item["sha256"], "keep": True} for path, item in entries.items()
                      if stage.recipes.is_dlkm_driver(path)}
            for path, data in blobs.items():
                item = stage.recipes.digest(data)
                member = "files/" + item
                contents.writestr(member, data)
                recipe[path] = {"old": entries[path]["sha256"], "payload": member}
                entries[path] = dict(entries[path], sha256=item)
            result = stage.recipes.fs_stage(contents, layout, recipe, work, str(wrapper),
                                             "vendor_dlkm", candidate)
        assert result["changes"] == 3
        header, descriptors, _ = stage.avb_info(CHECK["VBMETA"])
        assert header.flags == 3
        stage.sign_image(candidate, "vendor_dlkm", stage.only_hash(descriptors, "vendor_dlkm"), row["bytes"])
        print(stage.avb("verify_image", "--image", candidate), flush=True)
        assert candidate.stat().st_size == row["bytes"]
        with stage.mounted(candidate, work) as layout:
            assert stage.recipes.inventory(layout) == entries
        BASE["publish"](candidate, target, digest)
    report = {
        "variant": "E", "file": target.name, "sha256": digest(target), "bytes": target.stat().st_size,
        "base_image_sha256": row["sha256"], "module_sha256": entries[SMCI]["sha256"],
        "qseecom_sha256": entries[QSEE]["sha256"], "import_crcs": counts,
        "provider_export_crc": crc, "inventory_entries": len(entries), "changed_paths": list(blobs),
        "dependency_rows": updated_rows, "existing_vbmeta_flags": header.flags,
        "unchanged_vbmeta_sha256": BASE["VBMETA_SHA"],
    }
    data = json.dumps(report, indent=2) + "\n"
    (HERE / "e-image-verification.json").write_text(data)
    print(data, end="")


if __name__ == "__main__":
    main()