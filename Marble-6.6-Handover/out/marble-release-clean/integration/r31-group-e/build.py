"""Assemble the r31 dynamic release from the verified r30 package and Group E."""
from copy import copy
from hashlib import file_digest, sha256
import io
import json
from pathlib import Path
import runpy
import shutil
import tempfile
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / "r30-cwb-combined/Marble-HyperOS-r30-UFS-Sixzone-CWB.zip"
BASE_SHA = "851bf774ac276e0b8c537c214ea114a89fc44661d6a092adcf2806350c30d287"
E = HERE.parent / "r30-widevine/listener10-ab"
OUT = HERE / "Marble-HyperOS-r31-Group-E.zip"
FIX = {
    "lib/modules/smcinvoke_dlkm.ko": "smcinvoke-server-E.ko",
    "lib/modules/qseecom_dlkm.ko": "qseecom-listener-E.ko",
}
DEP = "lib/modules/modules.dep"
DEP_SHA = "bdb954ff36bb8be00540fffa83ac27022979d6c93bd0a56226134981ad79fc04"
CONFIG = r'''
# Remove the two settings added by the Group E diagnostic boot fixture.
_QSEE_DEBUG_QUERY = (
    b"format 'Service %d is registered' +pt; "
    b"format 'scm_resp->result' +pt; "
    b"format 'waking up rcv_req_wq' +pt"
)
_E_DIAGNOSTIC_LINES = (
    b'kernel.log_buf_len = "16M"',
    b'kernel.qseecom_dlkm.dyndbg = "' + _QSEE_DEBUG_QUERY + b'"',
)
_E_DIAGNOSTIC_TAIL = b"\n" + b"\n".join(_E_DIAGNOSTIC_LINES) + b"\n"


def quiet_vendor_bootconfig(config):
    """Reverse the known diagnostic additions while retaining ROM settings."""
    text = config.rstrip(b"\0")
    padding = config[len(text):]
    if text.endswith(_E_DIAGNOSTIC_TAIL):
        text = text[:-len(_E_DIAGNOSTIC_TAIL)]
    return b"".join(line for line in text.splitlines(keepends=True)
                    if line.rstrip(b"\r\n") not in _E_DIAGNOSTIC_LINES) + padding
'''.strip()


def digest(path):
    with path.open("rb") as stream:
        return file_digest(stream, "sha256").hexdigest()


def json_bytes(data):
    return (json.dumps(data, indent=2, sort_keys=True) + "\n").encode("ascii")


def replace_once(code, old, new):
    if code.count(old) != 1:
        raise ValueError("Unexpected installer source context: " + old)
    return code.replace(old, new)


def patch_boot_recipe(code):
    code = replace_once(code, "def boot_stage(package, old, recipe,",
                        CONFIG + "\n\n\ndef boot_stage(package, old, recipe,")
    code = replace_once(code, '    assert digest(dtb) == recipe["dtb_sha256"], "Unexpected vendor_boot DTB"',
                        '    bootconfig = quiet_vendor_bootconfig(bootconfig)\n'
                        '    assert digest(dtb) == recipe["dtb_sha256"], "Unexpected vendor_boot DTB"')
    code = replace_once(code, '    struct.pack_into("<I", header, 2100, len(dtb))',
                        '    struct.pack_into("<I", header, 2100, len(dtb))\n'
                        '    struct.pack_into("<I", header, 2124, len(bootconfig))')
    compile(code, "stage/recipes.py", "exec")
    return code.encode()


def copy_member(source, target, item, *, data=None, filename=None):
    entry = copy(item)
    if filename is not None:
        entry.filename = entry.orig_filename = filename
    with target.open(entry, "w") as out:
        with (io.BytesIO(data) if data is not None else source.open(item)) as incoming:
            shutil.copyfileobj(incoming, out, 1024 * 1024)


def assert_no_images(archive):
    forbidden = {"boot.img", "vendor.img", "vendor_dlkm.img", "vendor_boot.img",
                 "system.img", "super.img", "dtbo.img", "vbmeta.img", "recovery.img"}
    assert not any(Path(name).name.lower() in forbidden for name in archive.namelist())


