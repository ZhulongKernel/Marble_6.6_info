from pathlib import Path
import copy,hashlib,json,os,stat,struct,subprocess,sys
O=Path(__file__).resolve().parent; R=O.parent
sys.path[:0]=[str(R/'final-kernel-pipeline'),str(R/'tools')]
from image_layout import boot_parts,raw_cpio,parse_cpio,make_cpio,pad,u32
import avbtool
from usb_recovery_fix import apply as fix_usb
A=avbtool.Avb();key=R/'candidate-v2-avb-lab/keys/lab.pem'
orig=R/'stable-20261116-brightness-camera/original/recovery_a_REFERENCE_ONLY.img'
source=orig.read_bytes();assert hashlib.sha256(source).hexdigest()=='5af2485e67ac04310b1f285571509b1adc8af082524cfe9652747a4ac17c0724'
h,k,ram=boot_parts(source);assert not k
before=parse_cpio(raw_cpio(ram));after=copy.deepcopy(before)
path='system/bin/beforemodules.sh';old=after[path][1];assert old.endswith(b'\nexit 0\n')
fallback=(O/'touch-fallback.sh').read_bytes();after[path]=(after[path][0],old[:-len(b'exit 0\n')]+fallback+b'\nexit 0\n')
generic='system/etc/init/hw/init.rc';usb='init.recovery.usb.rc'
ng,nu=fix_usb(after[generic][1].decode(),after[usb][1].decode())
after[generic]=(after[generic][0],ng.encode());after[usb]=(after[usb][0],nu.encode())
release='6.6.144-4k-g225ffe72c6f3-dirty'
stage=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441');moddir=stage/'lib/modules'/release
gate=json.loads((stage/'signed-module-gate.json').read_text());assert gate['kernel_release']==release and gate['trust']['compiled_trust_list_exact_match']
gatehash={x['name']:x['signed_sha256'] for x in gate['modules']};inventory=json.loads((R/'candidate-new-kernel-final/dlkm-expected-inventory.json').read_text())
names=['hwid','panel_event_notifier','xiaomi_touch','fts_touch_spi'];deps={}
for line in (moddir/'modules.dep').read_text().splitlines():
 name,items=line.split(':',1);deps[name]=items.split()
assert all(set(deps[n+'.ko']) <= {x+'.ko' for x in names} for n in names)
assert names.index('panel_event_notifier') < names.index('xiaomi_touch') < names.index('fts_touch_spi')
fields_template=after[path][0];newmods={}
for i,n in enumerate(names):
 data=(moddir/(n+'.ko')).read_bytes();sha=hashlib.sha256(data).hexdigest()
 assert sha==gatehash[n+'.ko']==inventory['lib/modules/'+n+'.ko']['sha256']
 assert ('vermagic='+release).encode() in data and b'~Module signature appended~\n' in data
 fields=list(fields_template);fields[0]=max(x[0][0] for x in after.values())+i+1;fields[1]=stat.S_IFREG|0o644;fields[2]=fields[3]=0;fields[4]=1
 after['recovery_66_'+n+'.ko']=(fields,data);newmods[n]=sha
