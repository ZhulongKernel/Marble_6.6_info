#!/usr/bin/env python3
"""Independent final EROFS and AVB review. Read-only mounts supplied by builder."""
import argparse,hashlib,json,os,struct,sys
from pathlib import Path
H=lambda p:hashlib.file_digest(p.open('rb'),'sha256').hexdigest()
def inventory(root):
 out={}
 for p in [root]+sorted(root.rglob('*')):
  s=p.lstat();e={'mode':s.st_mode,'uid':s.st_uid,'gid':s.st_gid,'mtime_ns':s.st_mtime_ns,'nlink':s.st_nlink,'rdev':s.st_rdev,'xattrs':{k:os.getxattr(p,k,follow_symlinks=False).hex() for k in os.listxattr(p,follow_symlinks=False)}}
  if p.is_symlink():e['link']=os.readlink(p)
  elif p.is_file():e['sha256']=H(p)
  out[str(p.relative_to(root))]=e
 return out
def audit(a):
 r=Path(__file__).resolve().parents[2];sys.path.insert(0,str(r/'tools'));import avbtool
 base=r/'candidate-v7-backlight-camera-rpc';candidate=a.candidate.resolve()
 assert candidate!=base and candidate.parent==r
 # Verify supplied mount really comes from final candidate's signed image.
 def mount_source(m):
  b=json.loads(os.popen('findmnt --json -T '+str(m)).read())['filesystems'][0];assert b['target']==str(m) and b['fstype']=='erofs' and 'ro' in b['options'].split(',');return b['source']
 def backing(m):
  source=mount_source(m);data=json.loads(os.popen('losetup -l -J '+source).read());return Path(data['loopdevices'][0]['back-file'])
 assert backing(a.new_mount).samefile(candidate/'vendor.img')
 assert backing(a.old_mount).samefile(base/'vendor.img')
 old=inventory(a.old_mount);new=inventory(a.new_mount)
 assert len(old)==5126 and len(new)==5126,(len(old),len(new))
 added=sorted(set(new)-set(old));removed=sorted(set(old)-set(new));changed=sorted(k for k in old if old[k]!=new[k])
 path='lib64/hw/vendor.xiaomi.sensor.citsensorservice@2.0-impl.so'
 assert added==[] and removed==[] and changed==[path],(added,removed,changed)
 x=dict(old[path]);y=dict(new[path]);x.pop('sha256');y.pop('sha256');assert x==y
 assert old[path]['sha256']=='186d5f610b9eb996242151b28f21c64d14b5452bd513fe57df019ae184a66577'
 assert new[path]['sha256']=='8ba31fca353b3679193428620f76da56289e741f79f1dedb5fe240dcaba6a34e'
 assert new['lib64/libmb_blfix.so']['sha256']=='418b94e82414929f5529059df278f018244b965ab8ee17655b8c01ae7ca3fd4f'
 A=avbtool.Avb()
 def parse(p):
  im=avbtool.ImageHandler(str(p),read_only=True);f,h,ds,_=A._parse_image(im);im.seek(f.vbmeta_offset if f else 0);blob=im.read(h.SIZE+h.authentication_data_block_size+h.auxiliary_data_block_size);ko=h.SIZE+h.authentication_data_block_size+h.public_key_offset
  return im,h,ds,blob,blob[ko:ko+h.public_key_size]
 oi,oh,od,ob,ok=parse(base/'vendor.img');ni,nh,nd,nb,nk=parse(candidate/'vendor.img');assert vars(oh)==vars(nh) and ok==nk and nh.flags==0 and len(nd)==len(od)==1
 assert avbtool.verify_vbmeta_signature(nh,nb)
 for attr in ['partition_name','hash_algorithm','salt','data_block_size','hash_block_size','dm_verity_version','flags','fec_num_roots']:assert getattr(nd[0],attr)==getattr(od[0],attr),attr
 nodes=[];seen=set();diffs=[];unchanged=[]
 def visit(part,wantkey=None,loc=None):
  assert part not in seen;seen.add(part);im,h,ds,blob,key=parse(candidate/(part+'.img'));_,bh,bds,_,bkey=parse(base/(part+'.img'))
  assert vars(h)==vars(bh) and key==bkey and (wantkey is None or key==wantkey) and h.flags==0 and avbtool.verify_vbmeta_signature(h,blob)
  assert len(ds)==len(bds);children=[]
  for d,bd in zip(ds,bds):
   if isinstance(d,avbtool.AvbChainPartitionDescriptor):assert d.encode()==bd.encode();children.append(d)
   elif d.encode()!=bd.encode():
    assert part=='vbmeta' and getattr(d,'partition_name',None)=='vendor' and d.encode()==nd[0].encode()
    assert d.verify(str(candidate),'.img',{},im,False);diffs.append('vendor')
   elif hasattr(d,'partition_name'):
    assert (candidate/(d.partition_name+'.img')).samefile(base/(d.partition_name+'.img'));unchanged.append(d.partition_name)
  nodes.append({'partition':part,'flags':h.flags,'key_sha256':hashlib.sha256(key).hexdigest(),'rollback_index':h.rollback_index,'header_rollback_location':h.rollback_index_location,'parent_chain_rollback_location':loc,'signature_valid':True})
  for d in children:visit(d.partition_name,d.public_key,d.rollback_index_location)
 visit('vbmeta');assert seen=={'vbmeta','recovery','vbmeta_system'} and diffs==['vendor']
 bm=json.loads((base/'manifest.json').read_text());images={}
 for name,value in bm['images'].items():
  p=candidate/name
  if name in ['vendor.img','vbmeta.img']:images[name]={'sha256':H(p),'bytes':p.stat().st_size,'check':'new full hash'}
  else:assert p.samefile(base/name);images[name]={'sha256':value['sha256'],'bytes':p.stat().st_size,'check':'exact immutable verified base inode retained'}
 report={'status':'INDEPENDENT_CITSENSOR_SIGNED_IMAGE_PASS_RUNTIME_PENDING','candidate':candidate.name,'old_entries':len(old),'new_entries':len(new),'added':added,'modified':changed,'removed':removed,'all_other_content_metadata_xattrs_identical':True,'guard_sha256':new[path]['sha256'],'AVB':{'all_signatures_valid':True,'all_keys_flags_rollback_chain_descriptor_bytes_identical_to_base':True,'changed_root_payload_descriptors':diffs,'nodes':nodes},'images':images,'runtime':'NOT TESTED','limitations':'does not fix underlying missing display event or prove cause of sleep death'}
 (candidate/'independent-citsensor-review.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({k:report[k] for k in ['status','old_entries','new_entries','added','modified','AVB']},indent=2))
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--candidate',type=Path,required=True);p.add_argument('--old-mount',type=Path,required=True);p.add_argument('--new-mount',type=Path,required=True);a=p.parse_args();audit(a)
