from contextlib import ExitStack
import hashlib
import json
from pathlib import Path
import shutil
import struct
import subprocess
import sys
import tempfile
import zipfile

here = Path(__file__).resolve().parent
root = here.parent
stock = root / "stock"
old = root / "stable-20261116-brightness-camera/original"
work = root / "als-wallet-verified-20261119"
release = work / "repair-20261119/marble-release-r1"
tools = root / "anykernel3-source"
sys.path.insert(0, str(root / "tools"))
import avbtool

order = ("vendor_dlkm", "vendor", "dtbo", "vendor_boot", "boot", "recovery", "vbmeta_system", "vbmeta")
unchanged = ("system", "system_ext", "product", "odm", "mi_ext")
variants = ("rootless", "nova")
test_key = Path("<WSL_HOME>/marble-verified-20261119/keys/avb-test-rsa2048.pem")


def digest(stream):
    return hashlib.file_digest(stream, "sha256").hexdigest()


def sha(path):
    with path.open("rb") as stream:
        return digest(stream)


def run(*args):
    return subprocess.run([str(arg) for arg in args], check=True, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, text=True).stdout


def padded(src, dst, size, footer=False):
    shutil.copyfile(src, dst)
    assert src.stat().st_size <= size
    with dst.open("r+b") as stream:
        if footer:
            stream.seek(-64, 2)
            tail = stream.read(64)
            assert tail[:4] == b"AVBf"
            stream.seek(-64, 2)
            stream.write(bytes(64))
        stream.truncate(size)
        if footer:
            stream.seek(-64, 2)
            stream.write(tail)


def delta(source_paths, target, output):
    with ExitStack() as stack:
        sources = [stack.enter_context(path.open("rb")) for path in source_paths]
        replacement = stack.enter_context(target.open("rb"))
        output.write(b"MBDLT001" + struct.pack("<Q", target.stat().st_size))
        active = b""
        count = 0
        literal = bytearray()
        zero = bytes(4096)

        def flush():
            if count:
                output.write(active + struct.pack("<I", count))
                if literal:
                    output.write(literal)
                    literal.clear()

        while block := replacement.read(4096):
            previous = [stream.read(len(block)) for stream in sources]
            code = b"Z" if block == zero[:len(block)] else b"C" if all(item == block for item in previous) else b"D"
            if code != active or count >= 1 << 20:
                flush()
                active = code
                count = 0
            count += len(block)
            if code == b"D":
                literal.extend(block)
        flush()


def add_file(archive, name, path):
    executable = name.endswith("update-binary") or name.startswith("tools/")
    info = zipfile.ZipInfo(name)
    info.create_system = 3
    info.external_attr = (0o100755 if executable else 0o100644) << 16
    info.compress_type = zipfile.ZIP_DEFLATED
    with archive.open(info, "w") as output, path.open("rb") as source:
        shutil.copyfileobj(source, output, 1024 * 1024)


def parse(path):
    image = avbtool.ImageHandler(str(path), read_only=True)
    result = avbtool.Avb()._parse_image(image)
    image._image.close()
    return result


def sign_recovery(original, destination, official_recovery):
    footer, header, descriptors, _ = parse(original)
    old_hash, = descriptors
    assert header.algorithm_type == 0 and isinstance(old_hash, avbtool.AvbHashDescriptor)
    official_index = parse(official_recovery)[1].rollback_index
    with original.open("rb") as src, destination.open("wb") as dst:
        payload = src.read(footer.original_image_size)
        dst.write(payload)
    run(sys.executable, root / "tools/avbtool.py", "add_hash_footer", "--image", destination,
        "--partition_size", original.stat().st_size, "--partition_name", "recovery",
        "--algorithm", "SHA256_RSA2048", "--key", test_key, "--hash_algorithm", old_hash.hash_algorithm,
        "--salt", old_hash.salt.hex(), "--rollback_index", max(official_index, 1))
    with destination.open("rb") as stream:
        assert stream.read(len(payload)) == payload
    assert parse(destination)[2][0].encode() == old_hash.encode()


