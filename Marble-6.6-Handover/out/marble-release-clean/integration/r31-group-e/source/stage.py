"""Stage all changed partitions in regular files before Recovery writes anything."""

import argparse
from contextlib import contextmanager, nullcontext
import hashlib
import io
import json
import os
from pathlib import Path
import re
import shutil
import struct
import subprocess
import sys
import tempfile
import zipfile
import zlib

import avbtool
import compat
from image_layout import align, boot_parts, pad, vendor_parts
import recipes
import standby

PARTS = ("vendor_dlkm", "vendor", "dtbo", "vendor_boot", "boot", "recovery", "vbmeta")
OVERWRITE_PARTS = ("vendor_dlkm", "vendor_boot", "boot", "recovery", "vbmeta")
FIXED = ("vbmeta_system", "system", "system_ext", "product", "odm", "mi_ext")
PROFILE_INPUTS = ("dtbo", "boot", "vendor_boot", "vbmeta", "vbmeta_system", "vendor_dlkm", "vendor")
PADDED_OTA_INPUTS = {"dtbo", "vbmeta", "vbmeta_system"}

def avb(*args):
    return subprocess.check_output(
        [os.environ.get("MARBLE_PYTHON", sys.executable), "-B", Path(avbtool.__file__),
         *map(str, args)], text=True,
    )

def digest(stream, size):
    hashed = hashlib.sha256()
    while size:
        block = stream.read(min(size, 1024 * 1024))
        if not block:
            raise ValueError("Partition ended before the declared AVB image size")
        hashed.update(block)
        size -= len(block)
    return hashed.digest()

def avb_info(path):
    reader = avbtool.ImageHandler(str(path), read_only=True)
    try:
        footer, header, desc, _ = avbtool.Avb()._parse_image(reader)
        offset = footer.vbmeta_offset if footer else 0
        reader.seek(offset + header.SIZE + header.authentication_data_block_size + header.public_key_offset)
        return header, desc, reader.read(header.public_key_size)
    finally:
        reader._image.close()

def only_hash(descriptors, name):
    item, = [d for d in descriptors if getattr(d, "partition_name", None) == name]
    return item

def guard_old_image(path, descriptor):
    with path.open("rb") as stream:
        check = hashlib.new(descriptor.hash_algorithm)
        check.update(descriptor.salt)
        remaining = descriptor.image_size
        for block in iter(lambda: stream.read(min(remaining, 1024 * 1024)) if remaining else b"", b""):
            check.update(block)
            remaining -= len(block)
    if remaining or check.digest() != descriptor.digest:
        raise ValueError(f"Original {descriptor.partition_name} does not match installed vbmeta")

def kernel_name(kernel):
    if kernel[:2] == b"\x1f\x8b":
        kernel = zlib.decompress(kernel, 31)
    if kernel[56:60] != b"ARM\x64":
        raise ValueError("Unexpected ARM64 kernel format")
    match = re.search(rb"Linux version ([456]\.[0-9]+\.[0-9]+[^ \x00]*) \(", kernel)
    if not match:
        raise ValueError("Cannot determine the installed kernel build")
    return match.group(1).decode("ascii")

def patch_boot(path, kernel, *, overwrite=False):
    with path.open("rb") as stream:
        header = bytearray(stream.read(4096))
        if header[:8] != b"ANDROID!" or struct.unpack_from("<I", header, 40)[0] != 4:
            raise ValueError("Installed boot must use Android boot header v4")
        old_size, ram_size = struct.unpack_from("<2I", header, 8)
        if not (0 < old_size <= 96 * 1024**2 and 0 < ram_size <= 32 * 1024**2):
            raise ValueError("Unexpected boot component lengths")
        if struct.unpack_from("<I", header, 20)[0] != 1584:
            raise ValueError("Unexpected boot header size")
        if not overwrite:
            installed = kernel_name(stream.read(old_size))
            if not installed.startswith("5.10."):
                raise ValueError(f"Installed boot kernel {installed} is outside the 5.10 profile")
        stream.seek(4096 + align(old_size))
        ramdisk = stream.read(ram_size)
        if len(ramdisk) != ram_size:
            raise ValueError("Truncated boot ramdisk")
    struct.pack_into("<I", header, 8, len(kernel))
    struct.pack_into("<I", header, 1580, 0)
    output = bytes(header) + pad(kernel) + pad(ramdisk)
    _, check_kernel, check_ramdisk = boot_parts(output)
    assert check_kernel == kernel and check_ramdisk == ramdisk
    return output

