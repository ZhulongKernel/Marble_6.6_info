"""Offline-only: produce raw control and PE-corrected KPM boot/vbmeta pairs.

All other partitions are referenced, never modified. Experimental PE .data
becomes executable+writable: this is a material security/compatibility tradeoff.
"""
from pathlib import Path
import copy,hashlib,json,struct,subprocess,sys
O=Path(__file__).resolve().parent;R=O.parent;BASE=R/'candidate-new-kernel-final'
sys.path[:0]=[str(R/'tools'),str(R/'final-kernel-pipeline')]
import avbtool
from image_layout import boot_parts,rebuild_boot
A=avbtool.Avb(); RAW=Path('<WSL_HOME>/marble66-softdep-revision-20261116/build/arch/arm64/boot/Image')
def sha(b):return hashlib.sha256(b).hexdigest()
def parse(p):return A._parse_image(avbtool.ImageHandler(str(p),read_only=True))
def patched_pe(image):
 b=bytearray(image);assert b[:2]==b'MZ' and b[56:60]==b'ARM\x64'
 pe=struct.unpack_from('<I',b,60)[0];assert b[pe:pe+4]==b'PE\0\0'
 count=struct.unpack_from('<H',b,pe+6)[0];opt=pe+24;optsize=struct.unpack_from('<H',b,pe+20)[0];sec=opt+optsize
 filealign=struct.unpack_from('<I',b,opt+36)[0];align=struct.unpack_from('<I',b,opt+32)[0]
 assert count==2 and filealign==512 and align==65536
 off=sec+40;assert b[off:off+8].rstrip(b'\0')==b'.data'
 oldv,va,oldraw,raw=struct.unpack_from('<IIII',b,off+8);flags=struct.unpack_from('<I',b,off+36)[0]
 assert raw+oldraw==51079680 and len(b)==51375728 and flags==0xc0000040
 rawsize=((len(b)-raw+filealign-1)//filealign)*filealign;b.extend(bytes(raw+rawsize-len(b)))
 armsize=struct.unpack_from('<Q',b,16)[0];sizeimg=((armsize+align-1)//align)*align
 assert sizeimg>va+oldv and raw+rawsize<=sizeimg
 struct.pack_into('<I',b,off+8,sizeimg-va);struct.pack_into('<I',b,off+16,rawsize)
 struct.pack_into('<I',b,off+36,flags|0x20000000);struct.pack_into('<I',b,opt+56,sizeimg)
 return bytes(b),{'old_raw_size':oldraw,'new_raw_size':rawsize,'old_virtual_size':oldv,'new_virtual_size':sizeimg-va,'old_flags':hex(flags),'new_flags':hex(flags|0x20000000),'old_PE_image_size':va+oldv,'new_PE_image_size':sizeimg,'arm64_image_size':armsize,'padding_bytes':raw+rawsize-len(image),'security_warning':'PE .data becomes writable and executable; EFI runtime not validated'}
def create(name,kernel,details):
 dest=O/name;assert not dest.exists();dest.mkdir()
 boot=rebuild_boot((BASE/'boot.img').read_bytes(),kernel);(dest/'boot.img').write_bytes(boot)
 _,bh,bd,_=parse(BASE/'boot.img');d=bd[0]
 cmd=[sys.executable,str(R/'tools/avbtool.py'),'add_hash_footer','--image',str(dest/'boot.img'),'--partition_name','boot','--partition_size',str((BASE/'boot.img').stat().st_size),'--hash_algorithm',d.hash_algorithm,'--salt',d.salt.hex(),'--algorithm','SHA256_RSA2048','--key',str(R/'candidate-v2-avb-lab/keys/lab.pem'),'--rollback_index',str(bh.rollback_index),'--rollback_index_location',str(bh.rollback_index_location),'--flags',str(bh.flags),'--internal_release_string',bh.release_string]
 subprocess.run(cmd,check=True)
 _,rh,descs,_=parse(BASE/'vbmeta.img');descs=copy.deepcopy(descs);_,_,new,_=parse(dest/'boot.img')
 idx=[i for i,x in enumerate(descs) if isinstance(x,avbtool.AvbHashDescriptor) and x.partition_name=='boot'];assert len(idx)==1;descs[idx[0]]=new[0]
 blob=A._generate_vbmeta_blob(algorithm_name='SHA256_RSA2048',key_path=str(R/'candidate-v2-avb-lab/keys/lab.pem'),public_key_metadata_path=None,descriptors=descs,chain_partitions=None,rollback_index=rh.rollback_index,flags=rh.flags,rollback_index_location=rh.rollback_index_location,props=None,props_from_file=None,kernel_cmdlines=None,setup_rootfs_from_kernel=None,ht_desc_to_setup=None,include_descriptors_from_image=None,signing_helper=None,signing_helper_with_files=None,release_string=rh.release_string,append_to_release_string=None,required_libavb_version_minor=rh.required_libavb_version_minor)
 assert len(blob)<=131072;(dest/'vbmeta.img').write_bytes(blob+bytes(131072-len(blob)))
 assert boot_parts((dest/'boot.img').read_bytes())[1]==kernel
 (dest/'variant.json').write_text(json.dumps({'name':name,'kernel_sha256':sha(kernel),'kernel_bytes':len(kernel),'details':details,'shared_other_partitions':str(BASE),'device_tested':False},indent=2)+'\n')
raw=RAW.read_bytes();base=(BASE/'boot.img').read_bytes();_,kpm,_=boot_parts(base)
assert sha(raw)=='c8b4d097c9271ad9ece374a29942fe19e1b21dadee38ca2008c0f3f7ffffbfc0'
assert sha(kpm)=='23d2222b853f5cfe3db9767b780fc7c8034dd1c9117ad50581888cec20341fb8'
fixed,metadata=patched_pe(kpm)
create('control-no-kpm-v2',raw,{'KPM_payload_applied':False,'kernel_config_KPM_enabled':True})
create('kpm-pe-corrected-v2',fixed,{'KPM_payload_applied':True,'PE_adjustment':metadata})
print('VARIANTS_BUILT_OFFLINE_NOT_DEVICE_TESTED',flush=True)
