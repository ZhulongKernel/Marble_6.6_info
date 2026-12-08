from pathlib import Path
import hashlib,json,subprocess,sys
O=Path(__file__).resolve().parent;R=O.parent
sys.path[:0]=[str(R/'final-kernel-pipeline'),str(R/'tools'),str(O)]
from image_layout import boot_parts,raw_cpio,parse_cpio
import avbtool
src=O/'recovery66-tombstone-DIAGNOSTIC-DO-NOT-FLASH.img';candidate=O/'recovery66-display-usb-softdeps-DIAGNOSTIC-DO-NOT-FLASH.img'
def cp(p):
 _,k,r=boot_parts(p.read_bytes());return k,parse_cpio(raw_cpio(r))
ok,old=cp(src);nk,new=cp(candidate);assert ok==nk==b''
assert [n for n in old if old[n]!=new[n]]==['system/bin/recovery66-usb-modules.sh']
audit=json.loads((O/'display-usb-softdep-audit.json').read_text());order=audit['ordered'];assert len(order)==len(set(order))==56
inventory=json.loads((R/'candidate-new-kernel-final/dlkm-expected-inventory.json').read_text())
for n in order:assert hashlib.sha256(new['recovery66-usb/'+n][1]).hexdigest()==inventory['lib/modules/'+n]['sha256']
assert set(new)-set(old)=={'recovery66-usb/'+n for n in order if 'recovery66-usb/'+n not in old}
for group in ('pre_softdeps','experimental_device_order'):
 for n,deps in audit[group].items():
  for d in deps:assert order.index(d)<order.index(n)
subprocess.run(['bash','-n'],input=new['system/bin/recovery66-usb-modules.sh'][1],check=True)
A=avbtool.Avb();im=avbtool.ImageHandler(str(candidate),read_only=True);footer,h,ds,_=A._parse_image(im);im.seek(footer.vbmeta_offset);vb=im.read(h.SIZE+h.authentication_data_block_size+h.auxiliary_data_block_size);assert avbtool.verify_vbmeta_signature(h,vb)
desc=next(x for x in ds if isinstance(x,avbtool.AvbHashDescriptor));data=candidate.read_bytes();assert hashlib.new(desc.hash_algorithm,desc.salt+data[:desc.image_size]).digest()==desc.digest
root=O/'vbmeta-6.6-touch-usb-v2-NOT-TESTED.img';ri=avbtool.ImageHandler(str(root),read_only=True);_,rh,rd,_=A._parse_image(ri);ri.seek(0);blob=ri.read(rh.SIZE+rh.authentication_data_block_size+rh.auxiliary_data_block_size);assert avbtool.verify_vbmeta_signature(rh,blob)
chain=next(x for x in rd if isinstance(x,avbtool.AvbChainPartitionDescriptor) and x.partition_name=='recovery');assert chain.public_key==avbtool.RSAPublicKey(str(R/'candidate-v2-avb-lab/keys/lab.pem')).encode()
result={'status':'PASS_STATIC_OFFLINE_ONLY','image_sha256':hashlib.sha256(data).hexdigest(),'module_inventory_count':len(order),'hard_and_soft_order_checked':True,'script_syntax':True,'original_cpio_entries_unchanged_except_loader':True,'recovery_and_vbmeta_signature_chain':True,'device_probe_ui_usb_and_decryption':'UNVERIFIED'}
(O/'candidate-display-usb-softdeps-independent.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
