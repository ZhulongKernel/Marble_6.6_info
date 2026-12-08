"""Record kernel ring and isolated power trace on the host; no phone writes."""
from pathlib import Path
import argparse,datetime,json,shlex,subprocess,time
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=int,default=3600);a=p.parse_args();assert 1<=a.seconds<=7200
O=a.output;O.mkdir(parents=True,exist_ok=False);adb=[r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>']
P='/sys/kernel/tracing/instances/codex_marble_sleep_20261116'
def read(c):
 q=subprocess.run(adb+['exec-out','su -c '+shlex.quote(c)],capture_output=True,timeout=15);assert q.returncode==0,q.stderr;return q.stdout.decode(errors='replace')
initial=read('date; uptime; cat /proc/sys/kernel/random/boot_id; getprop sys.boot_completed; getprop sys.user.0.ce_available; cat '+P+'/tracing_on; cat '+P+'/trace_clock')
(O/'initial-status.txt').write_text(initial);assert initial.splitlines()[-2]=='1',initial
j={'started_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'scope':'kernel ring and isolated power trace only; no app logs, no forced suspend, no restart','limits':'USB connection can change sleep behavior; host logs stop on disconnection; trace instance is runtime memory, not guaranteed across reset','instance':P,'seconds':a.seconds};procs=[]
try:
 for n,c in [('kernel','dmesg -w'),('power-trace','cat '+P+'/trace_pipe')]:
  f=(O/(n+'.txt')).open('wb');q=subprocess.Popen(adb+['exec-out','su -c '+shlex.quote(c)],stdout=f,stderr=subprocess.STDOUT);procs.append((n,q,f))
 time.sleep(2)
 for n,q,_ in procs:assert q.poll() is None,(n,q.returncode)
 (O/'ready.json').write_text(json.dumps(j,indent=2)+'\n');print('KERNEL AND POWER TRACE RECORDING READY',flush=True)
 deadline=time.monotonic()+a.seconds
 while time.monotonic()<deadline and all(q.poll() is None for _,q,_ in procs):
  if any((O/(n+'.txt')).stat().st_size>150_000_000 for n,_,_ in procs):break
  time.sleep(2)
finally:
 j['streams']={}
 for n,q,f in procs:
  if q.poll() is None:q.terminate()
  try:q.wait(timeout=5)
  except subprocess.TimeoutExpired:q.kill();q.wait()
  f.close();j['streams'][n]={'returncode':q.returncode,'bytes':(O/(n+'.txt')).stat().st_size}
 j['ended_utc']=datetime.datetime.now(datetime.timezone.utc).isoformat();(O/'capture.json').write_text(json.dumps(j,indent=2)+'\n');print(json.dumps(j,indent=2),flush=True)
