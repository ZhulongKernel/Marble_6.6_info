"""Exercise the packaged installer with fake partitions and the real backup ZIP writer."""
import hashlib
import os
from pathlib import Path
import shlex
import stat
import subprocess
import sys
import tempfile
import zipfile

package = Path(sys.argv[1])
script = "META-INF/com/google/android/update-binary"
install_entries = (script, "META-INF/com/google/android/updater-script", "LICENSE.AnyKernel3")
parts = "vendor_dlkm vendor dtbo vendor_boot boot recovery vbmeta".split()
fixed = "vbmeta_system system system_ext product odm mi_ext".split()
logical = set("vendor_dlkm vendor system system_ext product odm mi_ext".split())

MOCK_TOOL = r"""#!/usr/bin/env python3
import hashlib
import os
from pathlib import Path
import sys
root = Path(os.environ["FIXTURE"])
tool = Path(sys.argv[0]).name
argv = sys.argv[1:]
slot = os.environ["FIXTURE_SLOT"]
if tool == "getprop":
    print({
        "ro.boot.slot_suffix": slot, "ro.boot.product.hardware.sku": "marble",
        "ro.boot.flash.locked": os.environ.get("FIXTURE_LOCK", "0"),
        "ro.boot.vbmeta.device_state": os.environ.get("FIXTURE_VBMETA", "unlocked"),
        "ro.boot.verifiedbootstate": os.environ.get("FIXTURE_VERIFIED", ""),
        "ro.boot.serialno": os.environ.get("FIXTURE_SERIAL", "fixture0"),
    }.get(argv[0], ""))
elif tool == "bootctl":
    print(os.environ.get("FIXTURE_SNAPSHOT", "none"))
elif tool == "blockdev":
    print(0 if argv[0] == "--getro" else Path(argv[1]).stat().st_size)
elif tool == "lptools":
    if argv == ["free"]:
        print(f"Best group seems to be qti_dynamic_partitions{slot}")
        print("Free space:", os.environ.get("FIXTURE_GROUP_FREE", "1048576"))
    elif argv[0] == "resize":
        with (root / "mapper" / argv[1]).open("r+b") as dev:
            dev.truncate(int(argv[2]))
        with (root / "actions").open("a") as log:
            print("resize", argv[1], file=log)
    elif argv[0] != "unmap":
        raise ValueError(argv)
elif tool == "dd":
    args = dict(value.split("=", 1) for value in argv)
    output = Path(args["of"])
    with (root / "actions").open("a") as log:
        print("write", output.name, file=log)
    if output.name == os.environ.get("FIXTURE_FAIL"):
        with output.open("r+b") as stream:
            stream.write(b"interrupted")
        sys.exit(1)
    output.write_bytes(Path(args["if"]).read_bytes() if "if" in args else sys.stdin.buffer.read())
elif tool == "marble-python":
    _, _, _, variant, _, stage, work, *options = map(str, sys.argv)
    mode = os.environ.get("FIXTURE_MODE", "full")
    if options == ["--inspect"]:
        print(mode)
        sys.exit(0)
    assert options == ["--expect", mode], options
    if os.environ.get("FIXTURE_BAD_STAGE"):
        sys.exit(1)
    if os.environ.get("FIXTURE_AVB_DISABLED"):
        (Path(work) / "avb-disabled").touch()
    preserve = os.environ.get("FIXTURE_PRESERVE_VBMETA")
    if preserve:
        (Path(work) / "preserve-vbmeta").touch()
    parts = "vendor_dlkm vendor dtbo vendor_boot boot recovery vbmeta".split()
    with (Path(work) / "targets").open("w") as targets:
        for number, part in enumerate(parts):
            if (mode.startswith("overwrite") and part == "dtbo") or (mode == "overwrite" and part == "vendor"):
                continue
            size = 8192 if part == "vendor_dlkm" and mode == "full" else 4096
            marker = 90 if part == "boot" and variant == "nova" else number + 70
            data = bytes([marker]) * size
            if part == "vbmeta" and preserve == "match":
                data = (root / "physical" / ("vbmeta" + slot)).read_bytes()
            (Path(stage) / f"{part}.img").write_bytes(data)
            print(part, size, hashlib.sha256(data).hexdigest(), file=targets)
else:
    raise AssertionError(tool)
"""

