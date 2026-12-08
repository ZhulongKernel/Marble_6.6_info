"""Hash only the seven OS logical partitions; never reads userdata/key files."""
from pathlib import Path
import datetime,hashlib,json,re,subprocess
R=Path(__file__).resolve().parent.parent
adb=[r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','exec-out','su','-c']
def read(command,timeout=30):
 return subprocess.run(adb+[command],capture_output=True,text=True,timeout=timeout,check=True).stdout.strip()
assert 'uid=0' in read('id')
assert read('getprop ro.product.device')=='marble'
slot=read('getprop ro.boot.slot_suffix');assert slot in ('_a','_b')
report={'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'slot':slot,
        'scope':'read-only OS partition hashes; excludes userdata and metadata keys','partitions':{}}
out=R/'device-readonly/live-os-partition-hashes.json'
for part in ('odm','product','system','system_ext','vendor','vendor_dlkm','mi_ext'):
 source='/dev/block/mapper/'+part+slot
 size=int(read('blockdev --getsize64 '+source))
 digest=read('sha256sum '+source,timeout=240).split()[0]
 assert re.fullmatch('[0-9a-f]{64}',digest)
 stock=R/'stock'/(part+'.img')
 with stock.open('rb') as f:expected=hashlib.file_digest(f,'sha256').hexdigest()
 report['partitions'][part]={'source':source,'bytes':size,'sha256':digest,
  'stock_bytes':stock.stat().st_size,'stock_sha256':expected,
  'exact_stock_match':size==stock.stat().st_size and digest==expected}
 out.write_text(json.dumps(report,indent=2));print(part,report['partitions'][part]['exact_stock_match'],flush=True)
assert read('getprop ro.boot.slot_suffix')==slot
report['slot_stable']=True;out.write_text(json.dumps(report,indent=2))
