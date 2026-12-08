"""Capture brightness and wake state while the user operates the phone."""
from pathlib import Path
import argparse,datetime,json,shlex,subprocess,time
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=int,default=60);args=p.parse_args()
assert 1<=args.seconds<=180
args.output.mkdir(parents=True,exist_ok=True);assert not (args.output/'timeline.json').exists()
def run(c,timeout=8):
 q=subprocess.run([r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','exec-out','su -c '+shlex.quote(c)],capture_output=True,timeout=timeout)
 return {'rc':q.returncode,'output':q.stdout.decode(errors='replace'),'stderr':q.stderr.decode(errors='replace')}
events=[];start=time.monotonic()
while time.monotonic()-start<args.seconds:
 row={'elapsed':round(time.monotonic()-start,2),'utc':datetime.datetime.now(datetime.timezone.utc).isoformat()}
 try:row.update(run('printf "brightness="; cat /sys/class/backlight/panel0-backlight/brightness; printf "power="; cat /sys/class/backlight/panel0-backlight/bl_power; dumpsys power | grep -E "mWakefulness=|mUserActivitySummary="; dumpsys display | grep -m 2 -E "mScreenState=|mScreenBrightness="'))
 except subprocess.TimeoutExpired:row['timeout']=True
 events.append(row);(args.output/'timeline.json').write_text(json.dumps(events,indent=2));print(json.dumps(row),flush=True)
 time.sleep(1)
for name,cmd in [('dmesg','dmesg'),('logcat','logcat -b all -d -t 15000'),('composer','pid=$(pidof vendor.qti.hardware.display.composer-service); echo pid=$pid; grep -E "libsdmcore|libmb_blfix" /proc/$pid/maps; sha256sum /vendor/lib64/libsdmcore.so /vendor/lib64/libmb_blfix.so')]:
 result=run(cmd,30);(args.output/(name+'.txt')).write_text(result['output']);assert result['rc']==0,(name,result['stderr'])