with zipfile.ZipFile(package) as archive:
    installer = (Path(sys.argv[2]).read_text(encoding="utf-8") if len(sys.argv) == 3 else archive.read("install.sh").decode())
    zipstore_binary = archive.read("tools/zipstore")
    busybox_binary = archive.read("tools/busybox")
    menu_binary = archive.read("tools/marble-tool")
    inputs = {name: archive.read(name) for name in install_entries}

def run_case(label, *, choices="up up up", slot="_a", expected_error="", expected_ui="", restore=False,
             backup_dir_state=None, **options):
    with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-install-fixture-") as temp:
        root = Path(temp)
        dirs = {name: root / name for name in ("physical", "mapper", "data", "sys", "metadata", "bin")}
        for value in dirs.values():
            value.mkdir()
        backup_dir = dirs["data"] / "MarbleKernelBackups"
        if backup_dir_state == "old":
            backup_dir.mkdir(mode=0o700)
            backup_dir.chmod(0o770)
        if backup_dir_state == "symlink":
            backup_dir.symlink_to(dirs["metadata"], target_is_directory=True)
        executable = root / "mock"
        executable.write_text(MOCK_TOOL)
        executable.chmod(0o700)
        for name in ("getprop", "bootctl", "blockdev", "dd", "marble-python"):
            (dirs["bin"] / name).symlink_to(executable)
        superdev = dirs["physical"] / "super"
        with superdev.open("wb") as stream:
            stream.truncate(9663676416)
        (dirs["physical"] / "metadata").touch()
        (dirs["sys"] / "metadata").mkdir()
        (dirs["sys"] / "metadata/dev").write_text("250:99\n")
        mountinfo = root / "mountinfo"
        access = "ro" if options.get("FIXTURE_READONLY_DATA") else "rw"
        mountinfo.write_text(f"1 0 250:99 / /metadata rw - ext4 metadata rw\n2 0 250:98 / /data {access} - f2fs data {access}\n")
        meminfo = root / "meminfo"
        memory = options.get("FIXTURE_MEMORY_KIB", "3145728")
        meminfo.write_text(f"MemAvailable: {memory} kB\n")
        temp_stage = root / "tmp"
        temp_stage.mkdir()
        sources = {}
        def dev(name, suffix=slot):
            return dirs["mapper" if name in logical else "physical"] / (name + suffix)
        for index, name in enumerate(parts + fixed):
            for suffix in ("_a", "_b"):
                data = bytes([index + (10 if suffix == "_a" else 30)]) * 4096
                sources[(name, suffix)] = data
                node = dev(name, suffix)
                node.write_bytes(data)
                entry = dirs["sys"] / node.name
                (entry / "holders").mkdir(parents=True)
                (entry / "dev").write_text(f"250:{index + 1}\n")
                if name in logical:
                    (entry / "dm").mkdir()
                    (entry / "dm/name").write_text(node.name)
        bootinfo = root / "bootconfig"
        if "FIXTURE_BOOTCONFIG" in options:
            bootinfo.write_text(options["FIXTURE_BOOTCONFIG"])
        shell = installer
        for old, new in (("/dev/block/by-name", dirs["physical"]), ("/dev/block/mapper", dirs["mapper"]),
                         ("/sys/class/block", dirs["sys"]), ("/proc/self/mountinfo", mountinfo), ("/proc/bootconfig", bootinfo),
                         ("/data/media/0", dirs["data"]), ("/proc/meminfo", meminfo),
                         ("writable=/tmp", f"writable={temp_stage}"),
                         ("metaroot=/metadata", f"metaroot={dirs['metadata']}")):
            shell = shell.replace(old, str(new))
        shell = shell.replace("test -b ", "test -f ").replace(' >"/proc/self/fd/$OUTFD"', ' >>"/proc/self/fd/$OUTFD"')
        shell = shell.replace('PATH="$WORK/bin:', 'PATH="$FIXTURE/bin:$WORK/bin:').replace("/vendor/bin:/bin", "/vendor/bin:/usr/bin:/bin")
        shell = shell.replace('PATH="$MARBLE_RUNTIME/bin:$PATH"', 'PATH="$FIXTURE/bin:$MARBLE_RUNTIME/bin:$PATH"')
        source_zip = root / "installer.zip"
        with zipfile.ZipFile(source_zip, "w") as archive:
            for name, body in inputs.items():
                archive.writestr(name, body)
            for name in ("runtime/bin/dummy", "runtime/lib/ld-linux-aarch64.so.1", "stage/stage.py", "notices/test"):
                archive.writestr(name, b"fixture")

        def execute(path, decisions, env):
            with tempfile.TemporaryDirectory(dir=root, prefix="run-") as folder:
                work = Path(folder)
                (work / "install.sh").write_text(shell)
                (work / "lptools").symlink_to(executable)
                for name, image in (("zipstore", zipstore_binary), ("busybox", busybox_binary)):
                    target = work / name
                    target.write_bytes(image)
                    target.chmod(0o700)
                menu = work / "marble-tool"
                menu.write_text("""#!/bin/sh
read -r first rest <"$FIXTURE/choices"
printf '%s\\n' "$rest" >"$FIXTURE/choices"
test -n "$first" || exit 1
printf '%s\\n' "$first"
""")
                menu.chmod(0o700)
                (root / "choices").write_text(decisions + "\n")
                with (root / "ui").open("w") as ui:
                    proc = subprocess.run(["bash", work / "install.sh"], pass_fds=(ui.fileno(),),
                                          env={**os.environ, "OUTFD": str(ui.fileno()), "WORK": str(work),
                                               "ZIPFILE": str(path), "FIXTURE": str(root), "FIXTURE_SLOT": slot, **env},
                                          capture_output=True, text=True, timeout=60)
                return proc, (root / "ui").read_text()

        result, ui = execute(source_zip, choices, options)
        assert (result.returncode != 0) == bool(expected_error), (label, ui, result.stderr)
        assert expected_ui in ui, (label, ui, result.stderr)
        if expected_error and "FIXTURE_FAIL" not in options:
            assert 'No partition image or logical layout was written.' in ui, (label, ui)
        actions = (root / "actions").read_text().splitlines() if (root / "actions").exists() else []
        if expected_error:
            assert expected_error in ui, (label, ui, result.stderr)
            if "FIXTURE_FAIL" not in options:
                assert not actions, (label, actions)
        else:
            mode = options.get("FIXTURE_MODE", "full")
            overwrite = mode.startswith("overwrite")
            if overwrite:
                written = ["vendor_dlkm", "vendor_boot", "boot", "recovery"]
                if mode == "overwrite-vendor":
                    written.insert(1, "vendor")
                expected_actions = []
            else:
                written = [n for n in parts if n != "vbmeta" or not options.get("FIXTURE_PRESERVE_VBMETA")]
                expected_actions = [f"resize vendor_dlkm{slot}"]
            assert actions == [*expected_actions, *[f"write {n}{slot}" for n in written]], actions
            for number, part in enumerate(parts):
                if part not in written:
                    assert dev(part).read_bytes() == sources[(part, slot)]
                    continue
                changed = 90 if part == "boot" and choices.startswith("down") else number + 70
                assert dev(part).read_bytes() == bytes([changed]) * (8192 if part == "vendor_dlkm" and not overwrite else 4096)
        if restore:
            saved, = backup_dir.glob("*.zip")
            if 'chmod 0644 "$pending"' in installer:
                assert stat.S_IMODE(saved.stat().st_mode) == 0o644, "published restore ZIP is not shared-readable"
                expected_mode = 0o755 if 'chmod 0755 "$backup_dir"' in installer else 0o770
                assert stat.S_IMODE(saved.parent.stat().st_mode) == expected_mode, "incorrect shared backup directory permissions"
            with zipfile.ZipFile(saved) as archive:
                for name in parts:
                    assert archive.read(f"images/{name}.img") == sources[(name, slot)]
            mismatch, ui = execute(saved, "up", {"FIXTURE_SERIAL": "other"})
            assert mismatch.returncode and "another device or slot" in ui
            restored, ui = execute(saved, "up", {})
            assert not restored.returncode, (label, ui, restored.stderr)
            assert all(dev(n).read_bytes() == sources[(n, slot)] for n in parts)
        other = "_b" if slot == "_a" else "_a"
        assert all(dev(n, other).read_bytes() == sources[(n, other)] for n in parts + fixed)
        assert all(dev(n).read_bytes() == sources[(n, slot)] for n in fixed)
        assert not list(dirs["data"].glob(".marble-stage.*"))
        assert not list(temp_stage.glob(".marble-stage.*"))
        if backup_dir_state == "symlink":
            assert backup_dir.is_symlink() and not list(dirs["metadata"].iterdir())
        if choices.split()[1:2] == ["down"]:
            assert not backup_dir.exists(), "skipping backup must not create its directory or ZIP"
        print("PASS", label, flush=True)

