"""Verify actual new partitions and complete AVB chain before super construction."""
from pathlib import Path
import argparse,hashlib,json,os,sys
O=Path(__file__).resolve().parent;R=O.parent;B=R/'candidate-v7-combined-hal';sys.path.insert(0,str(R/'tools'));import avbtool
from gate_inputs import sha
A=avbtool.Avb()
def parse(p):
 im=avbtool.ImageHandler(str(p),read_only=True);footer,h,ds,_=A._parse_image(im);im.seek(footer.vbmeta_offset if footer else 0);blob=im.read(h.SIZE+h.authentication_data_block_size+h.auxiliary_data_block_size);start=h.SIZE+h.authentication_data_block_size+h.public_key_offset;key=blob[start:start+h.public_key_size];return im,h,ds,blob,key
def diagnostic_metadata(base_name,dtbo_sha):
 diagnostic=base_name=='candidate-v7-combined-dt-diagnostic'
 return {'selected':diagnostic,'experimental':diagnostic,'explicit_final_confirmation_required':True,'sha256':dtbo_sha,'recovery_point':'candidate-v7-combined-hal/dtbo.img','risks':['prior console records may be lost','RAM persistence and firmware old-console assumptions unverified','not a verified sleep-death repair'] if diagnostic else []}
def verify(out,base_name):
 global B
 B=R/base_name
 anchor=json.loads((R/'candidate-v7-combined-hal/manifest.json').read_text())
 bm=json.loads((B/'manifest.json').read_text());bm['dynamic_group_max']=anchor['dynamic_group_max'];bm['avb_chain_verification']=anchor['avb_chain_verification'];inputs=json.loads((out/'input-gate.json').read_text());assert inputs['module_count']==441
 changed={'boot.img','vendor_boot.img','vendor_dlkm.img','vbmeta.img'};images={}
 for name,old in bm['images'].items():
  p=out/name;assert p.is_file();entry={'bytes':p.stat().st_size,'sha256':sha(p)};images[name]=entry
  if name not in changed:assert os.path.samefile(p,B/name) and entry==old,name
 for part in ['boot','vendor_boot','vendor_dlkm']:
  im,h,ds,blob,key=parse(out/(part+'.img'));base,bh,bds,bblob,bkey=parse(B/(part+'.img'))
  assert vars(h)==vars(bh) and key==bkey and avbtool.verify_vbmeta_signature(h,blob) and len(ds)==len(bds)==1
  assert h.flags==0 and ds[0].partition_name==part and ds[0].verify(str(out),'.img',{},im,False)
  im._image.close();base._image.close()
 nodes=[];payloads=[];changes=[];seen=set()
 def visit(part,key,loc=None):
  assert part not in seen;seen.add(part);im,h,ds,blob,pub=parse(out/(part+'.img'));base,bh,bds,_,bkey=parse(B/(part+'.img'))
  assert key==pub==bkey and vars(h)==vars(bh) and h.flags==0 and avbtool.verify_vbmeta_signature(h,blob) and len(ds)==len(bds)
  nodes.append({'partition':part,'flags':h.flags,'rollback_index':h.rollback_index,'parent_rollback_location':loc,'public_key_sha256':hashlib.sha256(pub).hexdigest(),'signature_valid':True})
  for d,old in zip(ds,bds):
   if d.encode()!=old.encode():
    assert part=='vbmeta' and isinstance(d,(avbtool.AvbHashDescriptor,avbtool.AvbHashtreeDescriptor)) and d.partition_name in ['boot','vendor_boot','vendor_dlkm']
    target,_,tdds,_,_=parse(out/(d.partition_name+'.img'));assert len(tdds)==1 and tdds[0].encode()==d.encode();target._image.close();changes.append(d.partition_name)
   if isinstance(d,avbtool.AvbChainPartitionDescriptor):visit(d.partition_name,d.public_key,d.rollback_index_location)
   elif isinstance(d,(avbtool.AvbHashDescriptor,avbtool.AvbHashtreeDescriptor)):
    assert d.verify(str(out),'.img',{},im,False);payloads.append({'source':part,'partition':d.partition_name,'verified':True})
  im._image.close();base._image.close()
 root,_,_,_,key=parse(out/'vbmeta.img');root._image.close()
 basekey=next(n['key_sha256'] for n in bm['avb_chain_verification']['nodes'] if n['partition']=='vbmeta');assert hashlib.sha256(key).hexdigest()==basekey
 visit('vbmeta',key);assert seen=={'vbmeta','recovery','vbmeta_system'} and sorted(changes)==['boot','vendor_boot','vendor_dlkm']
 for name in ['filesystem-verification.json','boot-ramdisk-verification.json','module-load-gate.json']:assert json.loads((out/name).read_text())['status']=='PASS'
 names=['odm','product','system','system_ext','vendor','vendor_dlkm','mi_ext'];used=sum(images[n+'.img']['bytes'] for n in names);assert used<=bm['dynamic_group_max']
 # Physical boot/vendor_boot capacities are captured device capacities, not guesses.
 caps=json.loads((R/'candidate-v7-module-loader/device-binding-verification.json').read_text())['physical_partition_fits']
 for part in ['boot','vendor_boot','dtbo','recovery','vbmeta','vbmeta_system']:assert images[part+'.img']['bytes']<=caps[part]['captured_physical_capacity_bytes']
 manifest={'status':'OFFLINE_NEW_KERNEL_PARTITIONS_PASS_SUPER_AND_INDEPENDENT_REVIEW_PENDING','base':B.name,'images':images,'kernel_release':inputs['kernel_release'],'new_main_kernel_integrated':True,'all_441_modules_new_and_signed':True,'no_system_dlkm_partition_in_device_layout':True,'dynamic_group_max':bm['dynamic_group_max'],'dynamic_group_candidate_bytes':used,'dynamic_group_free_bytes':bm['dynamic_group_max']-used,'avb_chain_verification':{'status':'PASS','nodes':nodes,'all_payload_descriptors':payloads,'only_changed_root_descriptors':changes,'all_chain_keys_rollback_flags_preserved':True},'preserved':['CE wrappedkey and all Data/fstab payload/metadata','Recovery and DTBO','combined vendor HAL/brightness/citsensor/SELinux image byte-for-byte','all immutable OS images'],'runtime_limitations':['No device test yet','Stock CE unlock and normal OEM Fastboot recovery remain device acceptance gates','SukiSU/SuSFS/KPM runtime unaccepted','Full camera DSP/IR/NFC and suspend/resume unaccepted'],'phone_access_by_builder':False}
 manifest['fastbootd_compatibility']='Captured actual LP geometry/7 logical partitions only; live deployment unvalidated'
 manifest['preserved'][1]='Recovery and explicitly selected-base DTBO'
 manifest['diagnostic_dtbo']=diagnostic_metadata(base_name,images['dtbo.img']['sha256'])
 manifest['runtime_limitations']+=['smcinvoke old ABI remains unresolved; no TEE compatibility repair claimed','System NFC copy is still failing/unrepaired; no full-hardware completion claimed']
 (out/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n');print('NEW_KERNEL_PARTITIONS_FULL_AVB_IMMUTABLE_OS_SPACE_PHYSICAL_CAPACITY_PASS',flush=True)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--candidate',required=True,type=Path);p.add_argument('--base',choices=['candidate-v7-combined-hal','candidate-v7-combined-dt-diagnostic'],default='candidate-v7-combined-hal');a=p.parse_args();verify(a.candidate,a.base)
