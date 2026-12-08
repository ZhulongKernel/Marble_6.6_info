"""Build an offline r30 test ZIP with the Widevine transport compatibility fix."""

from copy import copy
from hashlib import sha256
import io
import json
from pathlib import Path
import re
import shutil
import struct
import subprocess
import tempfile
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
ANALYSIS = HERE.parents[2] / "marble-66-analysis-20261115"
BASELINE = HERE.parent / "r30-cwb-combined/Marble-HyperOS-r30-UFS-Sixzone-CWB.zip"
BASELINE_SHA = "851bf774ac276e0b8c537c214ea114a89fc44661d6a092adcf2806350c30d287"
MODULE_PATH = "lib/modules/smcinvoke_dlkm.ko"
MODULE_SHA = "b496332bf909b72fb8c9fd96c90fdb775fd51a630272806d6f7b1dd2460477ac"
CRYPTO = "liboemcrypto.so"
TAL = "libtrustedapploader.so"
TAL_PRIVATE = "libwidevine_ta_port.so"
MINK = "libminkdescriptor.so"
MINK_NATIVE = "libmink_marble_66.so"
EXPECTED_STOCK = {
    CRYPTO: "a663a6dfdc82b0a262846d21c6264dc62c6071412e2cbabab3e7ff30fc346b08",
    TAL: "460c67bee140ffba5ac4587dc3b54b5ea86b728094523596f3841abc09e33839",
    MINK: "b4202c8ceb649a829f00d8d5bfd548de7bfbb42d9370056be77791e88b234c63",
}


def digest(data):
    return sha256(data).hexdigest()


def json_bytes(value):
    return (json.dumps(value, indent=2, sort_keys=True) + "\n").encode("ascii")


def dynamic_rename(data, replacements):
    if data[:6] != b"\x7fELF\x02\x01" or struct.unpack_from("<HH", data, 16) != (3, 183):
        raise ValueError("Expected an ARM64 ELF shared object")
    start, = struct.unpack_from("<Q", data, 40)
    size, number = struct.unpack_from("<HH", data, 58)
    sections = [struct.unpack_from("<IIQQQQIIQQ", data, start + size * i) for i in range(number)]
    dynamic, = (section for section in sections if section[1] == 6)
    _, _, _, _, offset, length, link, _, _, entry = dynamic
    strings = sections[link]
    result = bytearray(data)
    seen = set()
    for position in range(offset, offset + length, entry):
        tag, string = struct.unpack_from("<qQ", data, position)
        if tag == 0:
            break
        if tag not in (1, 14):
            continue
        if string >= strings[5]:
            raise ValueError("Out-of-bounds ELF dynamic string")
        member = strings[4] + string
        end = data.index(b"\0", member, strings[4] + strings[5])
        key = tag, data[member:end].decode("ascii")
        if key in replacements:
            new = replacements[key].encode("ascii")
            if key in seen or len(new) != end - member:
                raise ValueError(f"Unexpected ELF name length or duplication: {key}")
            seen.add(key)
            result[member:end] = new
    if seen != replacements.keys():
        raise ValueError(f"Expected ELF dependency missing: {replacements.keys() - seen}")
    return bytes(result)


def elf_symbols(file, *, imports):
    table = subprocess.check_output(["llvm-readelf", "--dyn-syms", "--wide", file], text=True)
    return {match[2].split("@")[0] for match in re.finditer(
        r"^\s+\d+:\s+\S+\s+\d+\s+\S+\s+\S+\s+\S+\s+(\S+)\s+(\S+)", table, re.M
    ) if (match[1] == "UND") == imports}


