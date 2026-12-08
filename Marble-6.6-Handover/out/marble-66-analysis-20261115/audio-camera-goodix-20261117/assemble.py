"""Offline candidate only: replace three late modules in an isolated EROFS image."""
from pathlib import Path
import copy,hashlib,json,os,re,shutil,subprocess,sys,tempfile
O=Path(__file__).resolve().parent;R=O.parent;sys.path[:0]=[str(R/'final-kernel-pipeline'),str(R/'tools')]
from image_layout import vendor_parts,raw_cpio,parse_cpio
import avbtool
A=avbtool.Avb();key=R/'candidate-v2-avb-lab/keys/lab.pem';base=R/'candidate-new-kernel-final';build=Path('<WSL_HOME>/marble66-softdep-revision-20261116/build');release='6.6.144-4k-g225ffe72c6f3-dirty';stage=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441')
def run(*args,**kwargs):return subprocess.run([str(x) for x in args],check=True,**kwargs)
def sha(p):
 with Path(p).open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def parse(p):return A._parse_image(avbtool.ImageHandler(str(p),read_only=True))
def inventory(root):
 out={}
 for p in [root]+sorted(root.rglob('*')):
  s=p.lstat();v={'mode':s.st_mode,'uid':s.st_uid,'gid':s.st_gid,'mtime_ns':s.st_mtime_ns,'nlink':s.st_nlink,'rdev':s.st_rdev,'xattrs':{k:os.getxattr(p,k,follow_symlinks=False).hex() for k in os.listxattr(p,follow_symlinks=False)}}
  if p.is_symlink():v['link']=os.readlink(p)
  elif p.is_file():v['sha256']=sha(p)
  out[str(p.relative_to(root))]=v
 return out
assert os.geteuid()==0
assert not (O/'vendor_dlkm.img').exists()
audio=R/'audio-marble-machine-20261116/machine_dlkm.ko';camera=R/'camera-synx-20261116/camera.ko';goodix=R/'goodix-firmware-guard-20261117/goodix_ts.guard.ko'
for path,report in [(audio,audio.parent/'verification.json'),(camera,camera.parent/'verification.json'),(goodix,goodix.parent/'verification.json')]:
 j=json.loads(report.read_text());assert j['status'].startswith('SIGNED_') and sha(path)==j.get('module_sha256',j.get('sha256'))
