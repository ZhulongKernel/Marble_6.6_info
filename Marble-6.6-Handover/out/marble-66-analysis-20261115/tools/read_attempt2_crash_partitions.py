"""Read only verified dedicated crash-log partitions; never mount or write them."""
from pathlib import Path
import hashlib,json,shlex,subprocess
O=Path(__file__).resolve().parent.parent/'device-test/attempt-2/raw-crash-logs';O.mkdir(exist_ok=True)
def read(command):
 return subprocess.run([r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','exec-out','su -c '+shlex.quote(command)],capture_output=True,timeout=60,check=True).stdout
results={}
for name,maximum in [('oops',16777216),('crash_history',67108864)]:
 source='/dev/block/by-name/'+name
 size=int(read('blockdev --getsize64 '+source).strip())
 assert 0<size<=maximum,(name,size)
 data=read('cat '+source);assert len(data)==size
 (O/(name+'.bin')).write_bytes(data)
 results[name]={'bytes':size,'sha256':hashlib.sha256(data).hexdigest(),'source':source}
 print(name,size)
(O/'manifest.json').write_text(json.dumps(results,indent=2))
data=read('ls -la /data/mqsas/temp/logfs/logfs')
(O/'logfs-inventory.txt').write_bytes(data);print(data.decode(errors='replace'))
