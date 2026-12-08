"""Publish a separate vendor_dlkm A/B with only QSEECom logging added."""
from contextlib import redirect_stdout
from io import BytesIO, StringIO
import json
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
WIDEVINE = HERE.parent
VERIFY = runpy.run_path(str(WIDEVINE / "listener-waiter-fix/stage-offline.py"))
BASE = WIDEVINE / "session-continuation-control/vendor_dlkm_a-session-continuation-control.img"
BASE_SHA = "69928024d29922eb5c169acd4faa65ed611ce7fea2f52c190fd2bff108fb4540"
VBMETA_SHA = "15f49c60b3cc46c3f9818f7d82890538ca21cf725671e939352d5d8edf8d0ef6"
OUTPUT = HERE / "vendor_dlkm_a-qsee-unlock-trace.img"
MODULE = "lib/modules/qseecom_dlkm.ko"
SMC = "lib/modules/smcinvoke_dlkm.ko"
SMC_SHA = "a3e5af0913c5fa7c62b0a2280fcade29ab57b48b78862c184100bd6143e2e8b3"


def main():
    digest = VERIFY["digest"]
    package, vbmeta = (VERIFY[key] for key in ("PACKAGE", "VBMETA"))
    assert digest(BASE) == BASE_SHA and digest(vbmeta) == VBMETA_SHA
    assert digest(package) == "02367f2e94e90688a6dd9815b826404ab5be05643a9330c0cd452325349fdc95"
    partial = OUTPUT.with_suffix(".img.partial")
    if OUTPUT.exists() or partial.exists():
        raise FileExistsError(OUTPUT)
    with TemporaryDirectory(prefix="marble-unlock-trace-stage-", dir="/var/tmp") as temp, ZipFile(package) as archive:
        work = Path(temp)
        assert subprocess.check_output(["findmnt", "-T", work, "-no", "FSTYPE"], text=True).strip() == "ext4"
        for name in ("avbtool.py", "compat.py", "image_layout.py", "recipes.py", "stage.py", "standby.py"):
            (work / name).write_bytes(archive.read("stage/" + name))
        sys.path.insert(0, str(work))
        import stage

        stage.recipes.mounted = stage.mounted
        wrapper = work / "mkfs"
        wrapper.write_text(f'#!/bin/sh\nexec "{VERIFY["MKFS"]}" --workers=2 "$@"\n')
        wrapper.chmod(0o700)
        before, candidate = work / "before.img", work / "vendor_dlkm.img"
        shutil.copyfile(BASE, before)
        assert digest(before) == BASE_SHA
        top, descriptors, _ = stage.avb_info(vbmeta)
        assert top.flags == 3
        new = HERE / "qseecom_dlkm.ko"
        payload = new.read_bytes()
        new_sha = digest(new)
        assert all(("phase=" + label).encode() in payload for label in (
            "busy", "busy-timeout", "register", "receive-wait", "receive", "userspace-reply",
            "continue-past-128"))
        assert b"qsee-unlock." not in payload
        with stage.mounted(before, work) as layout, ZipFile(BytesIO(), "w") as blob:
            assert digest(layout / SMC) == SMC_SHA
            original = digest(layout / MODULE)
            assert new_sha != original
            with redirect_stdout(StringIO()):
                crc_count = VERIFY["verify_module"](layout / MODULE, new, work)
            print(f"PASS signed diagnostic module, {crc_count} matching import CRCs", flush=True)
            member = "files/" + new_sha
            blob.writestr(member, payload)
            retain = {name: {"old": item["sha256"], "keep": True}
                      for name, item in stage.recipes.inventory(layout).items()
                      if stage.recipes.is_dlkm_driver(name) and name != MODULE}
            result = stage.recipes.fs_stage(blob, layout, retain | {
                MODULE: {"old": original, "payload": member},
            }, work, str(wrapper), "vendor_dlkm", candidate)
        assert result["changes"] == 1
        limit = BASE.stat().st_size
        stage.sign_image(candidate, "vendor_dlkm", stage.only_hash(descriptors, "vendor_dlkm"), limit)
        print(stage.avb("verify_image", "--image", candidate), end="", flush=True)
        with stage.mounted(candidate, work) as layout:
            assert digest(layout / MODULE) == new_sha
            assert digest(layout / SMC) == SMC_SHA
        assert candidate.stat().st_size == limit
        report = {
            "target": "vendor_dlkm_a", "file": OUTPUT.name, "size": limit,
            "sha256": digest(candidate), "previous_sha256": BASE_SHA,
            "vbmeta_sha256": VBMETA_SHA, "unchanged_vbmeta_flags": top.flags,
            "changed_paths": [MODULE], "entries_verified": result["entries_verified"],
            "old_module_sha256": original, "module_sha256": new_sha,
            "matched_import_crcs": crc_count, "device_tested": False,
        }
        try:
            with candidate.open("rb") as source, partial.open("xb") as destination:
                shutil.copyfileobj(source, destination, 1024 * 1024)
            assert digest(partial) == report["sha256"]
            partial.rename(OUTPUT)
        finally:
            partial.unlink(missing_ok=True)
        data = json.dumps(report, indent=2) + "\n"
        (HERE / "trace-verification.json").write_text(data)
        print(data, end="")


if __name__ == "__main__":
    main()

