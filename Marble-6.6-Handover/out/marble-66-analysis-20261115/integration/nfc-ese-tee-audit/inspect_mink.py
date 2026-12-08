from pathlib import Path
import hashlib,json,re,shutil,struct,subprocess
O=Path(__file__).resolve().parent;V=Path('/mnt/marble-vendor-original');p=O/'inputs/lib64/libminkdescriptor.so';shutil.copyfile(V/'lib64/libminkdescriptor.so',p)
asm=subprocess.check_output(['llvm-objdump-21','-d',str(p)],text=True);(O/'libminkdescriptor.so.asm').write_text(asm)
calls=[];lines=asm.splitlines()
for i,line in enumerate(lines):
 if '<ioctl@plt>' not in line or '\tbl\t' not in line:continue
 calls.append({'callsite':line.strip(),'window':lines[max(0,i-12):i+7]})
lib=O/'inputs/lib64/hw/vendor.qti.hardware.qteeconnector@1.0-impl.so';data=lib.read_bytes();phoff=struct.unpack_from('<Q',data,32)[0];ps,pn=struct.unpack_from('<HH',data,54);loads=[]
for i in range(pn):
 t,flags,off,va,pa,fs,ms,al=struct.unpack_from('<IIQQQQQQ',data,phoff+i*ps)
 if t==1:loads.append((va,off,fs))
def get(va,n):
 for base,off,size in loads:
  if base<=va and va+n<=base+size:return data[off+va-base:off+va-base+n]
 raise ValueError(hex(va))
constants={hex(va):[hex(x) for x in struct.unpack('<II',get(va,8))] for va in [0xcb70,0xcb78,0xcb80,0xcb90]}
out={'mink_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'ioctl_calls':calls,'QTEEConnector_gp_open_error_status_origin_constants':constants};(O/'mink-ioctl-and-error-constants.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
