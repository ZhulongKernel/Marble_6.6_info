#!/usr/bin/env python3
"""Append the real pinned KPM payload to a freshly built uncompressed Image.

Uses kptools directly: the upstream wrapper ignores subprocess failures and
its CMake accepts placeholder payloads. Never overwrite the original Image.
"""
import argparse
import hashlib
import json
from pathlib import Path
import secrets
import subprocess
import re

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

p = argparse.ArgumentParser(description=__doc__)
p.add_argument('--tools-dir', required=True, type=Path)
p.add_argument('--image', required=True, type=Path)
p.add_argument('--output', required=True, type=Path)
a = p.parse_args()
assert a.image.resolve() != a.output.resolve(), 'Never overwrite original Image'
assert not a.output.exists(), 'Refuse to overwrite existing output'
kpimg, tool = a.tools_dir/'kpimg', a.tools_dir/'kptools'
assert kpimg.stat().st_size > 4096, 'Refuse placeholder kpimg'
assert a.image.read_bytes()[56:60] == b'ARM\x64', 'Expected uncompressed ARM64 Image'
# The bridge ABI does not use a user superkey. Generate a non-disclosed random
# key instead of the hardcoded "123" in upstream patch/main.cpp; do not log it.
# SUPER_KEY_LEN is 64 including terminating NUL: 32 random bytes encode to 43.
key = secrets.token_urlsafe(32).encode()+b'\n'
r = subprocess.run([str(tool), '-p', '--skey-fd', '0', '-i', str(a.image),
                    '-k', str(kpimg), '-o', str(a.output)], input=key,
                   stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
log = r.stdout.decode(errors='replace')
# Upstream may echo key metadata; retain only redacted diagnostic output.
log = log.replace(key.decode().strip(), '[redacted]')
log = '\n'.join('[redacted key metadata]' if re.search(r'(?:super.?key|root.?key|skey)', line, re.I) else line
                for line in log.splitlines())
a.output.with_suffix(a.output.suffix+'.patch.log').write_text(log+'\n')
assert r.returncode == 0, 'kptools patch failed; output is not accepted'
assert a.output.is_file() and a.output.stat().st_size > a.image.stat().st_size
assert sha(a.image) != sha(a.output)
with a.image.open('rb') as original, a.output.open('rb') as patched:
    original.seek(-65536,2); tail=original.read()
    patched.seek(a.image.stat().st_size-65536); patched_tail=patched.read(65536)
assert tail==patched_tail, 'Original final 64KiB was dropped or modified'
listing = subprocess.check_output([str(tool), '-l', '-i', str(a.output)], text=True)
assert 'kernelpatch' in listing.lower() or 'kpimg' in listing.lower(), 'KPM metadata missing'
a.output.with_suffix(a.output.suffix+'.kpm.json').write_text(json.dumps({
    'status':'KPM_STATIC_POSTPROCESS_PASS_NOT_RUNTIME_VALIDATED',
    'kpm_commit':'1c5b608916357ac86a94cc736e235db1fac4a29d',
    'input_sha256':sha(a.image),'output_sha256':sha(a.output),
    'kpimg_sha256':sha(kpimg),'kptools_sha256':sha(tool),
    'input_bytes':a.image.stat().st_size,'output_bytes':a.output.stat().st_size,
    'original_tail64k_preserved':True,
    'key_policy':'ephemeral random key; not recorded; SukiSU bridge ABI2 used',
    'cfi_note':'donor CFI remains enabled; upstream KPM installs KP/KPM-memory-specific CFI exceptions'
}, indent=2)+'\n')
print('KPM static postprocess PASS; runtime remains unverified')
