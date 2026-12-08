import fcntl
import hashlib
import json
import os
from pathlib import Path
import shlex
import struct
import subprocess
import sys
import tempfile
import time
import zipfile

here = Path(__file__).resolve().parent
job = Path(sys.argv[1]).resolve()
rec = here.parent / "recovery-flash-incremental-20261116/recovery-fixture"
zipstore = here.parent / "anykernel3-source/zipstore"
parts = "vendor_dlkm vendor dtbo vendor_boot boot recovery vbmeta_system vbmeta".split()
fixed = "system system_ext product odm mi_ext".split()
logical = "vendor_dlkm vendor system system_ext product odm mi_ext".split()
stub = "META-INF/com/google/android/update-binary"
script_stub = "META-INF/com/google/android/updater-script"

mock = """#!/usr/bin/env python3
import os
from pathlib import Path
import shutil
import sys
root = Path(os.environ["FIXTURE"])
tool = Path(sys.argv[0]).name
args = sys.argv[1:]
if tool == "getprop":
    properties = {"ro.boot.slot_suffix":os.environ.get("FIXTURE_SLOT","_a"),
                  "ro.boot.product.hardware.sku":"marble", "ro.boot.flash.locked":os.environ.get("FIXTURE_LOCK","0"),
                  "ro.boot.vbmeta.device_state":os.environ.get("FIXTURE_STATE","unlocked"),
                  "ro.boot.serialno":os.environ.get("FIXTURE_SERIAL","fixture")}
    print(properties.get(args[0], ""))
elif tool == "bootctl":
    print(os.environ.get("FIXTURE_SNAPSHOT", "none"))
elif tool == "blockdev":
    print(0 if args[0] == "--getro" else Path(args[1]).stat().st_size)
elif tool == "lptools":
    if args == ["free"]:
        print("Best group seems to be qti_dynamic_partitions_a")
        print("Free space: " + os.environ.get("FIXTURE_GROUP_FREE","1048576"))
    elif args[0] == "resize":
        with (root / "mapper" / args[1]).open("r+b") as stream:
            stream.truncate(int(args[2]))
        with (root / "actions").open("a") as stream:
            print("resize " + args[1], file=stream)
elif tool == "dd":
    values = dict(arg.split("=", 1) for arg in args)
    output = Path(values["of"])
    part = output.name
    with (root / "actions").open("a") as stream:
        print("write " + part, file=stream)
    if os.environ.get("FIXTURE_FAIL") == part:
        with output.open("r+b") as stream:
            stream.write(b"partial")
        sys.exit(1)
    body = Path(values["if"]).read_bytes() if "if" in values else sys.stdin.buffer.read()
    output.write_bytes(body)
else:
    raise AssertionError(tool)
"""


def sha(data):
    return hashlib.sha256(data).hexdigest()


def keys():
    with tempfile.TemporaryDirectory() as path:
        device = Path(path) / "event0"
        os.mkfifo(device)
        read, write = os.pipe()
        args = ["qemu-aarch64", str(job / "marble-tool"), "keys", str(write), path, "Cancel", "Rootless", "Nova"]
        proc = subprocess.Popen(args, stdout=subprocess.PIPE, pass_fds=(write,))
        os.close(write)
        try:
            time.sleep(0.15)
            with device.open("wb", buffering=0) as stream:
                for code, val in ((114, 1), (114, 0), (114, 1), (116, 1)):
                    stream.write(struct.pack("<qqHHi", 0, 0, 1, code, val))
            out, _ = proc.communicate(timeout=5)
            assert out == b"2\n" and proc.returncode == 0
            assert b"Selected: Nova" in os.read(read, 65536)
        finally:
            os.close(read)
            if proc.poll() is None:
                proc.kill()
                proc.wait()


