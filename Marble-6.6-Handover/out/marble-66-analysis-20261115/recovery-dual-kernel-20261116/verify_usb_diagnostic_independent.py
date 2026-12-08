from pathlib import Path
import hashlib,json,subprocess,sys
O=Path(__file__).resolve().parent; R=O.parent
sys.path[:0]=[str(R/'final-kernel-pipeline'),str(R/'tools')]
from image_layout import boot_parts,raw_cpio,parse_cpio
import avbtool
A=avbtool.Avb()
img=O/'recovery66-usb-crash-DIAGNOSTIC-DO-NOT-FLASH.img'
base=O/'recovery-6.6-touch-usb-v2-NOT-TESTED.img'
def cpio(p):
 h,k,ram=boot_parts(p.read_bytes());return h,k,parse_cpio(raw_cpio(ram))
h,k,new=cpio(img);bh,bk,old=cpio(base)
assert k==bk==b''
changed=[n for n in old if new.get(n)!=old[n]]
assert set(changed)=={'system/bin/beforemodules.sh','system/etc/init/hw/init.rc'},changed
audit=json.loads((O/'usb-early-audit.json').read_text());names=audit['closure_topological']
added=set(new)-set(old)
expected={'recovery66-usb','system/bin/recovery66-usb-modules.sh','system/bin/recovery66-crash-capture.sh'}|{'recovery66-usb/'+n for n in names}
assert added==expected and set(old)<=set(new)
inventory=json.loads((R/'candidate-new-kernel-final/dlkm-expected-inventory.json').read_text())
for n in names:assert hashlib.sha256(new['recovery66-usb/'+n][1]).hexdigest()==inventory['lib/modules/'+n]['sha256']
for n in ('system/bin/recovery66-usb-modules.sh','system/bin/recovery66-crash-capture.sh'):
 assert new[n][0][1]&0o777==0o755
 subprocess.run(['bash','-n'],input=new[n][1],check=True)
sh=new['system/bin/beforemodules.sh'][1].decode();assert sh.index('recovery66-usb-modules.sh')<sh.rindex('exit 0')
assert b'/data/' not in new['system/bin/recovery66-crash-capture.sh'][1] and b'/metadata/' not in new['system/bin/recovery66-crash-capture.sh'][1]
im=avbtool.ImageHandler(str(img),read_only=True);foot,hh,ds,_=A._parse_image(im)
im.seek(foot.vbmeta_offset);vb=im.read(hh.SIZE+hh.authentication_data_block_size+hh.auxiliary_data_block_size)
assert avbtool.verify_vbmeta_signature(hh,vb)
desc=next(d for d in ds if isinstance(d,avbtool.AvbHashDescriptor)); data=img.read_bytes()
assert desc.partition_name=='recovery' and hashlib.new(desc.hash_algorithm,desc.salt+data[:desc.image_size]).digest()==desc.digest
root=O/'vbmeta-6.6-touch-usb-v2-NOT-TESTED.img';ri=avbtool.ImageHandler(str(root),read_only=True);_,rh,rd,_=A._parse_image(ri)
ri.seek(0);blob=ri.read(rh.SIZE+rh.authentication_data_block_size+rh.auxiliary_data_block_size);assert avbtool.verify_vbmeta_signature(rh,blob)
chain=next(d for d in rd if isinstance(d,avbtool.AvbChainPartitionDescriptor) and d.partition_name=='recovery')
assert chain.public_key==avbtool.RSAPublicKey(str(R/'candidate-v2-avb-lab/keys/lab.pem')).encode()
result={'status':'PASS_INDEPENDENT_OFFLINE_CONTENT_CHECKS_ONLY','sha256':hashlib.sha256(data).hexdigest(),'changed_baseline_entries':changed,'added_entry_count':len(added),'module_count':len(names),'module_hash_inventory_matches':True,'scripts_syntax_bash_n':True,'recovery_signature_and_hash_valid':True,'paired_root_signature_and_chain_key_valid':True,'kernel_bytes':len(k),'runtime_and_crash_root_cause':'NOT VERIFIED'}
(O/'candidate-usb-diagnostic-independent.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2))
