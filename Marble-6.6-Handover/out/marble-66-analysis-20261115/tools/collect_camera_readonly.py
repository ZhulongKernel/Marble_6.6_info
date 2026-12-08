"""Capture current camera fault without opening camera or changing device state."""
from pathlib import Path
import argparse,datetime,json,shlex,subprocess
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);args=p.parse_args()
O=args.output;O.mkdir(parents=True,exist_ok=True);assert not (O/'collection.json').exists()
jobs=[('crash','logcat -b crash -d'),('logcat','logcat -b all -d -t 40000'),('dmesg','dmesg'),('status','uname -r; cat /proc/sys/kernel/random/boot_id; getprop sys.boot_completed; getprop sys.user.0.ce_available; getprop ro.boot.slot_suffix'),('camera-service','dumpsys media.camera'),('rpc-nodes','ls -lZ /dev/fastrpc-*; for p in /sys/class/remoteproc/remoteproc*; do cat "$p/name" "$p/state"; done'),('rpc-libraries','sha256sum /vendor/lib64/libadsprpc.so /vendor/lib64/libcdsprpc.so /vendor/lib64/libsdsprpc.so; ls -lZ /vendor/lib64/libmrpc_heap.so /vendor/lib64/vendor.qti.hardware.dsp-V1-ndk.so /vendor/lib64/android.hardware.common-V2-ndk.so'),('display','cat /sys/class/backlight/panel0-backlight/brightness; pid=$(pidof vendor.qti.hardware.display.composer-service); echo pid=$pid; grep -E "libsdmcore|libmb_blfix" /proc/$pid/maps'),('tombstone-list','ls -lt /data/tombstones | head -12')]
report={'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'mode':'read only; no camera launch or settings change','commands':{}}
for name,cmd in jobs:
 q=subprocess.run([r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','exec-out','su -c '+shlex.quote(cmd)],capture_output=True,timeout=40)
 (O/(name+'.txt')).write_bytes(q.stdout);(O/(name+'.stderr.txt')).write_bytes(q.stderr)
 report['commands'][name]={'rc':q.returncode,'bytes':len(q.stdout)}
 (O/'collection.json').write_text(json.dumps(report,indent=2)+'\n');print(name,q.returncode,len(q.stdout),flush=True)
 if name=='crash':assert q.returncode==0,'ADB unavailable; stop rather than collecting empty evidence'
