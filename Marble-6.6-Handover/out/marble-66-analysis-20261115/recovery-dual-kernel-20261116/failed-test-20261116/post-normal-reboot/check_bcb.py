from pathlib import Path
import hashlib,json,subprocess
O=Path(__file__).resolve().parent;adb=r'C:\adb\platform-tools\adb.exe'
p=subprocess.run([adb,'-s','<DEVICE_SERIAL_1>','exec-out',"su -c 'dd if=/dev/block/by-name/misc bs=2048 count=1 2>/dev/null'"],stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=30,check=True)
assert len(p.stdout)==2048
(O/'misc-header.bin').write_bytes(p.stdout);command=p.stdout[:32].split(b'\0',1)[0].decode('utf-8','replace')
result={'bootloader_command':command,'command_empty':not command,'header_sha256':hashlib.sha256(p.stdout).hexdigest(),'read_only':True}
(O/'bcb-check.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result))
