from pathlib import Path
import sys,stat
R=Path(__file__).resolve().parent;W=R.parent;sys.path.insert(0,str(W/'final-kernel-pipeline'))
from image_layout import boot_parts,raw_cpio,parse_cpio
_,_,ram=boot_parts((W/'stable-20261116-brightness-camera/original/recovery_a_REFERENCE_ONLY.img').read_bytes());e=parse_cpio(raw_cpio(ram))
for name in ['system/bin/ziptool','system/bin/toybox','system/bin/sh','system/bin/lpdump','system/bin/bootctl']:
 fields,body=e[name];assert stat.S_ISREG(fields[1]);p=R/'recovery-fixture'/name;assert not p.exists();p.write_bytes(body);p.chmod(fields[1]&0o777);print(name,len(body))