run_case("bare GKI, backup and restore on A", restore=True)
run_case("Nova, backup and restore on B", choices="down up up", slot="_b", restore=True)
run_case("overwrite on read-only Skyward with 1.75 GiB available", choices="down down up",
         expected_ui="Detected a migrated 6.6 slot", FIXTURE_MODE="overwrite",
         FIXTURE_PRESERVE_VBMETA="match", FIXTURE_READONLY_DATA="yes", FIXTURE_MEMORY_KIB="1835008")
run_case("first migration on read-only Skyward with 3 GiB RAM", choices="up down up",
         FIXTURE_READONLY_DATA="yes")
run_case("overwrite creates legacy-compatible complete restore ZIP on B", choices="down up up",
         slot="_b", restore=True, FIXTURE_MODE="overwrite", FIXTURE_PRESERVE_VBMETA="match")
run_case("overwrite with UFS vendor fix, backup and restore", choices="down up up",
         restore=True, FIXTURE_MODE="overwrite-vendor", FIXTURE_PRESERVE_VBMETA="match",
         expected_ui="Updating the installed UFS standby configuration")
run_case("UFS vendor overwrite accounts for extra staging capacity", choices="down down up",
         expected_error="Not enough RAM for staging", FIXTURE_MODE="overwrite-vendor",
         FIXTURE_READONLY_DATA="yes", FIXTURE_MEMORY_KIB="1835008", FIXTURE_PRESERVE_VBMETA="match")
