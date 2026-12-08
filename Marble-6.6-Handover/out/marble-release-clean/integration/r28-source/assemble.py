"""Assemble the r28 card ZIP from audited r27 content and the two new artifacts."""
import hashlib
from copy import copy
import json
from pathlib import Path
import shutil
import struct
import sys
import tempfile
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
INTEGRATION = HERE.parent
R27 = INTEGRATION / "Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r27.zip"
CHARGER = INTEGRATION / "sleep-diag/charge-protocol/wired-candidate/qti_battery_charger_main.ko"
RECOVERY = INTEGRATION / "legacy-vold-stretching/recovery-skyward-marble-6.6-LEGACY-VOLD-OFFLINE.img"
CHARGER_PATH = "lib/modules/qti_battery_charger_main.ko"


def digest(data):
    return hashlib.sha256(data).hexdigest()


def check_file(path, expected):
    with path.open("rb") as data:
        assert hashlib.file_digest(data, "sha256").hexdigest() == expected, path


def dump(obj):
    return json.dumps(obj, indent=2, sort_keys=True) + "\n"


def repack(base, destination, replacements, removed=()):
    with ZipFile(destination, "x", allowZip64=False) as target:
        for info in base.infolist():
            if info.filename in removed:
                continue
            source = replacements.pop(info.filename, None)
            if isinstance(source, bytes):
                target.writestr(copy(info), source)
            else:
                opened = source.open("rb") if source is not None else base.open(info)
                with opened:
                    with target.open(copy(info), "w") as output:
                        shutil.copyfileobj(opened, output, 1 << 20)
        for name, contents in replacements.items():
            assert isinstance(contents, bytes)
            target.writestr(name, contents)


def desired(archive, actions, change=None):
    result = {}
    for path, action in actions.items():
        if change and path == CHARGER_PATH:
            result[path] = change
        elif "payload" in action:
            result[path] = digest(archive.read(action["payload"]))
        elif action.get("keep"):
            result[path] = action["old"]
        else:
            result[path] = None
    return result


def dtbo_hash(data):
    magic, span = struct.unpack_from(">II", data)
    assert magic == 0xD7B7AB1E and 32 <= span <= len(data)
    return digest(data[:span])


def assemble(destination):
    check_file(R27, (R27.with_suffix(".sha256").read_text().split())[0])
    check_file(CHARGER, json.loads((CHARGER.parent / "verified.json").read_text())["sha256"])
    check_file(RECOVERY, json.loads((RECOVERY.parent / "verified.json").read_text())["sha256"])
    charger, recovery = CHARGER.read_bytes(), RECOVERY.read_bytes()
    recovery_tail = recovery[-64:]
    magic, _, _, _, offset, size = struct.unpack_from(">4sIIQQQ", recovery_tail)
    assert magic == b"AVBf" and not any(recovery[offset + size:-64])
    assert len(recovery) == 104857600
    with tempfile.TemporaryDirectory(dir=destination.parent, prefix="assemble-r28-") as scratch, ZipFile(R27) as archive:
        scratch = Path(scratch)
        old_components, new_components = scratch / "old.zip", scratch / "components.zip"
        with archive.open("components.zip") as original, old_components.open("xb") as local:
            shutil.copyfileobj(original, local, 1 << 20)
        with ZipFile(old_components) as components:
            recipe = json.loads(components.read("recipe.json"))
            fs = recipe["filesystem"]
            action = fs["vendor_dlkm"][CHARGER_PATH]
            previous = action["payload"]
            previous_sha = digest(components.read(previous))
            assert previous == "files/" + previous_sha
            wired = digest(charger)
            dlkm_paths = desired(components, fs["vendor_dlkm"], change=wired)
            ramdisk = desired(components, recipe["vendor_boot"]["paths"])
            hardware = [{"dtb": digest(components.read(recipe["vendor_boot"]["dtb"])),
                         "dtbo": dtbo_hash(archive.read("hardware/dtbo")), "selectors": {}}]
            for member in archive.namelist():
                if member.startswith("profiles/") and member.endswith("/profile.json"):
                    profile = json.loads(archive.read(member))
                    hardware.append({**profile["trees"], "selectors": profile["hardware"]})
            manifest = {
                "kernels": [digest(archive.read("kernels/" + v)) for v in ("rootless", "nova")],
                "hardware": hardware, "charger": CHARGER_PATH, "previous_charger": previous_sha,
                "vendor": desired(components, fs["vendor"]),
                "vendor_boot": {k: v for k, v in ramdisk.items() if v is not None},
                "vendor_dlkm": {k: v for k, v in dlkm_paths.items() if v is not None},
            }
            action["payload"] = "files/" + wired
            assert previous.encode() not in dump(recipe).encode()
            repack(components, new_components, {"recipe.json": dump(recipe).encode(),
                                               "files/" + wired: charger}, (previous,))
        config = json.loads(archive.read("profile.json"))
        config.update(overwrite_installed=True, release_revision="r28", recovery_sha256=digest(recovery))
        repack(archive, destination, {
            "profile.json": dump(config).encode(),
            "overwrite.json": dump(manifest).encode(),
            "components.zip": new_components,
            "stage/stage.py": (HERE / "stage.py").read_bytes().replace(b"\r\n", b"\n"),
            "stage/recipes.py": (HERE / "recipes.py").read_bytes().replace(b"\r\n", b"\n"),
            "install.sh": (HERE / "install.sh").read_bytes().replace(b"\r\n", b"\n"),
            "recovery/skyward-v4": recovery[:offset + size],
            "recovery/skyward-avb-footer": recovery_tail,
        })


if __name__ == "__main__":
    assemble(Path(sys.argv[1]).resolve())
