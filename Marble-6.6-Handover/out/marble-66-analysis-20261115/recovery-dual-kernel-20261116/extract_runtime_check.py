from pathlib import Path
import sys,stat,json
O=Path(__file__).resolve().parent;R=O.parent
sys.path.insert(0,str(R/'final-kernel-pipeline'))
from image_layout import boot_parts,raw_cpio,parse_cpio
_,_,ram=boot_parts((O/'recovery66-usb-crash-DIAGNOSTIC-DO-NOT-FLASH.img').read_bytes())
entries=parse_cpio(raw_cpio(ram));out=O/'diagnostics-offline/runtime';out.mkdir(exist_ok=True)
names=['system/bin/linker64','system/lib64/libc.so','system/lib64/libc++.so','system/lib64/libm.so','system/lib64/libdl.so','system/lib64/libdl_android.so','system/etc/ld.config.txt']
for n in names:
 assert n in entries,n
 f,b=entries[n];assert stat.S_ISREG(f[1]),n
 p=out/n;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b);p.chmod(0o755)
print(json.dumps({'extracted':names},indent=2))
