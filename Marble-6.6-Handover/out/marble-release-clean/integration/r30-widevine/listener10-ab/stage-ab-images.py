"""Build Listener 10 A/B images from the captured r30 vendor_dlkm byte baseline."""
from io import BytesIO
from hashlib import sha256
import json
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
CHECK = runpy.run_path(str(ROOT / "listener-waiter-fix/stage-offline.py"))
BASE = ROOT / "tee-listener-fix/device-test/vendor_dlkm_a-before-qsee.img"
BASE_SHA = "385762b0e590b84dbd5d3f973f062b7f03ff47253f805d5edd13bcaed163a6bf"
VBMETA_SHA = "15f49c60b3cc46c3f9818f7d82890538ca21cf725671e939352d5d8edf8d0ef6"
PACKAGE_SHA = "02367f2e94e90688a6dd9815b826404ab5be05643a9330c0cd452325349fdc95"
MODULE = "lib/modules/smcinvoke_dlkm.ko"
MODULE_SHA = "b496332bf909b72fb8c9fd96c90fdb775fd51a630272806d6f7b1dd2460477ac"
QSEE = "lib/modules/qseecom_dlkm.ko"
QSEE_SHA = "d030c3a6942bb4abb0941c2b6c6213cb2b6b0367e7a4a17caccfb6538e36aa93"
CAPTURED_MODULE_SHA = "a3e5af0913c5fa7c62b0a2280fcade29ab57b48b78862c184100bd6143e2e8b3"
CWB = ROOT.parent / "r30-cwb-combined/Marble-HyperOS-r30-UFS-Sixzone-CWB.zip"
CWB_SHA = "851bf774ac276e0b8c537c214ea114a89fc44661d6a092adcf2806350c30d287"
VENDOR = ROOT / "session-continuation-control/ssgtzd-ab/vendor_a-before-ssgtzd.img"
VENDOR_SHA = "e38aaea1fc6c97219bfd560afd760e3dbca0651332ac5fa89104bdefeca6b679"
STOCK = ROOT.parent / "hypert-readonly/vendor.img"
VENDOR_BOOT = ROOT / "device-test/rollback-a/vendor_boot_a.img"
VENDOR_BOOT_SHA = "81b4593c5232269f841f83f4527d1c414df0b212d22aee72602a11a751b25698"
CRYPTO = "lib64/liboemcrypto.so"
PRIVATE = "lib64/libwidevine_ta_port.so"
STOCK_FILES = {
    CRYPTO: "a663a6dfdc82b0a262846d21c6264dc62c6071412e2cbabab3e7ff30fc346b08",
    "lib64/libminkdescriptor.so": "b4202c8ceb649a829f00d8d5bfd548de7bfbb42d9370056be77791e88b234c63",
    "lib64/libtrustedapploader.so": "460c67bee140ffba5ac4587dc3b54b5ea86b728094523596f3841abc09e33839",
    "bin/ssgtzd": "7a28dbe141b4259047252b913b0922f3a9d5b27762f4e4d104dcb0b16a26f16a",
}
MODIFIED_CRYPTO = "53bdd6881c7d2d0ce17cdcd93b313f473b39eb268ab139e08e28f1aaf359040f"
MODIFIED_PRIVATE = "3a833124b9ebc67067228cb8b5e0ebc3ea182dc2ca5c60130d4a90e83ada0d50"
VARIANTS = (
    ("A", "smcinvoke-server-A.ko", "bf129462199a2edee366e5ae7315aca9f9e46acbc7347a549a4c1d9933776f30"),
    ("B", "smcinvoke-server-B-native-ack.ko", "efb02d1e00763cde552f150122e853af14bfa7879c96317eac69225140371c02"),
)


def publish(source, target, digest):
    partial = target.with_suffix(".img.partial")
    if target.exists() or partial.exists():
        raise FileExistsError(target)
    try:
        with source.open("rb") as data, partial.open("xb") as output:
            shutil.copyfileobj(data, output, 1024 * 1024)
        assert digest(partial) == digest(source)
        partial.rename(target)
    finally:
        partial.unlink(missing_ok=True)


