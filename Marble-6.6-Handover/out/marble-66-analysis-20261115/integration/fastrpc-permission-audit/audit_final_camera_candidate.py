#!/usr/bin/env python3
"""Independent actual signed camera derivative inspection; never mutate images."""
import argparse,ctypes,errno,hashlib,json,os,re,stat,sys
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
 r=Path(__file__).resolve().parents[2];base=r/'candidate-v7-backlight-fix';c=a.candidate.resolve();assert c.parent==r and c.name=='candidate-v7-backlight-camera-rpc'
 assert json.loads((c/'FINAL-GATE.json').read_text())['status']=='PASS_OFFLINE_RPC64_READY_FOR_PARENT_REVIEW_RUNTIME_UNVERIFIED'
 def backing(m):
  v=json.loads(os.popen('findmnt --json -T '+str(m)).read())['filesystems'][0];assert v['target']==str(m) and v['fstype']=='erofs' and 'ro' in v['options'].split(',')
  return Path(json.loads(os.popen('losetup -l -J '+v['source']).read())['loopdevices'][0]['back-file'])
 assert backing(a.old_mount).samefile(base/'vendor.img') and backing(a.new_mount).samefile(c/'vendor.img')
 old=inventory(a.old_mount);new=inventory(a.new_mount);assert len(old)==5123 and len(new)==5126
 added=sorted(set(new)-set(old));removed=sorted(set(old)-set(new));changed=sorted(k for k in old if old[k]!=new[k])
 want_added=sorted(['lib64/libmrpc_heap.so','lib64/vendor.qti.hardware.dsp-V1-ndk.so','lib64/android.hardware.common-V2-ndk.so'])
 want_changed=sorted(['lib64/libadsprpc.so','lib64/libcdsprpc.so','lib64/libsdsprpc.so','etc/selinux/vendor_file_contexts','etc/ueventd.rc'])
 assert added==want_added and changed==want_changed and removed==[],(added,changed,removed)
 for k in changed:
  x=dict(old[k]);y=dict(new[k]);x.pop('sha256');y.pop('sha256');assert x==y,('metadata changed',k)
 rpc=json.loads((r/'integration/camera-fastrpc-audit/prepared-rpc-manifest.json').read_text())
 for path,v in rpc['artifacts'].items():
  k=path.removeprefix('/vendor/');assert new[k]['sha256']==v['sha256'] and (a.new_mount/k).stat().st_size==v['size']
 for k in added:
  x=dict(new[k]);y=dict(old['lib64/libadsprpc.so']);x.pop('sha256');y.pop('sha256');assert x==y,(k,x,y)
 for k,f in [('etc/selinux/vendor_file_contexts','candidate-file-contexts.fragment'),('etc/ueventd.rc','candidate-ueventd.fragment')]:
  b=(a.old_mount/k).read_bytes();frag=(r/'integration/fastrpc-permission-audit'/f).read_bytes()
  assert (a.new_mount/k).read_bytes()==b.rstrip(b'\n')+b'\n\n# Exact RPC 6.6 compatibility mappings; original rules above retained.\n'+frag
 # Real libselinux checks final mounted text, not builder lookup output.
 lib=ctypes.CDLL('libselinux.so.1',use_errno=True)
 class Opt(ctypes.Structure):_fields_=[('type',ctypes.c_int),('value',ctypes.c_char_p)]
 lib.selabel_open.restype=ctypes.c_void_p;lib.selabel_open.argtypes=[ctypes.c_uint,ctypes.POINTER(Opt),ctypes.c_uint]
 lib.selabel_lookup_raw.argtypes=[ctypes.c_void_p,ctypes.POINTER(ctypes.c_char_p),ctypes.c_char_p,ctypes.c_int];lib.selabel_lookup_raw.restype=ctypes.c_int
 lib.freecon.argtypes=[ctypes.c_void_p];lib.selabel_close.argtypes=[ctypes.c_void_p]
 def opened(m):
  opts=(Opt*1)(Opt(3,os.fsencode(m/'etc/selinux/vendor_file_contexts')));h=lib.selabel_open(0,opts,1);assert h;return h
 def lookup(h,path,mode):
  con=ctypes.c_char_p();ret=lib.selabel_lookup_raw(h,ctypes.byref(con),path.encode(),mode)
  if ret<0:assert ctypes.get_errno()==errno.ENOENT;return None
  result=con.value.decode();lib.freecon(con);return result
 ho=opened(a.old_mount);hn=opened(a.new_mount);labels={}
 for k,v in old.items():
  path='/vendor'+('' if k=='.' else '/'+k);assert lookup(ho,path,v['mode'])==lookup(hn,path,v['mode']),path
 mapping=json.loads((r/'integration/fastrpc-permission-audit/candidate-permission-and-dsp-gate.json').read_text())
 for item in mapping['exact_node_mapping']:
  path=item['path'];label='u:object_r:'+item['type']+':s0';assert lookup(hn,path,stat.S_IFCHR|int(item['mode'],8))==label;labels[path]=label
 for path,label in mapping['exact_new_library_contexts'].items():assert lookup(hn,path,stat.S_IFREG|0o644)==label;labels[path]=label
 for path in ['/dev/adsprpc-smd','/dev/adsprpc-smd-secure']:assert lookup(ho,path,stat.S_IFCHR|0o644)==lookup(hn,path,stat.S_IFCHR|0o644)
 lib.selabel_close(ho);lib.selabel_close(hn)
 # Every untouched payload remains exact baseline immutable inode; full vendor tree hash checked below.
 sys.path.insert(0,str(r/'tools'));import avbtool
 A=avbtool.Avb()
 def parse(p):
  im=avbtool.ImageHandler(str(p),read_only=True);f,h,ds,_=A._parse_image(im);im.seek(f.vbmeta_offset if f else 0);blob=im.read(h.SIZE+h.authentication_data_block_size+h.auxiliary_data_block_size);ko=h.SIZE+h.authentication_data_block_size+h.public_key_offset
  return im,h,ds,blob,blob[ko:ko+h.public_key_size]
 oi,oh,od,ob,ok=parse(base/'vendor.img');ni,nh,nd,nb,nk=parse(c/'vendor.img');assert vars(oh)==vars(nh) and ok==nk and nh.flags==0 and len(nd)==len(od)==1 and avbtool.verify_vbmeta_signature(nh,nb)
 for attr in ['partition_name','hash_algorithm','salt','data_block_size','hash_block_size','dm_verity_version','flags','fec_num_roots']:assert getattr(nd[0],attr)==getattr(od[0],attr),attr
 nodes=[];seen=set();diffs=[]
 def visit(part,key=None,loc=None):
  assert part not in seen;seen.add(part);im,h,ds,blob,pub=parse(c/(part+'.img'));_,bh,bds,_,bkey=parse(base/(part+'.img'))
  assert vars(h)==vars(bh) and pub==bkey and (key is None or pub==key) and h.flags==0 and avbtool.verify_vbmeta_signature(h,blob) and len(ds)==len(bds)
  children=[]
  for d,bd in zip(ds,bds):
   if isinstance(d,avbtool.AvbChainPartitionDescriptor):assert d.encode()==bd.encode();children.append(d)
   elif d.encode()!=bd.encode():assert part=='vbmeta' and getattr(d,'partition_name',None)=='vendor' and d.encode()==nd[0].encode() and d.verify(str(c),'.img',{},im,False);diffs.append('vendor')
   elif hasattr(d,'partition_name'):assert (c/(d.partition_name+'.img')).samefile(base/(d.partition_name+'.img'))
  nodes.append({'partition':part,'flags':h.flags,'signature_valid':True,'key_sha256':hashlib.sha256(pub).hexdigest(),'rollback_index':h.rollback_index,'header_rollback_location':h.rollback_index_location,'parent_chain_rollback_location':loc})
  for d in children:visit(d.partition_name,d.public_key,d.rollback_index_location)
 visit('vbmeta');assert seen=={'vbmeta','recovery','vbmeta_system'} and diffs==['vendor']
 bm=json.loads((base/'manifest.json').read_text());images={}
 for name,value in bm['images'].items():
  p=c/name
  if name in ['vendor.img','vbmeta.img']:images[name]={'sha256':H(p),'bytes':p.stat().st_size,'check':'full independently recomputed hash'}
  else:assert p.samefile(base/name);images[name]={'sha256':value['sha256'],'bytes':p.stat().st_size,'check':'exact frozen baseline inode'}
 assert new['lib64/libsdmcore.so']['sha256']=='4d22ad51207b668088821c1ce1aa012d775b9a1cf8d98de6e8130aac2ba56b4b' and new['lib64/libmb_blfix.so']['sha256']=='418b94e82414929f5529059df278f018244b965ab8ee17655b8c01ae7ca3fd4f'
 report={'status':'INDEPENDENT_CAMERA_RPC_FINAL_OFFLINE_PASS_RUNTIME_PENDING','candidate':c.name,'actual_signed_image_RO_mounts_verified':True,'old_entries':len(old),'new_entries':len(new),'added':added,'modified':changed,'removed':removed,'all_old_inode_metadata_preserved':True,'all_other_content_and_metadata_unchanged':True,'new_dependencies_metadata_matches_original_RPC':True,'precise_final_contexts_actual_libselinux':labels,'all_original_vendor_and_old_device_contexts_unchanged':True,'exact_fragment_only_context_and_ueventd_changes':True,'brightness_fix_preserved':True,'original_touch_modules_Data_keymint_firmware_unchanged':True,'AVB':{'all_signatures_keys_flags_rollback_chain_descriptors_preserved':True,'root_only_vendor_payload_descriptor_changed':True,'full_vendor_hashtree_recomputed_pass':True,'nodes':nodes},'images':images,'runtime_limitations':rpc['formal_release_blockers'],'camera_fixed':False,'no_phone_access_by_reviewer':True}
 (c/'independent-camera-final-review.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({k:report[k] for k in ['status','old_entries','new_entries','added','modified','AVB']},indent=2))
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--candidate',type=Path,required=True);p.add_argument('--old-mount',type=Path,required=True);p.add_argument('--new-mount',type=Path,required=True);audit(p.parse_args())