raw=make_cpio(after);assert set(parse_cpio(raw))==set(after)
compressed=subprocess.check_output(['lz4','-l','-9','-c'],input=raw);assert raw_cpio(compressed)==raw
head=bytearray(h);struct.pack_into('<I',head,12,len(compressed));image=bytes(head)+pad(compressed)
output=O/'recovery-6.6-touch-usb-v2-NOT-TESTED.img'
assert not output.exists();output.write_bytes(image)
oldim=avbtool.ImageHandler(str(orig),read_only=True);foot,oh,ods,_=A._parse_image(oldim)
props=[d for d in ods if isinstance(d,avbtool.AvbPropertyDescriptor)]
hd=[d for d in ods if isinstance(d,avbtool.AvbHashDescriptor)];assert len(hd)==1 and hd[0].partition_name=='recovery'
cmd=[sys.executable,str(R/'tools/avbtool.py'),'add_hash_footer','--image',str(output),'--partition_size',str(len(source)),'--partition_name','recovery','--hash_algorithm',hd[0].hash_algorithm,'--salt',hd[0].salt.hex(),'--algorithm','SHA256_RSA2048','--key',str(key),'--rollback_index',str(oh.rollback_index),'--rollback_index_location',str(oh.rollback_index_location),'--flags',str(oh.flags)]
for p in props:cmd.extend(['--prop',p.key+':'+p.value.decode('utf-8')])
subprocess.run(cmd,check=True)
assert output.stat().st_size==len(source)
newh,newk,newram=boot_parts(output.read_bytes());assert not newk and parse_cpio(raw_cpio(newram))==parse_cpio(raw)
nim=avbtool.ImageHandler(str(output),read_only=True);nf,nh,nds,_=A._parse_image(nim)
nim.seek(nf.vbmeta_offset);blob=nim.read(nh.SIZE+nh.authentication_data_block_size+nh.auxiliary_data_block_size)
assert avbtool.verify_vbmeta_signature(nh,blob)
newdesc=next(d for d in nds if isinstance(d,avbtool.AvbHashDescriptor))
assert newdesc.partition_name=='recovery' and newdesc.image_size==len(image)
assert hashlib.new(newdesc.hash_algorithm,newdesc.salt+image).digest()==newdesc.digest
assert [(p.key,p.value) for p in nds if isinstance(p,avbtool.AvbPropertyDescriptor)]==[(p.key,p.value) for p in props]
pub=avbtool.RSAPublicKey(str(key)).encode();roots={}
for tag,base in [('6.6',R/'kpm-comparison-20261116/control-no-kpm-v2/vbmeta.img'),('5.10',R/'stable-20261116-brightness-camera/original/vbmeta_a.img')]:
 bi=avbtool.ImageHandler(str(base),read_only=True);_,rh,rds,_=A._parse_image(bi)
 assert rh.flags==(0 if tag=='6.6' else 3), (tag,rh.flags)
 ds=copy.deepcopy(rds);changes=[d for d in ds if isinstance(d,avbtool.AvbChainPartitionDescriptor) and d.partition_name=='recovery'];assert len(changes)==1 and changes[0].rollback_index_location==1
 changes[0].public_key=pub
 blob=A._generate_vbmeta_blob(algorithm_name='SHA256_RSA2048',key_path=str(key),public_key_metadata_path=None,descriptors=ds,chain_partitions=None,rollback_index=rh.rollback_index,flags=rh.flags,rollback_index_location=rh.rollback_index_location,props=None,props_from_file=None,kernel_cmdlines=None,setup_rootfs_from_kernel=None,ht_desc_to_setup=None,include_descriptors_from_image=None,signing_helper=None,signing_helper_with_files=None,release_string=rh.release_string,append_to_release_string=None,required_libavb_version_minor=rh.required_libavb_version_minor)
 out=O/('vbmeta-'+tag+'-touch-usb-v2-NOT-TESTED.img');assert not out.exists() and len(blob)<=131072;out.write_bytes(blob+bytes(131072-len(blob)))
 oi=avbtool.ImageHandler(str(out),read_only=True);_,hh,nd,_=A._parse_image(oi);oi.seek(0);vb=oi.read(hh.SIZE+hh.authentication_data_block_size+hh.auxiliary_data_block_size);assert avbtool.verify_vbmeta_signature(hh,vb)
 assert len(nd)==len(rds)
 for a,b in zip(nd,rds):
  if isinstance(a,avbtool.AvbChainPartitionDescriptor) and a.partition_name=='recovery':assert a.public_key==pub and a.rollback_index_location==b.rollback_index_location
  else:assert a.encode()==b.encode()
 roots[tag]={'sha256':hashlib.sha256(out.read_bytes()).hexdigest(),'base_sha256':hashlib.sha256(base.read_bytes()).hexdigest(),'only_recovery_key_descriptor_changed':True,'flags_unchanged':rh.flags}
result={'status':'OFFLINE_CANDIDATE_DO_NOT_FLASH','recovery_sha256':hashlib.sha256(output.read_bytes()).hexdigest(),'recovery_bytes':output.stat().st_size,'original_sha256':hashlib.sha256(source).hexdigest(),'embedded_kernel_bytes':0,'module_sha256':newmods,'all_modules_match_signed_441_and_actual_dlkm':True,'modified_original_cpio_entries':[path,generic,usb],'recovery_signature_valid':True,'paired_vbmeta':roots,'runtime_validation':False,'note':'Physical boot/recovery/DTB/crypto behavior not verified; recovery key changed to local lab key.'}
(O/'candidate-verification-v2.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
