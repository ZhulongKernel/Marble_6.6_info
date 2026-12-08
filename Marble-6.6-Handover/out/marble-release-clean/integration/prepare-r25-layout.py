"""Prepare r25's hardware-only selectors and canonical replacement metadata."""
import hashlib
import importlib.util
import json
from pathlib import Path
import shutil
import stat
import struct
import sys
import tempfile
from zipfile import ZipFile

here = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("builder", here / "build-hypert-profile.py")
builder = importlib.util.module_from_spec(spec)
spec.loader.exec_module(builder)
stock = builder.base / "stock"
components, os2, output = map(Path, sys.argv[1:])
output.mkdir()

with ZipFile(components) as archive:
    recipe = json.loads(archive.read("recipe.json"))
    entries, _, _, _ = builder.survey.vendor_contents((stock / "vendor_boot.img").read_bytes())
    boot = {name: action.get("fields") or entries[name][0] for name, action in recipe["vendor_boot"]["paths"].items()
            if "payload" in action}
    with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-r25-target-layout-") as temp:
        scratch = Path(temp)
        image = scratch / "vendor_dlkm.img"
        shutil.copyfile(stock / image.name, image)
        with builder.recipes.mounted(image, scratch) as root:
            stock_inventory = builder.recipes.inventory(root)
    dlkm = {name: action.get("created_metadata") or stock_inventory[name]
            for name, action in recipe["filesystem"]["vendor_dlkm"].items() if "payload" in action}
    assert all(stat.S_ISREG(row["mode"]) and row["nlink"] == 1 for row in dlkm.values())
    for row in dlkm.values():
        # The payload digest lives in the components recipe, not this layout.
        row.pop("sha256", None)

(output / "module-layout.json").write_text(json.dumps({"vendor_boot": boot, "vendor_dlkm": dlkm}, sort_keys=True) + "\n")

for profile_dir, source in (("os2-profile", os2), ("hypert-profile", here / "hypert-readonly")):
    original = here / profile_dir
    settings = json.loads((original / "profile.json").read_text())
    dtbo = (source / "dtbo.img").read_bytes()
    magic, length = struct.unpack_from(">II", dtbo)
    assert magic == 0xd7b7ab1e and 64 <= length <= len(dtbo)
    profile = {"id": settings["id"], "dtbo_source": {"bytes": length, "sha256": hashlib.sha256(dtbo[:length]).hexdigest()},
               "vendor_boot_dtb_sha256": settings["recipe"]["vendor_boot"]["dtb_sha256"], "trees": settings["trees"]}
    profile["hardware"] = {"qcom,msm-id": "0000024f00010000", "qcom,board-id": "0001000800000000"}
    dest = output / profile_dir
    dest.mkdir()
    (dest / "profile.json").write_text(json.dumps(profile, indent=2, sort_keys=True) + "\n")
    for name in ("dtb", "dtbo"):
        shutil.copyfile(original / name, dest / name)
print("Prepared flexible r25 OS2 and HyperT selectors and target module metadata")
