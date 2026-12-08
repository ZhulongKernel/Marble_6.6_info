from pathlib import Path
import hashlib, json, zipfile

root = Path(__file__).resolve().parent.parent
here = Path(__file__).resolve().parent
control = root / 'kpm-comparison-20261116/control-no-kpm-v2'
candidate = root / 'candidate-new-kernel-final'
evidence = json.loads((root / 'kpm-comparison-20261116/control-device-test-20261116/live-partition-check.json').read_text())['partitions']
sources = {
    'boot_a': control / 'boot.img',
    'vendor_boot_a': candidate / 'vendor_boot.img',
    'dtbo_a': candidate / 'dtbo.img',
    'vendor_a': candidate / 'vendor.img',
    'vendor_dlkm_a': candidate / 'vendor_dlkm.img',
    'vbmeta_system_a': control / 'vbmeta_system_a.img',
    'vbmeta_a': control / 'vbmeta.img',
}
def digest(f):
    h = hashlib.sha256()
    while b := f.read(4 * 1024 * 1024): h.update(b)
    return h.hexdigest()

output = here / 'Marble-control-no-KPM-payload-NOT-FLASHABLE.zip'
if output.exists(): raise SystemExit('Output exists; refusing to overwrite')
manifest = {'status': 'OFFLINE_PAYLOAD_ONLY_NOT_FLASHABLE', 'partitions': {}}
for name, path in sources.items():
    with path.open('rb') as f: actual = digest(f)
    if actual != evidence[name]['actual'] or not evidence[name]['match']:
        raise SystemExit('Source mismatch: ' + name)
    manifest['partitions'][name] = {'sha256': actual, 'bytes': path.stat().st_size}
with zipfile.ZipFile(output, 'x', compression=zipfile.ZIP_STORED, allowZip64=True) as z:
    z.writestr('README.txt', 'NOT FLASHABLE. Offline payload only; no recovery installer is included.\n')
    z.writestr('manifest.json', json.dumps(manifest, indent=2))
    for name, path in sources.items(): z.write(path, 'images/' + name + '.img')
with zipfile.ZipFile(output) as z:
    for name, expected in manifest['partitions'].items():
        info = z.getinfo('images/' + name + '.img')
        with z.open(info) as f: actual = digest(f)
        if actual != expected['sha256'] or info.file_size != expected['bytes']:
            raise SystemExit('Archive mismatch: ' + name)
with output.open('rb') as f: archive_hash = digest(f)
result = {'status': 'PASS_PAYLOAD_READBACK_NOT_FLASHABLE', 'archive': str(output), 'bytes': output.stat().st_size, 'sha256': archive_hash, 'partitions': manifest['partitions']}
(here / 'payload-verification.json').write_text(json.dumps(result, indent=2) + '\n', encoding='utf-8')
print(json.dumps(result, indent=2))
