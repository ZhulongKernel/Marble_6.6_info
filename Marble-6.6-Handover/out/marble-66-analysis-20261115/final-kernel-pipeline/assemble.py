"""Build only a NEW offline image directory after all genuine-new-input gates.
No phone commands. Unchanged images are hardlinked and never written.
"""
from pathlib import Path
import argparse,copy,hashlib,json,os,re,shutil,subprocess,sys,tempfile
from gate_inputs import check,sha
from module_metadata import derive
from image_layout import *
O=Path(__file__).resolve().parent;R=O.parent;B=R/'candidate-v7-combined-hal';sys.path.insert(0,str(R/'tools'));import avbtool
A=avbtool.Avb()
def run(*args,**kwargs):return subprocess.run([str(x) for x in args],check=True,**kwargs)
def inventory(root):
 out={}
 for p in [root]+sorted(root.rglob('*')):
  s=p.lstat();item={'mode':s.st_mode,'uid':s.st_uid,'gid':s.st_gid,'mtime_ns':s.st_mtime_ns,'nlink':s.st_nlink,'rdev':s.st_rdev,'xattrs':{k:os.getxattr(p,k,follow_symlinks=False).hex() for k in os.listxattr(p,follow_symlinks=False)}}
  if p.is_symlink():item['link']=os.readlink(p)
  elif p.is_file():item['sha256']=sha(p)
  out[str(p.relative_to(root))]=item
 return out
def restore_time(path,old):os.utime(path,ns=(old['mtime_ns'],old['mtime_ns']))
def space_probe():
 script=subprocess.check_output(['wslpath','-w',str(O/'windows_space_probe.ps1')],text=True).strip()
 raw=subprocess.check_output(['/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe','-NoProfile','-ExecutionPolicy','Bypass','-File',script],text=True)
 windows=json.loads(raw);linux=shutil.disk_usage(R).free
 available=min(windows['get_psdrive_free'],windows['win32_caller_available'],windows['driveinfo_available'],linux)
 return {'windows':windows,'wsl_df_available':linux,'conservative_available':available}
def initial_space_budget(module_bytes):
 report=space_probe();required=9663676416+201326592+100663296+4*module_bytes+512*1024**2+6*1024**3
 report.update({'required_bytes':required,'raw_super_bytes':9663676416,'new_KO_bytes':module_bytes,'module_staging_and_dlkm_factor':4,'temporary_reserve_bytes':512*1024**2,'host_free_reserve_bytes':6*1024**3,'status':'PASS' if report['conservative_available']>=required else 'REFUSE_PACKAGE'})
 (O/'latest-space-check.json').write_text(json.dumps(report,indent=2)+'\n')
 assert report['conservative_available']>=required,'Insufficient conservative Windows caller-available disk budget'
 return report
def parsed(path):return A._parse_image(avbtool.ImageHandler(str(path),read_only=True))
def sign(part,out,tree=False):
 _,header,descs,_=parsed(B/(part+'.img'));assert len(descs)==1;d=descs[0]
 args=[sys.executable,R/'tools/avbtool.py','add_hashtree_footer' if tree else 'add_hash_footer','--image',out/(part+'.img'),'--partition_name',part,'--hash_algorithm',d.hash_algorithm,'--salt',d.salt.hex(),'--algorithm','SHA256_RSA2048','--key',R/'candidate-v2-avb-lab/keys/lab.pem','--rollback_index',header.rollback_index,'--rollback_index_location',header.rollback_index_location,'--flags',header.flags,'--internal_release_string',header.release_string]
 if tree:args+=['--block_size',d.data_block_size,'--do_not_generate_fec']
 else:args+=['--partition_size',(B/(part+'.img')).stat().st_size]
 run(*args)
