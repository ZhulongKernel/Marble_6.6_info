from pathlib import Path
import hashlib,json,sys
O=Path(__file__).resolve().parent;R=O.parent
sys.path[:0]=[str(R/'final-kernel-pipeline'),str(R/'tools')]
from image_layout import boot_parts,raw_cpio,parse_cpio
import avbtool
from usb_recovery_fix import apply as fix_usb
sha=lambda b:hashlib.sha256(b).hexdigest()
old=R/'stable-20261116-brightness-camera/original/recovery_a_REFERENCE_ONLY.img'
new=O/'recovery-6.6-touch-usb-v2-NOT-TESTED.img'
oh,ok,oram=boot_parts(old.read_bytes());nh,nk,nram=boot_parts(new.read_bytes());assert not ok and not nk
before=parse_cpio(raw_cpio(oram));after=parse_cpio(raw_cpio(nram))
added={'recovery_66_'+n+'.ko' for n in ['hwid','panel_event_notifier','xiaomi_touch','fts_touch_spi']}
assert set(after)-set(before)==added and not (set(before)-set(after))
edited='system/bin/beforemodules.sh';generic='system/etc/init/hw/init.rc';usb='init.recovery.usb.rc'
assert all(after[k]==v for k,v in before.items() if k not in (edited,generic,usb))
for p in (edited,generic,usb):assert after[p][0]==before[p][0][:6]+[len(after[p][1])]+before[p][0][7:]
assert after[edited][1]==before[edited][1][:-len(b'exit 0\n')]+(O/'touch-fallback.sh').read_bytes()+b'\nexit 0\n'
ng,nu=fix_usb(before[generic][1].decode(),before[usb][1].decode());assert after[generic][1]==ng.encode() and after[usb][1]==nu.encode()
(O/'beforemodules-candidate.sh').write_bytes(after[edited][1])
inv=json.loads((R/'candidate-new-kernel-final/dlkm-expected-inventory.json').read_text())
for p in added:
 name=p.removeprefix('recovery_66_');assert sha(after[p][1])==inv['lib/modules/'+name]['sha256']
A=avbtool.Avb();key=avbtool.RSAPublicKey(str(R/'candidate-v2-avb-lab/keys/lab.pem')).encode()
def parse(path,require_valid=True):
 im=avbtool.ImageHandler(str(path),read_only=True);foot,h,ds,_=A._parse_image(im);im.seek(foot.vbmeta_offset if foot else 0);blob=im.read(h.SIZE+h.authentication_data_block_size+h.auxiliary_data_block_size);k=h.SIZE+h.authentication_data_block_size+h.public_key_offset;valid=avbtool.verify_vbmeta_signature(h,blob);assert valid or not require_valid;return foot,h,ds,blob[k:k+h.public_key_size],valid
foot,h,ds,pub,_=parse(new);assert pub==key
d=next(x for x in ds if isinstance(x,avbtool.AvbHashDescriptor));assert hashlib.new(d.hash_algorithm,d.salt+new.read_bytes()[:d.image_size]).digest()==d.digest
for name,src in [('6.6',R/'kpm-comparison-20261116/control-no-kpm-v2/vbmeta.img'),('5.10',R/'stable-20261116-brightness-camera/original/vbmeta_a.img')]:
 _,base,bd,_,original_valid=parse(src,require_valid=(name=='6.6'));_,head,nd,pub,_=parse(O/('vbmeta-'+name+'-touch-usb-v2-NOT-TESTED.img'));assert pub==key and head.flags==base.flags and head.rollback_index==base.rollback_index and len(bd)==len(nd)
 if name=='5.10':assert not original_valid
 diff=[]
 for i,(x,y) in enumerate(zip(bd,nd)):
  if x.encode()!=y.encode():diff.append(i);assert isinstance(y,avbtool.AvbChainPartitionDescriptor) and y.partition_name=='recovery' and y.public_key==key and x.rollback_index_location==y.rollback_index_location
 assert len(diff)==1
result={'status':'PASS_OFFLINE_CPIO_USB_MODULES_AVB_NOT_DEVICE_VALIDATED','unchanged_original_cpio_entries':len(before)-3,'added_modules':sorted(added),'usb_duplicate_handlers_removed':True,'preserved_ramdisk_and_decryption_files':True,'5.10_flags_inherited':3,'5.10_original_vbmeta_signature_invalid':True,'6.6_flags_inherited':0,'does_not_establish_bootloader_or_data_decryption':True}
(O/'independent-verification-v2.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
