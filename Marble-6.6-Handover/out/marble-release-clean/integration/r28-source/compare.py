"""Audit r28 release deltas, including the rebuilt Recovery's partition hash."""
import hashlib
import io
import json
from pathlib import Path
import sys
from zipfile import ZipFile

from assemble import CHARGER, INTEGRATION, R27, RECOVERY, digest


def directory(archive):
    entries = {item.filename: (item.file_size, item.CRC) for item in archive.infolist()}
    assert len(entries) == len(archive.infolist())
    return entries


def diff(before, after):
    return ({name for name in before.keys() & after.keys() if before[name] != after[name]},
            after.keys() - before.keys(), before.keys() - after.keys())


with ZipFile(R27) as old, ZipFile(sys.argv[1]) as new:
    before, after = directory(old), directory(new)
    changed, added, removed = diff(before, after)
    planned = {"install.sh", "stage/stage.py", "stage/recipes.py", "components.zip", "profile.json",
               "recovery/skyward-v4"}
    assert planned <= changed <= planned | {"recovery/skyward-avb-footer"}, changed
    assert added == {"overwrite.json"} and not removed
    for name in ("kernels/rootless", "kernels/nova"):
        assert digest(old.read(name)) == digest(new.read(name))
    with ZipFile(io.BytesIO(old.read("components.zip"))) as a, ZipFile(io.BytesIO(new.read("components.zip"))) as b:
        recipes, added_blobs, removed_blobs = diff(directory(a), directory(b))
        assert recipes == {"recipe.json"}
        module_hash = digest(CHARGER.read_bytes())
        assert added_blobs == {"files/" + module_hash}
        assert removed_blobs == {"files/de21864f9cf965010f77f9a02432a9c23202d788832a3814b437930cdb80b290"}
        assert digest(b.read("files/" + module_hash)) == module_hash
    boot = new.read("recovery/skyward-v4")
    footer = new.read("recovery/skyward-avb-footer")
    assert digest(boot.ljust(104857600 - 64, b"\0") + footer) == digest(RECOVERY.read_bytes())
    report = {"changed": sorted(changed), "added": sorted(added), "removed": sorted(removed),
              "untouched_members": len(before) - len(changed), "charging_module": module_hash,
              "recovery_sha256": digest(RECOVERY.read_bytes())}
(INTEGRATION / "r28-zip-diff.json").write_text(json.dumps(report, indent=2) + "\n")
print(json.dumps(report, indent=2))
