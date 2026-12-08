from pathlib import Path
import hashlib,json,sys,struct,re
r=Path(__file__).resolve().parent;root=r.parent
sys.path.insert(0,str(root/'final-kernel-pipeline'))
from image_layout import boot_parts,raw_cpio,parse_cpio,align,u32
sha=lambda x:hashlib.sha256(x).hexdigest()
images={'twrp':root/'stable-20261116-brightness-camera/original/recovery_a_REFERENCE_ONLY.img','stock_boot':root/'stock/boot.img','new_boot':root/'kpm-comparison-20261116/control-no-kpm-v2/boot.img','stock_recovery':root/'stock/recovery.img'}
result={}
for name,path in images.items():
 data=path.read_bytes();h=data[:4096];assert h[:8]==b'ANDROID!' and u32(h,40) in (3,4),(name,u32(h,40))
 ks,rs=u32(h,8),u32(h,12);k=data[4096:4096+ks];offset=4096+align(ks);ram=data[offset:offset+rs]
 result[name]={'image_size':len(data),'sha256':sha(data),'header_version':u32(h,40),'signature_bytes':u32(h,1580) if u32(h,40)==4 else None,'kernel_bytes':len(k),'kernel_sha256':sha(k),'kernel_magic':k[:16].hex(),'ramdisk_bytes':len(ram),'ramdisk_sha256':sha(ram),'used_bytes_no_avb':4096+align(len(k))+align(len(ram)),'avb_footer_magic':data[-64:-60].decode(errors='replace')}
 if name=='twrp':
  entries=parse_cpio(raw_cpio(ram));mods=[x for x in entries if x.endswith('.ko') or 'modules.load' in x]
  result[name]['module_files']=mods
  result[name]['module_vermagic']={x:(m.group(1).decode(errors='replace') if (m:=re.search(b'vermagic=([^\\x00]+)',entries[x][1])) else None) for x in mods if x.endswith('.ko')}
  interesting={x for x in entries if ((x.endswith('.rc') or 'fstab' in x or 'modules.load' in x) and ('recovery' in x or 'fstab' in x or 'init' in x or 'modules.load' in x)) or (x.startswith('system/bin/') and x.endswith('.sh')) or x.endswith('twrp.flags')}
  for x in sorted(interesting):
   body=entries[x][1]
   if len(body)<500000 and b'\0' not in body:
    p=r/'ramdisk-text'/x;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(body)
  result[name]['text_files_extracted']=len(interesting)
(r/'inspection.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
