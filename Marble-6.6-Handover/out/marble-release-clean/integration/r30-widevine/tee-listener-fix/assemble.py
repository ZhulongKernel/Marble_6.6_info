"""Assemble the same Widevine test package with a bounded QSEECom listener loop."""
from copy import copy
from hashlib import file_digest, sha256
import json
from pathlib import Path
import shutil
import sys
import tempfile
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from build import copy_entry, json_bytes

SOURCE = HERE.parent / "Marble-HyperOS-r30-Widevine-OFFLINE-TEST.zip"
NAME = "Marble-HyperOS-r30-Widevine-QSEECom-OFFLINE-TEST.zip"
MODULE = "lib/modules/qseecom_dlkm.ko"
OLD = "d030c3a6942bb4abb0941c2b6c6213cb2b6b0367e7a4a17caccfb6538e36aa93"
SOURCE_SHA = "cf77a4a504de8bcf474eb46114e30e1a6b914a549a1e628c3bcd32461c227803"


def digest(path):
    with path.open("rb") as data:
        return file_digest(data, "sha256").hexdigest()


def main():
    payload = (HERE / "qseecom_dlkm.ko").read_bytes()
    new = sha256(payload).hexdigest()
    assert new != OLD and payload.endswith(b"~Module signature appended~\n")
    assert digest(SOURCE) == SOURCE_SHA
    target = HERE / NAME
    pending = HERE / (NAME + ".partial")
    if target.exists() or pending.exists():
        raise FileExistsError(target)
    with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-qsee-zip-") as work, ZipFile(SOURCE) as source:
        nested = Path(work) / "components.zip"
        with source.open("components.zip") as member, ZipFile(member) as components, ZipFile(nested, "x") as updated:
            recipe = json.loads(components.read("recipe.json"))
            action = recipe["filesystem"]["vendor_dlkm"][MODULE]
            assert action["payload"] == "files/" + OLD
            assert sha256(components.read(action["payload"])).hexdigest() == OLD
            action["payload"] = "files/" + new
            action["created_metadata"]["sha256"] = new
            for info in components.infolist():
                if info.filename == "files/" + OLD:
                    copy_entry(components, updated, info, payload, name="files/" + new)
                else:
                    copy_entry(components, updated, info, json_bytes(recipe) if info.filename == "recipe.json" else None)
        config = json.loads(source.read("profile.json"))
        config["release_revision"] = "r30-widevine-qseecom-test"
        overwrite = json.loads(source.read("overwrite.json"))
        assert overwrite["vendor_dlkm"][MODULE] == OLD
        overwrite["vendor_dlkm"][MODULE] = new
        overwrite["prior"]["vendor_dlkm"].setdefault(MODULE, []).append(OLD)
        edits = {"profile.json": json_bytes(config), "overwrite.json": json_bytes(overwrite)}
        temporary_zip = Path(work) / NAME
        with ZipFile(temporary_zip, "x") as output:
            for info in source.infolist():
                if info.filename == "components.zip":
                    with output.open(copy(info), "w") as stream, nested.open("rb") as content:
                        shutil.copyfileobj(content, stream, 1024 * 1024)
                else:
                    copy_entry(source, output, info, edits.get(info.filename))
        with ZipFile(temporary_zip) as output:
            assert output.testzip() is None
            previous = {info.filename: (info.CRC, info.file_size) for info in source.infolist()}
            changed = {info.filename for info in output.infolist()
                       if previous.get(info.filename) != (info.CRC, info.file_size)}
            assert changed == {"profile.json", "overwrite.json", "components.zip"}
        checksum = digest(temporary_zip)
        try:
            with temporary_zip.open("rb") as incoming, pending.open("xb") as outgoing:
                shutil.copyfileobj(incoming, outgoing, 1024 * 1024)
            assert digest(pending) == checksum
            pending.rename(target)
        finally:
            if pending.exists():
                pending.unlink()
    (HERE / "package.sha256").write_text(f"{checksum}  {NAME}\n", encoding="ascii")
    print(checksum, target)


if __name__ == "__main__":
    main()
