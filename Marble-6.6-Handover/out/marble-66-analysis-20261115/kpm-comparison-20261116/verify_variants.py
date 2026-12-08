"""Independent artifact, signature, control isolation and PE-loader simulation."""
from pathlib import Path
import hashlib,json,struct,sys
O=Path(__file__).resolve().parent;R=O.parent;BASE=R/'candidate-new-kernel-final';sys.path[:0]=[str(R/'tools'),str(R/'final-kernel-pipeline')]
import avbtool
from image_layout import boot_parts
A=avbtool.Avb()
def h(b):return hashlib.sha256(b).hexdigest()
def filehash(p):
 with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def parse(p):
 im=avbtool.ImageHandler(str(p),read_only=True);ft,hdr,ds,_=A._parse_image(im);im.seek(ft.vbmeta_offset if ft else 0);blob=im.read(hdr.SIZE+hdr.authentication_data_block_size+hdr.auxiliary_data_block_size);start=hdr.SIZE+hdr.authentication_data_block_size+hdr.public_key_offset;key=blob[start:start+hdr.public_key_size]
 assert avbtool.verify_vbmeta_signature(hdr,blob);return im,hdr,ds,key
bm=json.loads((BASE/'manifest.json').read_text());assert json.loads((BASE/'independent-readback.json').read_text())['status'].startswith('PASS_')
for n in ['vendor_boot.img','vendor_dlkm.img','vendor.img','dtbo.img','vbmeta_system.img']:
 assert filehash(BASE/n)==bm['images'][n]['sha256'],n
_,basekernel,br=boot_parts((BASE/'boot.img').read_bytes())
baseim,bh,bd,bkey=parse(BASE/'vbmeta.img');baseim._image.close()
signed={};kernels={}
for name in ['control-no-kpm-v2','kpm-pe-corrected-v2']:
 d=O/name;meta=json.loads((d/'variant.json').read_text());_,k,ram=boot_parts((d/'boot.img').read_bytes());assert h(k)==meta['kernel_sha256'] and ram==br;kernels[name]=k
 root,rh,rd,rkey=parse(d/'vbmeta.img');boot,kh,kd,kkey=parse(d/'boot.img');parent,pbh,pbd,pkey=parse(BASE/'boot.img')
 assert rkey==bkey and kkey==pkey and rh.flags==bh.flags==0 and rh.rollback_index==bh.rollback_index and len(rd)==len(bd)
 for x,y in zip(rd,bd):
  if isinstance(x,avbtool.AvbHashDescriptor) and x.partition_name=='boot':assert x.encode()==kd[0].encode()
  else:assert x.encode()==y.encode()
 assert kd[0].verify(str(d),'.img',{},boot,False)
 for im in [root,boot,parent]:im._image.close()
 signed[name]={'boot_sha256':filehash(d/'boot.img'),'vbmeta_sha256':filehash(d/'vbmeta.img'),'kernel_sha256':h(k),'boot_descriptor_and_signature_pass':True}
raw=kernels['control-no-kpm-v2'];fixed=kernels['kpm-pe-corrected-v2'];assert h(raw)=='c8b4d097c9271ad9ece374a29942fe19e1b21dadee38ca2008c0f3f7ffffbfc0'
assert len(fixed)>=len(basekernel) and not any(fixed[len(basekernel):]);changed=[i for i,(a,b) in enumerate(zip(basekernel,fixed)) if a!=b]
pe=struct.unpack_from('<I',fixed,60)[0];opt=pe+24;section=opt+struct.unpack_from('<H',fixed,pe+20)[0]+40
allowed=set(range(opt+56,opt+60))|set(range(section+8,section+12))|set(range(section+16,section+20))|set(range(section+36,section+40));assert set(changed)<=allowed and changed
def mapped_entry(k):
 pe=struct.unpack_from('<I',k,60)[0];op=pe+24;count=struct.unpack_from('<H',k,pe+6)[0];sec=op+struct.unpack_from('<H',k,pe+20)[0];size=struct.unpack_from('<I',k,op+56)[0];memory=bytearray(size)
 hs=struct.unpack_from('<I',k,op+60)[0];memory[:hs]=k[:hs]
 for i in range(count):
  off=sec+i*40;vs,va,rs,ro=struct.unpack_from('<IIII',k,off+8);assert va+max(vs,rs)<=size and ro+rs<=len(k);memory[va:va+rs]=k[ro:ro+rs]
 ins=struct.unpack_from('<I',k,4)[0];assert ins>>26==5;imm=ins&0x3ffffff;imm=imm-(1<<26) if imm&(1<<25) else imm;target=4+imm*4
 return target,bytes(memory[target:target+16]),bytes(k[target:target+16])
ot,om,of=mapped_entry(basekernel);nt,nm,nf=mapped_entry(fixed);assert ot==nt and om==bytes(16) and nm==nf and nf!=bytes(16)
report={'status':'PASS_OFFLINE_ONLY_NOT_READY_FOR_DEVICE','variants':signed,'same_441_modules_vendor_boot_vendor_dtbo_avb_chain':True,'PE_control_changes_limited_to_recorded_fields':True,'synthetic_PE_loader':{'target_offset':hex(nt),'before_mapped':om.hex(),'after_mapped':nm.hex(),'file_target_bytes':nf.hex(),'scope':'section copy and zero-fill only; no EFI stub, firmware, instruction execution or boot tested'},'security_tradeoff':'PE .data writable+executable in corrected variant','runtime_and_bootloader_behavior':'unknown'}
(O/'offline-verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
