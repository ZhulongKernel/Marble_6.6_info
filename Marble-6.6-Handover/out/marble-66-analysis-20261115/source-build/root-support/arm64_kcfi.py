"""Inspect actual AArch64 KCFI prefixes used by Linux cfi_get_func_hash()."""
import json,struct
from pathlib import Path
def inspect(path,with_metadata=False):
 b=Path(path).read_bytes();assert b[:6]==b'\x7fELF\x02\x01' and struct.unpack_from('<H',b,18)[0]==183,'AArch64 ELF required'
 shoff=struct.unpack_from('<Q',b,40)[0];size,count=struct.unpack_from('<HH',b,58)
 sections=[struct.unpack_from('<IIQQQQIIQQ',b,shoff+i*size) for i in range(count)]
 symbols=[]
 for s in sections:
  if s[1]!=2:continue
  strings=sections[s[6]];names=b[strings[4]:strings[4]+strings[5]]
  for off in range(s[4],s[4]+s[5],s[9]):
   name,info,other,index,value,length=struct.unpack_from('<IBBHQQ',b,off)
   end=names.find(b'\0',name);label=names[name:end].decode(errors='replace')
   symbols.append((label,info&15,index,value,length))
 data={(i,v) for n,t,i,v,z in symbols if n=='$d' or n.startswith('$d.')}
 code={(i,v) for n,t,i,v,z in symbols if n=='$x' or n.startswith('$x.')}
 prefixes={}
 for name,t,index,value,length in symbols:
  if t!=2 or index<=0 or index>=len(sections) or value<4:continue
  s=sections[index]
  if (index,value-4) not in data or (index,value) not in code:continue
  assert s[1]==1 and value<=s[5],'Invalid KCFI prefix section'
  raw=s[4]+value-4;hash_=struct.unpack_from('<I',b,raw)[0]
  prefixes[name]={'hash':hash_,'file_offset':raw,'function_offset':value,'section_index':index}
 metadata={'defined_functions':[n for n,t,i,v,z in symbols if t==2 and 0<i<len(sections)],'nonzero_executable_bytes':sum(sum(x!=0 for x in b[s[4]:s[4]+s[5]]) for s in sections if s[1]==1 and s[2]&4)}
 return (b,prefixes,metadata) if with_metadata else (b,prefixes)
def verify_module(path,expected=None):
 if expected is None:expected=json.loads((Path(__file__).resolve().parent.parent/'arm64-kcfi-fixture.json').read_text())['expected_entry_hashes']
 b,p,meta=inspect(path,True)
 if not meta['defined_functions']:
  assert meta['nonzero_executable_bytes']==0,'Unattributed executable code in data-only module'
  return {'format':'Data-only ELF: zero defined functions and no nonzero executable bytes','typed_functions':0,'applicability':'No function entry targets exist; CFI prefix not applicable','runtime_validation':False}
 assert p,'No actual AArch64 KCFI prefix/mapping pairs: '+str(path)
 assert all(v['hash']!=0 for v in p.values()),'Zero KCFI prefix'
 entries={}
 for name,hash_ in expected.items():
  if name in p:assert p[name]['hash']==hash_,f'Wrong {name} CFI type hash in {path}';entries[name]=hex(hash_)
 return {'format':'ARM64 4-byte prefix at function-4 with $d/$x ELF mappings','typed_functions':len(p),'entry_type_hashes':entries,'runtime_cfi_get_offset':4,'runtime_validation':False}
