"""Observe an authorized boot attempt using read-only ADB/Fastboot queries."""
from pathlib import Path
import argparse,datetime,json,subprocess,time,sys
R=Path(__file__).resolve().parent.parent
p=argparse.ArgumentParser();p.add_argument('--output',type=Path);p.add_argument('--kernel-prefix',default='6.6.')
args=p.parse_args()
O=args.output or R/'device-test/boot-attempt-1';O.mkdir(exist_ok=True)
assert not (O/'events.json').exists(), 'Refuse to overwrite an earlier boot observation'
ADB=r'C:\adb\platform-tools\adb.exe';FB=r'C:\adb\platform-tools\fastboot.exe'
serial='<DEVICE_SERIAL_1>';start=time.monotonic();last=None;events=[];root_captured=False
first_capture=None
def run(args,timeout=4):
 try:
  p=subprocess.run(args,capture_output=True,timeout=timeout)
  return p.returncode,(p.stdout+p.stderr).decode('utf8',errors='replace')
 except subprocess.TimeoutExpired:return 124,'timeout'
while time.monotonic()-start<180:
 elapsed=round(time.monotonic()-start,1)
 _,adb=run([ADB,'devices','-l']);_,fb=run([FB,'devices'])
 current={'elapsed':elapsed,'adb':adb.strip(),'fastboot':fb.strip()}
 online=any(len(line.split())>=2 and line.split()[0]==serial and line.split()[1]=='device' for line in adb.splitlines())
 if online:
  _,s=run([ADB,'-s',serial,'shell','uname -r; getprop sys.boot_completed; getprop sys.user.0.ce_available; getprop ro.crypto.state; getprop ro.crypto.type'])
  current['android_status']=s.strip()
  if not root_captured:
   code,uid=run([ADB,'-s',serial,'shell','id'],timeout=3)
   direct_root=code==0 and 'uid=0(' in uid
   if not direct_root:code,uid=run([ADB,'-s',serial,'shell','su -c id'],timeout=3)
   current['root_status']=uid.strip()
   if code==0 and 'uid=0' in uid:
    if first_capture is None:
     with (O/'first-capture-process.txt').open('wb') as capture_log:
      first_capture=subprocess.Popen([sys.executable,str(R/'tools/collect_boot_readonly.py'),
       '--adb',ADB,'--serial',serial,'--output',str(O/'first-adb-capture')],stdout=capture_log,stderr=subprocess.STDOUT)
    code,log=run([ADB,'-s',serial,'exec-out','dmesg' if direct_root else "su -c 'dmesg'"],timeout=8)
    if code==0:(O/'initial-dmesg.txt').write_text(log);root_captured=True
  if args.kernel_prefix in s and len(s.splitlines())>=2 and s.splitlines()[1].strip()=='1':
   current['boot_completed_observed']=True
 signature={k:v for k,v in current.items() if k!='elapsed'}
 if signature!=last:
  current['utc']=datetime.datetime.now(datetime.timezone.utc).isoformat();events.append(current)
  (O/'events.json').write_text(json.dumps(events,indent=2));print(json.dumps(current),flush=True);last=signature
 if current.get('boot_completed_observed') and 'true' in current.get('android_status','').splitlines():break
 time.sleep(2)
(O/'monitor-complete.json').write_text(json.dumps({'elapsed':round(time.monotonic()-start,1),'root_dmesg_captured':root_captured,'last':events[-1] if events else None},indent=2))
