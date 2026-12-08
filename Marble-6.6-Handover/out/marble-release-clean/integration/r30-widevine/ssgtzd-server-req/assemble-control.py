"""Apply a service-local Mink dependency change to the session-128 control ZIP."""
from copy import copy
from hashlib import file_digest, sha256
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from build import ANALYSIS, MINK, MINK_NATIVE, copy_entry, dynamic_rename, elf_symbols, json_bytes

PREVIOUS = HERE.parent / "tee-listener-fix/session128-diag/Marble-HyperOS-r30-Widevine-QSEECom-Session128-DIAG.zip"
PACKAGE = HERE / "Marble-HyperOS-r30-Session128-ssgtzd-SERVER_REQ-AB.zip"
PREVIOUS_SHA = "02367f2e94e90688a6dd9815b826404ab5be05643a9330c0cd452325349fdc95"
NATIVE_PATH = "lib64/" + MINK_NATIVE
SERVICE = "bin/ssgtzd"
SOCKET = "lib64/libminksocket_vendor.so"
SDK = Path("<WSL_HOME>/marble66-toolchain-r510928/bin")
os.environ["PATH"] = str(SDK) + ":" + os.environ["PATH"]


def sha(data):
    return sha256(data).hexdigest()


def file_sha(path):
    with path.open("rb") as source:
        return file_digest(source, "sha256").hexdigest()


def extract(image, member):
    dump = ANALYSIS / "erofs-tools/root/usr/bin/dump.erofs"
    return subprocess.check_output([dump, "--cat", "--path=/" + member, image])


def needed(path):
    return re.findall(r"\(NEEDED\).*?\[([^\]]+)\]",
                      subprocess.check_output(["llvm-readelf", "-dW", path], text=True))


def prepare(work, archive, components, recipe):
    images = {"OS3.0.5.0": ANALYSIS / "stock/vendor.img",
              "HyperT OS4.0.6.0": HERE.parents[1] / "hypert-readonly/vendor.img"}
    sources = {label: {name: extract(image, name) for name in (SERVICE, SOCKET, "lib64/" + MINK)}
               for label, image in images.items()}
    original = sources["HyperT OS4.0.6.0"]
    assert all(values == original for values in sources.values())
    native_data = components.read(recipe["filesystem"]["vendor"][NATIVE_PATH]["payload"])
    binaries = {}
    for member, data in {**original, NATIVE_PATH: native_data}.items():
        path = work / Path(member).name
        path.write_bytes(data)
        binaries[member] = path
    old = original[SERVICE]
    patched = dynamic_rename(old, {(1, MINK): MINK_NATIVE})
    new = work / "ssgtzd.patched"
    new.write_bytes(patched)
    dependencies = needed(binaries[SERVICE])
    assert dependencies.count(MINK) == 1 and MINK_NATIVE not in dependencies
    assert needed(new) == [MINK_NATIVE if lib == MINK else lib for lib in dependencies]
    old_exports = elf_symbols(binaries["lib64/" + MINK], imports=False)
    names = elf_symbols(binaries[SERVICE], imports=True)
    assert names == elf_symbols(new, imports=True)
    required = names & old_exports
    assert required == {"TZCom_getClientEnvObject", "TZCom_getRootEnvObject"}
    assert required <= elf_symbols(binaries[NATIVE_PATH], imports=False)
    assert MINK not in needed(binaries[SOCKET])
    assert not (elf_symbols(binaries[SOCKET], imports=True) & old_exports)
    assert patched.replace(MINK_NATIVE.encode() + b"\0", MINK.encode() + b"\0", 1) == old
    expected_provider = json.loads(archive.read("overwrite.json"))["vendor"][NATIVE_PATH]
    assert sha(native_data) == expected_provider
    row = {"old": sha(old), "new": sha(patched), "provider": expected_provider}
    evidence = {
        "sources": {label: {name: sha(data) for name, data in values.items()}
                    for label, values in sources.items()},
        "old_needed": dependencies, "new_needed": needed(new),
        "required_mink_symbols": sorted(required), "scope": SERVICE, "ssgtzd": row,
    }
    (HERE / "elf-verification.json").write_bytes(json_bytes(evidence))
    (HERE / "ssgtzd.patched").write_bytes(patched)
    return row, patched