def bind_recovery(original, destination):
    _, header, descriptors, _ = parse(original)
    assert header.flags == 0 and header.public_key_metadata_size == 0
    recovery, = [desc for desc in descriptors if isinstance(desc, avbtool.AvbChainPartitionDescriptor)
                 and desc.partition_name == "recovery"]
    recovery.public_key = avbtool.RSAPublicKey(str(test_key)).encode()
    blob = avbtool.Avb()._generate_vbmeta_blob(
        algorithm_name="SHA256_RSA2048", key_path=str(test_key), public_key_metadata_path=None,
        descriptors=descriptors, chain_partitions=None, rollback_index=header.rollback_index,
        flags=header.flags, rollback_index_location=header.rollback_index_location, props=None,
        props_from_file=None, kernel_cmdlines=None, setup_rootfs_from_kernel=None,
        ht_desc_to_setup=None, include_descriptors_from_image=None, signing_helper=None,
        signing_helper_with_files=None, release_string=header.release_string,
        append_to_release_string=None, required_libavb_version_minor=header.required_libavb_version_minor,
    )
    destination.write_bytes(blob + bytes(original.stat().st_size - len(blob)))
    orig = parse(original)[2]
    new = parse(destination)[2]
    assert len(orig) == len(new)
    assert [b.partition_name for a, b in zip(orig, new) if a.encode() != b.encode()] == ["recovery"]


def avb(scratch, variant, targets, source):
    verify_root = scratch / f"verify-{variant}"
    verify_root.mkdir()
    for name in (*order, *unchanged):
        (verify_root / f"{name}.img").symlink_to(targets.get(name, source[name][0]))
    avb_reader = avbtool.Avb()

    def key_and_descriptors(name):
        image = avbtool.ImageHandler(str(verify_root / f"{name}.img"), read_only=True)
        footer, header, descriptors, _ = avb_reader._parse_image(image)
        offset = (footer.vbmeta_offset if footer else 0) + header.SIZE
        image.seek(offset + header.authentication_data_block_size + header.public_key_offset)
        public_key = image.read(header.public_key_size)
        image._image.close()
        return public_key, descriptors

    public_key, descriptors = key_and_descriptors("vbmeta")
    assert public_key == avbtool.RSAPublicKey(str(
        release.parent / "next-kernel-variants/public-signing-material/marble-local-test-vbmeta.pem")).encode()
    chains = {d.partition_name: d for d in descriptors if isinstance(d, avbtool.AvbChainPartitionDescriptor)}
    assert set(chains) == {"recovery", "vbmeta_system"}
    for name, descriptor in chains.items():
        assert key_and_descriptors(name)[0] == descriptor.public_key, name
    try:
        result = run(sys.executable, root / "tools/avbtool.py", "verify_image",
                     "--follow_chain_partitions", "--image", verify_root / "vbmeta.img")
    except subprocess.CalledProcessError as exc:
        print(exc.stdout, file=sys.stderr)
        raise
    assert all(f"{name}:" in result for name in ("boot", "vendor_dlkm", "recovery"))
    (here / f"{variant}-chain.log").write_text(result)


