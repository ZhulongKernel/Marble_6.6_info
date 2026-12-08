"""Find matching Marble device-tree selectors in OS2 and the existing 6.6 ZIP."""
import importlib.util
import io
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

here = Path(__file__).resolve().parent


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


survey = load("survey", here / "survey-hypert-ramdisk.py")
packer = load("profile", here / "build-hypert-profile.py")


def marble_entries(entries, scratch):
    selected = []
    for idx, (record, tree) in enumerate(entries):
        scratch.write_bytes(tree)
        compatible = subprocess.check_output(["fdtget", "-t", "s", scratch, "/", "compatible"],
                                             text=True).split()
        if not {"qcom,ukee", "qcom,ukee-mtp"}.intersection(compatible):
            continue
        selector = survey.dt_selector(scratch)
        if "24f" not in selector["qcom,msm-id"].split():
            continue
        selected.append({"entry": idx, "record_ids": record, "selector": selector})
    return selected


def main():
    os2, package, report = map(Path, sys.argv[1:])
    _, old_dtb, _, _ = survey.vendor_contents((os2 / "vendor_boot.img").read_bytes())
    old_page, old_dtbo = packer.dtbo_entries((os2 / "dtbo.img").read_bytes())
    with zipfile.ZipFile(package) as archive:
        new_page, new_dtbo = packer.dtbo_entries(archive.read("hardware/dtbo"))
        with zipfile.ZipFile(io.BytesIO(archive.read("components.zip"))) as components:
            recipe = json.loads(components.read("recipe.json"))
            target_dtb = components.read(recipe["vendor_boot"]["dtb"])
    old_dtb = [(None, tree) for tree in survey.trees(old_dtb)]
    new_dtb = [(None, tree) for tree in survey.trees(target_dtb)]
    result = {}
    with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-os2-trees-") as directory:
        tree = Path(directory) / "tree.dtb"
        for label, old, new in (("dtb", old_dtb, new_dtb), ("dtbo", old_dtbo, new_dtbo)):
            old_matches, new_matches = map(lambda entries: marble_entries(entries, tree), (old, new))
            result[label] = {"os2_entry_count": len(old), "target_entry_count": len(new), "os2_marble": old_matches,
                             "target_marble": new_matches,
                             "exact_selector_pairs": [{"os2": a["entry"], "target": b["entry"]}
                                                      for a in old_matches for b in new_matches
                                                      if (a["record_ids"], a["selector"]) == (b["record_ids"], b["selector"])]}
    result["dtbo"]["os2_page_bytes"] = old_page
    result["dtbo"]["target_page_bytes"] = new_page
    with report.open("x") as output:
        json.dump(result, output, indent=2)
        output.write("\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
