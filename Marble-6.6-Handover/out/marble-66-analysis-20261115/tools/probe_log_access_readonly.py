"""Read-only access probe. Quote the entire command for Android's outer shell."""
import datetime, json, shlex, subprocess
from pathlib import Path

root = Path(__file__).resolve().parent.parent
out = root / 'device-readonly' / ('log-access-' + datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ'))
out.mkdir()
adb = [r'C:\adb\platform-tools\adb.exe', '-s', '<DEVICE_SERIAL_1>', 'exec-out']
commands = {
    'identity': 'id; cat /proc/self/attr/current; cat /proc/self/status; getenforce',
    'access': 'ls -ldZ /sys/fs/pstore /sys/firmware/fdt /dev/kmsg; cat /proc/sys/kernel/dmesg_restrict; ls -la /sys/fs/pstore',
    'dmesg': 'dmesg',
    'current-fdt': 'cat /sys/firmware/fdt',
}
results = {}
for label, command in commands.items():
    remote = 'su -c ' + shlex.quote(command)
    proc = subprocess.run(adb + [remote], capture_output=True, timeout=30)
    (out / (label + ('.dtb' if label == 'current-fdt' else '.txt'))).write_bytes(proc.stdout)
    (out / (label + '.stderr.txt')).write_bytes(proc.stderr)
    results[label] = {'exit_code': proc.returncode, 'bytes': len(proc.stdout), 'stderr': proc.stderr.decode(errors='replace')[:1000]}
    if label in ('identity', 'access'):
        print(label, proc.stdout.decode(errors='replace'))
(out / 'results.json').write_text(json.dumps(results, indent=2))
print(out)
print(json.dumps(results, indent=2))