@contextmanager
def readonly_loop(image):
    """Use the loop nodes supplied by Linux or Android without adding aliases."""
    from errno import EBUSY, ENODEV, ENOENT
    from fcntl import ioctl
    from stat import S_ISBLK

    # Linux UAPI: struct loop_config with a read-only, autoclearing loop_info64.
    configure = 0x4C0A
    uapi = struct.Struct("=II5Q4I64s64s32s10Q")
    flags = 1 | 4
    checked = set()
    with image.open("rb") as backing:
        settings = uapi.pack(backing.fileno(), 0, *([0] * 8), flags,
                             b"", b"", b"", *([0] * 10))
        for directory in (Path("/dev/block"), Path("/dev")):
            for path in directory.glob("loop[0-9]*"):
                if not path.name[4:].isdigit():
                    continue
                try:
                    status = path.stat()
                except FileNotFoundError:
                    continue
                if not S_ISBLK(status.st_mode) or os.major(status.st_rdev) != 7 or status.st_rdev in checked:
                    continue
                checked.add(status.st_rdev)
                try:
                    loop_fd = os.open(path, os.O_RDONLY | os.O_CLOEXEC)
                except FileNotFoundError:
                    continue
                try:
                    try:
                        ioctl(loop_fd, configure, settings)
                    except OSError as error:
                        if error.errno in (EBUSY, ENODEV, ENOENT):
                            continue
                        raise
                    print(f"Checking rebuilt {image.name} on read-only {path}", flush=True)
                    yield path
                    return
                finally:
                    os.close(loop_fd)
    raise RuntimeError("No available loop device under /dev/block or /dev")


@contextmanager
def mounted(path, work):
    if path.is_block_device():
        source = nullcontext(path)
    elif path.is_file():
        source = readonly_loop(path)
    else:
        raise ValueError(f"Cannot mount {path}")
    with tempfile.TemporaryDirectory(dir=work, prefix="mount-") as folder, source as device:
        subprocess.run(["mount", "-t", "erofs", "-o", "ro,nosuid,nodev,noexec", device, folder], check=True)
        try:
            yield Path(folder)
        finally:
            subprocess.run(["umount", folder], check=True)


def copy_member(archive, name, destination):
    with archive.open(name) as source, destination.open("wb") as target:
        shutil.copyfileobj(source, target, 1024 * 1024)


class StoredMember(io.RawIOBase):
    """A bounded read-only view into a ZIP_STORED member."""

    def __init__(self, archive, name):
        info = archive.getinfo(name)
        if (info.compress_type != zipfile.ZIP_STORED or info.flag_bits & 1
                or info.file_size != info.compress_size):
            raise ValueError(f"{name} must be stored uncompressed")
        self.fd = archive.fp.fileno()
        header = os.pread(self.fd, 30, info.header_offset)
        if len(header) != 30 or header[:4] != b"PK\x03\x04":
            raise ValueError(f"Invalid ZIP member: {name}")
        filename_size, extra_size = struct.unpack_from("<HH", header, 26)
        self.start = info.header_offset + 30 + filename_size + extra_size
        self.size = info.file_size
        self.position = 0
        if (os.pread(self.fd, filename_size, info.header_offset + 30) != name.encode()
                or self.start + self.size > archive.start_dir):
            raise ValueError(f"Invalid ZIP member range: {name}")

    def readable(self):
        return True

    def seekable(self):
        return True

    def tell(self):
        return self.position

    def seek(self, offset, whence=os.SEEK_SET):
        position = {os.SEEK_SET: 0, os.SEEK_CUR: self.position, os.SEEK_END: self.size}[whence] + offset
        if position < 0:
            raise OSError("Negative seek into stored ZIP member")
        self.position = position
        return position

    def readinto(self, buffer):
        length = min(len(buffer), self.size - self.position)
        if length <= 0:
            return 0
        data = os.pread(self.fd, length, self.start + self.position)
        buffer[:len(data)] = data
        self.position += len(data)
        return len(data)


def sign_image(path, partition, descriptor, limit, *, use_hash_footer=False):
    args = ("--image", path, "--partition_size", limit, "--partition_name", partition,
            "--hash_algorithm", descriptor.hash_algorithm, "--salt", descriptor.salt.hex())
    if partition in ("vendor", "vendor_dlkm") and not use_hash_footer:
        if descriptor.data_block_size != 4096 or descriptor.hash_block_size != 4096:
            raise ValueError(f"Unexpected {partition} verity block size")
        avb("add_hashtree_footer", "--do_not_generate_fec", *args)
    else:
        avb("add_hash_footer", *args)
    assert path.stat().st_size == limit
    return only_hash(avb_info(path)[1], partition)

