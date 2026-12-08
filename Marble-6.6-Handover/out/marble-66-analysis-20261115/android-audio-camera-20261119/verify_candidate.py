"""Verify the Marble audio/camera candidate against the live slot-A backup."""
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
from contextlib import contextmanager
from pathlib import Path

output = Path(__file__).resolve().parent
project = output.parent
sys.path.insert(0, str(project / "tools"))
import avbtool

avb = avbtool.Avb()


def sha256(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def baseline_digests():
    return {
        Path(partition).name: digest
        for digest, partition in (
            line.split() for line in
            (output / "device-partition-baseline.sha256").read_text().splitlines()
            if line.strip()
        )
    }


@contextmanager
def open_image(path):
    image = avbtool.ImageHandler(str(path), read_only=True)
    try:
        yield image
    finally:
        image._image.close()


def parse_signed(path):
    with open_image(path) as image:
        footer, header, descriptors, _ = avb._parse_image(image)
        image.seek(footer.vbmeta_offset if footer else 0)
        auth_end = header.SIZE + header.authentication_data_block_size
        blob = image.read(auth_end + header.auxiliary_data_block_size)
        key_start = auth_end + header.public_key_offset
        key = blob[key_start:key_start + header.public_key_size]
        assert header.algorithm_type and avbtool.verify_vbmeta_signature(header, blob), path
        return header, descriptors, key


def descriptor_for(descriptors, kind, partition):
    matches = [
        item for item in descriptors
        if isinstance(item, kind) and item.partition_name == partition
    ]
    assert len(matches) == 1, partition
    return matches[0]


@contextmanager
def mount_erofs(image, mountpoint):
    mountpoint.mkdir()
    subprocess.run(["mount", "-t", "erofs", "-o", "loop,ro", image, mountpoint], check=True)
    try:
        yield mountpoint
    finally:
        subprocess.run(["umount", mountpoint], check=True)


def inventory(root):
    result = {}
    for path in [root, *sorted(root.rglob("*"))]:
        info = path.lstat()
        record = {
            "mode": info.st_mode, "uid": info.st_uid, "gid": info.st_gid,
            "mtime_ns": info.st_mtime_ns, "nlink": info.st_nlink, "rdev": info.st_rdev,
            "xattrs": {
                key: os.getxattr(path, key, follow_symlinks=False).hex()
                for key in os.listxattr(path, follow_symlinks=False)
            },
        }
        if path.is_symlink():
            record["link"] = os.readlink(path)
        elif path.is_file():
            record["sha256"] = sha256(path)
        result[str(path.relative_to(root))] = record
    return result


def check_layout(growth_bytes, original_size):
    layout = (output / "lpdump-slot-a.txt").read_text()
    group_limit = int(re.search(
        r"Name: qti_dynamic_partitions_a\s+Maximum size: (\d+) bytes", layout
    )[1])
    extents = [
        (int(start), int(end), name)
        for start, end, name in re.findall(r"^super: (\d+) \.\. (\d+): (\w+)", layout, re.M)
    ]
    used_bytes = sum((end - start) * 512 for start, end, name in extents if name.endswith("_a"))
    dlkm_bytes = sum((end - start) * 512 for start, end, name in extents if name == "vendor_dlkm_a")
    assert original_size == dlkm_bytes
    assert "Update state: none" in (output / "snapshot-state.txt").read_text()
    assert 0 < growth_bytes <= group_limit - used_bytes
    return {"current_size": dlkm_bytes, "growth_bytes": growth_bytes,
            "group_free_bytes": group_limit - used_bytes, "snapshot": "none"}


def main():
    source = project / "audio-camera-marble-v2-20261116"
    manifest = json.loads((source / "manifest.json").read_text())
    baseline = baseline_digests()
    existing_root = output / "rollback/vbmeta_a.img"
    existing_dlkm = output / "rollback/vendor_dlkm_a.img"
    recovery = project / "skyward-marble-20261117/build/marble-usb-data-r14/recovery-skyward-marble-6.6-APEX-OFFLINE.img"
    system_root = project / "kpm-comparison-20261116/control-no-kpm-v2/vbmeta_system_a.img"

    for path, name in [(existing_root, "vbmeta_a"), (existing_dlkm, "vendor_dlkm_a"),
                       (recovery, "recovery_a"), (system_root, "vbmeta_system_a")]:
        assert sha256(path) == baseline[name], name

    with tempfile.TemporaryDirectory(prefix="marble-audio-camera-", dir=os.environ["MARBLE_BUILD_ROOT"]) as directory:
        work = Path(directory)
        assert subprocess.check_output(["findmnt", "-n", "-T", work, "-o", "FSTYPE"], text=True).strip() == "ext4"
        candidate_root = work / "vbmeta.img"
        candidate_dlkm = work / "vendor_dlkm.img"
        shutil.copyfile(source / "vbmeta-existing-recovery.img", candidate_root)
        shutil.copyfile(source / "vendor_dlkm.img", candidate_dlkm)
        assert sha256(candidate_root) == manifest["vbmeta_sha256"]["existing-recovery"]
        assert sha256(candidate_dlkm) == manifest["vendor_dlkm_sha256"]

        old_header, old_desc, old_key = parse_signed(existing_root)
        new_header, new_desc, new_key = parse_signed(candidate_root)
        assert old_key == new_key
        for field in ("flags", "algorithm_type", "rollback_index", "rollback_index_location",
                      "required_libavb_version_major", "required_libavb_version_minor", "release_string"):
            assert getattr(old_header, field) == getattr(new_header, field), field
        assert new_header.flags == 0
        assert len(old_desc) == len(new_desc)
        changes = [(old, new) for old, new in zip(old_desc, new_desc) if old.encode() != new.encode()]
        assert len(changes) == 1
        old_tree, new_tree = changes[0]
        for desc in (old_tree, new_tree):
            assert isinstance(desc, avbtool.AvbHashtreeDescriptor) and desc.partition_name == "vendor_dlkm"
        _, dlkm_desc, dlkm_key = parse_signed(candidate_dlkm)
        assert dlkm_key == new_key and [item.encode() for item in dlkm_desc] == [new_tree.encode()]

        chains = avbtool.AvbChainPartitionDescriptor
        system_chain = descriptor_for(new_desc, chains, "vbmeta_system")
        _, _, system_key = parse_signed(system_root)
        assert system_chain.public_key == system_key
        recovery_chain = descriptor_for(new_desc, chains, "recovery")
        with open_image(recovery) as image:
            footer, recovery_header, recovery_desc, _ = avb._parse_image(image)
            assert footer and recovery_header.algorithm_type == 0
            recovery_hash = descriptor_for(recovery_desc, avbtool.AvbHashDescriptor, "recovery")
            (work / "recovery.img").symlink_to(recovery)
            assert recovery_hash.verify(str(work), ".img", {}, image, False)

        with open_image(candidate_root) as image:
            assert new_tree.verify(str(work), ".img", {}, image, False)
        with mount_erofs(existing_dlkm, work / "old-fs") as old_fs:
            old_files = inventory(old_fs)
        with mount_erofs(candidate_dlkm, work / "new-fs") as new_fs:
            new_files = inventory(new_fs)
            expected = json.loads((source / "expected-inventory.json").read_text())
            assert new_files == expected
            dep = (new_fs / "lib/modules/modules.dep").read_text().splitlines()
            camera_dep = [line for line in dep if Path(line.split(":")[0]).name == "camera.ko"]
            assert len(camera_dep) == 1 and "synx-driver.ko" in camera_dep[0]
            load_order = [Path(line.strip()).name.removesuffix(".ko") for line in (new_fs / "lib/modules/modules.load").read_text().splitlines()]
            assert load_order.index("aw882xx_dlkm") < load_order.index("machine_dlkm")

        assert old_files.keys() == new_files.keys()
        changed_files = sorted(name for name in old_files if old_files[name] != new_files[name])
        module_hashes = {}
        for module, folder, manifest_key in [
            ("machine_dlkm.ko", "audio-marble-machine-20261116", "audio_machine_module_sha256"),
            ("camera.ko", "camera-synx-20261116", "camera_module_sha256"),
        ]:
            name = "lib/modules/" + module
            report = json.loads((project / folder / "verification.json").read_text())
            assert old_files[name]["sha256"] == report["base_sha256"]
            assert new_files[name]["sha256"] == report["sha256"] == manifest[manifest_key]
            assert report["module_signature_verified"]
            module_hashes[module] = report["sha256"]
        assert all(
            Path(name).parent.as_posix() == "lib/modules" and
            (Path(name).name in module_hashes or Path(name).name.startswith("modules."))
            for name in changed_files
        ), changed_files

        original_size = existing_dlkm.stat().st_size
        candidate_size = candidate_dlkm.stat().st_size
        layout = check_layout(candidate_size - original_size, original_size)
        result = {
            "status": "PASS_OFFLINE_NOT_TESTED_ON_DEVICE",
            "baseline_sha256": baseline,
            "candidate_sha256": {path.name: sha256(path) for path in (candidate_root, candidate_dlkm)},
            "partition_layout": layout,
            "candidate_vendor_dlkm_size": candidate_size,
            "vendor_dlkm_tree_end": new_tree.tree_offset + new_tree.tree_size,
            "changed_erofs_files": changed_files,
            "module_sha256": module_hashes,
            "android_root_signature_verified": True,
            "android_avb_descriptors_changed": ["vendor_dlkm"],
            "android_avb_flags": new_header.flags,
            "vendor_dlkm_full_hashtree_verified": True,
            "vbmeta_system_signer_matches_chain": True,
            "recovery_image_payload_hash_verified": True,
            "recovery_chain_descriptor_unchanged": True,
            "recovery_chain_descriptor_public_key_sha1": hashlib.sha1(recovery_chain.public_key).hexdigest(),
            "recovery_image_unsigned": True,
            "recovery_chain_cryptographically_valid": False,
            "android_boot_and_hardware_verified": False,
        }
        deliverables = output / "candidate"
        deliverables.mkdir(exist_ok=True)
        shutil.copyfile(candidate_root, deliverables / "vbmeta_a.img")
        shutil.copyfile(candidate_dlkm, deliverables / "vendor_dlkm_a.img")
        for staged, finished in [(candidate_root, "vbmeta_a.img"), (candidate_dlkm, "vendor_dlkm_a.img")]:
            assert sha256(staged) == sha256(deliverables / finished)
        (output / "verification.json").write_text(json.dumps(result, indent=2) + "\n")
        print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()



