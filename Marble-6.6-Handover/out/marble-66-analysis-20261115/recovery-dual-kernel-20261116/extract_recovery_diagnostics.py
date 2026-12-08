from pathlib import Path
import json,hashlib,sys
O=Path(__file__).resolve().parent;R=O.parent
sys.path.insert(0,str(R/'final-kernel-pipeline'))
from image_layout import boot_parts,raw_cpio,parse_cpio
source=O/'recovery66-usb-crash-DIAGNOSTIC-DO-NOT-FLASH.img'
assert hashlib.sha256(source.read_bytes()).hexdigest()=='016f461f7841ae9e99dc58fc513a7d45cade03c7edb05efe55a1645f11dd588a'
_,_,ram=boot_parts(source.read_bytes());entries=parse_cpio(raw_cpio(ram))
out=O/'diagnostics-offline';out.mkdir(exist_ok=True)
files=['system/bin/recovery','system/bin/crash_dump64','system/bin/debuggerd','system/bin/tombstoned','system/bin/logcat','system/bin/linker64','system/etc/init/tombstoned.rc']
result={}
for path in files:
 if path not in entries:result[path]={'present':False};continue
 data=entries[path][1];p=out/path;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(data);p.chmod(0o755)
 result[path]={'present':True,'bytes':len(data),'sha256':hashlib.sha256(data).hexdigest()}
result['debug_related_paths']=[x for x in entries if any(s in x.lower() for s in ('tombstone','debuggerd','crash_dump','unwind','twrp')) and not x.endswith('.png')]
(out/'inventory.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2))
