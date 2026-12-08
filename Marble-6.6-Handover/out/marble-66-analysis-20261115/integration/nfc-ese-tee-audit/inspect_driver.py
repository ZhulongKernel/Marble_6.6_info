from pathlib import Path
import hashlib,json,re,shutil,subprocess
O=Path(__file__).resolve().parent;S=Path('<WSL_HOME>/marble66-build-sources-20261115/modules/qcom/opensource/securemsm-kernel');B=Path('<WSL_HOME>/marble66-root-build-20261116/modules/qcom/opensource/securemsm-kernel');out={}
for rel in ['include/uapi/linux/qseecom.h','include/uapi/linux/qseecom_api.h','include/uapi/linux/smcinvoke.h','qseecom/qseecom.c','smcinvoke/compat/smcinvoke.c','config/sec-kernel_defconfig_qseecom.h','Kbuild','Makefile']:
 src=S/rel;p=O/'new-driver'/rel;p.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,p)
 out[rel]={'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'size':p.stat().st_size,'matches_new_native_build_source':(B/rel).exists() and (B/rel).read_bytes()==p.read_bytes()}
(O/'driver-inputs.json').write_text(json.dumps(out,indent=2)+'\n')
for name in ['stock/dlkm-files/qseecom-mod.ko','pixel/vendor_dlkm/lib/modules/qseecom_dlkm.ko']:
 p=O.parents[1]/name
 if not p.exists():continue
 syms=subprocess.check_output(['readelf','-sW',str(p)],text=True)
 print(name,'sha256',hashlib.sha256(p.read_bytes()).hexdigest())
 print('\n'.join(l for l in syms.splitlines() if re.search(r'qseecom_ioctl|qseecom_compat_ioctl|qseecom_send_cmd|qseecom_send_modfd_cmd',l)))
# Read the actual library request constants from immediate w1 definitions before ioctl.
asm=(O/'libQSEEComAPI.so.asm').read_text().splitlines();calls=[]
for i,line in enumerate(asm):
 if '<ioctl@plt>' not in line or '\tbl\t' not in line:continue
 window=asm[max(0,i-18):i];value=None;source=[]
 for s in window:
  m=re.search(r'\bmov\s+w1, #(0x[0-9a-f]+|-0x[0-9a-f]+)',s)
  if m:value=int(m[1],16)&0xffffffff;source=[s]
  m=re.search(r'\bmovk\s+w1, #(0x[0-9a-f]+)(?:, lsl #(\d+))?',s)
  if m and value is not None:
   shift=int(m[2] or 0);value=(value&~(0xffff<<shift))|(int(m[1],16)<<shift);source.append(s)
 calls.append({'callsite':line.strip(),'request':hex(value) if value is not None else None,'request_definition':source})
(O/'qseecom-library-ioctls.json').write_text(json.dumps(calls,indent=2)+'\n');print('ioctl requests',sorted({c['request'] for c in calls if c['request']}));print('unresolved',sum(c['request'] is None for c in calls))