def case(label, choices="1 1 1", *, error="", restore=False, corrupt=False, **env):
    with tempfile.TemporaryDirectory() as directory:
        root = Path(directory)
        devices = root / "physical"
        mapper = root / "mapper"
        sysdir = root / "sys"
        storage = root / "data"
        work = root / "work"
        binpath = root / "bin"
        for folder in (devices, mapper, sysdir, storage, work, binpath, root / "metadata"):
            folder.mkdir()
        commands = root / "mock"
        commands.write_text(mock)
        commands.chmod(0o755)
        for name in ("getprop", "bootctl", "blockdev", "dd"):
            (binpath / name).symlink_to(commands)
        (work / "lptools").symlink_to(commands)
        (work / "zipstore").write_text(f"#!/bin/bash\nexec qemu-aarch64 {shlex.quote(str(zipstore))} \"$@\"\n")
        tool = work / "marble-tool"
        tool.write_text("#!/bin/bash\n"
                        "if test \"$1\" = keys; then\n"
                        "  read -r x rest <\"$FIXTURE/choices\"\n"
                        "  printf '%s\\n' \"$rest\" >\"$FIXTURE/choices\"\n"
                        "  test -n \"$x\" || exit 1\n"
                        "  printf '%s\\n' \"$x\"\n"
                        "else\n"
                        f"  exec qemu-aarch64 {shlex.quote(str(job/'marble-tool'))} \"$@\"\n"
                        "fi\n")
        for item in (work / "zipstore", tool):
            item.chmod(0o755)

        originals = {name: bytes([i+10])*4096 for i, name in enumerate(parts+fixed)}
        targets = {name: bytes([i+70])*(8192 if name == "vendor_dlkm" else 4096) for i, name in enumerate(parts)}
        nova = {**targets, "boot": b"n"*4096, "vbmeta": b"v"*4096}

        def device(name):
            return (mapper if name in logical else devices) / f"{name}_a"

        plan = []
        for i, name in enumerate(parts+fixed):
            device(name).write_bytes(originals[name])
            folder = sysdir / f"{name}_a"
            (folder / "holders").mkdir(parents=True)
            (folder / "dev").write_text(f"250:{i+1}\n")
            if name in logical:
                (folder / "dm").mkdir()
                (folder / "dm/name").write_text(f"{name}_a\n")
            record = [name, str(len(originals[name])), sha(originals[name])]
            if name in parts:
                record.extend((str(len(targets[name])), sha(targets[name]), sha(nova[name])))
            plan.append(" ".join(record))
        (work / "plan.txt").write_text("\n".join(plan)+"\n")
        superdev = devices / "super"
        with superdev.open("wb") as stream:
            stream.truncate(9663676416)
        (devices / "metadata").touch()
        (sysdir / "metadata").mkdir()
        (sysdir / "metadata/dev").write_text("250:99\n")
        mountinfo = root / "mountinfo"
        mountinfo.write_text("1 0 250:99 / /metadata rw - ext4 metadata rw\n2 0 250:98 / /data rw - f2fs data rw\n")

        install = (here / "install.sh").read_text()
        install = install.replace("/dev/block/by-name", str(devices)).replace("/dev/block/mapper", str(mapper))
        install = install.replace("/sys/class/block", str(sysdir)).replace("/proc/self/mountinfo", str(mountinfo))
        install = install.replace("/data/media/0", str(storage)).replace("/metadata/ota", str(root / "metadata/ota"))
        install = install.replace("ls -a /metadata ", f"ls -a {root/'metadata'} ")
        install = install.replace("test -b ", "test -f ").replace("/system/bin/lptools", "/absent/lptools")
        (work / "install.sh").write_text(install)
        incoming = root / "input.zip"
        with zipfile.ZipFile(incoming, "w") as archive:
            for name in (stub, script_stub, "LICENSE.AnyKernel3"):
                archive.writestr(name, "stub\n")
            for name in parts:
                entries = {"rootless": targets[name], "nova": nova[name]} if name in ("boot", "vbmeta") else {"shared": targets[name]}
                for group, data in entries.items():
                    patch = b"MBDLT001" + struct.pack("<Q", len(data)) + b"D" + struct.pack("<I", len(data)) + data
                    archive.writestr(f"delta/{group}/{name}", b"bad" if corrupt and name == "recovery" else patch)

        def execute(archive, selection, clean=False):
            for name in ("restore.txt", "targets", "originals"):
                (work / name).unlink(missing_ok=True)
            (root / "choices").write_text(selection+"\n")
            readfd, writefd = os.pipe()
            outfd = fcntl.fcntl(writefd, fcntl.F_DUPFD, 30)
            os.close(writefd)
            options = {} if clean else env
            shell = ["qemu-aarch64", "-E", f"LD_LIBRARY_PATH={rec}/system/lib64",
                     str(rec/"system/bin/linker64"), str(rec/"system/bin/sh"), str(work/"install.sh")]
            try:
                run = subprocess.run(shell, env={**os.environ, **options, "OUTFD":str(outfd), "WORK":str(work),
                                                 "FIXTURE":str(root), "ZIPFILE":str(archive), "PATH":str(binpath)+":"+os.environ["PATH"]},
                                     pass_fds=(outfd,), capture_output=True, timeout=60)
            finally:
                os.close(outfd)
                ui = os.read(readfd, 65536).decode()
                os.close(readfd)
            return run, ui

        proc, ui = execute(incoming, choices)
        assert (proc.returncode == 0) == (not error), (label, ui, proc.stderr.decode())
        actions = (root / "actions").read_text().splitlines() if (root/"actions").exists() else []
        if error:
            assert error in ui, (label, ui, proc.stderr.decode())
            if "FIXTURE_FAIL" not in env:
                assert not actions, (label, actions)
        else:
            chosen = nova if choices.startswith("2") else targets
            assert actions == ["resize vendor_dlkm_a", *[f"write {name}_a" for name in parts]]
            assert all(device(name).read_bytes() == chosen[name] for name in parts)
        if restore:
            archive, = (storage/"MarbleKernelBackups").glob("*.zip")
            with zipfile.ZipFile(archive) as z:
                assert all(z.read(f"images/{name}.img") == originals[name] for name in parts)
            proc, ui = execute(archive, "1", clean=True)
            assert proc.returncode == 0, (label, ui, proc.stderr.decode())
            assert all(device(name).read_bytes() == originals[name] for name in parts)
        assert all(device(name).read_bytes() == originals[name] for name in fixed)
        assert not list(storage.glob(".marble-stage.*"))
    return label


keys()
results = [
    case("rootless + backup + restore", restore=True),
    case("Nova without backup", choices="2 2 1"),
    case("cancel kernel", choices="0", error="Installation cancelled"),
    case("cancel final after backup", choices="2 1 0", error="Installation cancelled"),
    case("no hardware confirmation", choices="", error="No kernel selection"),
    case("damaged delta", error="Delta failed: recovery", corrupt=True),
    case("wrong slot", error="Supported slot: A", FIXTURE_SLOT="_b"),
    case("locked bootloader", error="Unlocked bootloader", FIXTURE_LOCK="1"),
    case("active snapshot", error="idle virtual A/B", FIXTURE_SNAPSHOT="merging"),
    case("insufficient super space", error="Insufficient logical", FIXTURE_GROUP_FREE="1"),
    case("interrupted recovery write then restore", error="Write failed: recovery", restore=True, FIXTURE_FAIL="recovery_a"),
]
report = {"status": "PASS", "installer_cases": results, "arm64_key_events": "PASS", "physical_device_tested": False}
(here/"installer-fixture-results.json").write_text(json.dumps(report, indent=2)+"\n")
print(json.dumps(report, indent=2))
