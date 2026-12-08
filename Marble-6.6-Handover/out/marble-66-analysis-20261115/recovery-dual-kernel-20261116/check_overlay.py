from pathlib import Path
import hashlib,json,sys
R=Path(__file__).resolve().parent.parent;O=Path(__file__).resolve().parent
sys.path.insert(0,str(R/'final-kernel-pipeline'))
from image_layout import boot_parts,vendor_parts,raw_cpio,parse_cpio,align,u32
files=['system/bin/beforemodules.sh','system/etc/init/hw/init.rc','init.recovery.usb.rc','recovery_66_fts_touch_spi.ko']
imgs={'stock_boot':R/'stock/boot.img','new_boot':R/'kpm-comparison-20261116/control-no-kpm-v2/boot.img','stock_vendor_boot':R/'stock/vendor_boot.img','new_vendor_boot':R/'candidate-new-kernel-final/vendor_boot.img'}
out={}
for label,path in imgs.items():
 b=path.read_bytes()
 if 'vendor_boot' in label:ram=vendor_parts(b)[1]
 else:
  assert b[:8]==b'ANDROID!' and u32(b,40)==4
  off=4096+align(u32(b,8));ram=b[off:off+u32(b,12)]
 entries=parse_cpio(raw_cpio(ram))
 out[label]={n:{'present':n in entries,'sha256':hashlib.sha256(entries[n][1]).hexdigest() if n in entries else None} for n in files}
(O/'boot-overlay-audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