def build_variant(stage, work, before, descriptor, wrapper, label, module, expected):
    digest = CHECK["digest"]
    candidate = work / "vendor_dlkm.img"
    output = HERE / ("vendor_dlkm_a-r30-listener10-" + label + ".img")
    with stage.mounted(before, work) as layout, ZipFile(BytesIO(), "w") as changes:
        assert digest(layout / MODULE) == CAPTURED_MODULE_SHA
        assert digest(layout / QSEE) == QSEE_SHA
        assert digest(module) == expected
        imports = CHECK["verify_module"](layout / MODULE, module, work)
        baseline = stage.recipes.inventory(layout)
        if output.exists():
            shutil.copyfile(output, candidate)
        else:
            member = "files/" + expected
            changes.writestr(member, module.read_bytes())
            replacements = {
                name: {"old": item["sha256"], "keep": True}
                for name, item in baseline.items()
                if stage.recipes.is_dlkm_driver(name) and name != MODULE
            }
            replacements[MODULE] = {"old": CAPTURED_MODULE_SHA, "payload": member}
            result = stage.recipes.fs_stage(
                changes, layout, replacements, work, str(wrapper), "vendor_dlkm", candidate)
            assert result["changes"] == 1
            stage.sign_image(candidate, "vendor_dlkm", descriptor, before.stat().st_size)
    print(stage.avb("verify_image", "--image", candidate), flush=True)
    assert candidate.stat().st_size == before.stat().st_size
    with stage.mounted(candidate, work) as layout:
        after = stage.recipes.inventory(layout)
        assert set(baseline) == set(after)
        differences = [name for name, item in baseline.items() if item != after[name]]
        assert differences == [MODULE], differences
        assert after[MODULE] == dict(baseline[MODULE], sha256=expected)
    if output.exists():
        assert digest(output) == digest(candidate)
    else:
        publish(candidate, output, digest)
    candidate.unlink()
    return {
        "variant": label, "file": output.name, "sha256": digest(output),
        "bytes": output.stat().st_size, "module_sha256": expected,
        "qseecom_sha256": baseline[QSEE]["sha256"], "changed_paths": differences,
        "import_crcs": imports, "inventory_entries": len(baseline),
    }


def original_module(work, digest):
    assert digest(CWB) == CWB_SHA
    path = work / "r30-smcinvoke.ko"
    with ZipFile(CWB) as cardzip, ZipFile(BytesIO(cardzip.read("components.zip"))) as payload:
        recipe = json.loads(payload.read("recipe.json"))["filesystem"]["vendor_dlkm"]
        assert recipe[MODULE]["payload"] == "files/" + MODULE_SHA
        assert recipe[QSEE]["payload"] == "files/" + QSEE_SHA
        path.write_bytes(payload.read(recipe[MODULE]["payload"]))
    assert digest(path) == MODULE_SHA
    return path