def select_rom_profile(archive, source, limits, config, hardware_root=Path("/proc/device-tree")):
    """Match all image inputs before substituting a custom ROM recipe."""
    if config.get("disable_avb") is not True:
        return None
    if config.get("adaptive_source_trees"):
        tables = json.loads(archive.read("source-trees.json"))
        dtbo = compat.dtbo_fingerprint(source["dtbo"])
        with source["vendor_boot"].open("rb") as stream:
            dtb = hashlib.sha256(vendor_parts(stream.read(limits["vendor_boot"]))[2]).hexdigest()
        matches = [row for row in tables if (row["dtbo"], row["dtb"]) == (dtbo, dtb)]
        if len(matches) != 1:
            raise ValueError("Unsupported Marble DTBO/vendor_boot DTB pair. No compatible tree is packaged.")
        match, = matches
        if match["profile"] is None:
            print("ROM hardware: compatible stock Marble tree pair", flush=True)
            return None
        profile = json.loads(archive.read(f"profiles/{match['profile']}/profile.json"))
        for name, expected in profile["hardware"].items():
            path = hardware_root / name
            if not path.is_file() or path.read_bytes().hex() != expected:
                raise ValueError(f"{profile['id']}: unsupported device-tree selector {name}")
        for name, expected in profile["trees"].items():
            part = archive.read(f"profiles/{profile['id']}/{name}")
            if hashlib.sha256(part).hexdigest() != expected:
                raise ValueError(f"Corrupt {name} in compatibility profile")
        print(f"ROM compatibility profile: {profile['id']}", flush=True)
        return profile
    hashes = {}
    for filename in sorted(archive.namelist()):
        if not re.fullmatch(r"profiles/[a-z0-9-]+/profile\.json", filename):
            continue
        profile = json.loads(archive.read(filename))
        prefix = f"profiles/{profile['id']}/"
        if filename != prefix + "profile.json":
            raise ValueError("Invalid compatibility profile")
        if config.get("replace_module_sets") is True:
            reference = profile["dtbo_source"]
            span = reference["bytes"]
            if not 0 < span <= limits["dtbo"]:
                continue
            # Profiles use the canonical DTBO table span, not a physical
            # partition dump's padding or metadata about the old kernel.
            with source["dtbo"].open("rb") as stream:
                if digest(stream, span).hex() != reference["sha256"]:
                    continue
            with source["vendor_boot"].open("rb") as stream:
                source_dtb = vendor_parts(stream.read(limits["vendor_boot"]))[2]
            if hashlib.sha256(source_dtb).hexdigest() != profile["vendor_boot_dtb_sha256"]:
                continue
            hardware = profile.get("hardware", {})
            if not set(hardware) <= {"qcom,msm-id", "qcom,board-id"}:
                raise ValueError("Invalid compatibility profile selectors")
            for name, expected in hardware.items():
                path = hardware_root / name
                if not path.is_file() or path.read_bytes().hex() != expected:
                    raise ValueError(f"{profile['id']}: unsupported device-tree selector {name}")
            for component in ("dtb", "dtbo"):
                if hashlib.sha256(archive.read(prefix + component)).hexdigest() != profile["trees"][component]:
                    raise ValueError(f"Corrupt {component} in compatibility profile")
            print(f"ROM compatibility profile: {profile['id']}", flush=True)
            return profile
        if set(profile["source"]) != set(PROFILE_INPUTS):
            raise ValueError("Invalid compatibility profile source list")
        source_kind = profile.get("source_kind", "avb-disabled-raw")
        if source_kind not in ("avb-disabled-raw", "signed-ota"):
            raise ValueError("Unsupported compatibility profile source kind")
        for name in PROFILE_INPUTS:
            reference = profile["source"][name]
            span = reference["bytes"]
            may_be_padded = source_kind == "signed-ota" and name in PADDED_OTA_INPUTS
            if not 0 < span <= limits[name] or (not may_be_padded and limits[name] != span):
                break
            # Offline stock structures may be shorter than the physical
            # partition. A raw capture fingerprint requires the full length.
            if source[name].is_file() and (source[name].stat().st_size < span or
                                            (not may_be_padded and source[name].stat().st_size != span)):
                break
            if (name, span) not in hashes:
                with source[name].open("rb") as stream:
                    hashes[name, span] = digest(stream, span).hex()
            if hashes[name, span] != reference["sha256"]:
                break
        else:
            if source_kind == "signed-ota":
                hardware = profile["hardware"]
                if set(hardware) != {"qcom,msm-id", "qcom,board-id"}:
                    raise ValueError("Invalid device-tree selectors for the signed OTA profile")
                for name, expected in hardware.items():
                    path = hardware_root / name
                    if not path.is_file() or path.read_bytes().hex() != expected:
                        raise ValueError(f"{profile['id']}: unsupported device-tree selector {name}")
            for component in ("dtb", "dtbo"):
                if hashlib.sha256(archive.read(prefix + component)).hexdigest() != profile["trees"][component]:
                    raise ValueError(f"Corrupt {component} in compatibility profile")
            print(f"ROM compatibility profile: {profile['id']}", flush=True)
            return profile
    return None


