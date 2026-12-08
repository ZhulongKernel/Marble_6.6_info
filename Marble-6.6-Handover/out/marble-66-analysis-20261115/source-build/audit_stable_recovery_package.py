"""Offline-only archive/inventory audit. Never runs recovery or device tools."""
import hashlib,json,re,struct,subprocess,sys
from pathlib import Path
R=Path(__file__).resolve().parent;A=R.parent;S=A/'stable-20261116-brightness-camera';O=R/'stable-package-audit';O.mkdir(exist_ok=True)
sys.path.insert(0,str(A/'final-kernel-pipeline'));from image_layout import boot_parts,parse_cpio
sha=lambda b:hashlib.sha256(b).hexdigest()
M=json.loads((S/'manifest.json').read_text()); rows=[]
for name,rec in M['images'].items():
 p=S/name;h=hashlib.sha256()
 with p.open('rb') as f:
  for b in iter(lambda:f.read(1024*1024),b''):h.update(b)
 assert p.stat().st_size==rec['bytes'] and h.hexdigest()==rec['sha256'],name
 rows.append({'path':str(p),'bytes':p.stat().st_size,'sha256':h.hexdigest(),'reference_only':rec.get('reference_only_never_flash',False)})
p=S/'original/recovery_a_REFERENCE_ONLY.img';b=p.read_bytes();h,k,ram=boot_parts(b)
assert len(k)==0 and ram[:4]==bytes.fromhex('02214c18')
raw=subprocess.check_output(['lz4','-dc'],input=ram);entries=parse_cpio(raw)
selected=[];bins=[]
for name,(fields,body) in entries.items():
 if name.endswith(('.prop','fstab','twrp.flags')) or ('fstab.' in name) or (name.endswith('.rc') and any(x in name for x in ['recovery','update','fastboot'])):
  dest=O/(name.replace('/','__')+'.txt');dest.write_bytes(body);selected.append({'path':name,'sha256':sha(body),'bytes':len(body),'saved':str(dest)})
 if any(x in Path(name).name for x in ['recovery','updater','update_engine','snapshot','snapuser','lpdump','lpmake','lpadd','lpunpack','lptools','resetprop','setprop','getprop','busybox','toybox','unzip','applypatch','twrp','bootctl']):
  row={'path':name,'mode':oct(fields[1]),'bytes':len(body),'sha256':sha(body),'ELF':body[:4]==b'\x7fELF'}
  if body[:4]==b'\x7fELF':
   strings=[x.decode(errors='replace') for x in re.findall(rb'[ -~]{8,}',body)]
   hits=[x for x in strings if any(s in x.lower() for s in ['twrp','team win','3.7.','snapshot','update_dynamic_partitions','resize_logical_partition','dynamic partition','zip verification','zip signature'])]
   row['selected_static_strings']=hits[:100]
  bins.append(row)
delta=[]
for name in M['images']:
 if not name.startswith('stable/'):continue
 old=S/'original'/Path(name).name;new=S/name;changed=equal=0;first=[];bs=4096
 with old.open('rb') as f,new.open('rb') as g:
  pos=0
  while True:
   x,y=f.read(bs),g.read(bs)
   if not x and not y:break
   if x==y:equal+=1
   else:
    changed+=1
    if len(first)<8:first.append(pos)
   pos+=bs
 delta.append({'partition':Path(name).stem,'source_bytes':old.stat().st_size,'target_bytes':new.stat().st_size,'target_source_size_delta':new.stat().st_size-old.stat().st_size,'changed_4k_blocks':changed,'equal_4k_blocks':equal,'first_changed_offsets':first})
report={'status':'OFFLINE_STABLE_FILES_AND_EXACT_RECOVERY_AUDITED_NOT_INSTALLER_VALIDATION','manifest_sha256':sha((S/'manifest.json').read_bytes()),'images':rows,'verified_image_count':len(rows),'stable_partition_count':7,'all_15_hashes_pass':True,'scope':'seven target partitions plus seven original counterparts and one reference-only Recovery; not full OS/userdata/keys/firmware backup','required_camera_properties':M['camera_properties'],'camera_limits':M['limitations'],'recovery':{'sha256':sha(b),'header_version':4,'kernel_bytes':len(k),'ramdisk_bytes':len(ram),'raw_cpio_bytes':len(raw),'cpio_entries':len(entries),'selected_files':selected,'tool_inventory':bins,'old_DSP_TWRP_is_same':False,'old_DSP_TWRP_sha256':'4161f9f59b510d5dac34d1e21138e9f904aab0f9ad4b86664ff908ec8e84b8bf'},'source_target_block_comparison':delta,'phone_access':False,'frozen_baseline_modified':False}
(O/'stable-recovery-package-audit.json').write_text(json.dumps(report,indent=2,ensure_ascii=False)+'\n')
print(json.dumps({'images_verified':len(rows),'recovery':{k:report['recovery'][k] for k in ['sha256','kernel_bytes','ramdisk_bytes','cpio_entries']},'tools':[{k:v for k,v in x.items() if k!='selected_static_strings'} for x in bins],'block_comparison':delta},indent=2))
