"""Replay the release installer on the archived Group E device inputs."""
import hashlib
import json
import os
from pathlib import Path
import runpy
import shlex
import shutil
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

from build import E, HERE, OUT, digest

V = runpy.run_path(str(HERE / "verify-release.py"))
ANALYSIS = V["ANALYSIS"]
PARTS = runpy.run_path(str(V["SUITE"] / "verify_candidate.py"))


def replay():
    assert os.geteuid() == 0
    root = HERE / "installed-e"
    root.mkdir()
    actual = E.parent / "device-test/rollback-a"
    refs = {
        name: actual / (name + "_a.img")
        for name in ("boot", "dtbo", "vbmeta", "recovery")
    }
    refs.update(vendor=E / "vendor_a-r30-stock-qtee-userspace.img",
                vendor_dlkm=E / "vendor_dlkm_a-r30-listener10-E.img",
                vendor_boot=E / "vendor_boot_a-r30-listener10-early-log.img")
    readback = {Path(dev).name.removesuffix("_a"): sha for sha, dev in
                (line.split() for line in (E / "E-cold-recovery-readback.txt").read_text().splitlines())}
    assert set(refs) == set(readback)
    with TemporaryDirectory(prefix="marble-r31-installed-e-", dir="/var/tmp") as temp, ZipFile(OUT) as archive:
        work = Path(temp)
        assert subprocess.check_output(["findmnt", "-T", work, "-no", "FSTYPE"],
                                       text=True).strip() == "ext4"
        snapshots = work / "device"
        snapshots.mkdir()
        source = {}
        for name, path in refs.items():
            assert digest(path) == readback[name]
            copy = snapshots / (name + ".img")
            shutil.copyfile(path, copy)
            assert digest(copy) == readback[name]
            source[name] = copy
        for name in PARTS["FIXED"]:
            source[name] = ANALYSIS / "stock" / f"{name}.img"
        source["vbmeta_system"] = HERE.parent / "hypert-readonly/vbmeta_system.img"
        parts = V["VENDOR_PARTS"]
        selected_dtb = hashlib.sha256(parts(source["vendor_boot"].read_bytes())[2]).hexdigest()
        with source["dtbo"].open("rb") as f:
            header = f.read(8)
            span = struct.unpack(">II", header)[1]
            f.seek(0)
            selected_dtbo = hashlib.sha256(f.read(span)).hexdigest()
        slots = json.loads(archive.read("overwrite.json"))["hardware"]
        match, = [row for row in slots if (row["dtb"], row["dtbo"]) == (selected_dtb, selected_dtbo)]
        hardware = work / "hardware"
        hardware.mkdir()
        for name, value in match["selectors"].items():
            (hardware / name).write_bytes(bytes.fromhex(value))
        programs = work / "stage"
        programs.mkdir()
        for name in (*PARTS["CODE"], "standby.py", "compat.py"):
            (programs / name).write_bytes(archive.read("stage/" + name))
        tools = work / "bin"
        tools.mkdir()
        mkfs = tools / "mkfs.erofs"
        mkfs.write_text("#!/bin/sh\nexec " + shlex.quote(str(V["DUMP"].with_name("mkfs.erofs"))) +
                        ' --workers=2 "$@"\n')
        mkfs.chmod(0o700)
        mapping = work / "partitions"
        mapping.write_text("".join(f"{name} {path.stat().st_size} {path}\n" for name, path in source.items()))
        env = {**os.environ, "PATH": str(tools) + ":/usr/bin:/bin", "PYTHONDONTWRITEBYTECODE": "1"}

        before = parts(source["vendor_boot"].read_bytes())
        quiet = parts((actual / "vendor_boot_a.img").read_bytes())
        assert before[1:4] == quiet[1:4] and before[4] != quiet[4]
        assert V["CLEAN"]["quiet_vendor_bootconfig"](before[4]) == quiet[4]
        assert V["CLEAN"]["quiet_vendor_bootconfig"](quiet[4]) == quiet[4]

        results = {}
        for mode in ("rootless", "nova"):
            images, state = work / mode, work / (mode + "-state")
            images.mkdir()
            state.mkdir()
            cmd = [sys.executable, "-Bu", programs / "stage.py", OUT, mode, mapping, images, state,
                   "--hardware-root", hardware]
            inspect = subprocess.check_output([*cmd, "--inspect"], env=env, text=True).splitlines()
            assert inspect[-1] == "overwrite"
            with (root / (mode + "-stage.log")).open("xb") as log:
                subprocess.run([*cmd, "--expect", "overwrite"], env=env, check=True,
                               stdout=log, stderr=subprocess.STDOUT)
            targets = {name: {"bytes": int(size), "sha256": sha} for name, size, sha in
                       (line.split() for line in (state / "targets").read_text().splitlines())}
            assert list(targets) == ["vendor_dlkm", "vendor_boot", "boot", "recovery", "vbmeta"]
            assert (state / "preserve-vbmeta").is_file()
            assert targets["vbmeta"]["sha256"] == readback["vbmeta"]
            assert targets["recovery"]["sha256"] == readback["recovery"]
            assert not (images / "vendor.img").exists() and not (images / "dtbo.img").exists()
            for name, info in targets.items():
                path = images / (name + ".img")
                assert path.stat().st_size == info["bytes"] == source[name].stat().st_size
                assert digest(path) == info["sha256"]
            with (images / "boot.img").open("rb") as f:
                f.seek(4096)
                expected = archive.read("kernels/" + mode)
                assert f.read(len(expected)) == expected
            V["check_staged"](ANALYSIS, source["vendor"], images, OUT)
            repaired = parts((images / "vendor_boot.img").read_bytes())
            assert repaired[0][28:2076] == quiet[0][28:2076]
            assert repaired[1:] == quiet[1:]
            avb = (state / "avb-results").read_text()
            assert all(f"{name}:" in avb for name in targets if name != "vbmeta")
            (root / (mode + "-avb.log")).write_text(avb)
            results[mode] = {"writes": targets, "diagnostic_parameters_removed": 2,
                             "preserved_vendor_boot_ramdisk_dtb_cmdline_table": True}
            print(mode, "passed on archived E inputs", flush=True)
    (root / "verified.json").write_text(json.dumps({"package_sha256": digest(OUT),
                                                    "test_input_hashes": readback,
                                                    "images": results, "device_tested": False},
                                                   indent=2) + "\n")


if __name__ == "__main__":
    replay()