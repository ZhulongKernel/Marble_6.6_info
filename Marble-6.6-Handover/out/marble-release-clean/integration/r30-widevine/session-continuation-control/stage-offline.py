"""Rebuild the exact A-slot diagnostic backups with the two signed modules."""
from contextlib import redirect_stdout
from hashlib import sha256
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
PREVIOUS = HERE.parent / "listener-waiter-fix"
SESSION = HERE.parent / "tee-listener-fix/session128-diag"
helpers = runpy.run_path(str(PREVIOUS / "stage-offline.py"))
digest, verify_module, mkfs = (helpers[name] for name in ("digest", "verify_module", "MKFS"))
QSEE = "lib/modules/qseecom_dlkm.ko"
WATCHDOG = "lib/modules/qcom_wdt_core.ko"
inputs = {
    "vendor_dlkm": PREVIOUS / "vendor_dlkm_a-session128-waiter-fix.img",
    "vendor_boot": SESSION / "device-test/vendor_boot_a-session128.img",
    "vbmeta": helpers["VBMETA"],
}
expected = {
    "vendor_dlkm": "6576e3daa9d2afc8fa58352e286c2b68a1245bcbad2a2ef7288f666afffe5885",
    "vendor_boot": "281e96107bebe41531f23d975de7359010515e10936cfc2b76b6cb1b4f06c652",
    "vbmeta": "15f49c60b3cc46c3f9818f7d82890538ca21cf725671e939352d5d8edf8d0ef6",
}
targets = {part: HERE / f"{part}_a-session-continuation-control.img"
           for part in ("vendor_dlkm", "vendor_boot")}
markers = {
    QSEE: ("continue-past-128", "raw-enter", "raw-exit", "app-waiters-woken"),
    WATCHDOG: ("timer-fired", "worker-start", "ipi-enter", "ipi-exit", "user-wait",
               "user-ready", "pet-enter", "pet-exit", "timer-rearm", "irq-count-enter",
               "irq-count-exit", "bark", "bite-enter", "panic", "restart"),
}

assert all(digest(image) == expected[part] for part, image in inputs.items())
package = helpers["PACKAGE"]
assert digest(package) == "02367f2e94e90688a6dd9815b826404ab5be05643a9330c0cd452325349fdc95"
assert not any(p.exists() or p.with_suffix(".img.partial").exists() for p in targets.values())
with TemporaryDirectory(prefix="marble-continue-stage-", dir="/var/tmp") as temporary, ZipFile(package) as archive:
    work = Path(temporary)
    assert subprocess.check_output(["findmnt", "-T", work, "-no", "FSTYPE"], text=True).strip() == "ext4"
    for name in ("avbtool.py", "compat.py", "image_layout.py", "recipes.py", "stage.py", "standby.py"):
        (work / name).write_bytes(archive.read("stage/" + name))
    sys.path.insert(0, str(work))
    import stage
    from image_layout import parse_cpio, raw_cpio, vendor_parts

    stage.recipes.mounted = stage.mounted
    signer, descriptors, _ = stage.avb_info(inputs["vbmeta"])
    assert signer.flags == 3
    wrapper = work / "mkfs"
    wrapper.write_text(f'#!/bin/sh\nexec "{mkfs}" --workers=2 "$@"\n')
    wrapper.chmod(0o700)
    original = work / "original.img"
    shutil.copyfile(inputs["vendor_dlkm"], original)
    assert digest(original) == expected["vendor_dlkm"]
    outputs = {part: work / f"{part}.img" for part in targets}
    report = {"base_sha256": expected, "base_vbmeta_flags": signer.flags,
              "device_tested": False, "modules": {}, "images": {}}
    with ZipFile(BytesIO(), "w") as components, stage.mounted(original, work) as layout:
        recipe = {}
        for path in (QSEE, WATCHDOG):
            new = HERE / Path(path).name
            blob = new.read_bytes()
            assert all(("phase=" + marker).encode() in blob for marker in markers[path])
            assert not any(name in blob for name in (b"qsee-continue.", b"marble-wdt-continue."))
            # Reuse the existing certificate/CRC check with the actual captured module.
            with redirect_stdout(StringIO()):
                crcs = verify_module(layout / path, new, work)
            print(f"PASS {path}: PKCS#7 content signature, {crcs} matching ABI CRCs", flush=True)
            old_sha, new_sha = digest(layout / path), sha256(blob).hexdigest()
            assert old_sha != new_sha
            recipe[path] = {"old": old_sha, "payload": "files/" + new_sha}
            components.writestr(recipe[path]["payload"], blob)
            report["modules"][path] = {"sha256": new_sha, "base_sha256": old_sha, "import_crcs": crcs}
        retained = {path: {"old": entry["sha256"], "keep": True}
                    for path, entry in stage.recipes.inventory(layout).items()
                    if stage.recipes.is_dlkm_driver(path) and path not in recipe}
        fs = stage.recipes.fs_stage(components, layout, retained | recipe, work, str(wrapper),
                                    "vendor_dlkm", outputs["vendor_dlkm"])
        assert fs["changes"] == 2
        report["vendor_dlkm_entries_verified"] = fs["entries_verified"]

        boot = inputs["vendor_boot"].read_bytes()
        _, ram, dtb, table, bootconfig = vendor_parts(boot)
        before = parse_cpio(raw_cpio(ram))
        assert sha256(before[WATCHDOG][1]).hexdigest() == recipe[WATCHDOG]["old"]
        outputs["vendor_boot"].write_bytes(stage.recipes.boot_stage(
            components, boot, {"dtb_sha256": sha256(dtb).hexdigest(), "paths": {WATCHDOG: recipe[WATCHDOG]}},
            target_dtb=dtb, module_update_only=True))

    for part, image in outputs.items():
        limit = inputs[part].stat().st_size
        stage.sign_image(image, part, stage.only_hash(descriptors, part), limit)
        print(stage.avb("verify_image", "--image", image), end="", flush=True)
        assert image.stat().st_size == limit
        report["images"][part + "_a"] = {"file": targets[part].name,
                                        "bytes": limit, "sha256": digest(image)}
    with stage.mounted(outputs["vendor_dlkm"], work) as layout:
        for path in (QSEE, WATCHDOG):
            assert digest(layout / path) == report["modules"][path]["sha256"]
    _, ram, got_dtb, got_table, got_bootconfig = vendor_parts(outputs["vendor_boot"].read_bytes())
    assert (got_dtb, got_table[4:], got_bootconfig) == (dtb, table[4:], bootconfig)
    after = parse_cpio(raw_cpio(ram))
    assert after.keys() == before.keys()
    assert {path for path in after if after[path] != before[path]} == {WATCHDOG}
    fields = before[WATCHDOG][0].copy()
    fields[6] = len(after[WATCHDOG][1])  # newc c_filesize
    assert after[WATCHDOG][0] == fields
    assert sha256(after[WATCHDOG][1]).hexdigest() == report["modules"][WATCHDOG]["sha256"]
    report["vendor_boot_entries_verified"] = len(after)
    pending = {part: destination.with_suffix(".img.partial") for part, destination in targets.items()}
    try:
        for part, dest in pending.items():
            with outputs[part].open("rb") as source, dest.open("xb") as target:
                shutil.copyfileobj(source, target, 1024 * 1024)
            assert digest(dest) == report["images"][part + "_a"]["sha256"]
        for part, dest in pending.items():
            dest.rename(targets[part])
    finally:
        for dest in pending.values():
            dest.unlink(missing_ok=True)
    (HERE / "verification.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, indent=2))