def prepare_vendor(directory, native):
    tool = ANALYSIS / "erofs-tools/root/usr/bin/dump.erofs"
    images = {
        "os3": ANALYSIS / "stock/vendor.img",
        "os2": Path("<WSL_HOME>/marble-release-clean/os2-source-check/images/vendor.img"),
        "hypert": HERE.parent / "hypert-readonly/vendor.img",
    }
    original = {}
    for rom, image in images.items():
        for name, expected in EXPECTED_STOCK.items():
            data = subprocess.check_output([tool, "--cat", f"--path=/lib64/{name}", image])
            if digest(data) != expected:
                raise ValueError(f"{rom}: unrecognized {name}")
            original[name] = data
    for name, data in {**original, MINK_NATIVE: native}.items():
        (directory / name).write_bytes(data)
    provider = elf_symbols(directory / MINK, imports=False)
    available = elf_symbols(directory / MINK_NATIVE, imports=False)
    checked = {}
    for name in (CRYPTO, TAL):
        required = elf_symbols(directory / name, imports=True) & provider
        if not required or required - available:
            raise ValueError(f"{name}: incompatible Mink symbols {sorted(required - available)}")
        checked[name] = sorted(required)
    crypto = dynamic_rename(original[CRYPTO], {(1, MINK): MINK_NATIVE, (1, TAL): TAL_PRIVATE})
    tal = dynamic_rename(original[TAL], {(1, MINK): MINK_NATIVE, (14, TAL): TAL_PRIVATE})
    for name, data in ((CRYPTO, crypto), (TAL_PRIVATE, tal)):
        path = directory / f"candidate-{name}"
        path.write_bytes(data)
        table = subprocess.check_output(["llvm-readelf", "-dW", path], text=True)
        assert f"[{MINK_NATIVE}]" in table and f"[{MINK}]" not in table
        assert f"[{TAL_PRIVATE}]" in table
        assert f"[{TAL}]" not in table
    manifest = {
        "mink": EXPECTED_STOCK[MINK], "tal": EXPECTED_STOCK[TAL], "crypto_old": EXPECTED_STOCK[CRYPTO],
        "crypto_new": digest(crypto), "tal_new": digest(tal),
    }
    (HERE / "elf-verification.json").write_bytes(json_bytes({
        "verified_sources": list(images), "imports_from_native_mink": checked,
        "native_mink_sha256": digest(native), "vendor_actions": manifest,
    }))
    return manifest, crypto, tal


def replace_once(source, old, new):
    if source.count(old) != 1:
        raise ValueError("Unexpected r30 installer source context")
    return source.replace(old, new)


def stage_source(data):
    code = data.decode()
    if "import os\n" not in code:
        code = "import os\n" + code
    code = replace_once(code, "def install_mode(overwrite, source, work):",
                        (HERE / "vendor_stage.py").read_text() + "\n\n"
                        "def install_mode(overwrite, source, work, widevine):")
    code = replace_once(code, 'return "overwrite-vendor" if standby.updates(base) else "overwrite"',
                        'apply = widevine_actions(base, widevine)\n'
                        '        return "overwrite-vendor" if standby.updates(base) or apply else "overwrite"')
    code = replace_once(code, "mode = install_mode(overwrite, source, private)",
                        "widevine = widevine_manifest(archive)\n"
                        "    mode = install_mode(overwrite, source, private, widevine)")
    code = replace_once(code, "print(install_mode(result, source, args.private))",
                        "print(install_mode(result, source, args.private, widevine_manifest(archive)))")
    code = replace_once(code, "manifest, limits, rules, *, patch_vendor):",
                        "manifest, limits, rules, *, patch_vendor, widevine):")
    code = replace_once(code, 'if bool(local_updates) != patch_vendor:',
                        'vendor_actions = widevine_actions(base, widevine)\n'
                        '        if bool(local_updates or vendor_actions) != patch_vendor:')
    code = replace_once(code, 'print("Updating the installed vendor UFS standby configuration", flush=True)\n'
                        '            recipes.fs_stage(components, base, {}, output, "mkfs.erofs", "vendor",',
                        'print("Applying verified vendor changes", flush=True)\n'
                        '            recipes.fs_stage(components, base, vendor_actions, output, "mkfs.erofs", "vendor",')
    code = replace_once(code, 'patch_vendor=mode == "overwrite-vendor")',
                        'patch_vendor=mode == "overwrite-vendor", widevine=widevine)')
    code = replace_once(code, 'local_updates.update(merged_rules)\n',
                        'local_updates.update(merged_rules)\n'
                        '                        additions = widevine_actions(base, widevine)\n'
                        '                        if actions.keys() & additions.keys():\n'
                        '                            raise ValueError("Conflicting Widevine vendor recipe")\n'
                        '                        actions = actions | additions\n')
    compile(code, "stage.py", "exec")
    return code.encode()


