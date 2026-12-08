#!/bin/bash
set -euo pipefail
R=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115
O=$R/integration/nfc-ir-audit
S=/mnt/marble-nfc-ir-stock
P=/mnt/marble-nfc-ir-pixel
mkdir -p "$S" "$P" "$O"
mount -t erofs -o loop,ro "$R/candidate-v7-module-loader/vendor.img" "$S"
trap 'umount "$P" 2>/dev/null || true; umount "$S"' EXIT
mount -o loop,ro "$R/pixel/vendor.img" "$P"
python3 - "$S" "$P" "$O" <<'PY'
import pathlib,re,shutil,sys,json,hashlib,subprocess
O=pathlib.Path(sys.argv[3]);inventory={}
for name,root in zip(['stock','pixel'],sys.argv[1:3]):
 R=pathlib.Path(root);files={}
 for folder in ['lib','lib64','bin','etc']:
  for p in (R/folder).rglob('*'):
   if not p.is_file() or not re.search(r'(nfc|nxp|consumerir|infrared|(^ir\.)|ir-spi)',p.name,re.I):continue
   rel=p.relative_to(R);q=O/name/rel;q.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,q)
   files[str(rel)]={'size':q.stat().st_size,'sha256':hashlib.sha256(q.read_bytes()).hexdigest()}
   if q.read_bytes()[:4]==b'\x7fELF':
    (q.parent/(q.name+'.strings')).write_text(subprocess.check_output(['strings',str(q)],text=True))
    (q.parent/(q.name+'.dynamic')).write_text(subprocess.check_output(['llvm-readelf-21','-d',str(q)],text=True))
    if 'consumerir' in q.name or q.name.startswith('ir.'):
     (q.parent/(q.name+'.asm')).write_text(subprocess.check_output(['llvm-objdump-21','-d',str(q)],text=True))
 inventory[name]=files
(O/'vendor-inputs.json').write_text(json.dumps(inventory,indent=2)+'\n')
PY
cp -r <WSL_HOME>/marble66-build-sources-20261115/modules/nxp/opensource/driver/nfc "$O/new-nfc-driver"
ls <WSL_HOME>/marble66-build-sources-20261115 > "$O/linux-source-top.txt"
