"""Inspect only named crash-log locations; do not read app data or crash payloads."""
import datetime, json, shlex, subprocess
from pathlib import Path
root = Path(__file__).resolve().parent.parent
out = root/'device-readonly'/('crash-record-inventory-'+datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ'))
out.mkdir()
paths = ['/proc/last_kmsg','/sys/kernel/boot_reason','/sys/fs/pstore','/data/vendor/ramdump','/data/vendor/ssrdump','/data/misc/pstore','/data/mqsas']
results = {}
for index, path in enumerate(paths):
    command = 'ls -la '+shlex.quote(path)
    p = subprocess.run([r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','exec-out','su -c '+shlex.quote(command)],capture_output=True,timeout=10)
    (out/f'{index}.txt').write_bytes(p.stdout+p.stderr)
    results[path]={'exit_code':p.returncode,'inventory':(p.stdout+p.stderr).decode(errors='replace')}
(out/'inventory.json').write_text(json.dumps(results,indent=2))
print(out)
print(json.dumps(results,indent=2))
