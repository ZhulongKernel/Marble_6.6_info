from pathlib import Path
import hashlib, json, os, zipfile

here = Path(__file__).resolve().parent
root = here.parent
source = here / 'verified'
control = root / 'kpm-comparison-20261116/control-no-kpm-v2'
candidate = root / 'candidate-new-kernel-final'
live = json.loads((root / 'kpm-comparison-20261116/control-device-test-20261116/live-partition-check.json').read_text())['partitions']
paths = {'boot_a': control/'boot.img', 'vendor_boot_a': candidate/'vendor_boot.img',
         'dtbo_a': candidate/'dtbo.img', 'vendor_a': candidate/'vendor.img',
         'vendor_dlkm_a': candidate/'vendor_dlkm.img', 'vbmeta_system_a': control/'vbmeta_system_a.img',
         'vbmeta_a': control/'vbmeta.img'}
def sha(f):
    h = hashlib.sha256()
    while b := f.read(4*1024*1024): h.update(b)
    return h.hexdigest()

for name, path in paths.items():
    with path.open('rb') as f: actual = sha(f)
    assert live[name]['match'] and actual == live[name]['actual'], name
backend = (source/'META-INF/com/google/android/update-binary').read_text()
assert backend.count('unzip -o "$ZIPFILE";') == 1
backend = backend.replace('unzip -o "$ZIPFILE";', 'unzip -o "$ZIPFILE" -x "images/*";')
assert backend.count('[ "$AKHOME" ] || export AKHOME=$POSTINSTALL/tmp/anykernel;') == 1
backend = backend.replace('[ "$AKHOME" ] || export AKHOME=$POSTINSTALL/tmp/anykernel;', 'export AKHOME=/tmp/anykernel-marble;')
assert backend.count('  restore_env;') == 1 and backend.count('\nrestore_env;') == 1
backend = backend.replace('  restore_env;', '  # Deliberately avoid changing Recovery mounts on failure.')
backend = backend.replace('\nrestore_env;', '\n# Deliberately avoid changing Recovery mounts.')
assert backend.count('\nsetup_env;') == 1
backend = backend.replace('\nsetup_env;', '\n# Deliberately avoid changing Recovery mounts.')
backend = backend.replace('DIR=/sdcard;', '$BOOTMODE && exit 1;\nDIR=/sdcard;')
output = here/'Marble-6.6-no-KPM-AK3-experimental.zip'
if output.exists(): raise SystemExit('Output exists; refusing to overwrite')
def entry(z, name, data, executable=False):
    i=zipfile.ZipInfo(name); i.create_system=3; i.external_attr=(0o100755 if executable else 0o100644)<<16
    z.writestr(i, data)
with zipfile.ZipFile(output, 'x', compression=zipfile.ZIP_DEFLATED, compresslevel=1, allowZip64=False) as z:
    entry(z, 'META-INF/com/google/android/update-binary', backend.encode(), True)
    entry(z, 'META-INF/com/google/android/updater-script', (source/'META-INF/com/google/android/updater-script').read_bytes())
    entry(z, 'anykernel.sh', (here/'anykernel-marble.sh').read_bytes(), True)
    for name in ('busybox','keychoice','zipstore'):
        p = here / ('ksu-busybox' if name == 'busybox' else name)
        entry(z, 'tools/'+name, p.read_bytes(), True)
    entry(z, 'LICENSE.AnyKernel3', (source/'LICENSE').read_bytes())
    for name,path in paths.items(): z.write(path,'images/'+name+'.img')
with zipfile.ZipFile(output) as z:
    names=z.namelist(); assert len(names)==len(set(names))
    for name in paths:
        with z.open('images/'+name+'.img') as f: actual=sha(f)
        assert actual == live[name]['actual'], name
with output.open('rb') as f: archive_hash=sha(f)
report={'status':'IMAGE_CONTENT_VERIFIED_INSTALLER_NOT_DEVICE_VERIFIED', 'archive':str(output), 'bytes':output.stat().st_size,'sha256':archive_hash,'source_anykernel_commit':'41f04bdb4ee30a44e429c2c1131d5e8bb32b15f1','busybox_origin':'device KernelSU installation; not upstream AnyKernel3','parts':{n:live[n]['actual'] for n in paths}}
(here/'anykernel-package-verification.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report,indent=2))