vb=(base/'vendor_boot.img').read_bytes();entries=parse_cpio(raw_cpio(vendor_parts(vb)[1]));assert not [k for k in entries if k.endswith('/camera.ko') or k.endswith('/machine_dlkm.ko') or k.endswith('/goodix_ts.ko')]
mounted=[]
with tempfile.TemporaryDirectory(prefix='marble-audio-camera-') as td:
 t=Path(td);fake=t/'stage';shutil.copytree(stage,fake,symlinks=True);modules=fake/'lib/modules'/release
 shutil.copyfile(audio,modules/'machine_dlkm.ko');shutil.copyfile(camera,modules/'camera.ko');shutil.copyfile(goodix,modules/'goodix_ts.ko')
 # Run a copy of the gate to avoid overwriting the frozen pipeline's report.
 shutil.copyfile(R/'final-kernel-pipeline/module_metadata.py',t/'module_metadata.py');sys.path.insert(0,str(t));from module_metadata import derive,dependency_graph
 baseline=json.loads((R/'final-kernel-pipeline/baseline-layout.json').read_text());late,early,loadgate=derive(fake,release,build,baseline)
 loads=[Path(x.strip()).name.removesuffix('.ko').replace('-','_') for x in baseline['dlkm']['metadata']['modules.load'].splitlines() if x.strip() and not x.startswith('#')]
 assert loads.index('aw882xx_dlkm') < loads.index('machine_dlkm')
 graph=dependency_graph(late['modules.dep']);assert 'synx_driver' in graph['camera'],graph['camera']
 for name,text in early.items():
  original=entries[name][1].decode()
  if name.endswith('modules.dep'):
   a=dependency_graph(original);b=dependency_graph(text);assert set(a)==set(b) and all(set(a[k])==set(b[k]) for k in a),name
  else:
   clean=lambda s:{x.strip() for x in s.splitlines() if x.strip() and not x.lstrip().startswith('#')}
   assert clean(original)==clean(text),name
 (O/'module-load-gate.json').write_text(json.dumps(loadgate,indent=2)+'\n')
 src=t/'base';dest=t/'tree';check=t/'check';src.mkdir();dest.mkdir();check.mkdir()
 try:
  run('mount','-t','erofs','-o','loop,ro',base/'vendor_dlkm.img',src);mounted.append(src)
  before=inventory(src);expected=json.loads((base/'dlkm-expected-inventory.json').read_text());assert before==expected
  run('cp','-a',str(src)+'/.',str(dest)+'/');after=copy.deepcopy(before)
  for name,file in [('machine_dlkm.ko',audio),('camera.ko',camera),('goodix_ts.ko',goodix)]:
   rel='lib/modules/'+name;(dest/rel).write_bytes(file.read_bytes());os.utime(dest/rel,ns=(before[rel]['mtime_ns'],before[rel]['mtime_ns']));after[rel]['sha256']=sha(file)
  for name,text in late.items():
   rel='lib/modules/'+name;(dest/rel).write_text(text);os.utime(dest/rel,ns=(before[rel]['mtime_ns'],before[rel]['mtime_ns']));after[rel]['sha256']=sha(dest/rel)
  contexts='\n'.join(re.escape('/vendor_dlkm'+('' if k=='.' else '/'+k))+' '+bytes.fromhex(v['xattrs']['security.selinux']).rstrip(b'\0').decode() for k,v in after.items())+'\n';(O/'file-contexts').write_text(contexts)
  run(R/'erofs-tools/root/usr/bin/mkfs.erofs','--quiet','-zlz4hc','-T','1778252730','-U','6ddab144-c30e-4b51-9187-c0f6a5707ab8','--mount-point=/vendor_dlkm','--file-contexts='+str(O/'file-contexts'),O/'vendor_dlkm.img',dest)
  _,h,ds,_=parse(base/'vendor_dlkm.img');d=ds[0];assert len(ds)==1 and d.partition_name=='vendor_dlkm'
  prior_size=(base/'vendor_dlkm.img').stat().st_size;new_size=prior_size+1048576
  base_manifest=json.loads((base/'manifest.json').read_text());assert new_size-prior_size<=base_manifest['dynamic_group_free_bytes']
  run(sys.executable,R/'tools/avbtool.py','add_hashtree_footer','--image',O/'vendor_dlkm.img','--partition_size',new_size,'--partition_name','vendor_dlkm','--hash_algorithm',d.hash_algorithm,'--salt',d.salt.hex(),'--block_size',d.data_block_size,'--do_not_generate_fec','--algorithm','SHA256_RSA2048','--key',key,'--rollback_index',h.rollback_index,'--rollback_index_location',h.rollback_index_location,'--flags',h.flags,'--internal_release_string',h.release_string)
  run('mount','-t','erofs','-o','loop,ro',O/'vendor_dlkm.img',check);mounted.append(check);actual=inventory(check);assert actual==after
  _,_,newdescs,_=parse(O/'vendor_dlkm.img');roots={}
  for tag,root in [('existing-recovery',R/'kpm-comparison-20261116/control-no-kpm-v2/vbmeta.img')]:
   _,rh,ds,_=parse(root);ds=copy.deepcopy(ds);idx=[i for i,x in enumerate(ds) if isinstance(x,avbtool.AvbHashtreeDescriptor) and x.partition_name=='vendor_dlkm'];assert len(idx)==1;ds[idx[0]]=newdescs[0]
   blob=A._generate_vbmeta_blob(algorithm_name='SHA256_RSA2048',key_path=str(key),public_key_metadata_path=None,descriptors=ds,chain_partitions=None,rollback_index=rh.rollback_index,flags=rh.flags,rollback_index_location=rh.rollback_index_location,props=None,props_from_file=None,kernel_cmdlines=None,setup_rootfs_from_kernel=None,ht_desc_to_setup=None,include_descriptors_from_image=None,signing_helper=None,signing_helper_with_files=None,release_string=rh.release_string,append_to_release_string=None,required_libavb_version_minor=rh.required_libavb_version_minor)
   assert rh.flags==0 and len(blob)<=131072;out=O/('vbmeta-'+tag+'.img');out.write_bytes(blob+bytes(131072-len(blob)));roots[tag]=sha(out)
  (O/'expected-inventory.json').write_text(json.dumps(after,indent=2)+'\n')
  (O/'manifest.json').write_text(json.dumps({'status':'OFFLINE_CANDIDATE_NOT_DEVICE_TESTED_DO_NOT_FLASH','vendor_dlkm_sha256':sha(O/'vendor_dlkm.img'),'vendor_dlkm_size':(O/'vendor_dlkm.img').stat().st_size,'original_vendor_dlkm_size':prior_size,'required_dynamic_partition_growth_bytes':new_size-prior_size,'base_dynamic_group_free_bytes':base_manifest['dynamic_group_free_bytes'],'audio_machine_module_sha256':sha(audio),'camera_module_sha256':sha(camera),'goodix_module_sha256':sha(goodix),'camera_depends_on_synx_driver':True,'aw882xx_loads_before_machine':True,'stub_module_unchanged':True,'early_ramdisk_unchanged_and_verified':True,'signed_erofs_full_inventory_match':True,'vbmeta_sha256':roots,'user_data_modified':False,'device_tested':False},indent=2)+'\n')
  print('PASS_OFFLINE_IMAGE_ONLY_NOT_DEVICE_TESTED')
 finally:
  for m in reversed(mounted):run('umount',m)
