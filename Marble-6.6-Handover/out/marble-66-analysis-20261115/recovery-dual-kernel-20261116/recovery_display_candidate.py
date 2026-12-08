"""Build an offline-only display/USB diagnostic Recovery candidate."""
from pathlib import Path
import copy,hashlib,json,stat,struct,subprocess,sys
O=Path(__file__).resolve().parent;R=O.parent
RELEASE='6.6.144-4k-g225ffe72c6f3-dirty'
def load_plan():return json.loads((O/'display-usb-softdep-audit.json').read_text())['ordered']
def main():
 sys.path[:0]=[str(O),str(R/'final-kernel-pipeline'),str(R/'tools')]
 from image_layout import boot_parts,raw_cpio,parse_cpio,make_cpio,pad
 from recovery_usb_diagnostic import make_loader
 import avbtool
 stage=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441');mods=stage/'lib/modules'/RELEASE
 gate=json.loads((stage/'signed-module-gate.json').read_text());assert gate['kernel_release']==RELEASE and gate['trust']['compiled_trust_list_exact_match']
 hashes={x['name']:x['signed_sha256'] for x in gate['modules']};inventory=json.loads((R/'candidate-new-kernel-final/dlkm-expected-inventory.json').read_text())
 src=O/'recovery66-tombstone-DIAGNOSTIC-DO-NOT-FLASH.img';data=src.read_bytes();assert hashlib.sha256(data).hexdigest()=='e47717bd6223ffc538a1b46d2ae68b27315210d675b56cd10f12c8c6466478e4'
 h,k,ram=boot_parts(data);assert not k
 old=parse_cpio(raw_cpio(ram));new=copy.deepcopy(old);loader='system/bin/recovery66-usb-modules.sh';plan=load_plan()
 new[loader]=(new[loader][0],make_loader(plan).encode())
 template=new[loader][0];ino=max(v[0][0] for v in new.values())+1;added=[]
 for name in plan:
  b=(mods/name).read_bytes();digest=hashlib.sha256(b).hexdigest()
  assert digest==hashes[name]==inventory['lib/modules/'+name]['sha256'],name
  assert ('vermagic='+RELEASE).encode() in b and b.endswith(b'~Module signature appended~\n'),name
  path='recovery66-usb/'+name
  if path in new:assert new[path][1]==b;continue
  f=list(template);f[0]=ino;ino+=1;f[1]=stat.S_IFREG|0o644;f[2]=f[3]=0;f[4]=1;new[path]=(f,b);added.append(path)
 for path,(f,b) in new.items():f[6]=len(b);f[11]=len(path.encode())+1
 raw=make_cpio(new);assert parse_cpio(raw)==new
 compressed=subprocess.check_output(['lz4','-l','-9','-c'],input=raw);assert raw_cpio(compressed)==raw
 h=bytearray(h);struct.pack_into('<I',h,12,len(compressed));image=bytes(h)+pad(compressed)
 out=O/'recovery66-display-usb-softdeps-DIAGNOSTIC-DO-NOT-FLASH.img';assert not out.exists();out.write_bytes(image)
 A=avbtool.Avb();im=avbtool.ImageHandler(str(src),read_only=True);_,oh,ds,_=A._parse_image(im)
 hd=next(x for x in ds if isinstance(x,avbtool.AvbHashDescriptor));props=[x for x in ds if isinstance(x,avbtool.AvbPropertyDescriptor)];key=R/'candidate-v2-avb-lab/keys/lab.pem'
 cmd=[sys.executable,str(R/'tools/avbtool.py'),'add_hash_footer','--image',str(out),'--partition_size',str(len(data)),'--partition_name','recovery','--hash_algorithm',hd.hash_algorithm,'--salt',hd.salt.hex(),'--algorithm','SHA256_RSA2048','--key',str(key),'--rollback_index',str(oh.rollback_index),'--rollback_index_location',str(oh.rollback_index_location),'--flags',str(oh.flags)]
 for p in props:cmd+=['--prop',p.key+':'+p.value.decode()]
 subprocess.run(cmd,check=True)
 v=avbtool.ImageHandler(str(out),read_only=True);footer,hdr,ds,_=A._parse_image(v);v.seek(footer.vbmeta_offset);vb=v.read(hdr.SIZE+hdr.authentication_data_block_size+hdr.auxiliary_data_block_size);assert avbtool.verify_vbmeta_signature(hdr,vb)
 desc=next(x for x in ds if isinstance(x,avbtool.AvbHashDescriptor));assert hashlib.new(desc.hash_algorithm,desc.salt+image).digest()==desc.digest
 _,_,r=boot_parts(out.read_bytes());assert parse_cpio(raw_cpio(r))==new
 assert old['system/etc/recovery.fstab']==new['system/etc/recovery.fstab']
 result={'status':'EXPERIMENTAL_OFFLINE_ONLY_DO_NOT_FLASH','sha256':hashlib.sha256(out.read_bytes()).hexdigest(),'kernel_bytes':len(k),'module_count':len(plan),'modules_added_count':len(added),'signed_inventory_match':True,'archive_roundtrip':True,'signature_and_hash_verified':True,'recovery_fstab_unchanged':True,'device_probes_verified':False,'ui_boot_or_decryption_verified':False,'warning':'Extra early drivers may alter initialization; static dependency closure cannot establish probe completeness or USB/display operation.'}
 (O/'candidate-display-usb-softdeps-verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
if __name__=='__main__':main()
