"""Restore the stock cmd2 already-open mode-conflict error without allowing a switch.
No catch-all 5->14 mapping: only two MOV immediates in the proven conflict block.
"""
from pathlib import Path
import hashlib,json,struct
O=Path(__file__).resolve().parent
source=O.parent/'prepared-rpc/libcdsprpc.so'
original=source.read_bytes();expected='b76a26cd356204bf76b27d6e8deeed9803c1d4498828e0922950282085e8717d'
assert hashlib.sha256(original).hexdigest()==expected,'Unexpected input; refuse patch'
assert original[:6]==b'\x7fELF\x02\x01'
phoff=struct.unpack_from('<Q',original,32)[0];phentsize,phnum=struct.unpack_from('<HH',original,54)
loads=[]
for i in range(phnum):
 t,flags,off,va,pa,fs,ms,align=struct.unpack_from('<IIQQQQQQ',original,phoff+i*phentsize)
 if t==1:loads.append((va,off,fs,flags))
def offset(va):
 matches=[off+va-base for base,off,size,flags in loads if base<=va<base+size and flags&1]
 assert len(matches)==1;return matches[0]
patched=bytearray(original);changes=[]
for va,reg,purpose in [(0x45f94,4,'conflict diagnostic argument'),(0x45fa0,21,'conflict return value')]:
 off=offset(va);old=struct.pack('<I',0x52800000|(5<<5)|reg);new=struct.pack('<I',0x52800000|(14<<5)|reg)
 assert original[off:off+4]==old,(hex(va),original[off:off+4].hex())
 patched[off:off+4]=new
 changes.append({'virtual_address':hex(va),'file_offset':hex(off),'old':old.hex(),'new':new.hex(),'purpose':purpose})
delta=[i for i,(a,b) in enumerate(zip(original,patched)) if a!=b]
assert len(delta)==4 and len(patched)==len(original)
out=O/'libcdsprpc.so';out.write_bytes(patched)
manifest={'status':'offline_candidate_not_integrated_not_device_accepted','image_or_device_writes':False,'scope':'CDSP cmd2 already-open unsigned/signed mode conflict only','input':str(source),'input_sha256':expected,'output_sha256':hashlib.sha256(patched).hexdigest(),'size':len(patched),'patches':changes,'changed_byte_offsets':[hex(i) for i in delta],'unmodified':'all guard branches, comparisons, state stores, other errors, code layout, program/section headers, exports, dynamic tags, dependencies, RELRO, unwind metadata','source_contract':'stock-libcdsprpc.so unsigned helper 0x39c3c conflict returns14; caller V68/V69 allow14; donor helper 0x45de8 conflict returns5','risk':'Error semantics return to stock only; this does not create an unsigned PD or prove SNPE compatibility with an existing signed session. Full camera recovery unverified.'}
(O/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n');print(json.dumps(manifest,indent=2))
