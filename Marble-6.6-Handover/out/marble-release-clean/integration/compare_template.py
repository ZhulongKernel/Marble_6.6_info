"""Report installer source/payload drift against the real r20 template before releasing."""
import argparse, hashlib, json, shutil, tempfile
from contextlib import contextmanager
from pathlib import Path
from zipfile import ZipFile

BASELINE = 'c99c5afd7eb7c445db132e85fe6a11eba2c11ef064d0fc743a857217208a9eb1'
PERMITTED = {'components.zip', 'profile.json', 'kernels/rootless', 'kernels/nova',
             'recovery/skyward-v4', 'recovery/skyward-avb-footer',
             'tools/marble-tool', 'META-INF/com/google/android/update-binary'}

def ensure(cond, msg):
    if not cond:
        raise ValueError(msg)

def hashed(b):
    return hashlib.sha256(b).hexdigest()

def read_text(p):
    return p.read_bytes().replace(b'\r\n', b'\n')

def check_installer(before, after):
    start = b'case "$(getprop ro.boot.flash.locked):$(getprop ro.boot.vbmeta.device_state)" in\n'
    new_start = b'# Keep the lock guard, but do not require properties that some recoveries omit.\n'
    end = b'serial=$(getprop ro.boot.serialno)\n'
    ensure(before.count(start) == after.count(new_start) == 1 and before.count(end) == after.count(end) == 1,
           'unexpected installer preflight boundaries')
    ensure(before.split(start)[0] == after.split(new_start)[0] and before.split(end)[1] == after.split(end)[1],
           'installer changed outside the unlock preflight')

@contextmanager
def inner(archive):
    with tempfile.TemporaryFile() as tmp, archive.open('components.zip') as source:
        shutil.copyfileobj(source, tmp, length=4 << 20)
        tmp.seek(0)
        with ZipFile(tmp) as z:
            yield z


def entries_not_changed(original, new, installer):
    ensure(set(original.namelist()) == set(new.namelist()), 'outer ZIP path list changed')
    for entry in original.namelist():
        if entry == 'install.sh':
            ensure(new.read(entry) == installer, 'packaged installer does not match verified source')
        elif entry not in PERMITTED:
            ensure(original.read(entry) == new.read(entry), f'non-target outer payload changed: {entry}')
    with inner(original) as ca, inner(new) as cb:
        ma, mb = (json.loads(c.read('recipe.json')) for c in (ca, cb))
        ensure(ma['format'] == mb['format'] == 1, 'recipe format changed')
        ensure(ma['filesystem'].keys() == mb['filesystem'].keys() == {'vendor', 'vendor_dlkm'}, 'recipe partitions changed')
        ensure(ma['vendor_boot'].keys() == mb['vendor_boot'].keys(), 'vendor_boot recipe shape changed')
        for name in ma['vendor_boot'].keys() - {'paths'}:
            ensure(ma['vendor_boot'][name] == mb['vendor_boot'][name], f'vendor_boot {name} changed')
        ensure(ca.read(ma['vendor_boot']['dtb']) == cb.read(mb['vendor_boot']['dtb']), 'DTB was changed')
        for pa, pb in ((ma['filesystem']['vendor'], mb['filesystem']['vendor']),
                       (ma['filesystem']['vendor_dlkm'], mb['filesystem']['vendor_dlkm']),
                       (ma['vendor_boot']['paths'], mb['vendor_boot']['paths'])):
            ensure(pa.keys() == pb.keys(), 'component recipe paths changed')
            for name in pa:
                x, y = pa[name], pb[name]
                if not (name.endswith('.ko') and x.get('payload')):
                    ensure(x == y, f'non-module recipe changed: {name}')
                    if 'payload' in x:
                        ensure(ca.read(x['payload']) == cb.read(y['payload']), f'non-module payload changed: {name}')
                    continue
                ensure(x.keys() == y.keys() and x['old'] == y['old'] and x['payload'] != y['payload'], f'not fresh module: {name}')
                if 'fields' in x:
                    ensure(x['fields'][:6] + x['fields'][7:] == y['fields'][:6] + y['fields'][7:], f'CPIO metadata changed: {name}')
                if 'created_metadata' in x:
                    ensure({k: v for k, v in x['created_metadata'].items() if k != 'sha256'} ==
                           {k: v for k, v in y['created_metadata'].items() if k != 'sha256'}, f'file metadata changed: {name}')
    pa, pb = (json.loads(z.read('profile.json')) for z in (original, new))
    ensure({k: v for k, v in pa.items() if k != 'recovery_sha256'} ==
           {k: v for k, v in pb.items() if k != 'recovery_sha256'}, 'installer guard profile changed')

p = argparse.ArgumentParser(description=__doc__)
p.add_argument('base', type=Path)
p.add_argument('--candidate', type=Path)
a = p.parse_args()
base = a.base
c = base / 'marble-dynamic-cardzip'
a_zip = c / 'Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip'
with a_zip.open('rb') as f:
    ensure(hashlib.file_digest(f, 'sha256').hexdigest() == BASELINE, 'incorrect template')
with ZipFile(a_zip) as original:
    installer = read_text(c / 'install.sh')
    check_installer(original.read('install.sh'), installer)
    source = {'stage/stage.py': c / 'stage.py',
                   'stage/recipes.py': base / 'marble-510-to-66-cardzip-r17/partition-recipes.py',
                   'stage/image_layout.py': base / 'final-kernel-pipeline/image_layout.py',
                   'stage/avbtool.py': base / 'tools/avbtool.py'}
    drift = {name: {'template': hashed(original.read(name)), 'source': hashed(read_text(p))}
             for name, p in source.items() if original.read(name) != read_text(p)}
    print('source drift:', json.dumps(drift, indent=2))
    if a.candidate:
        with ZipFile(a.candidate) as candidate:
            entries_not_changed(original, candidate, installer)
        print('PASS: verified unlock preflight and unchanged r20 non-target payloads and metadata')
    raise SystemExit(bool(drift))
