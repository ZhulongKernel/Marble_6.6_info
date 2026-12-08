"""Read-only byte/layout audit after failed boot. Never creates boot images."""
from pathlib import Path
import gzip,hashlib,json,struct,difflib
R=Path(__file__).resolve().parent.parent
O=R/'integration/failure-boot-format-audit';O.mkdir(exist_ok=True)
sets={'stock':R/'stock','pixel':R/'pixel','device_backup':R/'device-readonly/boot-backups/20261115T114714Z','candidate':R/'candidate-v4-device'}
U=lambda b,o:struct.unpack_from('<I',b,o)[0];Q=lambda b,o:struct.unpack_from('<Q',b,o)[0]
align=lambda n,p:(n+p-1)//p*p
sha=lambda b:hashlib.sha256(b).hexdigest()
cstr=lambda b:b.split(b'\0',1)[0].decode('utf-8',errors='backslashreplace')
def read(p,offset,size):
 with p.open('rb') as f:f.seek(offset);b=f.read(size);assert len(b)==size;(None);return b
def component(p,off,size):
 b=read(p,off,size);return {'offset':off,'size':size,'end':off+size,'sha256':sha(b),'prefix_hex':b[:64].hex()}
def parse_boot(p):
 h=read(p,0,4096);assert h[:8]==b'ANDROID!';v=U(h,40);assert v in [3,4]
 k=U(h,8);r=U(h,12);osv=U(h,16);kos=4096;ros=kos+align(k,4096);sigsize=U(h,1580) if v==4 else 0;sigos=ros+align(r,4096)
 out={'path':str(p.relative_to(R)),'file_size':p.stat().st_size,'header_version':v,'header_size':U(h,20),'header_sha256':sha(h[:U(h,20)]),'header_page_sha256':sha(h),'reserved_words':[U(h,o) for o in [24,28,32,36]],'kernel_size':k,'ramdisk_size':r,'os_version_raw':osv,'os_version':f'{osv>>25}.{(osv>>18)&127}.{(osv>>11)&127}','os_patch_level':f'{2000+((osv&2047)>>4):04d}-{osv&15:02d}','cmdline':cstr(h[44:1580]),'boot_signature_size':sigsize,'kernel':component(p,kos,k),'ramdisk':component(p,ros,r),'boot_signature':component(p,sigos,sigsize) if sigsize else None,'payload_end':sigos+align(sigsize,4096)}
 kb=read(p,kos,k);compression='none'
 if kb[:2]==b'\x1f\x8b':kb=gzip.decompress(kb);compression='gzip'
 if len(kb)>=64 and kb[56:60]==b'ARMd':
  flags=Q(kb,24);out['arm64_Image_header']={'compression':compression,'decompressed_file_size':len(kb),'text_offset':Q(kb,8),'image_size':Q(kb,16),'flags':flags,'page_size_encoding':(flags>>1)&3,'endianness_bit':flags&1,'placement_bit':(flags>>3)&1,'magic':kb[56:60].hex(),'decompressed_sha256':sha(kb)}
 else:out['arm64_Image_header']={'compression':compression,'decompressed_file_size':len(kb),'prefix_hex':kb[:64].hex(),'ARM64_header_magic_found':False}
 return out
def parse_vendor(p):
 h=read(p,0,4096);assert h[:8]==b'VNDRBOOT';v=U(h,8);pg=U(h,12);hs=U(h,2096);rs=U(h,24);ds=U(h,2100);ts=U(h,2112);tn=U(h,2116);te=U(h,2120);bs=U(h,2124);assert v==4
 ro=align(hs,pg);do=ro+align(rs,pg);to=do+align(ds,pg);bo=to+align(ts,pg)
 entries=[]
 for i in range(tn):
  e=read(p,to+i*te,te);size,offset,typ=struct.unpack_from('<III',e);entries.append({'size':size,'offset':offset,'type':typ,'name':cstr(e[12:44]),'board_id':list(struct.unpack_from('<16I',e,44)),'entry_raw_sha256':sha(e),'fragment':component(p,ro+offset,size),'range_in_total_ramdisk':offset+size<=rs})
 bc=read(p,bo,bs);dtb=read(p,do,ds);dtbs=[];i=0
 while i+40<=len(dtb) and dtb[i:i+4]==b'\xd0\x0d\xfe\xed':
  size=struct.unpack_from('>I',dtb,i+4)[0];assert size>=40 and i+size<=len(dtb);dtbs.append({'relative_offset':i,'size':size,'version':struct.unpack_from('>I',dtb,i+20)[0],'last_comp_version':struct.unpack_from('>I',dtb,i+24)[0],'boot_cpuid_phys':struct.unpack_from('>I',dtb,i+28)[0],'sha256':sha(dtb[i:i+size])});i+=size
 return {'path':str(p.relative_to(R)),'file_size':p.stat().st_size,'header_version':v,'page_size':pg,'header_size':hs,'header_sha256':sha(h[:hs]),'header_page_sha256':sha(h),'kernel_addr':U(h,16),'ramdisk_addr':U(h,20),'tags_addr':U(h,2076),'dtb_addr':Q(h,2104),'product_name':cstr(h[2080:2096]),'vendor_cmdline':cstr(h[28:2076]),'vendor_ramdisk_size':rs,'dtb_size':ds,'table_size':ts,'table_entries':tn,'table_entry_size':te,'table_size_matches_entries':ts==tn*te,'bootconfig_size':bs,'components':{'vendor_ramdisk':component(p,ro,rs),'dtb':component(p,do,ds),'ramdisk_table':component(p,to,ts),'bootconfig':component(p,bo,bs)},'entries':entries,'bootconfig_text':bc.decode('utf-8',errors='backslashreplace'),'dtb_blobs':dtbs,'dtb_consumed_bytes':i,'dtb_remaining_nonzero_bytes':sum(x!=0 for x in dtb[i:]),'payload_end':bo+align(bs,pg),'header_padding_nonzero_bytes':sum(x!=0 for x in h[hs:pg])}
report={}
for name,folder in sets.items():
 backup=name=='device_backup';b=folder/('boot_a.img' if backup else 'boot.img');v=folder/('vendor_boot_a.img' if backup else 'vendor_boot.img')
 report[name]={'boot':parse_boot(b),'vendor_boot':parse_vendor(v)}
diffs={}
for base in ['stock','pixel','device_backup']:
 diffs[base]={}
 for kind in ['boot','vendor_boot']:
  a=report[base][kind];b=report['candidate'][kind]
  diffs[base][kind]={k:{'base':a.get(k),'candidate':b.get(k)} for k in sorted(set(a)|set(b)) if a.get(k)!=b.get(k)}
report['differences_from_candidate']=diffs
(O/'image-header-layout-audit.json').write_text(json.dumps(report,indent=2))
small={n:{'boot':{k:r['boot'].get(k) for k in ['header_version','header_size','kernel_size','ramdisk_size','os_version','os_patch_level','cmdline','boot_signature_size','arm64_Image_header']},'vendor_boot':{k:r['vendor_boot'].get(k) for k in ['header_version','page_size','header_size','kernel_addr','ramdisk_addr','tags_addr','dtb_addr','vendor_cmdline','vendor_ramdisk_size','dtb_size','table_entries','table_entry_size','bootconfig_text','payload_end']}} for n,r in report.items() if n!='differences_from_candidate'}
print(json.dumps(small,indent=2))
