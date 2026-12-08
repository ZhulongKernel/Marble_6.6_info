"""Clear only previously authorized boot-recovery command; verify all remaining bytes."""
from pathlib import Path
import hashlib,json,subprocess
O=Path(__file__).resolve().parent;ADB=r'C:\adb\platform-tools\adb.exe';serial='<DEVICE_SERIAL_1>'
def shell(cmd):
 p=subprocess.run([ADB,'-s',serial,'shell',"su -c '"+cmd+"'"],capture_output=True,check=True,timeout=40)
 return p.stdout.decode('utf-8','replace').strip()
def read(path):
 with path.open('xb') as f:p=subprocess.run([ADB,'-s',serial,'exec-out',"su -c 'cat /dev/block/by-name/misc'"],stdout=f,stderr=subprocess.PIPE,timeout=90)
 assert p.returncode==0,p.stderr
 data=path.read_bytes();assert len(data)==4194304
 return data
assert shell('blockdev --getsize64 /dev/block/by-name/misc')=='4194304'
before_sha=shell('sha256sum /dev/block/by-name/misc').split()[0]
before=read(O/'misc-before-command-clear.img');assert hashlib.sha256(before).hexdigest()==before_sha
assert before[:32]==b'boot-recovery'+bytes(19)
assert shell('sha256sum /dev/block/by-name/misc').split()[0]==before_sha
out=shell('dd if=/dev/zero of=/dev/block/by-name/misc bs=32 count=1 conv=notrunc,fsync')
after=read(O/'misc-after-command-clear.img')
assert after[:32]==bytes(32) and after[32:]==before[32:]
aftersha=hashlib.sha256(after).hexdigest();assert shell('sha256sum /dev/block/by-name/misc').split()[0]==aftersha
report={'status':'PASS_ONLY_32_BCB_COMMAND_BYTES_CLEARED','before_sha256':before_sha,'after_sha256':aftersha,'tail_bytes_verified_unchanged':len(after)-32,'userdata_modified':False,'note':'Only boot-recovery command cleared after explicit earlier authorization; current bytes verified.'}
(O/'misc-command-clear-verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
