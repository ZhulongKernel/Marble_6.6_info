"""Stage C from the proven A image and audit its single-file delta."""
from io import BytesIO
import json
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
BASE = runpy.run_path(str(HERE / "stage-ab-images.py"))
CHECK = BASE["CHECK"]
digest = CHECK["digest"]
MODULE = BASE["MODULE"]
C_MODULE_SHA = "c03bcf98b8a3bb078ff0cdad9744c7895b894b13fa068dbecd5fa343feec4be8"


def stage_group(variant, row, module_sha):
    manifest = json.loads((HERE / "ab-image-verification.json").read_text())
    original = HERE / row["file"]
    new = HERE / f"smcinvoke-server-{variant}.ko"
    target = HERE / f"vendor_dlkm_a-r30-listener10-{variant}.img"
    assert digest(original) == row["sha256"] and digest(new) == module_sha
    assert digest(CHECK["PACKAGE"]) == BASE["PACKAGE_SHA"]
    assert digest(CHECK["VBMETA"]) == BASE["VBMETA_SHA"]
    with TemporaryDirectory(prefix="marble-group-c-stage-", dir="/var/tmp") as td, ZipFile(CHECK["PACKAGE"]) as archive:
        work = Path(td)
        assert subprocess.check_output(["findmnt", "-T", work, "-no", "FSTYPE"], text=True).strip() == "ext4"
        for name in ("avbtool.py", "compat.py", "image_layout.py", "recipes.py", "stage.py", "standby.py"):
            (work / name).write_bytes(archive.read("stage/" + name))
        sys.path.insert(0, str(work))
        import stage

        stage.recipes.mounted = stage.mounted
        wrapper = work / "mkfs"
        wrapper.write_text(f'#!/bin/sh\nexec "{CHECK["MKFS"]}" --workers=2 "$@"\n')
        wrapper.chmod(0o700)
        before = work / "a.img"
        candidate = work / "vendor_dlkm.img"
        shutil.copyfile(original, before)
        assert digest(before) == row["sha256"]
        with stage.mounted(before, work) as layout, ZipFile(BytesIO(), "w") as zip_file:
            assert digest(layout / MODULE) == row["module_sha256"]
            assert digest(layout / BASE["QSEE"]) == row["qseecom_sha256"]
            imports = CHECK["verify_module"](layout / MODULE, new, work)
            entries = stage.recipes.inventory(layout)
            recipe = {path: {"old": item["sha256"], "keep": True} for path, item in entries.items()
                      if stage.recipes.is_dlkm_driver(path) and path != MODULE}
            member = "files/" + module_sha
            zip_file.writestr(member, new.read_bytes())
            recipe[MODULE] = {"old": row["module_sha256"], "payload": member}
            result = stage.recipes.fs_stage(zip_file, layout, recipe, work, str(wrapper),
                                             "vendor_dlkm", candidate)
        assert result["changes"] == 1
        header, descriptors, _ = stage.avb_info(CHECK["VBMETA"])
        assert header.flags == manifest["existing_vbmeta_flags"]
        stage.sign_image(candidate, "vendor_dlkm", stage.only_hash(descriptors, "vendor_dlkm"), row["bytes"])
        print(stage.avb("verify_image", "--image", candidate), flush=True)
        with stage.mounted(candidate, work) as layout:
            entries[MODULE] = dict(entries[MODULE], sha256=module_sha)
            assert stage.recipes.inventory(layout) == entries
        BASE["publish"](candidate, target, digest)
    report = {
        "variant": variant, "file": target.name, "sha256": digest(target), "bytes": target.stat().st_size,
        "base_image_sha256": row["sha256"], "module_sha256": module_sha,
        "qseecom_sha256": row["qseecom_sha256"], "import_crcs": imports,
        "changed_paths": [MODULE], "inventory_entries": len(entries),
    }
    data = json.dumps(report, indent=2) + "\n"
    (HERE / f"{variant.lower()}-image-verification.json").write_text(data)
    print(data, end="")


if __name__ == "__main__":
    manifest = json.loads((HERE / "ab-image-verification.json").read_text())
    row, = [row for row in manifest["images"] if row["variant"] == "A"]
    stage_group("C", row, C_MODULE_SHA)