def select_base(name,confirmed=False):
 assert name in ['candidate-v7-combined-hal','candidate-v7-combined-dt-diagnostic']
 selected=R/name
 if name=='candidate-v7-combined-dt-diagnostic':
  assert confirmed,'Experimental diagnostic DTBO requires explicit final selection/confirmation'
  assert json.loads((selected/'FINAL-GATE.json').read_text())['status']=='PASS_OFFLINE_DIAGNOSTIC_DTBO_AVB_DEVICE_UNTESTED'
  assert sha(selected/'dtbo.img')=='497df2759847b935b5b98d1fb3aa7d75ab95bd3efbe8a22f40b958911d8c7cbb'
  assert sha(selected/'vbmeta.img')=='05398c960b680c20b7a0cd444858295bb62d0e836102dc3f3abe8e24c2031355'
  anchor=json.loads((R/'candidate-v7-combined-hal/manifest.json').read_text());chosen=json.loads((selected/'manifest.json').read_text())
  for name,record in anchor['images'].items():
   if name not in ['dtbo.img','vbmeta.img']:assert chosen['images'][name]==record and os.path.samefile(selected/name,R/'candidate-v7-combined-hal'/name),name
 return selected
def final_gate(base_name):
 diagnostic=base_name=='candidate-v7-combined-dt-diagnostic'
 return {'status':'PASS_OFFLINE_NEW_KERNEL_FULL441_HAL_BASE_RUNTIME_UNVERIFIED','new_KPM_Image':True,'all_441_KO_new_signed_same_compiled_certificate':True,'early86_and_late441_consistent':True,'complete_AVB_and_super_readback_pass':True,'Data_fstab_CE_wrappedkey_Recovery_HAL_SELinux_preserved':True,'selected_base_DTBO_preserved':True,'default_combined_hal_DTBO_unchanged':not diagnostic,'diagnostic_DTBO_selected':diagnostic,'diagnostic_DTBO_experimental':diagnostic,'pstore_risks':['old console records may be lost','RAM persistence and firmware console assumptions unverified','not a proven sleep-death repair'] if diagnostic else [],'device_runtime_accepted':False,'independent_artifact_review_required':True}