def copy_entry(source, target, info, data=None, *, name=None):
    entry = copy(info)
    if name is not None:
        entry.filename = entry.orig_filename = name
    with target.open(entry, "w") as out:
        with (io.BytesIO(data) if data is not None else source.open(info)) as incoming:
            shutil.copyfileobj(incoming, out, 1024 * 1024)


def build():
    module = (HERE / "smcinvoke_dlkm.ko").read_bytes()
    new_sha = digest(module)
    if new_sha == MODULE_SHA or not module.endswith(b"~Module signature appended~\n"):
        raise ValueError("Expected a newly signed SMCInvoke module")
    with BASELINE.open("rb") as source:
        from hashlib import file_digest
        if file_digest(source, "sha256").hexdigest() != BASELINE_SHA:
            raise ValueError("Unexpected base r30 ZIP")
    with tempfile.TemporaryDirectory(prefix="marble-widevine-", dir="/var/tmp") as temp, ZipFile(BASELINE) as source:
        directory = Path(temp)
        nested = directory / "components.zip"
        with source.open("components.zip") as member, ZipFile(member) as components:
            recipe = json.loads(components.read("recipe.json"))
            driver = recipe["filesystem"]["vendor_dlkm"][MODULE_PATH]
            assert driver["payload"] == "files/" + MODULE_SHA
            assert digest(components.read(driver["payload"])) == MODULE_SHA
            driver["payload"] = "files/" + new_sha
            driver["created_metadata"]["sha256"] = new_sha
            native = components.read(recipe["filesystem"]["vendor"]["lib64/" + MINK_NATIVE]["payload"])
            manifest, crypto, tal = prepare_vendor(directory, native)
            with ZipFile(nested, "x") as rebuilt:
                for item in components.infolist():
                    if item.filename == "files/" + MODULE_SHA:
                        copy_entry(components, rebuilt, item, module, name="files/" + new_sha)
                    else:
                        copy_entry(components, rebuilt, item, json_bytes(recipe) if item.filename == "recipe.json" else None)
                rebuilt.writestr("files/" + manifest["crypto_new"], crypto)
                rebuilt.writestr("files/" + manifest["tal_new"], tal)
        overwrite = json.loads(source.read("overwrite.json"))
        assert overwrite["vendor_dlkm"][MODULE_PATH] == MODULE_SHA
        overwrite["vendor_dlkm"][MODULE_PATH] = new_sha
        overwrite["prior"]["vendor_dlkm"].setdefault(MODULE_PATH, []).append(MODULE_SHA)
        profile = json.loads(source.read("profile.json"))
        profile["release_revision"] = "r30-widevine-test"
        replacements = {
            "profile.json": json_bytes(profile),
            "overwrite.json": json_bytes(overwrite),
            "stage/stage.py": stage_source(source.read("stage/stage.py")),
        }
        build_out = HERE / "Marble-HyperOS-r30-Widevine-OFFLINE-TEST.zip"
        scratch_zip = directory / build_out.name
        with ZipFile(scratch_zip, "x") as target:
            for item in source.infolist():
                if item.filename == "components.zip":
                    with target.open(copy(item), "w") as stream, nested.open("rb") as contents:
                        shutil.copyfileobj(contents, stream, 1024 * 1024)
                else:
                    copy_entry(source, target, item, replacements.get(item.filename))
            target.writestr("widevine-vendor.json", json_bytes(manifest))
        with ZipFile(scratch_zip) as checked:
            assert checked.testzip() is None
            assert not any(item.filename.endswith(("vendor.img", "vendor_boot.img", "vendor_dlkm.img"))
                           for item in checked.infolist())
        with scratch_zip.open("rb") as src, build_out.open("xb") as dst:
            shutil.copyfileobj(src, dst, 1024 * 1024)
        with build_out.open("rb") as output:
            sha = file_digest(output, "sha256").hexdigest()
        (HERE / "package.sha256").write_text(f"{sha}  {build_out.name}\n", encoding="ascii")
        print(sha, build_out)


if __name__ == "__main__":
    build()
