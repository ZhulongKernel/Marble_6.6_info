"""Reproduce the six metadata readbacks in a temporary, read-only YARP mount."""
from pathlib import Path
import json
import os
import stat
import sys
import zipfile

sys.path.insert(0, str(Path(__file__).resolve().parent / 'stage'))
import stage
import recipes

work = Path(sys.argv[1])
source = Path(sys.argv[2])
package = sys.argv[3]
recipes.mounted = stage.mounted
original_error = recipes.raise_if

with zipfile.ZipFile(package) as installer:
    stage.copy_member(installer, "components.zip", work / "components.zip")
with zipfile.ZipFile(work / "components.zip") as components:
    recipe = json.loads(components.read("recipe.json"))["filesystem"]["vendor"]
    added = {name: action for name, action in recipe.items() if "created_metadata" in action}

    def show_records(image, folder):
        from contextlib import contextmanager

        @contextmanager
        def readback():
            with stage.mounted(image, folder) as root:
                for rel, action in sorted(added.items()):
                    expected = dict(action["created_metadata"], sha256=action["payload"].split("/")[1])
                    path = root / rel
                    record = recipes.inventory(path)["."]
                    fields = {name: {"expected": expected[name], "actual": record.get(name),
                                     "match": expected[name] == record.get(name)}
                              for name in ("sha256", "mode", "uid", "gid", "mtime_ns", "nlink", "rdev")}
                    for label, value in expected["xattrs"].items():
                        try:
                            direct = os.getxattr(path, label, follow_symlinks=False).hex()
                        except OSError as error:
                            direct = {"errno": error.errno}
                        fields[label] = {"expected": value, "actual": record["xattrs"].get(label),
                                         "direct_getxattr": direct, "match": value == record["xattrs"].get(label)}
                    print(json.dumps({"file": rel, "fields": fields, "xattrs": record["xattrs"]}), flush=True)
                yield root

        return readback()

    with stage.mounted(source, work) as stock:
        recipes.mounted = show_records
        recipes.fs_stage(components, stock, recipe, work, "mkfs.erofs", "vendor", work / "vendor.img")
print("VENDOR READBACK PASS", flush=True)
