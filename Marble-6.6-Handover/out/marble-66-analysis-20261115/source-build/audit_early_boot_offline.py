"""Read-only boot artifact investigation. All outputs are separate audit files."""
import gzip,hashlib,json,struct,sys
from pathlib import Path
R=Path(__file__).resolve().parent;A=R.parent;O=R/'early-boot-audit';O.mkdir(exist_ok=True)
sys.path[:0]=[str(A/'final-kernel-pipeline'),str(A/'tools')]
from image_layout import boot_parts,vendor_parts,raw_cpio,parse_cpio
import avbtool
sha=lambda b:hashlib.sha256(b).hexdigest()
def arm(b):
 code0,code1,text,size,flags,res2,res3,res4,magic,res5=struct.unpack_from('<II6QII',b)
 imm=code1&0x3ffffff;imm=imm-(1<<26) if imm&(1<<25) else imm;target=4+imm*4
 pe=struct.unpack_from('<I',b,60)[0];coff=pe+4;opt=coff+20
 assert b[pe:pe+4]==b'PE\0\0'
 nsec=struct.unpack_from('<H',b,coff+2)[0];osz=struct.unpack_from('<H',b,coff+16)[0]
 sections=[]
 for i in range(nsec):
  x=opt+osz+i*40;name=b[x:x+8].rstrip(b'\0').decode();vsz,va,rsz,raw=struct.unpack_from('<4I',b,x+8)
  sections.append({'name':name,'virtual_size':vsz,'virtual_address':va,'raw_size':rsz,'raw_offset':raw,'raw_end':raw+rsz,'raw_within_file':raw+rsz<=len(b)})
 return {'bytes':len(b),'sha256':sha(b),'first64':b[:64].hex(),'code0':hex(code0),'code1':hex(code1),'code1_is_unconditional_B':code1>>26==5,'branch_target':target,'branch_target_inside_file':0<=target<len(b),'entry_bytes':b[target:target+32].hex(),'text_offset':text,'image_size':size,'flags':flags,'ARM64_magic':hex(magic),'pe_offset':pe,'pe_machine':hex(struct.unpack_from('<H',b,coff)[0]),'pe_entry_RVA':struct.unpack_from('<I',b,opt+16)[0],'pe_size_of_image':struct.unpack_from('<I',b,opt+56)[0],'pe_size_of_headers':struct.unpack_from('<I',b,opt+60)[0],'pe_sections':sections}
def cfg(b,name):
 start=b.index(b'IKCFG_ST')+8;end=b.index(b'IKCFG_ED',start);data=gzip.decompress(b[start:end]);(O/(name+'.config')).write_bytes(data)
 return {x.split('=',1)[0]:x.split('=',1)[1] for x in data.decode().splitlines() if x.startswith('CONFIG_') and '=' in x}
def avb(p):
 im=avbtool.ImageHandler(str(p),read_only=True);footer,h,ds,_=avbtool.Avb()._parse_image(im)
 im.seek(footer.vbmeta_offset if footer else 0);blob=im.read(h.SIZE+h.authentication_data_block_size+h.auxiliary_data_block_size)
 key=blob[h.SIZE+h.authentication_data_block_size+h.public_key_offset:][:h.public_key_size]
 row={'header':vars(h),'key_sha256':sha(key),'signature_valid':avbtool.verify_vbmeta_signature(h,blob),'footer':vars(footer) if footer else None,'descriptors':[]}
 for d in ds:
  f={'type':type(d).__name__,'encoded_sha256':sha(d.encode())}
  for k in ['partition_name','image_size','flags','hash_algorithm','rollback_index_location']:
   if hasattr(d,k):f[k]=getattr(d,k)
  if isinstance(d,avbtool.AvbHashDescriptor):f['payload_verified']=d.verify(str(p.parent),'.img',{},im,False)
  row['descriptors'].append(f)
 im._image.close();return row
