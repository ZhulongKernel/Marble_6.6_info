"""Verify every restored target against its pre-test original hash; never write phone."""
from pathlib import Path
import argparse,datetime,json,shlex,subprocess,time
p=argparse.ArgumentParser();p.add_argument('--attempt',type=int,default=2);args=p.parse_args();assert args.attempt>=2
O=Path(__file__).resolve().parent.parent/f'device-test/attempt-{args.attempt}'
plan=json.loads((O/'preflight.json').read_text())
def read(command):
 for attempt in range(3):
  p=subprocess.run([r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','exec-out','su -c '+shlex.quote(command)],capture_output=True,timeout=120)
  value=p.stdout.decode(errors='replace').strip()
  if p.returncode==0 and value:return value
  time.sleep(1)
 raise RuntimeError((command,p.returncode,p.stderr.decode(errors='replace')))
assert 'uid=0(' in read('id') and read('getprop ro.boot.slot_suffix')=='_a'
results={}
for name,entry in plan['rollback'].items():
 source='/dev/block/'+('mapper/' if name in ('vendor_a','vendor_dlkm_a') else 'by-name/')+name
 digest=read('sha256sum '+source).split()[0];size=int(read('blockdev --getsize64 '+source))
 assert digest==entry['sha256'] and size==entry['bytes'],name
 results[name]={'sha256':digest,'bytes':size,'matches_original':True};print(name,'RESTORED MATCH',flush=True)
report={'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'partitions':results,'kernel':read('uname -r'),'boot_completed':read('getprop sys.boot_completed'),'ce_available':read('getprop sys.user.0.ce_available'),'crypto_state':read('getprop ro.crypto.state'),'crypto_type':read('getprop ro.crypto.type')}
(O/'rollback-live-verification.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report,indent=2))