def main(a):
 global B
 assert os.geteuid()==0,'Linux root is required only for local read-only EROFS mounts'
 root=a.buildroot.resolve();stage=a.stage.resolve();out=a.output.resolve()
 B=select_base(a.base,a.confirm_experimental_dtbo)
 assert out.parent==R.resolve() and not out.exists() and out!=B.resolve(),'New direct child of analysis workspace required'
 module_bytes=sum(p.stat().st_size for p in (stage/'lib/modules').glob('*/*.ko'))
 space=initial_space_budget(module_bytes)
 inputs=check(root,stage);baseline=json.loads((O/'baseline-layout.json').read_text());release=inputs['kernel_release']
 late,early,loadgate=derive(stage,release,root/'build',baseline)
 # Creating the output directory is deliberately after all input and load gates.
 out.mkdir();(out/'input-gate.json').write_text(json.dumps(inputs,indent=2)+'\n');(out/'module-load-gate.json').write_text(json.dumps(loadgate,indent=2)+'\n');(out/'space-budget.json').write_text(json.dumps(space,indent=2)+'\n')
 changed=['boot.img','vendor_boot.img','vendor_dlkm.img','vbmeta.img']
 bm=json.loads((B/'manifest.json').read_text())
 for name in bm['images']:
  if name not in changed:os.link(B/name,out/name)
 temp=Path(tempfile.mkdtemp(prefix='marble-final-kernel-'));base=temp/'base';new=temp/'new';dest=temp/'vendor_dlkm';base.mkdir();new.mkdir();dest.mkdir()
 mounted=[]
 try:
  run('mount','-t','erofs','-o','loop,ro',B/'vendor_dlkm.img',base);mounted.append(base)
  before=inventory(base);assert len(before)==450
  run('cp','-a',str(base)+'/.',str(dest)+'/')
  modules=dest/'lib/modules';expected=copy.deepcopy(before)
  for name,record in inputs['modules'].items():
   rel='lib/modules/'+name;old=before[rel];assert old['nlink']==1
   (dest/rel).write_bytes(Path(record['path']).read_bytes());restore_time(dest/rel,old);expected[rel]['sha256']=record['sha256']
  for name,text in late.items():
   rel='lib/modules/'+name;old=before[rel];(dest/rel).write_text(text);restore_time(dest/rel,old);expected[rel]['sha256']=sha(dest/rel)
  (out/'dlkm-base-inventory.json').write_text(json.dumps(before,indent=2)+'\n');(out/'dlkm-expected-inventory.json').write_text(json.dumps(expected,indent=2)+'\n')
  contexts='\n'.join(re.escape('/vendor_dlkm'+('' if k=='.' else '/'+k))+' '+bytes.fromhex(v['xattrs']['security.selinux']).rstrip(b'\0').decode() for k,v in expected.items())+'\n'
  (out/'dlkm-file-contexts').write_text(contexts)
  run(R/'erofs-tools/root/usr/bin/mkfs.erofs','--quiet','-zlz4hc','-T','1778252730','-U','6ddab144-c30e-4b51-9187-c0f6a5707ab8','--mount-point=/vendor_dlkm','--file-contexts='+str(out/'dlkm-file-contexts'),out/'vendor_dlkm.img',dest)
  sign('vendor_dlkm',out,True)
  run('mount','-t','erofs','-o','loop,ro',out/'vendor_dlkm.img',new);mounted.append(new)
  actual=inventory(new);assert actual==expected,'Actual signed DLKM differs from full expected contents/metadata/xattrs'
  assert sum(k.endswith('.ko') for k in actual)==441
  fs={'status':'PASS','signed_dlkm_inodes':len(actual),'signed_modules':441,'all_metadata_xattrs_preserved':True,'module_data_from_new_stage':True,'only_non_ko_content_changes':sorted(late)}
  (out/'filesystem-verification.json').write_text(json.dumps(fs,indent=2)+'\n')
  boot=(B/'boot.img').read_bytes();kernel=Path(inputs['image']).read_bytes();(out/'boot.img').write_bytes(rebuild_boot(boot,kernel));sign('boot',out)
  oldvb=(B/'vendor_boot.img').read_bytes();vh,vr,dtb,table,bc=vendor_parts(oldvb);oldentries=parse_cpio(raw_cpio(vr));entries=copy.deepcopy(oldentries)
  for path,(fields,body) in entries.items():
   if path.endswith('.ko'):entries[path]=(fields,Path(inputs['modules'][Path(path).name]['path']).read_bytes())
  for path,text in early.items():assert path in entries;entries[path]=(entries[path][0],text.encode())
  (out/'vendor_boot.img').write_bytes(rebuild_vendor(oldvb,entries));sign('vendor_boot',out)
  # Direct extraction from both signed boot payloads verifies intended changes.
  nh,nk,nr=boot_parts((out/'boot.img').read_bytes());assert nk==kernel and nr==boot_parts(boot)[2]
  assert bytes(nh[:8])+bytes(nh[12:])==boot_parts(boot)[0][:8]+boot_parts(boot)[0][12:]
  nvh,nvr,ndtb,ntable,nbc=vendor_parts((out/'vendor_boot.img').read_bytes());assert ndtb==dtb and nbc==bc and ntable[4:]==table[4:]
  assert nvh[:24]+nvh[28:]==vh[:24]+vh[28:]
  finalentries=parse_cpio(raw_cpio(nvr));assert set(finalentries)==set(oldentries)
  cpio_changes=[]
  for path,(fields,body) in oldentries.items():
   newfields,newbody=finalentries[path];assert [v for i,v in enumerate(fields) if i!=6]==[v for i,v in enumerate(newfields) if i!=6],path
   if body!=newbody:cpio_changes.append(path);assert path.endswith('.ko') or path in early,path
   if path.endswith('.ko'):assert hashlib.sha256(newbody).hexdigest()==inputs['modules'][Path(path).name]['sha256']
  assert sum(p.endswith('.ko') for p in cpio_changes)==86
  (out/'boot-ramdisk-verification.json').write_text(json.dumps({'status':'PASS','new_Image_exact':True,'boot_ramdisk_unchanged':True,'all_cpio_entry_metadata_except_changed_size_preserved':True,'changed_cpio_paths':cpio_changes,'all_86_early_KO_newly_rebuilt_signed_bytes':True,'Data_fstab_wrappedkey_and_all_other_payloads_identical':True,'DTB_bootconfig_fragment_identity_preserved':True},indent=2)+'\n')
  _,root_header,root_descs,_=parsed(B/'vbmeta.img');descs=copy.deepcopy(root_descs)
  for part in ['boot','vendor_boot','vendor_dlkm']:
   _,_,d,_=parsed(out/(part+'.img'));idx=[i for i,x in enumerate(descs) if isinstance(x,(avbtool.AvbHashDescriptor,avbtool.AvbHashtreeDescriptor)) and x.partition_name==part];assert len(idx)==1;descs[idx[0]]=d[0]
  blob=A._generate_vbmeta_blob(algorithm_name='SHA256_RSA2048',key_path=str(R/'candidate-v2-avb-lab/keys/lab.pem'),public_key_metadata_path=None,descriptors=descs,chain_partitions=None,rollback_index=root_header.rollback_index,flags=root_header.flags,rollback_index_location=root_header.rollback_index_location,props=None,props_from_file=None,kernel_cmdlines=None,setup_rootfs_from_kernel=None,ht_desc_to_setup=None,include_descriptors_from_image=None,signing_helper=None,signing_helper_with_files=None,release_string=root_header.release_string,append_to_release_string=None,required_libavb_version_minor=root_header.required_libavb_version_minor)
  (out/'vbmeta.img').write_bytes(blob+bytes((-len(blob))%8192))
  run(sys.executable,O/'verify_final.py','--candidate',out,'--base',a.base)
  space_now=space_probe();assert space_now['conservative_available']>=9663676416+6*1024**3+512*1024**2,'Insufficient Windows caller space before raw super'
  (out/'space-before-super.json').write_text(json.dumps(space_now,indent=2)+'\n')
  run(sys.executable,R/'tools/build_super_aosp.py',out,'--lpmake',R/'source-build/lpmake-libs/lpmake','--library-path',R/'source-build/lpmake-libs')
  supercheck=json.loads((out/'super.verification.json').read_text());assert supercheck['status']=='PASS' and len(supercheck['all_payloads_match'])==7
  m=json.loads((out/'manifest.json').read_text());m['status']='OFFLINE_FULL_NEW_KERNEL_IMAGE_SET_INDEPENDENT_REVIEW_AND_DEVICE_PENDING';m['super_verification']=supercheck;m['super_bytes']=(out/'super.img').stat().st_size;(out/'manifest.json').write_text(json.dumps(m,indent=2)+'\n')
  (out/'FINAL-GATE.json').write_text(json.dumps(final_gate(a.base),indent=2)+'\n')
  print('FINAL_NEW_KERNEL_IMAGE_SET_BUILT_OFFLINE_REVIEW_AND_DEVICE_ACCEPTANCE_PENDING',flush=True)
 finally:
  for mount in reversed(mounted):run('umount',mount)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--buildroot',type=Path,default=Path('<WSL_HOME>/marble66-root-build-20261116'));p.add_argument('--stage',type=Path,default=Path('<WSL_HOME>/marble66-root-build-20261116/staged-441'));p.add_argument('--base',choices=['candidate-v7-combined-hal','candidate-v7-combined-dt-diagnostic'],default='candidate-v7-combined-hal');p.add_argument('--confirm-experimental-dtbo',action='store_true');p.add_argument('--output',required=True,type=Path);main(p.parse_args())
