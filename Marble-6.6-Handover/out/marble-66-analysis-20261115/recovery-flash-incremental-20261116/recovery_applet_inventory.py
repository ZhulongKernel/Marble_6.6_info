from pathlib import Path
import sys,stat,json
R=Path(__file__).resolve().parent;W=R.parent;sys.path.insert(0,str(W/'final-kernel-pipeline'))
from image_layout import boot_parts,raw_cpio,parse_cpio
image=W/'stable-20261116-brightness-camera/original/recovery_a_REFERENCE_ONLY.img'
_,_,ram=boot_parts(image.read_bytes()); e=parse_cpio(raw_cpio(ram))
for x in ['system/bin/sh','system/bin/unzip','system/bin/unzip-zip64','system/bin/sha256sum','system/bin/dd','system/bin/blockdev','system/bin/lpdump','system/bin/lptools','system/bin/toybox','system/bin/getprop','system/bin/id','system/bin/grep','system/bin/awk','system/bin/timeout','system/bin/sync','system/bin/mount','system/xbin/busybox','sbin/busybox','system/bin/resetprop']:
 if x in e:
  f,b=e[x];print(x,oct(f[1]),repr(b[:100]) if stat.S_ISLNK(f[1]) or x.endswith('zip64') else len(b))
 else:print(x,'MISSING')
