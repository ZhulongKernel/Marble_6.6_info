"""Assemble the diagnostic modules into the validated r30 dynamic installer."""
from copy import copy
from hashlib import file_digest, sha256
import json
from pathlib import Path
import shutil
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
from build import copy_entry, json_bytes

PREVIOUS = HERE.parent / "Marble-HyperOS-r30-Widevine-QSEECom-OFFLINE-TEST.zip"
PACKAGE = HERE / "Marble-HyperOS-r30-Widevine-QSEECom-Session128-DIAG.zip"
PREVIOUS_SHA = "c120aae0bcfa8e5301078f96963a3bbdd6bab1dd1797ca40e87e664cb396dce1"
QSEE = "lib/modules/qseecom_dlkm.ko"
WATCHDOG = "lib/modules/qcom_wdt_core.ko"
MODULES = {"vendor_dlkm": (QSEE, WATCHDOG), "vendor_boot": (WATCHDOG,)}


def sha(path):
    with path.open("rb") as stream:
        return file_digest(stream, "sha256").hexdigest()


def assemble():
    assert sha(PREVIOUS) == PREVIOUS_SHA
    payload = {path: (HERE / Path(path).name).read_bytes() for path in (QSEE, WATCHDOG)}
    pending = PACKAGE.with_suffix(".zip.partial")
    if PACKAGE.exists() or pending.exists():
        raise FileExistsError(PACKAGE)
    with TemporaryDirectory(prefix="marble-qsee128-package-", dir="/var/tmp") as temp, ZipFile(PREVIOUS) as src:
        work = Path(temp)
        components_path = work / "components.zip"
        manifest = json.loads(src.read("overwrite.json"))
        profile = json.loads(src.read("profile.json"))
        profile["release_revision"] = "r30-widevine-qseecom-session128-diag"
        replaced = {}
        with ZipFile(src.open("components.zip")) as components, ZipFile(components_path, "x") as updated:
            recipe = json.loads(components.read("recipe.json"))
            for part, paths in MODULES.items():
                for path in paths:
                    old = manifest[part][path]
                    new = sha256(payload[path]).hexdigest()
                    assert old != new and payload[path].endswith(b"~Module signature appended~\n")
                    action = (recipe["vendor_boot"]["paths"] if part == "vendor_boot"
                              else recipe["filesystem"][part])[path]
                    assert action["payload"] == "files/" + old
                    assert sha256(components.read(action["payload"])).hexdigest() == old
                    replaced[action["payload"]] = ("files/" + new, payload[path])
                    (HERE / ("original-" + Path(path).name)).write_bytes(components.read(action["payload"]))
                    action["payload"] = "files/" + new
                    if "created_metadata" in action:
                        action["created_metadata"]["sha256"] = new
                    manifest["prior"][part].setdefault(path, []).append(old)
                    manifest[part][path] = new
            assert len(replaced) == 2
            encoded = json_bytes(recipe)
            for member in components.infolist():
                if member.filename in replaced:
                    name, data = replaced[member.filename]
                    copy_entry(components, updated, member, data, name=name)
                else:
                    copy_entry(components, updated, member,
                               encoded if member.filename == "recipe.json" else None)
        changes = {"profile.json": json_bytes(profile), "overwrite.json": json_bytes(manifest)}
        temp_zip = work / PACKAGE.name
        with ZipFile(temp_zip, "x") as dst:
            for member in src.infolist():
                if member.filename == "components.zip":
                    with dst.open(copy(member), "w") as target, components_path.open("rb") as staged:
                        shutil.copyfileobj(staged, target, 1024 * 1024)
                else:
                    copy_entry(src, dst, member, changes.get(member.filename))
        with ZipFile(temp_zip) as package:
            assert package.testzip() is None
            before = {entry.filename: (entry.file_size, entry.CRC) for entry in src.infolist()}
            after = {entry.filename: (entry.file_size, entry.CRC) for entry in package.infolist()}
            assert before.keys() == after.keys()
            assert {name for name in before if before[name] != after[name]} == {*changes, "components.zip"}
        sha256sum = sha(temp_zip)
        try:
            with temp_zip.open("rb") as source, pending.open("xb") as target:
                shutil.copyfileobj(source, target, 1024 * 1024)
            assert sha(pending) == sha256sum
            pending.rename(PACKAGE)
        finally:
            pending.unlink(missing_ok=True)
    (HERE / "package.sha256").write_text(f"{sha256sum}  {PACKAGE.name}\n", encoding="ascii")
    print(sha256sum, PACKAGE.name)


if __name__ == "__main__":
    assemble()
