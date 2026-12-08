#!/usr/bin/env python3
"""Prepare/verify an OFFLINE project-test Recovery candidate. Defaults to read-only preflight; never talks to a device."""
import argparse, hashlib, json, os, re, struct, subprocess, sys, tempfile, zipfile
from pathlib import Path
sys.dont_write_bytecode = True
if not __debug__:
    raise SystemExit('Python -O is not supported')
D = Path(__file__).resolve().parent
ROOT = D.parents[1] / 'marble-66-analysis-20261115'
BUILDS = ROOT / 'skyward-marble-20261117/build'
OUT = Path('<WSL_HOME>/marble-release-clean/recovery')
SIZE = 104857600
IMAGE = BUILDS / 'marble-ota-r20/recovery-skyward-marble-6.6-ota-r20-AOSP-CHAIN-OFFLINE.img'
META = BUILDS / 'marble-ota-r18/recovery-only-preflight/vbmeta_a.img'
Z = ROOT / 'marble-dynamic-cardzip/Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip'
PUB = D / 'aosp-fixture-public.pem'
AVB = ROOT / 'tools/avbtool.py'
PREFIX = 'lib/skyward-fastboot/modules/'
sys.path[:0] = [str(AVB.parent), str(ROOT / 'final-kernel-pipeline')]
import avbtool as av
from image_layout import boot_parts, raw_cpio, parse_cpio, make_cpio, pad
sha = lambda b: hashlib.sha256(b).hexdigest()

def need(ok, why):
    if not ok:
        raise SystemExit(why)

def read(p):
    need(p.is_file(), 'Expected regular input file: ' + str(p))
    return p.read_bytes()

def avinfo(p):
    im = av.ImageHandler(str(p), read_only=True)
    try:
        f, h, ds, _ = av.Avb()._parse_image(im)
        im.seek((f.vbmeta_offset if f else 0) + h.SIZE + h.authentication_data_block_size + h.public_key_offset)
        return (f, h, ds, im.read(h.public_key_size))
    finally:
        im._image.close()

def avcall(*args):
    return subprocess.check_output([sys.executable, '-B', str(AVB), *map(str, args)], stderr=subprocess.STDOUT)

def public(p):
    return av.RSAPublicKey(str(p)).encode()

def safe_elf(name, b, ref):
    need(b[:6] == b'\x7fELF\x02\x01' and b[18:20] == b'\xb7\x00', name + ': not AArch64 ELF64')
    need(b != ref, name + ': identical to old input, no release under this strict recipe')
    for val in ['<WSL_HOME>', '/mnt/c/users/', 'c:/users/', 'For_Marble', 'marble-release-clean', 'skyward-cargo', os.uname().nodename]:
        for v in (val, val.replace('/', '\\')):
            for enc in ('utf-8', 'utf-16le', 'utf-16be'):
                need(v.lower().encode(enc) not in b.lower(), name + ': local build marker')