run_case("overwrite rejects insufficient RAM before writes", choices="down down up",
         expected_error="Not enough RAM for staging", FIXTURE_MODE="overwrite",
         FIXTURE_READONLY_DATA="yes", FIXTURE_MEMORY_KIB="1835007", FIXTURE_PRESERVE_VBMETA="match")
run_case("interrupted early UFS driver write rolls back from the ZIP", choices="down up up",
         expected_error="Write failed: vendor_boot", restore=True, FIXTURE_MODE="overwrite",
         FIXTURE_PRESERVE_VBMETA="match", FIXTURE_FAIL="vendor_boot_a")
run_case("overwrite refuses an unsafe vbmeta plan", choices="up down up",
         expected_error="Overwrite must preserve the existing vbmeta", FIXTURE_MODE="overwrite")
run_case("overwrite backup remains read-only until user cancels", choices="down up up",
         expected_error="Unlock and mount internal storage read/write", FIXTURE_MODE="overwrite",
         FIXTURE_PRESERVE_VBMETA="match", FIXTURE_READONLY_DATA="yes")
if 'chmod 0755 "$backup_dir"' in installer:
    run_case("repair permissions of an existing backup folder", restore=True, backup_dir_state="old")
    run_case("reject a symlink backup folder", backup_dir_state="symlink",
             expected_error="Cannot prepare shared backup directory")
run_case("Nova without backup", choices="down down up")
run_case("backup choice timeout before staging", choices="up", expected_error="Backup choice timed out")
run_case("cancel after staging", choices="up up down", expected_error="Installation cancelled")
run_case("no confirmation", choices="", expected_error="Kernel choice timed out")
run_case("corrupt stage", expected_error="Staging or AVB", FIXTURE_BAD_STAGE="1")
run_case("locked bootloader", expected_error="Unlocked bootloader", FIXTURE_LOCK="1")
run_case("snapshot busy", expected_error="idle OTA snapshots", FIXTURE_SNAPSHOT="merging")
run_case("insufficient super space", expected_error="Insufficient space", FIXTURE_GROUP_FREE="1")
run_case("interrupted Recovery write and restore", expected_error="Write failed: recovery",
         restore=True, FIXTURE_FAIL="recovery_a")
