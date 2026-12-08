"""One explicitly authorized diagnostic attempt; fixed partition allowlist, no reboot/wipe."""
from pathlib import Path
import argparse,datetime,hashlib,json,subprocess
R=Path(__file__).resolve().parent.parent
p=argparse.ArgumentParser();p.add_argument('action',choices=['candidate','rollback-boot','rollback-logical']);p.add_argument('--attempt',type=int,default=2);args=p.parse_args()
assert args.attempt>=2
O=R/f'device-test/attempt-{args.attempt}'
plan=json.loads((O/'preflight.json').read_text());fb=[r'C:\adb\platform-tools\fastboot.exe','-s','<DEVICE_SERIAL_1>']
def run(cmd):
 try:
  result=subprocess.run(fb+cmd,capture_output=True,timeout=180)
 except subprocess.TimeoutExpired as error:
  output=((error.stdout or b'')+(error.stderr or b'')).decode(errors='replace')
  with (O/(args.action+'-log.txt')).open('a',encoding='utf-8') as log:
   log.write(datetime.datetime.now(datetime.timezone.utc).isoformat()+' TIMEOUT '+repr(cmd)+'\n'+output+'\n')
  print(output,flush=True)
  raise
 output=(result.stdout+result.stderr).decode(errors='replace')
 with (O/(args.action+'-log.txt')).open('a',encoding='utf-8') as log:log.write(datetime.datetime.now(datetime.timezone.utc).isoformat()+' '+repr(cmd)+'\n'+output+'\n')
 print(output,flush=True)
 assert result.returncode==0 and 'FAILED' not in output,cmd
 return output
assert 'product: marble' in run(['getvar','product'])
assert 'current-slot: a' in run(['getvar','current-slot'])
userspace=run(['getvar','is-userspace'])
if args.action!='rollback-boot':
 assert 'is-userspace: yes' in userspace
 assert 'snapshot-update-status: none' in run(['getvar','snapshot-update-status'])
if args.action=='candidate':
 marker=O/'candidate-write-started';marker.open('x').close()
 names=['vendor_dlkm_a','vendor_a','boot_a','vendor_boot_a','dtbo_a','vbmeta_system_a','vbmeta_a'];section='candidate'
elif args.action=='rollback-boot':
 names=['boot_a','vendor_boot_a','dtbo_a','vbmeta_system_a','vbmeta_a'];section='rollback'
else:names=['vendor_dlkm_a','vendor_a'];section='rollback'
for name in names:
 row=plan[section][name];path=Path(row['path'])
 with path.open('rb') as f:assert hashlib.file_digest(f,'sha256').hexdigest()==row['sha256']
 assert path.stat().st_size==row['bytes']
if args.action=='candidate':run(['resize-logical-partition','vendor_dlkm_a',str(plan['candidate']['vendor_dlkm_a']['bytes'])])
for name in names:run(['flash',name,plan[section][name]['path']])
(O/(args.action+'-complete.json')).write_text(json.dumps({'completed':names,'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'rebooted':False},indent=2))