def overwrite_manifest(archive, config, source, limits, hardware_root):
    if not config.get("overwrite_installed"):
        return None
    with source["boot"].open("rb") as stream:
        header = stream.read(4096)
        if len(header) != 4096 or header[:8] != b"ANDROID!" or struct.unpack_from("<I", header, 40)[0] != 4:
            raise ValueError("Installed boot must use Android boot header v4")
        size = struct.unpack_from("<I", header, 8)[0]
        if not 0 < size <= min(limits["boot"] - 4096, 96 * 1024**2):
            raise ValueError("Unexpected installed kernel length")
        kernel = stream.read(size)
        if len(kernel) != size:
            raise ValueError("Truncated installed kernel")
    manifest = json.loads(archive.read("overwrite.json"))
    if hashlib.sha256(kernel).hexdigest() not in manifest["kernels"]:
        # The original-source path still validates the source DTBO/DTB pair.
        return None
    with source["dtbo"].open("rb") as stream:
        magic, span = struct.unpack(">II", stream.read(8))
        if magic != 0xD7B7AB1E or not 32 <= span <= limits["dtbo"]:
            raise ValueError("Invalid installed DTBO layout")
        stream.seek(0)
        dtbo = digest(stream, span).hex()
    with source["vendor_boot"].open("rb") as stream:
        dtb = hashlib.sha256(vendor_parts(stream.read(limits["vendor_boot"]))[2]).hexdigest()
    profiles = [row for row in manifest["hardware"] if (row["dtbo"], row["dtb"]) == (dtbo, dtb)]
    if len(profiles) != 1:
        raise ValueError("Installed 6.6 DTBO and vendor_boot DTB do not match a supported Marble pair")
    profile = profiles[0]
    for name, expected in profile["selectors"].items():
        path = hardware_root / name
        if not path.is_file() or path.read_bytes().hex() != expected:
            raise ValueError(f"Unsupported device-tree selector {name}")
    if config.get("disable_avb") is not True or avb_info(source["vbmeta"])[0].flags != 3:
        raise ValueError("Installed 6.6 overwrite requires the existing AVB-off configuration")
    return manifest


def update_actions(inventory, safe_prior, actions, read_installed):
    changes = {name: {"keep": True, "old": sha} for name, sha in inventory.items()}
    for path, previous in safe_prior.items():
        current = read_installed(path)
        if current != inventory[path]:
            if current not in previous:
                raise ValueError(f"Installed driver is outside the verified upgrade path: {path}")
            changes[path] = {"old": current, "payload": actions[path]["payload"]}
    return changes