def build(scratch):
    base_sizes = {"dtbo": 25165824, "vbmeta": 131072, "vbmeta_system": 131072}
    raw = json.loads((root / "stock-full-verification-manifest.json").read_text())
    ota = {entry["name"]: entry for entry in raw["partitions"]}
    base = {}
    for name in (*order, *unchanged):
        path = stock / f"{name}.img"
        assert sha(path) == ota[name]["sha256"], name
        if name in base_sizes:
            dst = scratch / f"factory-{name}.img"
            padded(path, dst, base_sizes[name])
            path = dst
        base[name] = [path]
        legacy = old / ("recovery_a_REFERENCE_ONLY.img" if name == "recovery" else f"{name}_a.img")
        if legacy.is_file() and sha(legacy) != sha(path):
            assert legacy.stat().st_size == path.stat().st_size, name
            base[name].append(legacy)
        if name == "vbmeta_system":
            verified = work / "rollback/vbmeta_system_a.img"
            assert sha(verified) == "19257a52de8eafe1af783e2ca9e3a98e1a643533e567521bb5721939f9d0dcd5"
            assert verified.stat().st_size == path.stat().st_size
            if sha(verified) not in {sha(candidate) for candidate in base[name]}:
                base[name].append(verified)

    pad_vendor = scratch / "target-vendor.img"
    padded(work / "wallet-on-isolated-als-signed/vendor_a.img", pad_vendor,
           base["vendor"][0].stat().st_size, footer=True)
    manifest = json.loads((work / "repair-20261119/future-one-click-inputs.json").read_text())["baseline"]
    paths = {
        "vendor": pad_vendor,
        "vendor_dlkm": work / "als-isolated-signed/vendor_dlkm_a.img",
        "dtbo": root / "stable-20261116-brightness-camera/stable/dtbo_a.img",
        "vendor_boot": root / "recovery-dual-kernel-20261116/pretest-backup-20261116/vendor_boot_a.img",
        "recovery": work / "rollback/recovery-skyward-marble-6.6-fastbootd-r16-OFFLINE.img",
        "vbmeta_system": work / "rollback/vbmeta_system_a.img",
    }
    for name, path in paths.items():
        if name != "vendor":
            assert sha(path) == manifest[f"{name}_a"]["sha256"], name
    signed_rec = scratch / "target-recovery.img"
    sign_recovery(paths["recovery"], signed_rec, stock / "recovery.img")
    paths["recovery"] = signed_rec

    outputs = {}
    for variant in variants:
        src = release / f"{variant}-boot-offline"
        proof = json.loads((src / "verification.json").read_text())
        assert proof["status"] == "SIGNATURE_AND_PAYLOAD_VERIFIED_OFFLINE" and proof["root_flags"] == 0
        images = dict(paths)
        for name in ("boot", "vbmeta"):
            path = src / f"{name}_a.img"
            assert sha(path) == proof["outputs"][path.name]["sha256"], path
            images[name] = path
        signed_root = scratch / f"target-{variant}-vbmeta.img"
        bind_recovery(images["vbmeta"], signed_root)
        images["vbmeta"] = signed_root
        avb(scratch, variant, images, base)
        outputs[variant] = images

    plan = []
    for name, files in base.items():
        shared = [str(files[0].stat().st_size), ",".join(sha(path) for path in files)]
        if name in unchanged:
            plan.append(" ".join([name, *shared]))
            continue
        first, second = (outputs[variant][name] for variant in variants)
        plan.append(" ".join([name, *shared, str(first.stat().st_size), sha(first), sha(second)]))
        assert first.stat().st_size == second.stat().st_size
    plan_file = scratch / "plan.txt"
    plan_file.write_text("\n".join(plan) + "\n")
    (here / "plan.txt").write_bytes(plan_file.read_bytes())
    archive = here / "Marble-OS3.0.5.0-5.10-to-6.6.144-r1-Skyward-r16-OFFLINE.zip"
    binary = Path(sys.argv[1]).resolve()
    files = {
        "META-INF/com/google/android/update-binary": here / "update-binary",
        "META-INF/com/google/android/updater-script": tools / "verified/META-INF/com/google/android/updater-script",
        "install.sh": here / "install.sh",
        "plan.txt": plan_file,
        "tools/marble-tool": binary,
        "tools/zipstore": tools / "zipstore",
        "tools/lptools": tools / "verified/tools/lptools_static",
        "LICENSE.AnyKernel3": tools / "verified/LICENSE",
    }
    with zipfile.ZipFile(archive, "x", compression=zipfile.ZIP_DEFLATED, compresslevel=1, allowZip64=False) as z:
        for name, path in files.items():
            add_file(z, name, path)
        for name in order:
            if name in paths:
                with z.open(f"delta/shared/{name}", "w") as entry:
                    delta(base[name], paths[name], entry)
            else:
                for variant in variants:
                    with z.open(f"delta/{variant}/{name}", "w") as entry:
                        delta(base[name], outputs[variant][name], entry)

    with zipfile.ZipFile(archive) as z:
        assert z.testzip() is None
        for name, path in files.items():
            with z.open(name) as member:
                assert digest(member) == sha(path), name
        command = [*sys.argv[2:], str(binary)]
        for variant in variants:
            for name in order:
                group = "shared" if name in paths else variant
                for source in base[name]:
                    result = scratch / "round-trip.img"
                    with z.open(f"delta/{group}/{name}") as delta_stream:
                        with subprocess.Popen([*command, "delta", str(source), str(result),
                                               str(outputs[variant][name].stat().st_size)],
                                              stdin=subprocess.PIPE) as process:
                            shutil.copyfileobj(delta_stream, process.stdin, 1024 * 1024)
                            process.stdin.close()
                            assert process.wait() == 0, (variant, name, source)
                    assert sha(result) == sha(outputs[variant][name]), (variant, name, source)
                    result.unlink()
    report = {
        "status": "OFFLINE_CANDIDATE", "device_tested": False, "official_base": "OS3.0.5.0.VMRCNXM",
        "slot": "_a", "kernel_release": "6.6.144-4k-marble-r1", "recovery": "Skyward r16",
        "package": archive.name, "bytes": archive.stat().st_size, "sha256": sha(archive),
        "full_avb_chain_offline_verified": True, "source_profiles": "Exact stock and recorded 5.10 backup bytes",
        "patch_roundtrip_verified": True, "install_write_order": order,
        "modified_dynamic_partition_size": {"vendor_dlkm": paths["vendor_dlkm"].stat().st_size},
    }
    (here / "package-verification.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2))


assert run("findmnt", "-T", "/var/tmp", "-no", "FSTYPE").strip() == "ext4"
with tempfile.TemporaryDirectory(dir="/var/tmp", prefix="marble-cardzip-") as tmp:
    build(Path(tmp))
