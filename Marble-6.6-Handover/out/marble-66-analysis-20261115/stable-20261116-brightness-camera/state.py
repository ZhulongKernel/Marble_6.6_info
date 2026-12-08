"""Local validation and explicit reversible original camera property controls. No flash/reboot."""
from pathlib import Path
import argparse,datetime,hashlib,json,shlex,subprocess
R=Path(__file__).resolve().parent;M=json.loads((R/'manifest.json').read_text())
p=argparse.ArgumentParser();p.add_argument('action',choices=['verify-local','check-device','apply-camera-workaround','restore-original-camera-settings']);p.add_argument('--adb',default=r'C:\adb\platform-tools\adb.exe');a=p.parse_args()
def validate():
 for name,row in M['images'].items():
  f=R/name
  with f.open('rb') as fp:h=hashlib.file_digest(fp,'sha256').hexdigest()
  assert f.stat().st_size==row['bytes'] and h==row['sha256'],name
 print('All 15 independent image hashes PASS',flush=True)
def read(c):
 q=subprocess.run([a.adb,'-s',M['serial'],'exec-out','su -c '+shlex.quote(c)],capture_output=True,timeout=90)
 assert q.returncode==0,(c,q.stderr.decode(errors='replace'));return q.stdout.decode(errors='replace').strip()
def identity():
 assert 'uid=0(' in read('id') and read('getprop ro.product.device')==M['device'] and read('getprop ro.boot.slot_suffix')=='_a'
 assert read('getprop sys.boot_completed')=='1' and read('getprop sys.user.0.ce_available')=='true'
def live_hashes():
 for name,row in M['images'].items():
  if not name.startswith('stable/'):continue
  n=row['partition'];src='/dev/block/'+('mapper/' if n in ['vendor_a','vendor_dlkm_a'] else 'by-name/')+n
  assert int(read('blockdev --getsize64 '+src))==row['bytes'] and read('sha256sum '+src).split()[0]==row['sha256'],n
 assert read('sha256sum /dev/block/by-name/recovery_a').split()[0]==M['images']['original/recovery_a_REFERENCE_ONLY.img']['sha256']
 print('Live stable seven partitions and unchanged Recovery PASS',flush=True)
validate()
if a.action=='verify-local':raise SystemExit(0)
identity()
if a.action in ['check-device','apply-camera-workaround']:live_hashes()
if a.action=='check-device':
 for key,value in M['camera_properties'].items():assert read('getprop '+key)==value,key
 assert read('getprop ro.persistent_properties.ready')=='true'
 print('Boot, original CE and persistent camera bypass settings PASS')
else:
 values=M['camera_properties'] if a.action=='apply-camera-workaround' else M['camera_original_properties']
 before={k:read('getprop '+k) for k in values}
 (R/'operation-logs').mkdir(exist_ok=True);log=R/'operation-logs'/(datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%S%fZ')+'.json')
 report={'action':a.action,'before':before,'requested':values,'status':'STARTED'};log.write_text(json.dumps(report,indent=2))
 changed=[]
 try:
  for key,value in values.items():
   read('setprop '+shlex.quote(key)+' '+shlex.quote(value));changed.append(key);assert read('getprop '+key)==value,key
 except Exception:
  for key in changed:read('setprop '+shlex.quote(key)+' '+shlex.quote(before[key]))
  report['status']='FAILED_SETTINGS_RESTORED';log.write_text(json.dumps(report,indent=2));raise
 read('setprop ctl.restart vendor.camera-provider-2-7')
 report['status']='APPLIED_AND_CAMERA_SERVICE_RESTART_REQUESTED';log.write_text(json.dumps(report,indent=2));print(report['status'])
