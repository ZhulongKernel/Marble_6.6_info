"""Bounded host-side logging; no device writes, injected inputs or forced suspend."""
from pathlib import Path
import argparse,datetime,json,shlex,subprocess,time
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=int,default=600);a=p.parse_args();assert 1<=a.seconds<=1800
O=a.output;O.mkdir(parents=True,exist_ok=False);adb=[r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>']
def read(c):
 q=subprocess.run(adb+['exec-out','su -c '+shlex.quote(c)],capture_output=True,timeout=10);assert q.returncode==0,q.stderr;return q.stdout.decode(errors='replace')
initial=read('date; uptime; cat /proc/sys/kernel/random/boot_id; getprop sys.boot_completed; getprop sys.user.0.ce_available; cat /sys/power/mem_sleep')
(O/'initial-status.txt').write_text(initial);events={'start_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'scope':'read only, no forced suspend; USB connection may alter sleep behavior','seconds':a.seconds,'streams':{}}
procs=[]
try:
 for name,cmd in [('kernel',adb+['exec-out',"su -c 'dmesg -w'"]),('android',adb+['logcat','-b','system','-b','crash','-v','threadtime','-T','1'])]:
  f=(O/(name+'.txt')).open('wb');q=subprocess.Popen(cmd,stdout=f,stderr=subprocess.STDOUT);procs.append((name,q,f))
 deadline=time.monotonic()+a.seconds
 while time.monotonic()<deadline:
  if any(q.poll() is not None for _,q,_ in procs):break
  if any((O/(n+'.txt')).stat().st_size>100_000_000 for n,_,_ in procs):break
  time.sleep(2)
finally:
 for n,q,f in procs:
  if q.poll() is None:q.terminate()
  try:q.wait(timeout=5)
  except subprocess.TimeoutExpired:q.kill();q.wait()
  f.close();events['streams'][n]={'returncode':q.returncode,'bytes':(O/(n+'.txt')).stat().st_size}
 events['end_utc']=datetime.datetime.now(datetime.timezone.utc).isoformat();(O/'capture.json').write_text(json.dumps(events,indent=2)+'\n');print(json.dumps(events,indent=2),flush=True)
