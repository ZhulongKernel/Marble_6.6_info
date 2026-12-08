"""Build r22 on ext4. Run as WSL root only for the empty chroot smoke test."""
from pathlib import Path
import hashlib
import json
import os
import shutil
import struct
import subprocess
import sys
import tempfile
import zipfile

delivery = Path(__file__).resolve().parent
base = delivery.parents[2]
sys.path[:0] = [str(base / "final-kernel-pipeline"), str(base / "tools")]
from image_layout import boot_parts, make_cpio, pad, parse_cpio, raw_cpio
import avbtool

job = Path(sys.argv[1]).resolve()
assert subprocess.check_output(["findmnt", "-no", "FSTYPE", "-T", job], text=True).strip() == "ext4"
sha = lambda data: hashlib.sha256(data).hexdigest()
source = delivery.parent / "marble-logs-r21/recovery-skyward-marble-6.6-logs-r21-OFFLINE.img"
original = source.read_bytes()
assert sha(original) == "5084b6e22aaad1436f78848ac4dfd3f95ba7c7023fdcc834bcc6d554d5133549"
deb = job / "bash-static_5.3-2ubuntu1_arm64.deb"
assert sha(deb.read_bytes()) == "f035c6b3990592de4df92ec79465c22cd7cb814a15987fca091abd8a27f5e74b"

def metadata(path):
    image = avbtool.ImageHandler(str(path), read_only=True)
    try:
        footer, hdr, descs, _ = avbtool.Avb()._parse_image(image)
        start = footer.vbmeta_offset if footer else 0
        image.seek(start + hdr.SIZE + hdr.authentication_data_block_size + hdr.public_key_offset)
        return footer, hdr, descs, image.read(hdr.public_key_size)
    finally:
        image._image.close()

key = job / "aosp-test.pem"
pub = avbtool.RSAPublicKey(str(key)).encode()
r20 = delivery.parent / "marble-ota-r20/recovery-skyward-marble-6.6-ota-r20-AOSP-CHAIN-OFFLINE.img"
_, header, descriptors, oldpub = metadata(r20)
_, _, top, _ = metadata(base / "skyward-marble-20261117/build/marble-ota-r18/recovery-only-preflight/vbmeta_a.img")
chain, = [d for d in top if isinstance(d, avbtool.AvbChainPartitionDescriptor) and d.partition_name == "recovery"]
assert pub == oldpub == chain.public_key and header.flags == 0 and header.rollback_index == 1
leaf, = descriptors
tool = [sys.executable, str(base / "tools/avbtool.py")]
name = "recovery-skyward-marble-6.6-bash-r22.img"
with tempfile.TemporaryDirectory(dir=job) as temp:
    work = Path(temp)
    subprocess.run(["dpkg-deb", "-x", deb, work / "deb"], check=True)
    bash = (work / "deb/usr/bin/bash-static").read_bytes()
    copyright_file = work / "deb/usr/share/doc/bash-static/copyright"
    assert struct.unpack_from("<H", bash, 18)[0] == 183
    elf = subprocess.check_output(["readelf", "-ld", work / "deb/usr/bin/bash-static"], text=True)
    assert "INTERP" not in elf and "NEEDED" not in elf
    h, kernel, ram = boot_parts(original)
    assert not kernel
    original_entries = parse_cpio(raw_cpio(ram))
    entries = original_entries.copy()
    ino = max(f[0] for f, _ in entries.values())
    for path, mode, body in [("sbin", 0o40755, b""), ("sbin/bash", 0o100755, bash)]:
        assert path not in entries
        ino += 1
        fields = [ino, mode, 0, 0, 2 if path == "sbin" else 1, 0, len(body), 0, 0, 0, 0, len(path)+1, 0]
        entries[path] = fields, body
    packed = subprocess.check_output(["lz4", "-l", "-9", "-c"], input=make_cpio(entries))
    header_bytes = bytearray(h)
    struct.pack_into("<I", header_bytes, 12, len(packed))
    candidate = work / "recovery.img"
    candidate.write_bytes(bytes(header_bytes) + pad(packed))
    subprocess.run([*tool, "add_hash_footer", "--image", candidate, "--partition_name", "recovery",
                    "--partition_size", str(len(original)), "--algorithm", "SHA256_RSA4096",
                    "--key", key, "--rollback_index", str(header.rollback_index),
                    "--salt", leaf.salt.hex(), "--hash_algorithm", leaf.hash_algorithm], check=True)
    subprocess.run([*tool, "verify_image", "--image", candidate, "--key", key], check=True)
    image = candidate.read_bytes()
    assert len(image) == len(original)
    _, new_header, _, new_pub = metadata(candidate)
    assert new_pub == chain.public_key and new_header.rollback_index == 1 and new_header.flags == 0
    h2, k2, ram2 = boot_parts(image)
    assert h2 == bytes(header_bytes) and k2 == kernel
    actual = parse_cpio(raw_cpio(ram2))
    assert actual == entries

    # Empty root, no devices or block nodes. Launch the ZIP entrypoint by shebang.
    root = work / "empty"
    (root / "sbin").mkdir(parents=True)
    (root / "tmp").mkdir()
    shell = root / "sbin/bash"
    shell.write_bytes(actual["sbin/bash"][1])
    shell.chmod(0o755)
    entrypoint = "META-INF/com/google/android/update-binary"
    smoke = work / "bash-smoke.zip"
    with zipfile.ZipFile(smoke, "w") as z:
        z.writestr(entrypoint, '#!/sbin/bash\nset -eu\nitems=(offline ok)\n[[ $1 == 3 && $3 == /fixture.zip ]]\nprintf "ui_print bash=%s %s\\nui_print\\n" "$BASH_VERSION" "${items[1]}" >&"$2"\n')
    with zipfile.ZipFile(smoke) as z:
        script = root / "tmp/update-binary"
        script.write_bytes(z.read(entrypoint))
        script.chmod(0o755)
    r, w = os.pipe()
    try:
        def enter_fixture():
            os.chroot(root)
            os.chdir("/")
        subprocess.run(["/tmp/update-binary", "3", str(w), "/fixture.zip"], preexec_fn=enter_fixture,
                       pass_fds=(w,), check=True, timeout=20)
    finally:
        os.close(w)
    with os.fdopen(r) as pipe:
        result = pipe.read()
    assert result.startswith("ui_print bash=5.3") and result.endswith(" ok\nui_print\n"), result
    report = {"candidate": name, "bytes": len(image), "sha256": sha(image),
              "r21_sha256": sha(original), "bash_sha256": sha(bash),
              "package": deb.name, "package_sha256": sha(deb.read_bytes()),
              "added_ramdisk_entries": ["sbin", "sbin/bash"], "r21_entries_identical": True,
              "avb_key_sha1": hashlib.sha1(pub).hexdigest(), "offline_ui_pipe": result, "device_tested": False}
    shutil.copyfile(candidate, delivery / name)
    assert sha((delivery / name).read_bytes()) == report["sha256"]
    shutil.copyfile(copyright_file, delivery / "Bash-COPYRIGHT")
    shutil.copyfile(smoke, delivery / "bash-smoke.zip")
    (delivery / "verification.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2))