def stage_overwrite(components, source, output, target, manifest, limits, rules, *, patch_vendor):
    recipe = json.loads(components.read("recipe.json"))
    with source["vendor_boot"].open("rb") as stream:
        boot_image = stream.read(limits["vendor_boot"])
    _, ramdisk, dtb, _, _ = vendor_parts(boot_image)
    installed = recipes.parse_cpio(recipes.raw_cpio(ramdisk))
    installed_drivers = {path: hashlib.sha256(body).hexdigest() for path, (fields, body) in installed.items()
                         if recipes.is_dlkm_driver(path) and (fields[1] & 0o170000) == 0o100000}
    if set(installed_drivers) != set(manifest["vendor_boot"]) or set(installed_drivers) != {
            path for path in installed if recipes.is_dlkm_driver(path)}:
        raise ValueError("Installed vendor_boot driver inventory differs from the verified set")
    boot_changes = update_actions(manifest["vendor_boot"], manifest["prior"]["vendor_boot"],
                                  recipe["vendor_boot"]["paths"], installed_drivers.__getitem__)
    if any(action["old"] != installed_drivers[path] for path, action in boot_changes.items()):
        raise ValueError("Installed vendor_boot contains an unrecognized driver")
    boot_changes = {path: action for path, action in boot_changes.items() if "payload" in action}
    del installed, installed_drivers, ramdisk
    target("vendor_boot").write_bytes(recipes.boot_stage(
        components, boot_image, {"paths": boot_changes, "dtb_sha256": hashlib.sha256(dtb).hexdigest()},
        target_dtb=dtb, module_update_only=True,
    ))
    del boot_image, dtb
    with mounted(source["vendor"], output) as base:
        for name, expected in manifest["vendor"].items():
            path = base / name
            if expected is None:
                if path.exists() or path.is_symlink():
                    raise ValueError(f"Unexpected installed vendor path: {name}")
            elif path.is_symlink() or not path.is_file():
                raise ValueError(f"Incompatible installed vendor file: {name}")
            else:
                with path.open("rb") as data:
                    matches = hashlib.file_digest(data, "sha256").hexdigest() == expected
                    if not matches and name in rules and path.stat().st_size <= 1024**2:
                        data.seek(0)
                        original = data.read()
                        matches = compat.merge_rules(original, rules[name], name) == original
                    if not matches:
                        raise ValueError(f"Incompatible installed vendor file: {name}")
        local_updates = standby.updates(base)
        if bool(local_updates) != patch_vendor:
            raise ValueError("Vendor UFS configuration changed after inspection")
        if patch_vendor:
            print("Updating the installed vendor UFS standby configuration", flush=True)
            recipes.fs_stage(components, base, {}, output, "mkfs.erofs", "vendor",
                             target("vendor"), local_updates=local_updates)
    with mounted(source["vendor_dlkm"], output) as base:
        def installed_sha(name):
            path = base / name
            if path.is_symlink() or not path.is_file():
                raise ValueError(f"Missing installed driver: {name}")
            with path.open("rb") as data:
                return hashlib.file_digest(data, "sha256").hexdigest()

        changes = update_actions(manifest["vendor_dlkm"], manifest["prior"]["vendor_dlkm"],
                                 recipe["filesystem"]["vendor_dlkm"], installed_sha)
        recipes.fs_stage(components, base, changes, output, "mkfs.erofs", "vendor_dlkm", target("vendor_dlkm"))


def check_installed_rom(source, limits, config, profile=None, *, overwrite=False):
    """Report independent incompatibilities before building any target image."""
    errors = []
    hdr, old_desc, _ = avb_info(source["vbmeta"])
    system_hdr, system_desc, system_key = avb_info(source["vbmeta_system"])
    already_disabled = config.get("disable_avb") is True and hdr.flags == 3
    replace_module_sets = config.get("replace_module_sets") is True
    profiled_disabled = profile is not None and profile.get("source_kind", "avb-disabled-raw") == "avb-disabled-raw"
    if profile is not None and not replace_module_sets:
        required_flags = 3 if profiled_disabled else 0
        if (hdr.flags, system_hdr.flags) != (required_flags, required_flags):
            errors.append("Installed AVB flags do not match the selected ROM profile")
    for name, header in (("vbmeta", hdr), ("vbmeta_system", system_hdr)):
        if header.flags not in ((0, 3) if already_disabled else (0,)) or header.public_key_metadata_size:
            errors.append(f"{name}: unsupported AVB flags={header.flags:#x}, "
                          f"public key metadata={header.public_key_metadata_size} bytes")
    chain = {d.partition_name: d for d in old_desc if isinstance(d, avbtool.AvbChainPartitionDescriptor)}
    if set(chain) != {"recovery", "vbmeta_system"}:
        errors.append("Installed AVB chain does not match supported partition layout")
    else:
        if chain["recovery"].rollback_index_location != 1 or chain["vbmeta_system"].rollback_index_location != 2:
            errors.append("Unexpected rollback index locations")
        if system_key != chain["vbmeta_system"].public_key:
            errors.append("Installed system verification key differs from installed vbmeta")

    for name in ("boot", "dtbo", "vendor_boot"):
        descriptors = [d for d in old_desc if getattr(d, "partition_name", None) == name]
        if len(descriptors) != 1 or not isinstance(descriptors[0], avbtool.AvbHashDescriptor):
            errors.append(f"{name}: expected exactly one AVB hash descriptor")
            continue
        if not profiled_disabled and not replace_module_sets:
            try:
                guard_old_image(source[name], descriptors[0])
            except ValueError as error:
                errors.append(str(error))

    if profile is None and not overwrite and not config.get("adaptive_source_trees"):
        with source["dtbo"].open("rb") as old:
            try:
                if digest(old, config["dtbo_base_size"]).hex() != config["dtbo_base_sha256"]:
                    errors.append("Installed DTBO layout does not match a supported Marble profile")
            except ValueError as error:
                errors.append(f"dtbo: {error}")

    for descriptor in (*old_desc, *system_desc):
        if not isinstance(descriptor, avbtool.AvbHashtreeDescriptor):
            continue
        name = descriptor.partition_name
        if already_disabled or name not in FIXED or name == "vbmeta_system":
            continue
        extent = max(descriptor.image_size, descriptor.tree_offset + descriptor.tree_size,
                     descriptor.fec_offset + descriptor.fec_size if descriptor.fec_size else 0)
        capacity = limits[name]
        if source[name].is_file():
            # The offline fixture can supply Android sparse files.
            reader = avbtool.ImageHandler(str(source[name]), read_only=True)
            try:
                capacity = reader.image_size
            finally:
                reader._image.close()
        if extent > capacity:
            errors.append(f"{name}: AVB descriptor needs {extent} bytes, partition provides {capacity}")
    if errors:
        raise ValueError("Installed ROM is incompatible:\n  " + "\n  ".join(errors))
    return hdr, old_desc, chain


