"""Bounded host-side recording; leaves Android logs unchanged."""
import argparse,subprocess
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=int,default=120);a=p.parse_args();assert 1<=a.seconds<=300
a.output.parent.mkdir(parents=True,exist_ok=True)
with a.output.open('xb') as f:
 q=subprocess.Popen([r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','logcat','-b','all','-v','threadtime','-T','1'],stdout=f,stderr=subprocess.STDOUT)
 try:q.wait(timeout=a.seconds)
 except subprocess.TimeoutExpired:q.terminate();q.wait(timeout=5)
print('Log recording saved:',a.output)
