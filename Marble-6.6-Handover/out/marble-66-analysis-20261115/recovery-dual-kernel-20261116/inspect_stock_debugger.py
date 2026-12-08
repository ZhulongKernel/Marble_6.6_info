from pathlib import Path
import sys,json,hashlib
O=Path(__file__).resolve().parent;R=O.parent
sys.path.insert(0,str(R/'final-kernel-pipeline'))
from image_layout import boot_parts,raw_cpio,parse_cpio
stock=R/'stock/recovery.img';_,_,ram=boot_parts(stock.read_bytes())
print('ramdisk magic',ram[:8].hex())
entries=parse_cpio(raw_cpio(ram))
names=[n for n in entries if 'tombston' in n or n.endswith('crash_dump64') or n.endswith('debuggerd')]
out=O/'diagnostics-offline/stock';out.mkdir(exist_ok=True);info={}
for n in names:
 data=entries[n][1]; info[n]={'bytes':len(data),'sha256':hashlib.sha256(data).hexdigest()}
 if data and n.startswith(('system/bin/','system/etc/init/')):
  p=out/n;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(data);p.chmod(0o755)
(out/'inventory.json').write_text(json.dumps(info,indent=2)+'\n')
print(json.dumps(info,indent=2))
