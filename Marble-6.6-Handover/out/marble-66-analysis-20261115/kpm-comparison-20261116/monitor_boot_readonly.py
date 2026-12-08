"""Host-only bounded boot monitor. No device writes, input, reboot, or flash."""
from pathlib import Path
import argparse,datetime,json,shlex,subprocess,time
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=int,default=300);p.add_argument('--adb',default=r'C:\adb\platform-tools\adb.exe');p.add_argument('--fastboot',default=r'C:\adb\platform-tools\fastboot.exe');a=p.parse_args();assert 1<=a.seconds<=1800
assert not a.output.exists();a.output.mkdir(parents=True);log=a.output/'events.jsonl';serial='<DEVICE_SERIAL_1>';adb=[a.adb,'-s',serial]
def event(kind,**fields):
 with log.open('a',encoding='utf8') as f:f.write(json.dumps({'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'kind':kind,**fields})+'\n')
def call(args,timeout=5):
 try:
  r=subprocess.run(args,capture_output=True,timeout=timeout);return r.returncode,(r.stdout+r.stderr).decode(errors='replace').strip()
 except subprocess.TimeoutExpired:return None,'timeout'
event('monitor_started',scope='read-only host monitoring; no input/reboot/flash',limit='cannot capture events before ADB or after USB loss')
deadline=time.monotonic()+a.seconds;last=None
while time.monotonic()<deadline:
 rc,state=call(adb+['get-state']);frc,fast=call([a.fastboot,'devices'])
 state='adb' if rc==0 and state=='device' else ('fastboot' if any(line.split()[:1]==[serial] for line in fast.splitlines()) else 'not_detected')
 if state!=last:event('connection',state=state);last=state
 if state=='adb':break
 time.sleep(2)
else:event('ended',reason='no_adb');print('NO_ADB_CAPTURED',flush=True);raise SystemExit(2)
for name,command in [('identity','id; uname -r; getprop ro.boot.slot_suffix; getprop sys.boot_completed; getprop sys.user.0.ce_available'),('pstore-list','ls -l /sys/fs/pstore'),('dmesg-snapshot','dmesg')]:
 rc,out=call(adb+['exec-out','su -c '+shlex.quote(command)],15);(a.output/(name+'.txt')).write_text(out,encoding='utf8');event('snapshot',name=name,returncode=rc,bytes=len(out))
files=[];procs=[]
try:
 for name,cmd in [('kernel',adb+['exec-out','su -c '+shlex.quote('dmesg -w')]),('boot-logcat',adb+['logcat','-v','threadtime','-b','main','-b','system','-b','crash','-s','init:*','fs_mgr:*','vold:*','avb:*','*:S'])]:
  f=(a.output/(name+'.txt')).open('wb');files.append(f);procs.append((name,subprocess.Popen(cmd,stdout=f,stderr=subprocess.STDOUT)))
 event('streams_started',names=[n for n,_ in procs]);print('BOOT_LOG_STREAMS_STARTED',flush=True)
 while time.monotonic()<deadline and all(q.poll() is None for _,q in procs):time.sleep(2)
finally:
 for name,q in procs:
  if q.poll() is None:q.terminate()
  try:q.wait(timeout=5)
  except subprocess.TimeoutExpired:q.kill();q.wait()
  event('stream_ended',name=name,returncode=q.returncode)
 for f in files:f.close()
 event('ended',reason='deadline_or_disconnect')
