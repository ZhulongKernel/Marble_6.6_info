"""Execute offline tests and persist measured exits with input hashes."""
import subprocess,json,hashlib,datetime
from pathlib import Path
P=Path(__file__).resolve().parent
cases={
 'host_shim':([str(P/'test_touch_shim')],0),
 'relro_control':(['qemu-aarch64',str(P/'android-loader/linker64'),str(P/'android_relro_probe.moved')],72),
 'relro_protected':(['qemu-aarch64',str(P/'android-loader/linker64'),str(P/'android_relro_probe.protected')],0),
}
inputs=['test_touch_shim','android-loader/linker64','libmarble_touch_compat.so','android_relro_probe.moved','android_relro_probe.protected','touch_ioctl_shim.c','test_touch_shim.c','android_shim_probe.c']
report={'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),
 'inputs':{n:hashlib.sha256((P/n).read_bytes()).hexdigest() for n in inputs},'tests':{}}
for name,(command,expected) in cases.items():
    r=subprocess.run(command,cwd=P,capture_output=True,text=True,timeout=30)
    (P/(name+'.log')).write_text(r.stdout+r.stderr)
    report['tests'][name]={'command':command,'exit_code':r.returncode,'expected':expected,'passed':r.returncode==expected}
(P/'measured-test-results.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report['tests'],indent=2))
assert all(t['passed'] for t in report['tests'].values())
