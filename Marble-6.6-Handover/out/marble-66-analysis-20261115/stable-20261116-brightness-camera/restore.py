"""Default is a local checked plan. --execute explicitly restores the tested Fastboot route."""
from pathlib import Path
import argparse,datetime,hashlib,json,subprocess,time
R=Path(__file__).resolve().parent;M=json.loads((R/'manifest.json').read_text())
p=argparse.ArgumentParser();p.add_argument('--target',choices=['stable','original'],required=True);p.add_argument('--execute',action='store_true');p.add_argument('--fastboot',default=r'C:\adb\platform-tools\fastboot.exe');a=p.parse_args()
physical=['boot_a','vendor_boot_a','dtbo_a','vbmeta_system_a','vbmeta_a'];logical=['vendor_dlkm_a','vendor_a'];stable_order=logical+physical
def image(group,part):return R/group/(part+'.img')
needed={('original',n) for n in physical}|{(a.target,n) for n in stable_order}
for group,n in sorted(needed):
 row=M['images'][group+'/'+n+'.img'];f=image(group,n)
 with f.open('rb') as fp:h=hashlib.file_digest(fp,'sha256').hexdigest()
 assert f.stat().st_size==row['bytes'] and h==row['sha256'],(group,n)
plan={'target':a.target,'first':'normal bootloader Fastboot: restore original five boot-related partitions','next':'reboot into the unchanged original Recovery fastbootd','then':stable_order if a.target=='stable' else logical,'final':'leave in fastbootd; no automatic Android reboot','never_write':M['never_write'],'stable_camera':'requires state.py apply-camera-workaround after Android unlock; existing two persistent values normally survive'}
print(json.dumps(plan,indent=2),flush=True)
if not a.execute:raise SystemExit(0)
(R/'operation-logs').mkdir(exist_ok=True);log=R/'operation-logs'/('restore-'+datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%S%fZ')+'.txt')
def run(cmd,timeout=180):
 q=subprocess.run([a.fastboot,'-s',M['serial']]+cmd,capture_output=True,timeout=timeout);out=(q.stdout+q.stderr).decode(errors='replace')
 with log.open('a',encoding='utf-8') as f:f.write(repr(cmd)+'\n'+out+'\n')
 print(out,flush=True);assert q.returncode==0 and 'FAILED' not in out,cmd;return out
assert 'product: marble' in run(['getvar','product'],8)
assert 'current-slot: a' in run(['getvar','current-slot'],8)
assert 'unlocked: yes' in run(['getvar','unlocked'],8)
assert 'is-userspace: no' in run(['getvar','is-userspace'],8)
for n in physical:run(['flash',n,str(image('original',n))])
try:run(['reboot','fastboot'],15)
except subprocess.TimeoutExpired:print('Reboot response timed out; verify actual mode before continuing',flush=True)
for retry in range(30):
 time.sleep(2)
 try:
  if 'is-userspace: yes' in run(['getvar','is-userspace'],4):break
 except (subprocess.TimeoutExpired,AssertionError):continue
else:raise RuntimeError('Recovery fastbootd not confirmed; do not boot mixed Android')
assert 'product: marble' in run(['getvar','product'],8)
assert 'current-slot: a' in run(['getvar','current-slot'],8)
assert 'snapshot-update-status: none' in run(['getvar','snapshot-update-status'],8)
run(['resize-logical-partition','vendor_dlkm_a',str(M['images'][a.target+'/vendor_dlkm_a.img']['bytes'])])
for n in stable_order if a.target=='stable' else logical:run(['flash',n,str(image(a.target,n))])
print('Complete consistent combination restored. Remains in fastbootd; reboot Android only after reviewing successful completion.')