if 'boot_field()' in installer:
    orange = 'androidboot.verifiedbootstate = "orange"\n'
    missing = {"FIXTURE_LOCK": "", "FIXTURE_VBMETA": ""}
    run_case("TWRP empty lock properties, kernel orange", FIXTURE_VERIFIED="orange", FIXTURE_BOOTCONFIG=orange,
             expected_ui="Bootloader unlock confirmed from kernel bootconfig", **missing)
    run_case("both properties missing, kernel unavailable", FIXTURE_VERIFIED="orange",
             expected_error="no kernel orange state", **missing)
    run_case("locked flash property wins over kernel orange", FIXTURE_LOCK="1", FIXTURE_BOOTCONFIG=orange,
             expected_error="flash lock signal")
    run_case("explicit vbmeta lock wins over kernel orange", FIXTURE_LOCK="", FIXTURE_VBMETA="locked",
             FIXTURE_BOOTCONFIG=orange, expected_error="vbmeta lock signal")
    run_case("kernel lock wins over unlock properties", FIXTURE_BOOTCONFIG=orange + 'androidboot.flash.locked = "1"\n',
             expected_error="kernel flash lock signal")
    run_case("conflicting Android and kernel verification states", FIXTURE_VERIFIED="green", FIXTURE_BOOTCONFIG=orange,
             expected_error="conflicting verified boot state", **missing)
    run_case("explicit unlock properties conflict with kernel green", FIXTURE_BOOTCONFIG='androidboot.verifiedbootstate = "green"\n',
             expected_error="conflicting verified boot state")
    run_case("duplicate verification keys", FIXTURE_BOOTCONFIG=orange + orange,
             expected_error="invalid kernel bootconfig", **missing)
    run_case("duplicate verification keys with unlock properties", FIXTURE_BOOTCONFIG=orange + orange,
             expected_error="invalid kernel bootconfig")
    run_case("malformed orange verification key", FIXTURE_BOOTCONFIG=orange.strip() + ',"green"\n',
             expected_error="invalid kernel bootconfig", **missing)
    run_case("kernel vbmeta locked even when orange", FIXTURE_BOOTCONFIG=orange + 'androidboot.vbmeta.device_state = "locked"\n',
             expected_error="kernel vbmeta lock signal", **missing)
if 'This package disables AVB and dm-verity' in installer:
    if 'AVB-OFF requires a restore ZIP' in installer:
        run_case("AVB-OFF requires backup", choices="down down up", FIXTURE_AVB_DISABLED="1",
                 expected_error="AVB-OFF requires a restore ZIP")
    else:
        run_case("AVB-OFF with backup skipped", choices="down down up", FIXTURE_AVB_DISABLED="1",
                 expected_ui="Backup skipped. No restore ZIP will be created.")
    run_case("AVB-OFF warning and rollback", restore=True, FIXTURE_AVB_DISABLED="1",
             expected_ui="disables AVB and dm-verity")
if 'preserve-vbmeta' in installer:
    run_case("keep existing disabled vbmeta and verify rollback", restore=True, FIXTURE_PRESERVE_VBMETA="match",
             expected_ui="Leaving verified vbmeta unchanged")
    run_case("vbmeta changed after staging", FIXTURE_PRESERVE_VBMETA="mismatch",
             expected_error="Existing vbmeta changed after staging")
    if 'AVB-OFF requires a restore ZIP' in installer:
        run_case("unchanged disabled vbmeta still requires backup", choices="down down up",
                 FIXTURE_PRESERVE_VBMETA="match", expected_error="AVB-OFF requires a restore ZIP")
    else:
        run_case("leave disabled vbmeta unchanged with backup skipped", choices="down down up",
                 FIXTURE_PRESERVE_VBMETA="match", expected_ui="Leaving verified vbmeta unchanged")

