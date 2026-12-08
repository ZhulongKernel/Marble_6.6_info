"""Build and audit the r29 installer using the verified r28 release and UFS/ICE pair."""
from copy import deepcopy
import hashlib
import json
from pathlib import Path
import shutil
import sys
import tempfile
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
INTEGRATION = HERE.parent
R28 = INTEGRATION / "Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r28.zip"
STORAGE = INTEGRATION / "sleep-diag/ufs-resume-candidate-20261121"
NAMES = ("ufs-qcom.ko", "qcom_ice.ko")

sys.path.insert(0, str(INTEGRATION / "r28-source"))
from assemble import check_file, digest, dump, repack


def inventory(archive):
    rows = {item.filename: (item.file_size, item.CRC) for item in archive.infolist()}
    assert len(rows) == len(archive.infolist())
    return rows


def changed_members(before, after):
    return {name for name in before.keys() | after.keys() if before.get(name) != after.get(name)}


def normalized(filename):
    return (HERE / filename).read_bytes().replace(b"\r\n", b"\n")


def assemble(destination, receipt):
    check_file(R28, R28.with_suffix(".sha256").read_text().split()[0])
    verification = json.loads((STORAGE / "verified.json").read_text())
    modules = {}
    for name in NAMES:
        record = verification["modules"][f"pm-level2/{name}"]
        path = STORAGE / "pm-level2" / name
        assert record["signed"] and set(record["placements"]) == {"vendor_boot", "vendor_dlkm"}
        check_file(path, record["sha256"])
        modules["lib/modules/" + name] = path.read_bytes()

    with tempfile.TemporaryDirectory(dir=destination.parent, prefix="assemble-r29-") as temp, ZipFile(R28) as original:
        temp = Path(temp)
        old_components, components = temp / "old-contents.zip", temp / "components.zip"
        with original.open("components.zip") as source, old_components.open("xb") as copy:
            shutil.copyfileobj(source, copy, 1 << 20)
        manifest = json.loads(original.read("overwrite.json"))
        manifest["prior"] = {
            "vendor_boot": {},
            "vendor_dlkm": {manifest.pop("charger"): [manifest.pop("previous_charger")]},
        }
        with ZipFile(old_components) as archive:
            recipe = json.loads(archive.read("recipe.json"))
            before_recipe = deepcopy(recipe)
            actions = {
                "vendor_boot": recipe["vendor_boot"]["paths"],
                "vendor_dlkm": recipe["filesystem"]["vendor_dlkm"],
            }
            additions = {}
            retired = set()
            for path, payload in modules.items():
                sha = digest(payload)
                new = "files/" + sha
                assert new not in archive.namelist()
                additions[new] = payload
                for partition, entries in actions.items():
                    previous = entries[path]["payload"]
                    old_sha = digest(archive.read(previous))
                    assert previous == "files/" + old_sha == "files/" + manifest[partition][path]
                    entries[path]["payload"] = new
                    manifest[partition][path] = sha
                    manifest["prior"][partition][path] = [old_sha]
                    retired.add(previous)
            assert len(retired) == len(additions) == len(modules)
            for path in retired:
                assert path not in dump(recipe)
            repack(archive, components, {"recipe.json": dump(recipe).encode(), **additions}, retired)
            with ZipFile(components) as updated:
                before, after = inventory(archive), inventory(updated)
                assert changed_members(before, after) == {"recipe.json", *additions, *retired}
                for addition, data in additions.items():
                    assert updated.read(addition) == data
                audited = json.loads(updated.read("recipe.json"))
                for path in modules:
                    for previous, current in [(before_recipe["vendor_boot"]["paths"], audited["vendor_boot"]["paths"]),
                                              (before_recipe["filesystem"]["vendor_dlkm"], audited["filesystem"]["vendor_dlkm"])]:
                        current[path]["payload"] = previous[path]["payload"]
                assert before_recipe == audited
        profile = json.loads(original.read("profile.json"))
        profile["release_revision"] = "r29"
        replacements = {
            "profile.json": dump(profile).encode(),
            "overwrite.json": dump(manifest).encode(),
            "components.zip": components,
            "install.sh": normalized("install.sh"),
            "stage/stage.py": normalized("stage.py"),
            "stage/recipes.py": normalized("recipes.py"),
        }
        expected = set(replacements)
        repack(original, destination, replacements)
        with ZipFile(destination) as updated:
            assert updated.testzip() is None
            before, after = inventory(original), inventory(updated)
            assert before.keys() == after.keys() and changed_members(before, after) == expected
    with destination.open("rb") as stream:
        sha = hashlib.file_digest(stream, "sha256").hexdigest()
    audited = {"sha256": sha, "issues": [], "changed_members": sorted(expected), "ufs_pm": "pm-level2",
               "driver_payloads": {name: digest(data) for name, data in modules.items()},
               "placements": ["vendor_boot", "vendor_dlkm"]}
    receipt.write_text(dump(audited))
    print(dump(audited))


if __name__ == "__main__":
    assemble(*(Path(arg).resolve() for arg in sys.argv[1:]))

