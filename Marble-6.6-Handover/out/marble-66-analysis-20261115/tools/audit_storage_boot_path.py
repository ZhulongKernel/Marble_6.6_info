"""Verify storage/encryption modules in the actual candidate vendor ramdisk."""
from pathlib import Path
import gzip,hashlib,json,struct
R=Path(__file__).resolve().parent.parent
with (R/'candidate-v4/vendor_boot.img').open('rb') as f:
 header=f.read(4096);assert header[:8]==b'VNDRBOOT'
 assert struct.unpack_from('<I',header,8)[0]==4
 size=struct.unpack_from('<I',header,24)[0];raw=gzip.decompress(f.read(size))
entries={};i=0
while i+110<=len(raw):
 assert raw[i:i+6]==b'070701'
 fields=[int(raw[i+6+8*k:i+14+8*k],16) for k in range(13)]
 name=raw[i+110:i+110+fields[11]-1].decode()
 start=(i+110+fields[11]+3)&~3;data=raw[start:start+fields[6]]
 assert len(data)==fields[6]
 i=(start+fields[6]+3)&~3
 if name=='TRAILER!!!':break
 assert name not in entries;entries[name]=data
fstab='first_stage_ramdisk/fstab.qcom'
assert entries[fstab]==(R/'stock/platform'/fstab).read_bytes()
root='lib/modules/'
dep={}
for line in entries[root+'modules.dep'].decode().splitlines():
 key,values=line.split(':',1);dep[Path(key).name]=[Path(v).name for v in values.split()]
all_modules=[k for k in entries if k.startswith(root) and k.endswith('.ko')]
assert len(all_modules)==86
for k in all_modules:
 assert entries[k]==(R/'pixel/early-modules'/k).read_bytes(),k
for key,values in dep.items():
 assert root+key in entries
 for d in values:assert root+d in entries,(key,d)
loaded=[v.strip() for v in entries[root+'modules.load'].decode().splitlines() if v.strip() and not v.startswith('#')]
loaded={v if v.endswith('.ko') else v+'.ko' for v in loaded}
required=['ufs-qcom.ko','ufshcd-crypto-qti.ko','phy-qcom-ufs.ko',
          'phy-qcom-ufs-qmp-v4-cape.ko','qcom_ice.ko','qcom-scm.ko','tmecom-intf.ko']
assert set(required)<=loaded
seen=set();active=set();order=[]
def visit(n):
 assert n not in active,('dependency cycle',n)
 if n in seen:return
 active.add(n)
 for d in dep[n]:visit(d)
 active.remove(n);seen.add(n);order.append(n)
for n in required:visit(n)
config=(R/'pixel/kernel-config.txt').read_text().splitlines()
builtins=['DM_DEFAULT_KEY','F2FS_FS','FS_ENCRYPTION','FS_ENCRYPTION_INLINE_CRYPT',
          'BLK_INLINE_ENCRYPTION','BLK_INLINE_ENCRYPTION_FALLBACK','SCSI_UFSHCD','SCSI_UFS_CRYPTO']
for k in builtins:assert 'CONFIG_'+k+'=y' in config,k
report={'status':'PASS_OFFLINE_PREREQUISITES_ONLY','actual_candidate_ramdisk_checked':True,
 'early_modules_byte_identical_to_donor':86,'official_fstab_unchanged':True,
 'builtin_crypto_and_fs_config':builtins,'storage_module_dependency_order':order,
 'module_dependency_cycles':False,'runtime_probe_and_data_decryption':'UNVERIFIED'}
(R/'integration/storage-boot-path-audit.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report,indent=2))
