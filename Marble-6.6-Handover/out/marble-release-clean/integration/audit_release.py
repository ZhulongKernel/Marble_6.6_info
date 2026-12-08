"""Read-only release gate for the r20-family installer. Run in WSL with lz4."""
import argparse
from collections import Counter
from contextlib import contextmanager
import hashlib
import json
import shutil
import tempfile
import re
import struct
import sys
from pathlib import Path, PurePosixPath
from zipfile import ZipFile

p = argparse.ArgumentParser(description=__doc__)
p.add_argument('package', type=Path)
p.add_argument('--base', type=Path, required=True, help='path to marble-66-analysis-20261115')
p.add_argument('--release', default='6.6.144-4k-marble-r1')
p.add_argument('--report', type=Path, required=True)
a = p.parse_args()
sys.path.insert(0, str(a.base / 'final-kernel-pipeline'))
from image_layout import boot_parts, parse_cpio, raw_cpio
from elf_paths import unpack_sections

personal = re.compile(rb'(?:/home/|/mnt/[a-z]/users/|[a-z]:[/\\]users[/\\])[a-z0-9_.-]+[/\\]', re.I)
known_roots = ('<WSL_HOME>', '<WIN_HOME>', '<WIN_HOME>')
known = [root.replace('/', sep).encode(enc).lower() for root in known_roots
         for sep in ('/', '\\') for enc in ('utf-8', 'utf-16le', 'utf-16be')]
banner = re.compile(rb'Linux version ([!-~]+) ([ -~]{1,600})')
release = a.release
# These six entries are inherited from the OEM 5.10 ramdisk, not Marble 6.6 builds.
# Exceptions are pinned by SHA-256 to the trusted r20 reference, not just a filename.
pinned = a.base / 'marble-dynamic-cardzip' / 'Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip'
oem_names = {'adsp_loader_dlkm.ko', 'gpr_dlkm.ko', 'q6_notifier_dlkm.ko',
             'q6_pdr_dlkm.ko', 'snd_event_dlkm.ko', 'spf_core_dlkm.ko'}
with pinned.open('rb') as f:
    if hashlib.file_digest(f, 'sha256').hexdigest() != 'c99c5afd7eb7c445db132e85fe6a11eba2c11ef064d0fc743a857217208a9eb1':
        raise ValueError('Trusted r20 baseline SHA-256 mismatch')
with ZipFile(pinned) as z:
    _, _, ram = boot_parts(z.read('recovery/skyward-v4'))
    oem = {'recovery/ramdisk/' + n: hashlib.sha256(d).hexdigest()
           for n, (_, d) in parse_cpio(raw_cpio(ram)).items()
           if n in {'vendor/lib/modules/' + x for x in oem_names} | {'system/etc/copylib.txt'}}
if len(oem) != 7:
    raise ValueError('Missing OEM baseline entries')
issues = []
modules = {}
images = {}
recovery_elf_sections = {}


def require_archive(z, label):
    names = z.namelist()
    if len(names) != len(set(names)) or z.testzip() is not None:
        raise ValueError(f'{label}: duplicate entry or CRC failure')
    for name in names:
        path = PurePosixPath(name)
        if not path.parts or path.is_absolute() or '..' in path.parts or '\\' in name or ':' in name:
            raise ValueError(f'{label}: non-portable entry name {name!r}')
    path_check(label + ':comment', z.comment)


def path_check(label, data):
    lower = data.lower()
    if personal.search(lower) or any(marker in lower for marker in known):
        issues.append({'kind': 'local-build-path', 'where': label})


def module(label, data):
    # Read declared ELF .modinfo only; do not guess from arbitrary byte strings.
    if data[:6] != b'\x7fELF\x02\x01' or struct.unpack_from('<H', data, 18)[0] != 183:
        raise ValueError(f'{label}: expected ELF64 little-endian AArch64 module')
    shoff = struct.unpack_from('<Q', data, 40)[0]
    entsize, count, ix = struct.unpack_from('<HHH', data, 58)
    if entsize != 64 or not 0 < ix < count or shoff + count * entsize > len(data):
        raise ValueError(f'{label}: invalid section table')
    so, sn = struct.unpack_from('<QQ', data, shoff + entsize * ix + 24)
    names = data[so:so + sn]
    values = []
    for off in range(shoff, shoff + entsize * count, entsize):
        name = struct.unpack_from('<I', data, off)[0]
        if names[name:name + 9] != b'.modinfo\0':
            continue
        start, size = struct.unpack_from('<QQ', data, off + 24)
        values.extend(s[9:].decode('ascii') for s in data[start:start + size].split(b'\0') if s.startswith(b'vermagic='))
    if len(values) != 1 or not values[0].startswith(release + ' '):
        issues.append({'kind': 'module-release', 'where': label, 'observed': values})
    marker = b'~Module signature appended~\n'
    trailer = len(data) - len(marker) - 12
    signed = trailer >= 0 and data.endswith(marker) and 0 < int.from_bytes(data[trailer + 8:trailer + 12], 'big') < trailer
    if not signed:
        issues.append({'kind': 'module-signature-marker', 'where': label})
    compressed = []
    for section, expanded in unpack_sections(data):
        path_check(label + ':' + section, expanded)
        compressed.append(section)
    modules[label] = {'vermagic': values, 'signature_marker': signed, 'sha256': hashlib.sha256(data).hexdigest(),
                      'audited_compressed_sections': compressed}


