"""Source/build provenance only. No device or firmware write operations."""
from pathlib import Path
import hashlib,json,os,subprocess,sys
D=Path(__file__).resolve().parent; A=D.parents[1]/'marble-66-analysis-20261115'; P=A/'skyward-marble-20261117'; B=P/'build'; H=Path('<WSL_HOME>'); R14=H/'skyward-src'; J=Path((B/'marble-ota-r20/wsl-job.txt').read_text().strip()); R20=J/'source'; W=H/'marble-release-clean/recovery/build-01'
sys.path.insert(0,str(A/'final-kernel-pipeline'));from image_layout import boot_parts,raw_cpio,parse_cpio
sha=lambda b:hashlib.sha256(b).hexdigest(); digest=lambda p:sha(p.read_bytes()); G=dict(os.environ,GIT_OPTIONAL_LOCKS='0'); git=lambda cwd,*args:subprocess.run(['git','-C',str(cwd),*args],env=G,stdout=subprocess.PIPE,check=True).stdout
files='crates/skyward-block/src/loopdev.rs crates/skyward-bootimg/src/ramdisk.rs crates/skyward-pack/src/main.rs crates/skyward/src/main.rs crates/skyward/src/secure.rs crates/skyward-block/src/mount.rs crates/skyward-crypto/src/data.rs crates/skyward/src/services.rs crates/skyward/src/keys.rs crates/skyward-binder/src/parcel.rs crates/skyward-sys/src/ueventd.rs devices/marble.toml'.split()
patch=git(R14,'diff','--',*files); patchfile=B/'marble-usb-data-r14/skyward-source-diff.patch'; assert patch==patchfile.read_bytes()
dep=H/'skyward-target/aarch64-linux-android/release/system-init.d'; deps=dep.read_text().split(': ',1)[1].split(); assert deps and all(Path(f).is_relative_to(R14) for f in deps)
raw=(B/'marble-usb-data-r14/recovery-skyward-marble-6.6-APEX-OFFLINE.img').read_bytes(); _,_,ram=boot_parts(raw); old=parse_cpio(raw_cpio(ram))['skyward/system-init'][1]; assert old==(H/'marble-skyward-fastbootd-r16/system-init-r14').read_bytes()==(H/'skyward-target/aarch64-linux-android/release/system-init').read_bytes()
res={'r14_patch_equal_to_historical_diff':True,'r14_archived_patch_sha256':sha(patch),'r14_image_sha256':sha(raw),'r14_init_sha256_same_in_r14_r16_and_target':sha(old),'r14_old_dep_info_sha256':digest(dep),'r14_project_files_in_old_link_record':len(deps),'r20_ext4_job':str(J),'source_records':{}}
old_report=json.loads((D/'original-image-audit.json').read_text());assert sha(old)==old_report['entries']['skyward/system-init']['sha256']
for tag,src in [('r14',R14),('r20',R20)]:
 lines=(D/(tag+'-source-sha256.txt')).read_text().splitlines(); bad=[]
 for line in lines:
  h,p=line.split('  ',1); f=src/p
  if not f.is_file() or h!=digest(f):bad.append(p)
 assert not bad
 res['source_records'][tag]={'origin':git(src,'remote','get-url','origin').decode().strip(),'commit':git(src,'rev-parse','HEAD').decode().strip(),'original':str(src),'frozen_copy':str(W/('source-'+tag)),'hash_manifest_sha256':digest(D/(tag+'-source-sha256.txt')),'verified_file_entries':len(lines)}
print(json.dumps(res,indent=2))
