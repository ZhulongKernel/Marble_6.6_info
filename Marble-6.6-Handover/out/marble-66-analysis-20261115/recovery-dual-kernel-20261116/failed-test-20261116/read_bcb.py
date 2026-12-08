from pathlib import Path
import json,subprocess
O=Path(__file__).resolve().parent;adb=r'C:\adb\platform-tools\adb.exe'
p=subprocess.run([adb,'-s','<DEVICE_SERIAL_1>','exec-out',"su -c 'dd if=/dev/block/by-name/misc bs=2048 count=1 2>/dev/null'"],stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=30,check=True)
assert len(p.stdout)==2048
(O/'misc-header-readonly.bin').write_bytes(p.stdout)
def cstr(b):return b.split(b'\0',1)[0].decode('utf-8','replace')
command=cstr(p.stdout[:32]);status=cstr(p.stdout[32:64]);recovery=cstr(p.stdout[64:832])
result={'command':command,'status':status,'recovery_field_nonempty':bool(recovery),'recovery_lines':recovery.splitlines(),'bytes_read':len(p.stdout),'device_modified':False}
(O/'bcb-readonly.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
