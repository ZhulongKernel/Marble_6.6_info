from pathlib import Path
import hashlib,json,subprocess,sys
O=Path(__file__).resolve().parent;R=O.parent
sys.path[:0]=[str(R/'final-kernel-pipeline'),str(R/'tools')]
from image_layout import boot_parts,raw_cpio,parse_cpio
import avbtool
from recovery_tombstone_diagnostic import patch_tombstoned
source=O/'recovery66-usb-crash-DIAGNOSTIC-DO-NOT-FLASH.img';image=O/'recovery66-tombstone-DIAGNOSTIC-DO-NOT-FLASH.img'
def contents(p):
 _,k,r=boot_parts(p.read_bytes());return k,parse_cpio(raw_cpio(r))
oldk,old=contents(source);newk,new=contents(image);assert oldk==newk==b''
changed=[p for p in old if old[p]!=new[p]]
assert set(changed)=={'system/bin/recovery66-crash-capture.sh','system/etc/init/hw/init.rc'}
assert set(new)-set(old)=={'system/bin/tombstoned'} and set(old)<=set(new)
binary=new['system/bin/tombstoned'][1];assert binary==patch_tombstoned((O/'diagnostics-offline/stock-system').read_bytes())
assert new['system/bin/tombstoned'][0][1]&0o777==0o755
subprocess.run(['bash','-n'],input=new['system/bin/recovery66-crash-capture.sh'][1],check=True)
rc=new['system/etc/init/hw/init.rc'][1].decode();assert rc.index('mount tmpfs tmpfs /tmp')<rc.index('start tombstoned')
assert 'on property:init.svc.recovery=restarting' in rc
A=avbtool.Avb();im=avbtool.ImageHandler(str(image),read_only=True);footer,h,ds,_=A._parse_image(im)
im.seek(footer.vbmeta_offset);vb=im.read(h.SIZE+h.authentication_data_block_size+h.auxiliary_data_block_size);assert avbtool.verify_vbmeta_signature(h,vb)
desc=next(x for x in ds if isinstance(x,avbtool.AvbHashDescriptor));data=image.read_bytes()
assert desc.partition_name=='recovery' and hashlib.new(desc.hash_algorithm,desc.salt+data[:desc.image_size]).digest()==desc.digest
v=O/'vbmeta-6.6-touch-usb-v2-NOT-TESTED.img';root=avbtool.ImageHandler(str(v),read_only=True);_,rh,rd,_=A._parse_image(root)
root.seek(0);blob=root.read(rh.SIZE+rh.authentication_data_block_size+rh.auxiliary_data_block_size);assert avbtool.verify_vbmeta_signature(rh,blob)
chain=next(x for x in rd if isinstance(x,avbtool.AvbChainPartitionDescriptor) and x.partition_name=='recovery')
assert chain.public_key==avbtool.RSAPublicKey(str(R/'candidate-v2-avb-lab/keys/lab.pem')).encode()
result={'status':'PASS_OFFLINE_ONLY','sha256':hashlib.sha256(data).hexdigest(),'changed_entries':changed,'added':['system/bin/tombstoned'],'binary_exact_scoped_patch':True,'bash_syntax':True,'recovery_and_vbmeta_signatures':True,'chain_key_matches':True,'kernel_embedded':False,'runtime_failure_root_cause':'UNRESOLVED'}
(O/'candidate-tombstone-independent.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
