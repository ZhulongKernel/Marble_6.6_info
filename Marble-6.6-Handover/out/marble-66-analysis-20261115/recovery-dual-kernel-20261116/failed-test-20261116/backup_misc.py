from pathlib import Path
import hashlib,json,subprocess
O=Path(__file__).resolve().parent;adb=r'C:\adb\platform-tools\adb.exe';serial='<DEVICE_SERIAL_1>'
target=O/'misc-before-bcb-repair.img';assert not target.exists()
def call(cmd):return subprocess.check_output([adb,'-s',serial,'shell',"su -c '"+cmd+"'"],timeout=30,text=True).strip()
before=call('sha256sum /dev/block/by-name/misc').split()[0];size=int(call('blockdev --getsize64 /dev/block/by-name/misc'));assert size==4194304
with target.open('xb') as f:p=subprocess.run([adb,'-s',serial,'exec-out',"su -c 'cat /dev/block/by-name/misc'"],stdout=f,stderr=subprocess.PIPE,timeout=60)
assert p.returncode==0,p.stderr.decode(errors='replace')
after=call('sha256sum /dev/block/by-name/misc').split()[0]
data=target.read_bytes();actual=hashlib.sha256(data).hexdigest();assert len(data)==size and before==after==actual
assert data[:32].split(b'\0',1)[0]==b'boot-recovery'
result={'status':'PASS_READONLY_MISC_BACKUP','bytes':size,'sha256':actual,'command':'boot-recovery','proposed_change':'zero first 32-byte command field only','device_modified':False}
(O/'misc-backup-verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