def build():
    assert file_sha(PREVIOUS) == PREVIOUS_SHA
    temporary = PACKAGE.with_suffix(".zip.partial")
    if any(p.exists() for p in (PACKAGE, temporary)):
        raise FileExistsError(PACKAGE)
    with TemporaryDirectory(prefix="marble-ssgtzd-control-", dir="/var/tmp") as tmp, ZipFile(PREVIOUS) as src:
        work = Path(tmp)
        nested = work / "components.zip"
        with ZipFile(src.open("components.zip")) as components, ZipFile(nested, "x") as rebuilt:
            recipe = json.loads(components.read("recipe.json"))
            row, binary = prepare(work, src, components, recipe)
            assert SERVICE not in recipe["filesystem"]["vendor"]
            for entry in components.infolist():
                copy_entry(components, rebuilt, entry)
            template = components.getinfo("files/" + row["provider"])
            copy_entry(components, rebuilt, template, binary, name="files/" + row["new"])
        original_stage = src.read("stage/stage.py").decode()
        key = "def widevine_actions(base, manifest):"
        assert original_stage.count(key) == 1
        stage = original_stage.replace(key, "def widevine_base_actions(base, manifest):", 1)
        marker = "def widevine_manifest(archive):"
        assert stage.count(marker) == 1
        stage = stage.replace(marker, (HERE / "ssgtzd-actions.py").read_text() + "\n\n" + marker, 1)
        compile(stage, "stage/stage.py", "exec")
        widevine = json.loads(src.read("widevine-vendor.json"))
        assert "ssgtzd" not in widevine
        widevine["ssgtzd"] = row
        profile = json.loads(src.read("profile.json"))
        profile["release_revision"] = "r30-session128-ssgtzd-server-req-ab"
        replacements = {"widevine-vendor.json": json_bytes(widevine), "stage/stage.py": stage.encode(),
                        "profile.json": json_bytes(profile)}
        packed = work / PACKAGE.name
        with ZipFile(packed, "x") as result:
            for item in src.infolist():
                if item.filename == "components.zip":
                    with result.open(copy(item), "w") as dst, nested.open("rb") as payload:
                        shutil.copyfileobj(payload, dst, 1024 * 1024)
                else:
                    copy_entry(src, result, item, replacements.get(item.filename))
        with ZipFile(packed) as result:
            assert result.testzip() is None
            before = {item.filename: (item.CRC, item.file_size) for item in src.infolist()}
            after = {item.filename: (item.CRC, item.file_size) for item in result.infolist()}
            assert before.keys() == after.keys()
            assert {name for name in before if before[name] != after[name]} == {*replacements, "components.zip"}
            with ZipFile(src.open("components.zip")) as a, ZipFile(result.open("components.zip")) as b:
                before = {item.filename: (item.CRC, item.file_size) for item in a.infolist()}
                after = {item.filename: (item.CRC, item.file_size) for item in b.infolist()}
                assert after.keys() - before.keys() == {"files/" + row["new"]}
                assert all(after[name] == value for name, value in before.items())
        expected = file_sha(packed)
        try:
            with packed.open("rb") as source, temporary.open("xb") as target:
                shutil.copyfileobj(source, target, 1024 * 1024)
            assert file_sha(temporary) == expected
            temporary.rename(PACKAGE)
        finally:
            temporary.unlink(missing_ok=True)
    (HERE / "package.sha256").write_text(f"{expected}  {PACKAGE.name}\n", encoding="ascii")
    print(expected, PACKAGE.name)


if __name__ == "__main__":
    build()
