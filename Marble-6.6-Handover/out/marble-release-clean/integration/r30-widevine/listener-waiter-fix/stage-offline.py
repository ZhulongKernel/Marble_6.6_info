"""Verify the module and rebuild exactly one captured Marble partition offline."""
from hashlib import file_digest
from io import BytesIO
import json
from pathlib import Path
import re
import shutil
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile


HERE = Path(__file__).resolve().parent
SESSION = HERE.parent / "tee-listener-fix/session128-diag"
PACKAGE = SESSION / "Marble-HyperOS-r30-Widevine-QSEECom-Session128-DIAG.zip"
BASE = SESSION / "device-test/vendor_dlkm_a-session128.img"
VBMETA = HERE.parent / "device-test/rollback-a/vbmeta_a.img"
IMAGE = HERE / "vendor_dlkm_a-session128-waiter-fix.img"
SOURCES = Path("<WSL_HOME>/marble-release-clean/kernel")
MKFS = HERE.parents[3] / "marble-66-analysis-20261115/erofs-tools/root/usr/bin/mkfs.erofs"
MODULE = "lib/modules/qseecom_dlkm.ko"
MARKER = b"~Module signature appended~\n"


def digest(path):
    with path.open("rb") as stream:
        return file_digest(stream, "sha256").hexdigest()


def run(*cmd):
    return subprocess.check_output(cmd, stderr=subprocess.STDOUT, text=True).strip()


def exports(path):
    if re.search(r"\s__ksymtab(?:_gpl)?\s", run("readelf", "-SW", path)):
        return run("modprobe", "--show-exports", path)
    return ""


def verify_module(old, new, work):
    builds = [SOURCES / (mode + "-cold01/out") for mode in ("rootless", "nova")]
    cert, other = [path / "certs/signing_key.x509" for path in builds]
    assert cert.read_bytes() == other.read_bytes()
    assert run("modinfo", "-F", "vermagic", new) == run("modinfo", "-F", "vermagic", old)
    assert set(run("modinfo", "-F", "depends", new).split(",")) == \
        set(run("modinfo", "-F", "depends", old).split(","))
    assert exports(new) == exports(old)
    crcs = dict((name, int(crc, 16)) for crc, name
                in map(str.split, run("modprobe", "--dump-modversions", new).splitlines()))
    original = dict((name, int(crc, 16)) for crc, name
                    in map(str.split, run("modprobe", "--dump-modversions", old).splitlines()))
    assert crcs == original
    for build in builds:
        table = {parts[1]: int(parts[0], 16) for parts in
                 map(str.split, (build / "Module.symvers").read_text().splitlines())}
        assert all(table.get(name) == value for name, value in crcs.items())

    raw = new.read_bytes()
    assert raw.endswith(MARKER)
    assert not any(path in raw for path in (b"<WSL_HOME>", b"<WIN_HOME>", b"qsee-waiters."))
    footer = len(raw) - len(MARKER) - 12
    header = struct.unpack(">8BI", raw[footer:footer + 12])
    assert header[2] == 2 and 0 < header[-1] < footer
    signature_start = footer - header[-1]
    elf, sig, pem = [work / name for name in ("content.ko", "signature.der", "cert.pem")]
    elf.write_bytes(raw[:signature_start])
    sig.write_bytes(raw[signature_start:footer])
    run("openssl", "x509", "-inform", "DER", "-in", cert, "-out", pem)
    assert "Verification successful" in run(
        "openssl", "cms", "-verify", "-binary", "-inform", "DER", "-in", sig,
        "-content", elf, "-certfile", pem, "-nointern", "-noverify", "-out", "/dev/null")
    print(f"PASS signed QSEECom module, {len(crcs)} matching import CRCs across both kernel builds")
    return len(crcs)


def main():
    assert digest(BASE) == "86423d05ee2f0c73dfbeb576b170660cc1fb78e95134dcc49b9bc4f3d3306a1e"
    assert digest(VBMETA) == "15f49c60b3cc46c3f9818f7d82890538ca21cf725671e939352d5d8edf8d0ef6"
    assert digest(PACKAGE) == "02367f2e94e90688a6dd9815b826404ab5be05643a9330c0cd452325349fdc95"
    pending = IMAGE.with_suffix(".img.partial")
    if IMAGE.exists() or pending.exists():
        raise FileExistsError(IMAGE)
    with TemporaryDirectory(prefix="marble-waiter-stage-", dir="/var/tmp") as tmp, ZipFile(PACKAGE) as archive:
        work = Path(tmp)
        for name in ("avbtool.py", "compat.py", "image_layout.py", "recipes.py", "stage.py", "standby.py"):
            (work / name).write_bytes(archive.read("stage/" + name))
        sys.path.insert(0, str(work))
        import stage

        stage.recipes.mounted = stage.mounted
        expected = json.loads(archive.read("overwrite.json"))["vendor_dlkm"][MODULE]
        new = HERE / "qseecom_dlkm.ko"
        new_sha = digest(new)
        copied, candidate, old = [work / name for name in ("original.img", "vendor_dlkm.img", "original.ko")]
        shutil.copyfile(BASE, copied)
        assert digest(copied) == digest(BASE)
        signer, descriptors, _ = stage.avb_info(VBMETA)
        assert signer.flags == 3
        mkfs = work / "mkfs"
        mkfs.write_text(f'#!/bin/sh\nexec "{MKFS}" --workers=2 "$@"\n')
        mkfs.chmod(0o700)
        with stage.mounted(copied, work) as layout:
            shutil.copyfile(layout / MODULE, old)
            assert digest(old) == expected and new_sha != expected
            count = verify_module(old, new, work)
            metadata = {name: {"old": item["sha256"], "keep": True}
                        for name, item in stage.recipes.inventory(layout).items()
                        if stage.recipes.is_dlkm_driver(name) and name != MODULE}
            payload = "files/" + new_sha
            metadata[MODULE] = {"old": expected, "payload": payload}
            with ZipFile(BytesIO(), "w") as changes:
                changes.writestr(payload, new.read_bytes())
                result = stage.recipes.fs_stage(
                    changes, layout, metadata, work, str(mkfs), "vendor_dlkm", candidate)
        assert result["changes"] == 1
        limit = BASE.stat().st_size
        stage.sign_image(candidate, "vendor_dlkm", stage.only_hash(descriptors, "vendor_dlkm"), limit)
        print(stage.avb("verify_image", "--image", candidate), end="")
        assert candidate.stat().st_size == limit
        with stage.mounted(candidate, work) as layout:
            assert digest(layout / MODULE) == new_sha
        output_sha = digest(candidate)
        try:
            with candidate.open("rb") as source, pending.open("xb") as destination:
                shutil.copyfileobj(source, destination, 1024 * 1024)
            assert digest(pending) == output_sha
            pending.rename(IMAGE)
        finally:
            pending.unlink(missing_ok=True)
        result = {
            "target": "vendor_dlkm_a", "image": IMAGE.name, "bytes": limit,
            "image_sha256": output_sha, "base_sha256": digest(BASE),
            "base_vbmeta_sha256": digest(VBMETA), "base_vbmeta_flags": signer.flags,
            "changed_paths": [MODULE], "entries_verified": result["entries_verified"],
            "old_module_sha256": expected, "new_module_sha256": new_sha,
            "matched_import_crcs": count, "device_tested": False,
        }
        (HERE / "verification.json").write_text(json.dumps(result, indent=2) + "\n")
        print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
