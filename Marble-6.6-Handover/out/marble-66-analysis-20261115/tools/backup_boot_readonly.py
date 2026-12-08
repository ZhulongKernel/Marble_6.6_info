"""Read-only backup of the current slot's boot chain to the PC. No restore code."""
from pathlib import Path
import argparse,datetime,hashlib,json,subprocess

p=argparse.ArgumentParser();p.add_argument('--adb',default=r'C:\adb\platform-tools\adb.exe')
p.add_argument('--serial',default='<DEVICE_SERIAL_1>');p.add_argument('--output',type=Path,required=True)
a=p.parse_args();base=[a.adb,'-s',a.serial,'exec-out','su','-c']
def read(cmd):return subprocess.run(base+[cmd],capture_output=True,check=True,timeout=20).stdout.decode().strip()
assert 'uid=0' in read('id')
assert read('getprop ro.product.device')=='marble'
slot=read('getprop ro.boot.slot_suffix');assert slot in ('_a','_b')
out=a.output/datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ')
out.mkdir(parents=True,exist_ok=False)
report={'slot':slot,'kernel':read('uname -a'),'scope':'read-only current boot chain backup; not a restore authorization','images':{}}
for part in ('boot','vendor_boot','dtbo','vbmeta','vbmeta_system','recovery'):
 source='/dev/block/by-name/'+part+slot
 size=int(read('blockdev --getsize64 '+source));assert 0<size<=268435456
 target=out/(part+slot+'.img')
 with target.open('xb') as f:
  result=subprocess.run(base+['dd if='+source+' bs=1048576 status=none'],stdout=f,stderr=subprocess.PIPE,timeout=180)
 assert result.returncode==0,(part,result.returncode,result.stderr.decode(errors='replace'))
 assert target.stat().st_size==size
 with target.open('rb') as f:digest=hashlib.file_digest(f,'sha256').hexdigest()
 report['images'][target.name]={'bytes':size,'sha256':digest,'source':source}
 (out/'manifest.json').write_text(json.dumps(report,indent=2))
 print(part,size,digest,flush=True)
print(out)
