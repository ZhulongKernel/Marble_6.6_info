"""Extract recovery executable/linker/libs to an isolated host test directory."""
from pathlib import Path
import sys,stat,json,hashlib
R=Path(__file__).resolve().parent;W=R.parent;sys.path.insert(0,str(W/'final-kernel-pipeline'))
from image_layout import boot_parts,raw_cpio,parse_cpio
image=W/'stable-20261116-brightness-camera/original/recovery_a_REFERENCE_ONLY.img'
assert hashlib.sha256(image.read_bytes()).hexdigest()=='5af2485e67ac04310b1f285571509b1adc8af082524cfe9652747a4ac17c0724'
_,kernel,ram=boot_parts(image.read_bytes());assert not kernel
entries=parse_cpio(raw_cpio(ram));root=R/'recovery-fixture';root.mkdir(exist_ok=False)
selected=[]
for name,(fields,body) in entries.items():
 if not (name.startswith('system/lib64/') or name in ['system/bin/linker64','system/bin/lptools']):continue
 p=root/name
 assert p.resolve().is_relative_to(root.resolve());p.parent.mkdir(parents=True,exist_ok=True)
 if stat.S_ISREG(fields[1]):p.write_bytes(body);p.chmod(fields[1]&0o777);selected.append(name)
print(json.dumps({'files':len(selected),'lptools':'system/bin/lptools' in selected,'linker':'system/bin/linker64' in selected}))
