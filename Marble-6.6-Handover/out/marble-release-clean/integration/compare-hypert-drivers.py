"""Compare captured HyperT drivers with the stock recipe on WSL loop devices."""
from pathlib import Path
import importlib.util
import json
import shutil
import sys
import tempfile
import zipfile

here = Path(__file__).resolve().parent
base = here.parents[1] / "marble-66-analysis-20261115"
spec = importlib.util.spec_from_file_location("recipes", base / "marble-510-to-66-cardzip-r17/partition-recipes.py")
recipes = importlib.util.module_from_spec(spec)
spec.loader.exec_module(recipes)
from image_layout import parse_cpio, raw_cpio, vendor_parts

with zipfile.ZipFile(sys.argv[1]) as bundle:
    recipe = json.loads(bundle.read("recipe.json"))
capture = here / "hypert-readonly"
report = {}
with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-hypert-survey-") as directory:
    work = Path(directory)
    for partition in ("vendor", "vendor_dlkm"):
        local = work / f"{partition}.img"
        shutil.copyfile(capture / local.name, local)
        with recipes.mounted(local, work) as root:
            inventory = recipes.inventory(root)
        wanted = recipe["filesystem"][partition]
        report[partition] = {
            "recipe_entries": len(wanted),
            "unexpected_active_driver_files": sorted(rel for rel in inventory
                if partition == "vendor_dlkm" and recipes.is_dlkm_driver(rel) and rel not in wanted),
            "changed_from_recipe_base": sorted(rel for rel, action in wanted.items()
                if inventory.get(rel, {}).get("sha256") != action["old"]),
        }
    payload = (capture / "vendor_boot.img").read_bytes()
    _, ramdisk, dtb, _, _ = vendor_parts(payload)
    cpio = parse_cpio(raw_cpio(ramdisk))
    wanted = recipe["vendor_boot"]
    report["vendor_boot"] = {
        "dtb_matches": recipes.digest(dtb) == wanted["dtb_sha256"],
        "recipe_entries": len(wanted["paths"]),
        "changed_from_recipe_base": sorted(rel for rel, action in wanted["paths"].items()
            if (recipes.digest(cpio[rel][1]) if rel in cpio else None) != action["old"]),
    }
print(json.dumps(report, indent=2))