def build():
    assert digest(BASE) == BASE_SHA and not OUT.exists()
    e = json.loads((E / "e-image-verification.json").read_text())
    hashes = dict(zip(FIX, (e["module_sha256"], e["qseecom_sha256"]), strict=True))
    blobs = {path: (E / filename).read_bytes() for path, filename in FIX.items()}
    assert {path: sha256(blob).hexdigest() for path, blob in blobs.items()} == hashes
    assert all(blob.endswith(b"~Module signature appended~\n") and b"MarbleD" not in blob
               for blob in blobs.values())
    patch_dep = runpy.run_path(str(E / "stage-group-e.py"))["patch_dep"]

    with tempfile.TemporaryDirectory(prefix="marble-r31-", dir="/var/tmp") as temp, ZipFile(BASE) as source:
        work = Path(temp)
        nested = work / "components.zip"
        overwrite = json.loads(source.read("overwrite.json"))
        profile = json.loads(source.read("profile.json"))
        profile["release_revision"] = "r31"
        with source.open("components.zip") as member, ZipFile(member) as components:
            recipe = json.loads(components.read("recipe.json"))
            dlkm = recipe["filesystem"]["vendor_dlkm"]
            blobs[DEP], dependency_rows = patch_dep(components.read(dlkm[DEP]["payload"]))
            assert sha256(blobs[DEP]).hexdigest() == DEP_SHA and dependency_rows == e["dependency_rows"]
            updated = {}
            for path, data in blobs.items():
                old = overwrite["vendor_dlkm"][path]
                entry = dlkm[path]
                assert entry["payload"] == "files/" + old
                assert sha256(components.read(entry["payload"])).hexdigest() == old
                new = sha256(data).hexdigest()
                assert old != new
                entry["payload"] = "files/" + new
                if "created_metadata" in entry:
                    entry["created_metadata"]["sha256"] = new
                overwrite["vendor_dlkm"][path] = new
                prior = overwrite["prior"]["vendor_dlkm"].setdefault(path, [])
                if old not in prior:
                    prior.append(old)
                updated["files/" + old] = (entry["payload"], data)
            with ZipFile(nested, "x") as target:
                for item in components.infolist():
                    if item.filename in updated:
                        name, blob = updated[item.filename]
                        copy_member(components, target, item, data=blob, filename=name)
                    else:
                        contents = json_bytes(recipe) if item.filename == "recipe.json" else None
                        copy_member(components, target, item, data=contents)

        edits = {
            "profile.json": json_bytes(profile),
            "overwrite.json": json_bytes(overwrite),
            "stage/recipes.py": patch_boot_recipe(source.read("stage/recipes.py").decode()),
        }
        candidate = work / OUT.name
        with ZipFile(candidate, "x") as target:
            for item in source.infolist():
                if item.filename == "components.zip":
                    with target.open(copy(item), "w") as dst, nested.open("rb") as src:
                        shutil.copyfileobj(src, dst, 1024 * 1024)
                else:
                    copy_member(source, target, item, data=edits.get(item.filename))
        with ZipFile(candidate) as target, ZipFile(nested) as components:
            assert target.testzip() is None and components.testzip() is None
            assert_no_images(target)
            assert_no_images(components)
            assert target.getinfo("components.zip").compress_type == 0
            expected_changes = {*edits, "components.zip"}
            assert target.namelist() == source.namelist()
            assert {n for n in target.namelist() if target.getinfo(n).CRC != source.getinfo(n).CRC} == expected_changes
        stage = OUT.with_suffix(".zip.partial")
        try:
            with candidate.open("rb") as src, stage.open("xb") as dst:
                shutil.copyfileobj(src, dst, 1024 * 1024)
            assert digest(stage) == digest(candidate)
            stage.rename(OUT)
        finally:
            stage.unlink(missing_ok=True)
    (HERE / "package.sha256").write_text(f"{digest(OUT)}  {OUT.name}\n")
    print(digest(OUT), OUT.name)


if __name__ == "__main__":
    build()