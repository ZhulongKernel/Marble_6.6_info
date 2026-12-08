"""Identify the kernel generation of modules on the captured and official bases."""
from collections import Counter
import importlib.util
import json
from pathlib import Path
import re
import shutil
import tempfile

here = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("builder", here / "build-hypert-profile.py")
builder = importlib.util.module_from_spec(spec)
spec.loader.exec_module(builder)
stock = builder.base / "stock"
pattern = re.compile(rb"\x00vermagic=([^\x00]+)")


def versions(blobs):
    names = Counter()
    for blob in blobs:
        match = pattern.search(blob)
        if match is not None:
            names[match.group(1).decode()] += 1
        else:
            names["no vermagic field"] += 1
    return dict(names)


result = {}
with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-r25-hypert-origin-") as temp:
    work = Path(temp)
    for name, root in (("captured_a", here / "hypert-readonly"), ("os3050", stock),
                       ("clean_hypert", here / "hypert-clean")):
        entries, _, _, _ = builder.survey.vendor_contents((root / "vendor_boot.img").read_bytes())
        base = work / (name + ".img")
        shutil.copyfile(root / "vendor_dlkm.img", base)
        with builder.recipes.mounted(base, work) as mount:
            result[name] = {"vendor_boot": versions(body for rel, (_, body) in entries.items() if rel.endswith(".ko")),
                            "vendor_dlkm": versions(path.read_bytes() for path in (mount / "lib/modules").glob("*.ko"))}
with (here / "hypert-clean/module-origin-comparison.json").open("x") as out:
    json.dump(result, out, indent=2)
    out.write("\n")
print(json.dumps(result, indent=2))
