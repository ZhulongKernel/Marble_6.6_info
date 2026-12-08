import argparse,hashlib,json,struct
from pathlib import Path
EXPECTED='58850fb4ddfd874803b3f430981c36ebc252dd1130245b923b36ea3272244e0d'
def apply(src,out):
 b=bytearray(src.read_bytes());assert hashlib.sha256(b).hexdigest()==EXPECTED,'Wrong original library'
 assert b[:6]==b'\x7fELF\x02\x01'
 ph=struct.unpack_from('<Q',b,32)[0];es,n=struct.unpack_from('<HH',b,54)
 loads=[];dyn=None
 for i in range(n):
  t,f,o,v,p,fs,ms,al=struct.unpack_from('<IIQQQQQQ',b,ph+i*es)
  if t==1:loads.append((v,o,fs))
  if t==2:dyn=(o,fs)
 def off(va):
  return next(o+va-v for v,o,sz in loads if v<=va<v+sz)
 entries=[struct.unpack_from('<QQ',b,i) for i in range(dyn[0],sum(dyn),16)]
 tags=dict(entries);st=off(tags[5]);sz=tags[10]
 needed=[]
 for tag,v in entries:
  if tag==1:needed.append((v,bytes(b[st+v:b.index(0,st+v)])))
 old=b'libhidltransport.so';new=b'libmb_blfix.so'
 match=[v for v,s in needed if s==old];assert len(match)==1
 v=match[0];assert len(new)<=len(old)
 # No version-needed entry may reference the dependency string being changed.
 va=tags.get(0x6ffffffe,0)
 for _ in range(tags.get(0x6fffffff,0)):
  vo=off(va);version,count,name,aux,nxt=struct.unpack_from('<HHIII',b,vo)
  assert name!=v,'Dependency string also used by version-needed table'
  if not nxt:break
  va+=nxt
 original=bytes(b);start=st+v
 flag_entries=[(i,value) for i,(tag,value) in enumerate(entries) if tag==0x6ffffffb]
 assert len(flag_entries)==1,'Existing DT_FLAGS_1 required; do not grow dynamic table'
 flag_index,old_flags=flag_entries[0];flag_offset=dyn[0]+flag_index*16+8
 assert flag_offset==0xcf0b8 and old_flags==1,'Unexpected source flags layout'
 struct.pack_into('<Q',b,flag_offset,old_flags|8)
 b[start:start+len(old)+1]=new+b'\0'*(len(old)+1-len(new))
 changes=[i for i,(x,y) in enumerate(zip(original,b)) if x!=y]
 assert len(b)==len(original) and all(start<=i<=start+len(old) or flag_offset<=i<flag_offset+8 for i in changes)
 assert not out.exists(),'Output exists; never overwrite frozen artifacts'
 out.write_bytes(b)
 report={'source_sha256':EXPECTED,'output_sha256':hashlib.sha256(b).hexdigest(),'output':str(out),'bytes':len(b),'changed_byte_offsets':changes,'old_needed':old.decode(),'new_needed':new.decode(),'dependency_chain_preserved_by_adapter_needed':'libmb_blfix.so -> libhidltransport.so + libsdmutils.so','code_headers_relocations_dynamic_layout_unchanged':True,'DT_FLAGS_1':{'value_file_offset':flag_offset,'original':old_flags,'new':old_flags|8,'DF_1_NODELETE':True,'reason':'Pin root libsdmcore localgroup; Bionic ignores child-only NODELETE on root unload'},'string_file_offset':start,'deployment_status':'OFFLINE_ONLY_UNTESTED_ON_ANDROID'}
 out.with_suffix('.patch.json').write_text(json.dumps(report,indent=2)+'\n')
 print(json.dumps(report))
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('source',type=Path);p.add_argument('output',type=Path);a=p.parse_args();apply(a.source,a.output)