def install_mode(overwrite, source, work):
    if not overwrite:
        return "full"
    with mounted(source["vendor"], work) as base:
        return "overwrite-vendor" if standby.updates(base) else "overwrite"


def stage(archive, config, spec, output, private, variant, hardware_root=Path("/proc/device-tree"), *, expected_mode=None):
    source = {name: Path(entry["path"]).resolve(strict=True) for name, entry in spec.items()}
    limits = {name: entry["size"] for name, entry in spec.items()}
    overwrite = overwrite_manifest(archive, config, source, limits, hardware_root)
    mode = install_mode(overwrite, source, private)
    if expected_mode is not None and mode != expected_mode:
        raise ValueError("Installed partition mode changed after preflight")
    profile = None if overwrite else select_rom_profile(archive, source, limits, config, hardware_root)
    hdr, old_desc, chain = check_installed_rom(source, limits, config, profile, overwrite=bool(overwrite))
    replace_module_sets = config.get("replace_module_sets") is True
    metadata = json.loads(archive.read("module-layout.json")) if replace_module_sets else {}

    for name in FIXED:
        (output / f"{name}.img").symlink_to(source[name])

    def target(name):
        return output / f"{name}.img"

    kernel = archive.read(f"kernels/{variant}")
    if not kernel_name(kernel).startswith("6.6."):
        raise ValueError("Package kernel is not in the 6.6 family")
    target("boot").write_bytes(patch_boot(source["boot"], kernel, overwrite=bool(overwrite)))
    prefix = f"profiles/{profile['id']}/" if profile else ""
    if not overwrite:
        copy_member(archive, prefix + "dtbo" if profile else "hardware/dtbo", target("dtbo"))
    copy_member(archive, "recovery/skyward-v4", target("recovery"))
    with target("recovery").open("r+b") as recovery:
        recovery.seek(limits["recovery"] - 64)
        recovery.write(archive.read("recovery/skyward-avb-footer"))
    assert target("recovery").stat().st_size == limits["recovery"]
    with target("recovery").open("rb") as recovery:
        assert hashlib.file_digest(recovery, "sha256").hexdigest() == config["recovery_sha256"]
    recovery_header, _, recovery_key = avb_info(target("recovery"))
    if recovery_header.flags or recovery_header.rollback_index < 1:
        raise ValueError("Unexpected Skyward recovery verification metadata")
    chain["recovery"].public_key = recovery_key

    with io.BufferedReader(StoredMember(archive, "components.zip")) as member, zipfile.ZipFile(member) as components:
        recipe = json.loads(components.read("recipe.json"))
        rules = json.loads(archive.read("vendor-rules.json"))
        if profile:
            if replace_module_sets:
                recipe["vendor_boot"]["dtb_sha256"] = profile["vendor_boot_dtb_sha256"]
            else:
                recipe = profile["recipe"]
        assert recipe["format"] == 1
        if overwrite:
            print("Verified 6.6 overwrite: checking installed drivers and staging only updated partitions", flush=True)
            stage_overwrite(components, source, output, target, overwrite, limits, rules,
                            patch_vendor=mode == "overwrite-vendor")
        else:
            for name in ("vendor", "vendor_dlkm"):
                print(f"Rebuilding {name} from the installed partition", flush=True)
                with mounted(source[name], output) as base:
                    actions = recipe["filesystem"][name]
                    local_updates = standby.updates(base) if name == "vendor" else None
                    if name == "vendor":
                        if local_updates:
                            print("Updating the installed vendor UFS standby configuration", flush=True)
                        actions, merged_rules = compat.vendor_updates(base, actions, rules)
                        local_updates.update(merged_rules)
                    recipes.fs_stage(components, base, actions,
                                     output, "mkfs.erofs", name, target(name),
                                     module_metadata=metadata.get(name), local_updates=local_updates)
            with source["vendor_boot"].open("rb") as in_boot:
                size = limits["vendor_boot"] if profile or replace_module_sets else only_hash(old_desc, "vendor_boot").image_size
                payload = in_boot.read(size)
            target_dtb = archive.read(prefix + "dtb") if profile else None
            target("vendor_boot").write_bytes(recipes.boot_stage(components, payload, recipe["vendor_boot"],
                                                                target_dtb=target_dtb,
                                                                module_metadata=metadata.get("vendor_boot")))

    dlkm = target("vendor_dlkm")
    block = 1024 * 1024
    original_dlkm_limit = limits["vendor_dlkm"]
    limits["vendor_dlkm"] = max(limits["vendor_dlkm"], (dlkm.stat().st_size + block - 1) // block * block)
    descriptor = only_hash(old_desc, "vendor_dlkm")
    while True:
        maximum = int(avb("add_hashtree_footer", "--calc_max_image_size", "--do_not_generate_fec",
                          "--partition_size", limits["vendor_dlkm"], "--partition_name", "vendor_dlkm",
                          "--hash_algorithm", descriptor.hash_algorithm))
        if dlkm.stat().st_size <= maximum:
            break
        limits["vendor_dlkm"] += block
    if limits["vendor_dlkm"] > config["dlkm_max"]:
        raise ValueError("Rebuilt vendor_dlkm exceeds this package's verified capacity")
    if overwrite and limits["vendor_dlkm"] != original_dlkm_limit:
        raise ValueError("Overwrite does not fit the existing vendor_dlkm partition")

    # A profiled, AVB-disabled ROM can keep a smaller vendor partition.
    # Its new descriptor hashes the complete payload without a verity tree.
    planned = OVERWRITE_PARTS if mode == "overwrite" else tuple(
        name for name in PARTS if mode == "full" or name != "dtbo")
    image_parts = tuple(name for name in planned if name not in ("recovery", "vbmeta"))
    changed = {name: sign_image(target(name), name, only_hash(old_desc, name), limits[name],
                                use_hash_footer=(replace_module_sets or profile is not None) and
                                                hdr.flags == 3 and name == "vendor")
               for name in image_parts}
    # A ROM installed with verification disabled can have system-only
    # modifications that no longer match its fixed-partition descriptors.
    # This branch retains the installed disabled state and verifies only
    # the images we rebuild and the Recovery that we install.
    already_disabled = config.get("disable_avb") is True and hdr.flags == 3
    if already_disabled:
        descriptors = [*changed.values(), chain["recovery"]]
        verified_chains = {"recovery": chain["recovery"]}
        verified_fixed = ()
        print("Installed AVB is disabled; checking the rebuilt partitions and Recovery.", flush=True)
    else:
        descriptors = [changed.get(getattr(d, "partition_name", None), d) for d in old_desc]
        verified_chains = chain
        verified_fixed = FIXED
    # This setting affects the bootloader. avbtool still verifies every
    # packaged image and both subordinate chains before the write list exists.
    flags = 3 if config.get("disable_avb") is True else hdr.flags
    print("Checking rebuilt AVB chain", flush=True)
    ephemeral = private / "avb-signing.pem"
    try:
        process = subprocess.run(["openssl", "genpkey", "-algorithm", "RSA",
                                  "-pkeyopt", "rsa_keygen_bits:2048", "-out", ephemeral],
                                 capture_output=True, text=True)
        if process.returncode:
            raise RuntimeError("Cannot generate temporary AVB key")
        blob = avbtool.Avb()._generate_vbmeta_blob(
            algorithm_name="SHA256_RSA2048", key_path=str(ephemeral), public_key_metadata_path=None,
            descriptors=descriptors, chain_partitions=None, rollback_index=hdr.rollback_index,
            flags=flags, rollback_index_location=hdr.rollback_index_location, props=None,
            props_from_file=None, kernel_cmdlines=None, setup_rootfs_from_kernel=None,
            ht_desc_to_setup=None, include_descriptors_from_image=None, signing_helper=None,
            signing_helper_with_files=None, release_string=hdr.release_string,
            append_to_release_string=None, required_libavb_version_minor=hdr.required_libavb_version_minor,
        )
        assert len(blob) <= limits["vbmeta"]
        target("vbmeta").write_bytes(blob.ljust(limits["vbmeta"], b"\0"))
        # avbtool applies --key to every chained image. Check the local
        # root key separately and pin the two subordinate keys by descriptor.
        expected_root_key = avbtool.RSAPublicKey(str(ephemeral)).encode()
        signed_header, _, signed_key = avb_info(target("vbmeta"))
        if signed_key != expected_root_key or signed_header.flags != flags:
            raise ValueError("Rebuilt vbmeta key or flags differ from the package policy")
        chain_args = []
        for name, descriptor in sorted(verified_chains.items()):
            key_file = private / f"expected-{name}.avbpubkey"
            key_file.write_bytes(descriptor.public_key)
            chain_args.extend(("--expected_chain_partition",
                               f"{name}:{descriptor.rollback_index_location}:{key_file}"))
        verification = avb("verify_image", "--follow_chain_partitions", "--image",
                           target("vbmeta"), *chain_args)
    finally:
        ephemeral.unlink(missing_ok=True)
    for name in (*changed, *verified_fixed, "recovery"):
        assert f"{name}:" in verification, name
    (private / "avb-results").write_text(verification)
    if already_disabled:
        # The temporary root above verifies the generated images in isolation.
        # Retain the installed bootloader input, including its key and chains.
        size = limits["vbmeta"]
        with source["vbmeta"].open("rb") as installed:
            original = installed.read(size)
        if len(original) != size and not source["vbmeta"].is_file():
            raise ValueError("Could not read the complete installed vbmeta partition")
        if original[:4] != b"AVB0" or struct.unpack_from(">I", original, 120)[0] != 3:
            raise ValueError("Installed vbmeta changed while building the candidate")
        target("vbmeta").write_bytes(original.ljust(size, b"\0"))
        (private / "preserve-vbmeta").touch(exist_ok=False)
        print("Verified rebuilt images with a separate signing root; keeping installed vbmeta.", flush=True)
    elif flags:
        (private / "avb-disabled").touch(exist_ok=False)
        print("AVB and dm-verity will be disabled on the target slot; offline image verification passed.", flush=True)
    with (private / "targets").open("w") as out:
        for name in planned:
            with target(name).open("rb") as stream:
                out.write(f"{name} {limits[name]} {hashlib.file_digest(stream, 'sha256').hexdigest()}\n")

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("archive", type=Path)
    parser.add_argument("variant", choices=("rootless", "nova"))
    parser.add_argument("map", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("private", type=Path)
    parser.add_argument("--hardware-root", type=Path, default=Path("/proc/device-tree"),
                        help="device-tree property directory (can be a fixture during offline testing)")
    parser.add_argument("--inspect", action="store_true")
    parser.add_argument("--expect", choices=("full", "overwrite", "overwrite-vendor"))
    args = parser.parse_args()
    spec = {}
    for row in args.map.read_text().splitlines():
        name, raw_size, path = row.split(" ", 2)
        assert name not in spec
        spec[name] = {"size": int(raw_size), "path": path}
    assert set(spec) == set(PARTS + FIXED)
    recipes.mounted = mounted
    with zipfile.ZipFile(args.archive) as archive:
        config = json.loads(archive.read("profile.json"))
        if args.inspect:
            source = {name: Path(entry["path"]).resolve(strict=True) for name, entry in spec.items()}
            limits = {name: entry["size"] for name, entry in spec.items()}
            result = overwrite_manifest(archive, config, source, limits, args.hardware_root)
            print(install_mode(result, source, args.private))
        else:
            stage(archive, config, spec, args.output, args.private, args.variant, args.hardware_root,
                  expected_mode=args.expect)

if __name__ == "__main__":
    main()

