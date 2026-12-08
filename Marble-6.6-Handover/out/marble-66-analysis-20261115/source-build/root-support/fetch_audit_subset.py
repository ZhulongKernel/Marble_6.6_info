#!/usr/bin/env python3
"""Fetch only patch targets, verifying each against the exact kernel Git tree.

This directory is an applicability fixture, never a buildable kernel checkout.
"""
import concurrent.futures
import hashlib
import json
from pathlib import Path
import re
import subprocess
import urllib.request

HERE = Path(__file__).resolve().parent
KERNEL = HERE.parent.parent / 'source-kernel'
COMMIT = '225ffe72c6f3d2a285bb682b33157d9b85daf52b'
PATCH = HERE / 'susfs4ksu/kernel_patches/50_add_susfs_in_gki-android15-6.6.patch'
OUT = HERE / 'kernel-audit-subset'
paths = re.findall(r'^diff --git a/(\S+) b/\S+$', PATCH.read_text(), re.M)
paths += ['drivers/Makefile', 'drivers/Kconfig', 'Makefile', 'Kconfig',
          'include/linux/blk-crypto.h', 'include/linux/fscrypt.h',
          'drivers/ufs/host/ufs-qcom.c', 'drivers/soc/qcom/ice.c',
          'drivers/ufs/host/ufshcd-crypto-qti.c', 'drivers/md/dm-default-key.c',
          'drivers/firmware/qcom_scm.c', 'fs/crypto/inline_crypt.c',
          'block/blk-crypto.c','drivers/kernelsu/Makefile','drivers/kernelsu/Kconfig']
paths = sorted(set(paths))
tree = subprocess.check_output(['git', '-C', str(KERNEL), 'ls-tree', '-r', COMMIT, '--', *paths], text=True)
expected = {}
for line in tree.splitlines():
    meta, name = line.split('\t'); mode, typ, oid = meta.split()
    assert typ == 'blob'
    expected[name] = {'mode': mode, 'git_blob': oid}

def fetch(path):
    target = OUT / path
    if target.is_file():
        data = target.read_bytes()
    else:
        url = f'https://raw.githubusercontent.com/tgiraud2007/android_kernel_xiaomi_sm8450-6.6/{COMMIT}/{path}'
        with urllib.request.urlopen(url, timeout=180) as stream:
            data = stream.read()
    blob = hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest()
    if blob != expected[path]['git_blob']:
        raise ValueError(f'Git blob mismatch: {path}')
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_bytes(data)
    return {'path': path, **expected[path], 'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest()}

OUT.mkdir(exist_ok=True)
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
    records = list(pool.map(fetch, expected))
report = {'kernel_commit': COMMIT, 'status': 'PASS', 'scope': 'patch applicability subset only; NOT build input',
          'files': records, 'not_in_tree': sorted(set(paths)-set(expected))}
(HERE / 'kernel-audit-subset-verification.json').write_text(json.dumps(report, indent=2)+'\n')
print(f'PASS: {len(records)} pinned Git blobs verified, {sum(x["bytes"] for x in records)} bytes')