rows={};configs={}
for n in ['candidate-v7-combined-hal','candidate-new-kernel-final']:
 p=A/n;b=(p/'boot.img').read_bytes();h,k,ram=boot_parts(b);vh,vr,dt,table,bc=vendor_parts((p/'vendor_boot.img').read_bytes())
 configs[n]=cfg(k,n)
 # Header hashes mask only size fields to distinguish layout changes from payload sizes.
 mh=bytearray(h);mh[8:12]=bytes(4);mv=bytearray(vh);mv[24:28]=bytes(4)
 entries=parse_cpio(raw_cpio(vr));metadata={x:sha(body) for x,(_,body) in entries.items() if not x.endswith('.ko')}
 rows[n]={'boot':{'sha256':sha(b),'header_version':struct.unpack_from('<I',h,40)[0],'header_bytes':struct.unpack_from('<I',h,20)[0],'masked_header_sha256':sha(mh),'ramdisk_sha256':sha(ram),'ramdisk_bytes':len(ram),'kernel':arm(k)},'vendor_boot':{'sha256':sha((p/'vendor_boot.img').read_bytes()),'masked_header_sha256':sha(mv),'ramdisk_bytes':len(vr),'cpio_entries':len(entries),'KO_count':sum(x.endswith('.ko') for x in entries),'non_KO_sha256':metadata,'DTB_sha256':sha(dt),'table_masked_sha256':sha(table[4:]),'bootconfig_sha256':sha(bc)},'avb':{x:avb(p/x) for x in ['boot.img','vendor_boot.img','vbmeta.img']}}
base,new=[rows[x] for x in rows];diff={k:{'baseline':configs['candidate-v7-combined-hal'].get(k,'n'),'new':configs['candidate-new-kernel-final'].get(k,'n')} for k in sorted(set().union(*[set(x) for x in configs.values()])) if configs['candidate-v7-combined-hal'].get(k,'n')!=configs['candidate-new-kernel-final'].get(k,'n')}
raw=Path('<WSL_HOME>/marble66-root-build-20261116/build/arch/arm64/boot/Image').read_bytes();post=Path('<WSL_HOME>/marble66-root-build-20261116/build/Image.SukiSU-SuSFS-KPM').read_bytes();patched=[];st=None
for i,(x,y) in enumerate(zip(raw,post)):
 if x!=y and st is None:st=i
 if x==y and st is not None:patched.append([st,i]);st=None
if st is not None:patched.append([st,len(raw)])
report={'status':'OFFLINE_READ_ONLY_NOT_RUNTIME_CAUSE_PROOF','rows':rows,'config_diff':diff,'KPM':{'raw':arm(raw),'post':arm(post),'embedded_post_exact':new['boot']['kernel']['sha256']==sha(post),'changed_ranges_inside_original_file':patched,'append_bytes':len(post)-len(raw),'raw_bytes':len(raw)},'comparisons':{'boot_header_only_kernel_size_changes':base['boot']['masked_header_sha256']==new['boot']['masked_header_sha256'],'boot_ramdisk_identical':base['boot']['ramdisk_sha256']==new['boot']['ramdisk_sha256'],'vendor_header_only_ramdisk_size_changes':base['vendor_boot']['masked_header_sha256']==new['vendor_boot']['masked_header_sha256'],'DTB_unchanged':base['vendor_boot']['DTB_sha256']==new['vendor_boot']['DTB_sha256'],'table_identity_unchanged':base['vendor_boot']['table_masked_sha256']==new['vendor_boot']['table_masked_sha256'],'bootconfig_unchanged':base['vendor_boot']['bootconfig_sha256']==new['vendor_boot']['bootconfig_sha256']},'phone_access':False,'product_artifacts_modified':False}
def default(x):return x.hex() if isinstance(x,bytes) else str(x)
(O/'boot-structure-config-audit.json').write_text(json.dumps(report,indent=2,default=default)+'\n')
print(json.dumps({'comparisons':report['comparisons'],'config_changes':len(diff),'config_diff':diff,'KPM':report['KPM']},indent=2,default=default))
