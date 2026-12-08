"""Repack an audited Skyward recovery with only its main program changed."""
import argparse
import importlib.util
import json
import os
from pathlib import Path
import shutil
import struct
import subprocess
import tempfile

here = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("r22", here.parent / "recovery-r22/r22.py")
r22 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(r22)
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("work", type=Path)
parser.add_argument("out", type=Path)
parser.add_argument("--base", type=Path)
parser.add_argument("--proof", type=Path, default=here.parent / "recovery-r22/candidate.json")
parser.add_argument("--name", default="recovery-skyward-marble-6.6-r26-APEX-OFFLINE.img")
parser.add_argument("--program-sha256")
args = parser.parse_args()
work, out = args.work, args.out
baseline = args.base or work.parent / "recovery-r22/recovery-skyward-r22-clean-OFFLINE.img"
proof = json.loads(args.proof.read_text())
if Path(args.name).name != args.name or not args.name.endswith(".img"):
    parser.error("--name must be an image filename")
assert r22.dig(baseline) == proof["sha256"]
_, old, descriptors, origin_key = r22.avinfo(baseline)
leaf, = descriptors
fixture = work.parent / "integration/upstream-avb-test-fixture.pem"
public = here.parent / "recovery/aosp-fixture-public.pem"
assert r22.av.RSAPublicKey(str(fixture)).encode() == r22.av.RSAPublicKey(str(public)).encode() == origin_key
assert r22.sha(origin_key) == proof["avb_public_sha256"]
with tempfile.TemporaryDirectory(dir=work / "tmp", prefix="baseline-") as temp:
    alias = Path(temp) / "recovery.img"
    alias.symlink_to(baseline)
    assert b"Successfully verified sha256 hash" in r22.avcmd("verify_image", "--image", alias, "--key", public)

header, entries = r22.parts(baseline)
program = "system/bin/recovery"
new_binary = (work / "recovery").read_bytes()
if args.program_sha256:
    assert r22.sha(new_binary) == args.program_sha256
original = entries[program][1]
assert r22.elflayout(new_binary) == r22.elflayout(original)
assert not r22.scan(new_binary)
assert new_binary != original and b"unknown APEX payload filesystem" in new_binary
patched = entries.copy()
patched[program] = (entries[program][0], new_binary)
ramdisk = subprocess.check_output(["lz4", "-l", "-9", "-c"], input=r22.make_cpio(patched))
header = bytearray(header)
struct.pack_into("<I", header, 12, len(ramdisk))
output_name = args.name

with tempfile.TemporaryDirectory(dir=work / "tmp", prefix="image-") as temp:
    image = Path(temp) / "recovery.img"
    image.write_bytes(bytes(header) + r22.pad(ramdisk))
    r22.avcmd("add_hash_footer", "--image", image, "--partition_size", r22.SIZE,
              "--partition_name", leaf.partition_name, "--algorithm", "SHA256_RSA4096",
              "--key", fixture, "--rollback_index", old.rollback_index,
              "--rollback_index_location", old.rollback_index_location, "--flags", old.flags,
              "--hash_algorithm", leaf.hash_algorithm, "--salt", leaf.salt.hex(),
              "--internal_release_string", old.release_string)
    assert b"Successfully verified sha256 hash" in r22.avcmd("verify_image", "--image", image, "--key", public)
    _, signed, children, signer = r22.avinfo(image)
    child, = children
    fields = ("algorithm_type", "flags", "rollback_index", "rollback_index_location", "release_string")
    assert signer == origin_key and all(getattr(old, key) == getattr(signed, key) for key in fields)
    assert (child.partition_name, child.hash_algorithm, child.flags, child.salt) == (
        leaf.partition_name, leaf.hash_algorithm, leaf.flags, leaf.salt)
    rebuilt_header, final = r22.parts(image)
    assert len(final) == len(entries) and list(final) == list(entries) and rebuilt_header == header
    assert all(final[name] == entries[name] for name in entries if name != program)
    assert final[program][1] == new_binary
    assert image.stat().st_size == r22.SIZE
    digest = r22.dig(image)
    os.link(image, work / output_name)
with (work / output_name).open("rb") as source, (out / output_name).open("xb") as destination:
    shutil.copyfileobj(source, destination)
assert r22.dig(out / output_name) == digest
(work / "SHA256SUMS").write_text(f"{digest}  {output_name}\n")
(out / "SHA256SUMS").write_text(f"{digest}  {output_name}\n")
(out / "verified.json").write_text(json.dumps({
    "image": output_name,
    "sha256": digest,
    "bytes": r22.SIZE,
    "unchanged_members": len(entries) - 1,
    "changed_members": [program],
    "avb_public_sha256": r22.sha(signer),
    "rollback_index": old.rollback_index,
    "device_tested": False,
}, indent=2) + "\n")
print(output_name, digest)