def build_vendor(stage, work, wrapper):
    digest = CHECK["digest"]
    before = work / "vendor-before.img"
    candidate = work / "vendor.img"
    shutil.copyfile(VENDOR, before)
    assert digest(before) == VENDOR_SHA
    captured_descriptor = stage.only_hash(stage.avb_info(before)[1], "vendor")
    assert hasattr(captured_descriptor, "digest") and not hasattr(captured_descriptor, "root_digest")
    dump = CHECK["MKFS"].with_name("dump.erofs")
    stock_blob = subprocess.check_output([dump, "--cat", "--path=/" + CRYPTO, STOCK])
    assert sha256(stock_blob).hexdigest() == STOCK_FILES[CRYPTO]
    member = "files/" + STOCK_FILES[CRYPTO]
    with stage.mounted(before, work) as layout, ZipFile(BytesIO(), "w") as changes:
        assert digest(layout / CRYPTO) == MODIFIED_CRYPTO
        assert digest(layout / PRIVATE) == MODIFIED_PRIVATE
        assert all(digest(layout / path) == value for path, value in STOCK_FILES.items()
                   if path != CRYPTO)
        baseline = stage.recipes.inventory(layout)
        changes.writestr(member, stock_blob)
        recipe = {
            CRYPTO: {"old": MODIFIED_CRYPTO, "payload": member},
            PRIVATE: {"old": MODIFIED_PRIVATE},
        }
        result = stage.recipes.fs_stage(changes, layout, recipe, work, str(wrapper), "vendor", candidate)
    assert result["changes"] == 2
    stage.sign_image(candidate, "vendor", captured_descriptor, before.stat().st_size,
                     use_hash_footer=True)
    print(stage.avb("verify_image", "--image", candidate), flush=True)
    assert candidate.stat().st_size == before.stat().st_size
    with stage.mounted(candidate, work) as layout:
        after = stage.recipes.inventory(layout)
        baseline.pop(PRIVATE)
        baseline[CRYPTO] = dict(baseline[CRYPTO], sha256=STOCK_FILES[CRYPTO])
        assert after == baseline
        assert all(digest(layout / path) == value for path, value in STOCK_FILES.items())
    output = HERE / "vendor_a-r30-stock-qtee-userspace.img"
    publish(candidate, output, digest)
    return {"file": output.name, "sha256": digest(output), "bytes": output.stat().st_size,
            "changed_paths": [CRYPTO, PRIVATE], "stock_files": STOCK_FILES,
            "inventory_entries": len(after)}


def main():
    digest = CHECK["digest"]
    package, vbmeta = CHECK["PACKAGE"], CHECK["VBMETA"]
    assert digest(BASE) == BASE_SHA
    assert digest(package) == PACKAGE_SHA
    assert digest(vbmeta) == VBMETA_SHA
    assert digest(VENDOR_BOOT) == VENDOR_BOOT_SHA
    with TemporaryDirectory(prefix="marble-listener10-stage-", dir="/var/tmp") as temp, ZipFile(package) as archive:
        work = Path(temp)
        fs = subprocess.check_output(["findmnt", "-T", work, "-no", "FSTYPE"], text=True)
        assert fs.strip() == "ext4"
        for name in ("avbtool.py", "compat.py", "image_layout.py", "recipes.py", "stage.py", "standby.py"):
            (work / name).write_bytes(archive.read("stage/" + name))
        sys.path.insert(0, str(work))
        import stage

        stage.recipes.mounted = stage.mounted
        wrapper = work / "mkfs"
        wrapper.write_text(f'#!/bin/sh\nexec "{CHECK["MKFS"]}" --workers=2 "$@"\n')
        wrapper.chmod(0o700)
        before = work / "r30.img"
        shutil.copyfile(BASE, before)
        assert digest(before) == BASE_SHA
        header, descriptors, _ = stage.avb_info(vbmeta)
        assert header.flags == 3
        descriptor = stage.only_hash(descriptors, "vendor_dlkm")
        variants = [("baseline", original_module(work, digest), MODULE_SHA)]
        variants.extend((label, HERE / filename, expected) for label, filename, expected in VARIANTS)
        images = [build_variant(stage, work, before, descriptor, wrapper, label, module, expected)
                  for label, module, expected in variants]
        vendor = build_vendor(stage, work, wrapper)
    report = {
        "base_sha256": BASE_SHA, "unchanged_vbmeta_sha256": VBMETA_SHA,
        "existing_vbmeta_flags": header.flags, "images": images, "common_vendor": vendor,
        "common_vendor_boot_sha256": VENDOR_BOOT_SHA, "device_tested": False,
    }
    data = json.dumps(report, indent=2) + "\n"
    (HERE / "ab-image-verification.json").write_text(data)
    print(data, end="")


if __name__ == "__main__":
    main()

