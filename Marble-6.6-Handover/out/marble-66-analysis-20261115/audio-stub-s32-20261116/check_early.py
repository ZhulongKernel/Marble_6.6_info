from pathlib import Path
import sys,json,hashlib
O=Path(__file__).resolve().parent;R=O.parent;sys.path.insert(0,str(R/'final-kernel-pipeline'))
from image_layout import vendor_parts,raw_cpio,parse_cpio
image=R/'candidate-new-kernel-final/vendor_boot.img';e=parse_cpio(raw_cpio(vendor_parts(image.read_bytes())[1]));paths=[k for k in e if any(k.endswith('/'+n) for n in ('stub_dlkm.ko','machine_dlkm.ko','camera.ko'))]
r={'vendor_boot_stub_paths':paths,'hashes':{k:hashlib.sha256(e[k][1]).hexdigest() for k in paths},'requires_vendor_boot_update':bool(paths)}
(O/'early-audit.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r))
