from pathlib import Path
import hashlib,json,zipfile
O=Path(__file__).resolve().parent;R=O.parent;ak=R/'anykernel3-source';src=ak/'verified';combo=R/'audio-camera-marble-v2-20261116';rec=R/'recovery-dual-kernel-20261116'
manifest=json.loads((combo/'manifest.json').read_text());avb=json.loads((combo/'avb-verification.json').read_text());rv=json.loads((rec/'independent-verification-v2.json').read_text())
assert manifest['status']=='OFFLINE_CANDIDATE_NOT_DEVICE_TESTED_DO_NOT_FLASH' and avb['status']=='PASS_ALL_AVB_NODES_AND_PAYLOADS_OFFLINE_ONLY' and rv['status'].startswith('PASS_OFFLINE_')
items={'vendor_dlkm_a':(combo/'vendor_dlkm.img',manifest['vendor_dlkm_sha256']),'recovery_a':(rec/'recovery-6.6-touch-usb-v2-NOT-TESTED.img',avb['variants']['recovery-v2']['recovery_sha256']),'vbmeta_a':(combo/'vbmeta-recovery-v2.img',manifest['vbmeta_sha256']['recovery-v2'])}
def digest(f):
 h=hashlib.sha256()
 while b:=f.read(4*1024*1024):h.update(b)
 return h.hexdigest()
for n,(p,expected) in items.items():
 with p.open('rb') as f:assert digest(f)==expected,n
backend=(src/'META-INF/com/google/android/update-binary').read_text()
assert backend.count('unzip -o "$ZIPFILE";')==1
backend=backend.replace('unzip -o "$ZIPFILE";','unzip -o "$ZIPFILE" -x "images/*";')
assert backend.count('[ "$AKHOME" ] || export AKHOME=$POSTINSTALL/tmp/anykernel;')==1
backend=backend.replace('[ "$AKHOME" ] || export AKHOME=$POSTINSTALL/tmp/anykernel;','export AKHOME=/tmp/anykernel-marble;')
assert backend.count('  restore_env;')==1 and backend.count('\nrestore_env;')==1 and backend.count('\nsetup_env;')==1
backend=backend.replace('  restore_env;','  # No Recovery mount changes on failure.').replace('\nrestore_env;','\n# No Recovery mount changes.').replace('\nsetup_env;','\n# No Recovery mount changes.')
assert backend.count('DIR=/sdcard;')==1;backend=backend.replace('DIR=/sdcard;','$BOOTMODE && exit 1;\nDIR=/sdcard;')
out=O/'Marble-6.6-camera-audio-recovery-AK3-EXPERIMENTAL.zip';assert not out.exists()
def entry(z,name,data,executable=False):
 i=zipfile.ZipInfo(name);i.create_system=3;i.external_attr=(0o100755 if executable else 0o100644)<<16;z.writestr(i,data)
with zipfile.ZipFile(out,'x',compression=zipfile.ZIP_DEFLATED,compresslevel=1,allowZip64=False) as z:
 entry(z,'META-INF/com/google/android/update-binary',backend.encode(),True)
 entry(z,'META-INF/com/google/android/updater-script',(src/'META-INF/com/google/android/updater-script').read_bytes())
 entry(z,'anykernel.sh',(O/'anykernel.sh').read_bytes(),True)
 for n in ('busybox','keychoice','zipstore'):entry(z,'tools/'+n,(ak/('ksu-busybox' if n=='busybox' else n)).read_bytes(),True)
 entry(z,'LICENSE.AnyKernel3',(src/'LICENSE').read_bytes())
 for n,(p,_) in items.items():z.write(p,'images/'+n+'.img')
with zipfile.ZipFile(out) as z:
 assert len(z.namelist())==len(set(z.namelist()))
 for n,(_,expected) in items.items():
  with z.open('images/'+n+'.img') as f:assert digest(f)==expected,n
with out.open('rb') as f:sha=digest(f)
result={'status':'PAYLOAD_VERIFIED_INSTALLER_NOT_DEVICE_TESTED_DO_NOT_FLASH','archive':str(out),'bytes':out.stat().st_size,'sha256':sha,'images':{n:x[1] for n,x in items.items()},'source':'exact previously tested 6.6 A-slot plus original TWRP only','prior_avb_full_chain_offline_pass':True,'backup_images':8,'phone_writes':False}
(O/'package-verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
