"""Read back a deployed candidate against the frozen preflight; no device writes."""
from pathlib import Path
import argparse, datetime, json, shlex, subprocess, time
p=argparse.ArgumentParser();p.add_argument('--attempt',type=int,required=True);args=p.parse_args()
R=Path(__file__).resolve().parent.parent;O=R/f'device-test/attempt-{args.attempt}'
plan=json.loads((O/'preflight.json').read_text())
def read(command):
 for retry in range(3):
  q=subprocess.run([r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','exec-out','su -c '+shlex.quote(command)],capture_output=True,timeout=120)
  value=q.stdout.decode(errors='replace').strip()
  if q.returncode==0 and value:return value
  time.sleep(1)
 raise RuntimeError((command,q.returncode,q.stderr.decode(errors='replace')))
assert 'uid=0(' in read('id') and read('getprop ro.product.device')=='marble' and read('getprop ro.boot.slot_suffix')=='_a'
report={'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'candidate':plan['candidate_name'],'partitions':{}}
for name,entry in plan['candidate'].items():
 source='/dev/block/'+('mapper/' if name in ('vendor_a','vendor_dlkm_a') else 'by-name/')+name
 digest=read('sha256sum '+source).split()[0];size=int(read('blockdev --getsize64 '+source))
 assert digest==entry['sha256'] and size==entry['bytes'],(name,digest,size)
 report['partitions'][name]={'sha256':digest,'bytes':size,'matches_candidate':True}
 print(name,'CANDIDATE MATCH',flush=True)
for key,command in {'kernel':'uname -r','boot_completed':'getprop sys.boot_completed','ce_available':'getprop sys.user.0.ce_available','crypto_state':'getprop ro.crypto.state','crypto_type':'getprop ro.crypto.type','boot_id':'cat /proc/sys/kernel/random/boot_id'}.items():report[key]=read(command)
assert report['kernel'].startswith('6.6.') and report['boot_completed']=='1' and report['ce_available']=='true'
assert report['crypto_state']=='encrypted' and report['crypto_type']=='file'
(O/'candidate-live-verification.json').write_text(json.dumps(report,indent=2)+'\n')
print('PASS: all candidate partition hashes, completed boot and original CE availability')
