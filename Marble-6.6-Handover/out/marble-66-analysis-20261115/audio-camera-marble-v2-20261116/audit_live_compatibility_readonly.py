from pathlib import Path
import hashlib,json,subprocess
O=Path(__file__).resolve().parent;R=O.parent
adb=r'C:\adb\platform-tools\adb.exe';serial='<DEVICE_SERIAL_1>'
def sh(cmd):
 p=subprocess.run([adb,'-s',serial,'shell',"su -c '"+cmd+"'"],capture_output=True,timeout=120,check=True)
 return p.stdout.decode('utf-8','replace')
def prop(k):return subprocess.check_output([adb,'-s',serial,'shell','getprop',k],timeout=10).decode().strip()
assert prop('ro.boot.slot_suffix')=='_a' and prop('ro.build.version.incremental')=='OS3.0.5.0.VMRCNXM'
assert subprocess.check_output([adb,'-s',serial,'shell','uname','-r']).decode().strip()=='6.6.144-4k-g225ffe72c6f3-dirty'
names=['boot_a','vendor_boot_a','dtbo_a','recovery_a','vbmeta_a','vbmeta_system_a','vendor_a','vendor_dlkm_a']
actual={}
for n in names:
 path=('/dev/block/mapper/' if n in ('vendor_a','vendor_dlkm_a') else '/dev/block/by-name/')+n
 s=sh('sha256sum '+path).split()[0];assert len(s)==64;actual[n]=s
base=json.loads((R/'anykernel3-integrated-20261116/current-source-verification.json').read_text())['hashes']
match={n:actual[n]==base[n] for n in names}
raw=sh('lpdump -j');data,end=json.JSONDecoder().raw_decode(raw.lstrip());tail=raw.lstrip()[end:]
group=next(x for x in data['groups'] if x['name']=='qti_dynamic_partitions')
used=sum(int(x['size']) for x in data['partitions'] if x['group_name']==group['name']);free=int(group['maximum_size'])-used
target=next(x for x in data['partitions'] if x['name']=='vendor_dlkm')
report={'status':'LIVE_READONLY_COMPATIBILITY_CHECK_NO_FLASH','serial':serial,'build':prop('ro.build.version.incremental'),'slot':'a','partition_sha256':actual,'matches_candidate_source':match,'all_source_matches':all(match.values()),'dynamic_group_free_bytes':free,'candidate_growth_bytes':1048576,'partition_size_bytes':int(target['size']),'snapshot_none':('Update state: none' in tail),'offline_candidate_sha256':hashlib.file_digest((O/'vendor_dlkm.img').open('rb'),'sha256').hexdigest(),'warning':'Read-only capacity snapshot is not an allocation/flash test; state can change.'}
(O/'live-compatibility-readonly-20261117.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