def kernel(label, data):
    path_check(label, data)
    banners = sorted({(x[1] + b' ' + x[2]).decode('ascii').rstrip() for x in banner.finditer(data)})
    complete = [s for s in banners if re.search(r'\b20\d\d\s*$', s)]
    if len(complete) != 1 or not all(s.startswith(release + ' ') and '-dirty' not in s for s in banners):
        issues.append({'kind': 'kernel-release', 'where': label, 'observed': banners})
    images[label] = {'banners': banners, 'sha256': hashlib.sha256(data).hexdigest()}


@contextmanager
def nested_archive(z, ent):
    # ZIP random access needs seeking, but need not hold the full nested archive in RAM.
    with tempfile.TemporaryFile() as f, z.open(ent) as source:
        shutil.copyfileobj(source, f, length=4 << 20)
        f.seek(0)
        with ZipFile(f) as nested:
            yield nested


with ZipFile(a.package) as z:
    require_archive(z, 'installer')
    for ent in z.infolist():
        name = ent.filename
        path_check(name + ':metadata', name.encode() + ent.comment + ent.extra)
        if name == 'components.zip':
            with nested_archive(z, ent) as c:
                require_archive(c, name)
                r = json.loads(c.read('recipe.json'))
                modules_by_payload = {}
                for part, rows in {**r['filesystem'], 'vendor_boot': r['vendor_boot']['paths']}.items():
                    for mod_name, action in rows.items():
                        if not mod_name.endswith(('.ko', '.ko.gz', '.ko.zst', '.ko.xz')):
                            continue
                        if 'payload' in action:
                            modules_by_payload.setdefault(action['payload'], []).append(part + '/' + mod_name)
                        elif action.get('keep'):
                            issues.append({'kind': 'module-not-auditable-from-archive', 'where': part + '/' + mod_name})
                if not modules_by_payload or not modules_by_payload.keys() <= set(c.namelist()):
                    raise ValueError('Missing module payloads')
                for e in c.infolist():
                    body = c.read(e)
                    labels = modules_by_payload.get(e.filename, [])
                    path_check(name + '/' + (', '.join(labels) or e.filename), body)
                    if labels and e.filename.rpartition('/')[-1] != hashlib.sha256(body).hexdigest():
                        raise ValueError('Module recipe digest mismatch: ' + labels[0])
                    for label in labels:
                        module(label, body)
        elif name == 'recovery/skyward-v4':
            _, image, ram = boot_parts(z.read(ent))
            if image:
                raise ValueError('Expected r20-compatible ramdisk-only recovery')
            images['recovery/kernel'] = {'kind': 'ramdisk-only', 'kernel_size': 0}
            left = set(oem)
            for name_in_cpio, (_, body) in parse_cpio(raw_cpio(ram)).items():
                label = 'recovery/ramdisk/' + name_in_cpio
                if label in oem:
                    if hashlib.sha256(body).hexdigest() != oem[label]:
                        raise ValueError(f'Inherited OEM entry unexpectedly changed: {label}')
                    left.remove(label)
                    continue
                path_check(label, body)
                if name_in_cpio.endswith(('.ko', '.ko.gz', '.ko.zst', '.ko.xz')):
                    module(label, body)
                elif name_in_cpio in ('sbin/bash', 'system/bin/recovery', 'skyward/system-init'):
                    sections = []
                    for section, expanded in unpack_sections(body):
                        path_check(label + ':' + section, expanded)
                        sections.append(section)
                    recovery_elf_sections[label] = sections
            if left:
                raise ValueError(f'Inherited OEM entries missing: {sorted(left)}')
        elif name in ('kernels/rootless', 'kernels/nova'):
            kernel(name, z.read(ent))
        else:
            body = z.read(ent)
            if name == 'runtime/lib/python3.14/venv/scripts/common/Activate.ps1':
                # Documented CPython example, not a workstation value.
                body = body.replace(br'C:\Users\MyUser\Common\.venv', b'<example>')
            path_check(name, body)

if set(images) != {'kernels/rootless', 'kernels/nova', 'recovery/kernel'}:
    raise ValueError('Missing kernel image')
module_counts = Counter(x.split('/')[0] for x in modules)
if module_counts != {'vendor_dlkm': 441, 'vendor_boot': 86, 'recovery': 71}:
    raise ValueError(f'Wrong r20 module inventory: {module_counts}')
with a.package.open('rb') as f:
    digest = hashlib.file_digest(f, 'sha256').hexdigest()
report = {'sha256': digest, 'expected_release': release, 'images': images, 'modules': modules,
          'recovery_elf_compressed_sections': recovery_elf_sections, 'issues': issues}
with a.report.open('x', encoding='utf8') as f:
    json.dump(report, f, indent=2, ensure_ascii=False)
print('module locations:', dict(Counter(x.split('/')[0] for x in modules)))
print('issues:', dict(Counter(x['kind'] for x in issues)))
for key, value in images.items():
    print(key, value.get('banners', value))
other = [i for i in issues if i['kind'] != 'module-release']
for issue in other[:20]:
    print(issue['kind'], issue['where'])
if len(other) > 20:
    print(f'{len(other) - 20} additional locations recorded in {a.report.name}')
raise SystemExit(bool(issues))
