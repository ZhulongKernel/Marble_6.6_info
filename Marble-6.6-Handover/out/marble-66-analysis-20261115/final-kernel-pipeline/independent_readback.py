"""Independent read-only check of packaged kernel, modules and AVB descriptors."""
from pathlib import Path
import hashlib,json,subprocess,sys,tempfile
P=Path(__file__).resolve().parent; R=P.parent; C=R/'candidate-new-kernel-final'; B=R/'candidate-v7-combined-hal'
sys.path.insert(0,str(R/'tools')); import avbtool
from image_layout import boot_parts,vendor_parts,raw_cpio,parse_cpio
def sha(p):
 h=hashlib.sha256()
 with p.open('rb') as f:
  for x in iter(lambda:f.read(1024*1024),b''):h.update(x)
 return h.hexdigest()
def parse(p):
 img=avbtool.ImageHandler(str(p),read_only=True); ft,h,ds,_=avbtool.Avb()._parse_image(img)
 img.seek(ft.vbmeta_offset if ft else 0); blob=img.read(h.SIZE+h.authentication_data_block_size+h.auxiliary_data_block_size)
 key=blob[h.SIZE+h.authentication_data_block_size+h.public_key_offset:][:h.public_key_size]
 assert avbtool.verify_vbmeta_signature(h,blob),p
 return img,h,ds,key
def run(*a): subprocess.run([str(x) for x in a],check=True)
manifest=json.loads((C/'manifest.json').read_text()); inputs=json.loads((C/'input-gate.json').read_text())
assert json.loads((C/'FINAL-GATE.json').read_text())['device_runtime_accepted'] is False
for name,rec in manifest['images'].items():
 p=C/name; assert p.stat().st_size==rec['bytes'] and sha(p)==rec['sha256'],name
assert sha(C/'dtbo.img')==sha(B/'dtbo.img')
_,kernel,ramdisk=boot_parts((C/'boot.img').read_bytes()); assert hashlib.sha256(kernel).hexdigest()==inputs['image_sha256']
assert ramdisk==boot_parts((B/'boot.img').read_bytes())[2]
_,vr,dtb,table,bc=vendor_parts((C/'vendor_boot.img').read_bytes());_,_,bdt,bt,bbc=vendor_parts((B/'vendor_boot.img').read_bytes())
assert dtb==bdt and table[4:]==bt[4:] and bc==bbc
entries=parse_cpio(raw_cpio(vr)); early={Path(n).name:body for n,(_,body) in entries.items() if n.endswith('.ko')}
assert len(early)==86
for n,body in early.items(): assert hashlib.sha256(body).hexdigest()==inputs['modules'][n]['sha256'],n
with tempfile.TemporaryDirectory(prefix='independent-marble-') as td:
 m=Path(td);run('mount','-t','erofs','-o','loop,ro',C/'vendor_dlkm.img',m)
 try:
  mods={p.name:p for p in (m/'lib/modules').glob('*.ko')}; assert set(mods)==set(inputs['modules']) and len(mods)==441
  for n,p in mods.items(): assert sha(p)==inputs['modules'][n]['sha256'],n
 finally:run('umount',m)
seen=set(); verified=[]
def check(part,expected_key=None):
 assert part not in seen;seen.add(part); img,h,ds,key=parse(C/(part+'.img')); base,bh,bds,bkey=parse(B/(part+'.img'))
 assert key==bkey and (expected_key is None or key==expected_key) and h.flags==bh.flags==0
 assert h.rollback_index==bh.rollback_index and h.rollback_index_location==bh.rollback_index_location and len(ds)==len(bds)
 for d,old in zip(ds,bds):
  if isinstance(d,avbtool.AvbChainPartitionDescriptor):
   assert d.encode()==old.encode();check(d.partition_name,d.public_key)
  elif isinstance(d,(avbtool.AvbHashDescriptor,avbtool.AvbHashtreeDescriptor)):
   if part=='vbmeta' and d.partition_name in ('boot','vendor_boot','vendor_dlkm'):
    child,_,cd,_=parse(C/(d.partition_name+'.img'));assert len(cd)==1 and d.encode()==cd[0].encode();child._image.close()
   else:assert d.encode()==old.encode()
   assert d.verify(str(C),'.img',{},img,False),d.partition_name
   verified.append(d.partition_name)
  else:assert d.encode()==old.encode()
 img._image.close();base._image.close()
check('vbmeta');assert seen=={'vbmeta','vbmeta_system','recovery'}
out={'status':'PASS_INDEPENDENT_READBACK_NOT_DEVICE_ACCEPTANCE','all_manifest_image_sha256_checked':True,'KPM_Image_exact':True,'early86_and_late441_match_stage':True,'boot_ramdisk_DTB_bootconfig_and_default_DTBO_preserved':True,'AVB_signature_chain_and_payloads_verified':sorted(verified),'super_extent_revalidation':'separate build reader; not repeated','runtime_validation':False}
(C/'independent-readback.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2),flush=True)
