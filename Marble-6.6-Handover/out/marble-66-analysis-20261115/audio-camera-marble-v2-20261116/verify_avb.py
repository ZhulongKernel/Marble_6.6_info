from pathlib import Path
import hashlib,json,os,sys,tempfile
O=Path(__file__).resolve().parent;R=O.parent;sys.path.insert(0,str(R/'tools'));import avbtool
A=avbtool.Avb();base=R/'candidate-new-kernel-final';control=R/'kpm-comparison-20261116/control-no-kpm-v2'
paths={'boot':control/'boot.img','vendor_boot':base/'vendor_boot.img','dtbo':base/'dtbo.img','vendor_dlkm':O/'vendor_dlkm.img','vbmeta_system':control/'vbmeta_system_a.img'}
for n in ['vendor','odm','mi_ext','system','system_ext','product']:paths[n]=base/(n+'.img')
key=avbtool.RSAPublicKey(str(R/'candidate-v2-avb-lab/keys/lab.pem')).encode();verified_payloads={};reports={}
def parse(p):
 im=avbtool.ImageHandler(str(p),read_only=True);f,h,ds,_=A._parse_image(im);im.seek(f.vbmeta_offset if f else 0);b=im.read(h.SIZE+h.authentication_data_block_size+h.auxiliary_data_block_size);o=h.SIZE+h.authentication_data_block_size+h.public_key_offset;assert avbtool.verify_vbmeta_signature(h,b);return im,h,ds,b[o:o+h.public_key_size]
with tempfile.TemporaryDirectory(prefix='marble-avb-check-') as td:
 tmp=Path(td)
 for n,p in paths.items():(tmp/(n+'.img')).symlink_to(p)
 for variant,rec in [('existing-recovery',R/'stable-20261116-brightness-camera/original/recovery_a_REFERENCE_ONLY.img'),('recovery-v2',R/'recovery-dual-kernel-20261116/recovery-6.6-touch-usb-v2-NOT-TESTED.img')]:
  link=tmp/'recovery.img';link.unlink(missing_ok=True);link.symlink_to(rec);seen=[]
  def visit(name,expected):
   p=O/('vbmeta-'+variant+'.img') if name=='vbmeta' else tmp/(name+'.img')
   im,h,ds,pub=parse(p);assert pub==expected and h.flags==0;seen.append(name)
   for d in ds:
    if isinstance(d,avbtool.AvbChainPartitionDescriptor):visit(d.partition_name,d.public_key)
    elif isinstance(d,(avbtool.AvbHashDescriptor,avbtool.AvbHashtreeDescriptor)):
     cache=(name,d.partition_name,d.encode().hex(),str(rec) if d.partition_name=='recovery' else '')
     if cache not in verified_payloads:
      assert d.verify(str(tmp),'.img',{},im,False),(name,d.partition_name)
      verified_payloads[cache]=True
   im._image.close()
  visit('vbmeta',key);assert set(seen)=={'vbmeta','recovery','vbmeta_system'}
  reports[variant]={'verified_nodes':seen,'root_flags':0,'recovery_sha256':hashlib.file_digest(rec.open('rb'),'sha256').hexdigest()}
result={'status':'PASS_ALL_AVB_NODES_AND_PAYLOADS_OFFLINE_ONLY','variants':reports,'payload_descriptors_verified':len(verified_payloads),'device_or_bootloader_tested':False}
(O/'avb-verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