def meta_field(b, k):
    return re.findall(b'(?:^|\\x00)' + k + b'=([^\\x00]+)\\x00', b)

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--baseline-only', action='store_true')
    ap.add_argument('--modules', type=Path, help='directory with the 70 rebuilt non-display modules')
    ap.add_argument('--recovery-msm-drm', type=Path, help='separate original recovery display branch rebuild, never implicit vendor ALS')
    ap.add_argument('--recovery', type=Path)
    ap.add_argument('--system-init', type=Path)
    ap.add_argument('--manifest', type=Path, help='independently reviewed kernel output provenance: see PACKING.md')
    ap.add_argument('--test-key', type=Path, help='local AOSP test fixture, not a production key')
    ap.add_argument('--write-candidate', action='store_true', help='requires all checks and explicit key, uses a fixed isolated destination')
    args = ap.parse_args()
    need(OUT.is_dir() and OUT.resolve() == OUT, 'expected existing isolated WSL recovery directory')
    os.environ['TMPDIR'] = str(OUT)
    tempfile.tempdir = str(OUT)
    img = read(IMAGE)
    need(len(img) == SIZE and sha(img) == 'ff80e20a70eb8f44dc01c7963338156f19a13b2acd0461fde83f296fa5ab96d0', 'wrong full r20 baseline')
    need(sha(read(META)) == 'c67f1b0f32b4f814030b3c6746ea6a9789f57e48b27483f7bdb80a3bcb6743ca', 'wrong archived project vbmeta')
    foot, head, ds, leafkey = avinfo(IMAGE)
    leaf, = ds
    _, root, descs, _ = avinfo(META)
    chain, = [x for x in descs if isinstance(x, av.AvbChainPartitionDescriptor) and x.partition_name == 'recovery']
    p = public(PUB)
    need(leafkey == chain.public_key == p and head.flags == root.flags == 0 and (chain.rollback_index_location == head.rollback_index == 1) and (head.rollback_index_location == 0) and (head.algorithm_type == 2), 'original project AVB trust differs')
    need(leaf.partition_name == 'recovery' and leaf.hash_algorithm == 'sha256' and (leaf.flags == 0), 'original descriptor differs')
    with tempfile.TemporaryDirectory(dir=OUT, prefix='baseline-') as td:
        alias = Path(td) / 'recovery.img'
        alias.symlink_to(IMAGE)
        need(b'Successfully verified sha256 hash' in avcall('verify_image', '--image', alias, '--key', PUB), 'baseline signature / payload failed')
    end = foot.vbmeta_offset + foot.vbmeta_size
    with zipfile.ZipFile(Z) as z:
        need(z.read('recovery/skyward-v4') == img[:end] and z.read('recovery/skyward-avb-footer') == img[-64:] and (not any(img[end:-64])), 'r20 ZIP split image != signed baseline')
    h, k, rd = boot_parts(img)
    need(not k and rd[:4] == bytes.fromhex('02214c18') and (img[:foot.original_image_size] == h + pad(rd)), 'unexpected r20 boot payload')
    original = parse_cpio(raw_cpio(rd))
    names = sorted((n[len(PREFIX):] for n in original if n.startswith(PREFIX) and n.endswith('.ko')))
    need(len(names) == 71 and 'msm_drm.ko' in names, 'module layout changed')
    need(b'overall progress ' in original['system/bin/recovery'][1] and 'system/bin/fastbootd' in original and ('system/bin/update_engine_sideload' in original), 'OTA or fastboot assets absent')
    report = {'r20_full_sha256': sha(img), 'parent_vbmeta_sha256': sha(read(META)), 'same_AOSP_public_fixture_as_leaf_and_parent_chain': True, 'leaf_avb_public_key_sha256': sha(p), 'leaf_algorithm': 'SHA256_RSA4096', 'root_chain_slot': 1, 'leaf_rollback_index': 1, 'leaf_index_location': 0, 'flags': 0, 'original_signature_verified': True, 'zip_split_matches_full_signed_image': True, 'member_count': len(original), 'required_module_baseline_sha256': {n: sha(original[PREFIX + n][1]) for n in names}}
    if args.baseline_only:
        need(not any((args.write_candidate, args.test_key, args.modules, args.manifest, args.recovery, args.system_init, args.recovery_msm_drm)), 'baseline-only takes no other arguments')
        print(json.dumps(report, indent=2))
        return
    need(all((args.modules, args.manifest, args.recovery, args.system_init, args.recovery_msm_drm)), 'explicit 70-module directory, recovery-msm-drm, both ELFs and a reviewed manifest are required')
    entries = original.copy()
    manifest = json.loads(read(args.manifest))
    need(manifest['baseline_sha256'] == sha(img) and set(manifest['modules']) == set(names), 'need exact 71-module manifest for the pinned Recovery baseline')
    review = manifest['kernel_acceptance']
    need(review['all_new_module_signatures_verified'] is True and review['crc_and_trust_verified_for_rootless_and_nova'] is True and (review['recovery_display_source_verified'] is True), 'external kernel acceptance missing')
    need(sha(read(args.manifest.parent / review['report'])) == review['report_sha256'], 'external kernel report digest mismatch')
    for name in names:
        n = PREFIX + name
        fields, old = original[n]
        rec = manifest['modules'][name]
        path = args.recovery_msm_drm if name == 'msm_drm.ko' else args.modules / name
        need(not (name == 'msm_drm.ko' and (args.modules / name).exists() and os.path.samefile(path, args.modules / name)), 'display module must use independently selected Recovery source')
        b = read(path)
        need(rec['baseline_sha256'] == sha(old) and rec['rebuilt_sha256'] == sha(b) and bool(rec['source_revision']) and (rec['purpose'] == ('recovery-frozen-display' if name == 'msm_drm.ko' else 'recovery-fastbootd')), name + ': manifest mismatch')
        safe_elf(name, b, old)
        need(b[16:18] == old[16:18] == b'\x01\x00', name + ': expected ET_REL module')
        for modinfo_key in (b'name', b'depends', b'alias'):
            need(sorted(meta_field(b, modinfo_key)) == sorted(meta_field(old, modinfo_key)), name + ': module identity / dependency / alias changed')
        prior = meta_field(old, b'vermagic')
        current = meta_field(b, b'vermagic')
        need(len(prior) == len(current) == 1 and prior[0].startswith(b'6.6.144-4k-g225ffe72c6f3-dirty '), name + ': unexpected baseline vermagic')
        expected = b'6.6.144-4k-marble-r1 ' + prior[0].split(b' ', 1)[1]
        need(b.endswith(b'~Module signature appended~\n') and current == [expected], name + ': signature trailer/vermagic mismatch')
        entries[n] = (fields, b)
    for n, path, known in [('system/bin/recovery', args.recovery, 'b33413c4d294c285d18560423f0764425e50b724b0782cff627f340631694b01'), ('skyward/system-init', args.system_init, '4b66f9a1615264e88cab58daadae9afea723e65023c0f71309b939cd100acb29')]:
        fields, old = original[n]
        b = read(path)
        need(sha(b) == known, 'unverified Rust release: ' + n)
        safe_elf(n, b, old)
        entries[n] = (fields, b)
    allowed = {PREFIX + n for n in names} | {'system/bin/recovery', 'skyward/system-init'}
    need({n for n in original if entries[n] != original[n]} == allowed, 'member delta differs')
    raw = make_cpio(entries)
    parsed = parse_cpio(raw)
    need(list(parsed) == list(original), 'name/order drift')
    for n, (fields, b) in parsed.items():
        f = list(original[n][0])
        f[6] = len(entries[n][1])
        need(f == fields and b == entries[n][1], n + ': CPIO metadata/content mismatch')
    ram = subprocess.check_output(['lz4', '-l', '-9', '-c'], input=raw)
    need(raw_cpio(ram) == raw, 'LZ4 round trip')
    hh = bytearray(h)
    struct.pack_into('<I', hh, 12, len(ram))
    payload = bytes(hh) + pad(ram)
    need(len(payload) < SIZE - 131072, 'Recovery exceeds capacity')
    report.update(rebuilt_payload_bytes=len(payload), all_other_members_identical=True, changed_members=sorted(allowed), signed_candidate_written=False)
    if args.test_key:
        key = read(args.test_key)
        need(hashlib.sha1(b'blob ' + str(len(key)).encode() + b'\x00' + key).hexdigest() == '26db5c3c06ee75de106e07ca47d7b26d7a1d7c6a' and public(args.test_key) == p, 'Not the canonical public AOSP test fixture for the pinned project')
        del key
    if args.write_candidate:
        need(args.test_key is not None and OUT.is_dir(), 'explicit original project test fixture and isolated WSL directory required')
        dest = OUT / 'recovery-r20-clean-OFFLINE.img'
        need(not dest.exists(), 'refusing to overwrite existing candidate')
        allocated = sum((int(subprocess.check_output(['du', '-sx', '--block-size=1', d]).split()[0]) for d in (OUT, D)))
        need(allocated + 3 * SIZE < 5 * 1024 ** 3, '5 GiB cap: stop before writing')
        with tempfile.TemporaryDirectory(dir=OUT) as tmp:
            os.environ['TMPDIR'] = tmp
            tempfile.tempdir = tmp
            t = Path(tmp) / 'recovery.img'
            t.write_bytes(payload)
            avcall('add_hash_footer', '--image', t, '--partition_size', SIZE, '--partition_name', 'recovery', '--algorithm', 'SHA256_RSA4096', '--key', args.test_key, '--rollback_index', '1', '--rollback_index_location', '0', '--flags', '0', '--hash_algorithm', leaf.hash_algorithm, '--salt', leaf.salt.hex(), '--internal_release_string', head.release_string)
            need(b'Successfully verified sha256 hash' in avcall('verify_image', '--image', t, '--key', PUB), 'signed candidate verification failed')
            f2, h2, ds2, k2 = avinfo(t)
            l2, = ds2
            data = read(t)
            need(len(data) == SIZE and data[:f2.original_image_size] == payload and (k2 == p) and ((h2.algorithm_type, h2.rollback_index, h2.rollback_index_location, h2.flags, h2.release_string) == (head.algorithm_type, 1, 0, 0, head.release_string)) and ((l2.partition_name, l2.salt, l2.flags, l2.hash_algorithm) == (leaf.partition_name, leaf.salt, leaf.flags, leaf.hash_algorithm)) and (l2.image_size == len(payload)), 'signed readback mismatch')
            os.link(t, dest)
            report.update(signed_candidate_written=True, candidate_sha256=sha(data))
    print(json.dumps(report, indent=2))
if __name__ == '__main__':
    main()
