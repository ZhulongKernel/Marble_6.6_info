"""Generate an offline ELF variant. Never patch an installed or frozen image."""
from pathlib import Path
import hashlib,json,struct
O=Path(__file__).resolve().parent;src=O.parent/'attempt-4-hal-audit/vendor.xiaomi.sensor.citsensorservice@2.0-impl.so';dest=O/'citsensor-empty-guard.so'
data=bytearray(src.read_bytes());assert hashlib.sha256(data).hexdigest()=='186d5f610b9eb996242151b28f21c64d14b5452bd513fe57df019ae184a66577'
assert not dest.exists() and data[0xc4f00:0xc4f14]==bytes(20)
assert struct.unpack_from('<I',data,0xad184)[0]==0xf9405a68 and struct.unpack_from('<I',data,0xad188)[0]==0xf9414a60
phoff=struct.unpack_from('<Q',data,32)[0];phentsize,phnum=struct.unpack_from('<HH',data,54);assert phentsize==56
matches=[]
for i in range(phnum):
 off=phoff+i*phentsize;t,flags,fo,va,pa,fs,ms,align=struct.unpack_from('<IIQQQQQQ',data,off)
 if t==1 and flags==5 and fo==0x9f000:matches.append((off,fs,ms))
assert len(matches)==1 and matches[0][1:]==(0x25f00,0x25f00)
def b(src,dest):
 delta=dest-src;assert delta%4==0 and -(1<<27)<=delta<(1<<27);return 0x14000000|((delta>>2)&0x3ffffff)
def beq(src,dest):
 delta=dest-src;assert delta%4==0 and -(1<<20)<=delta<(1<<20);return 0x54000000|(((delta>>2)&0x7ffff)<<5)
stub=[0xf9405669,0xeb09011f,beq(0xc4f08,0xad224),0xf9414a60,b(0xc4f10,0xad18c)]
struct.pack_into('<I',data,0xad188,b(0xad188,0xc4f00));struct.pack_into('<5I',data,0xc4f00,*stub)
ph=matches[0][0];struct.pack_into('<Q',data,ph+32,0x25f14);struct.pack_into('<Q',data,ph+40,0x25f14)
dest.write_bytes(data)
result={'scope':'offline candidate; frame callback drops frame when vector begin==end, unlocks mutex, preserves tracing and skips invalid read','source_sha256':'186d5f610b9eb996242151b28f21c64d14b5452bd513fe57df019ae184a66577','output_sha256':hashlib.sha256(data).hexdigest(),'branch_offset':'0xad188','stub_offset':'0xc4f00','rx_filesz_old':'0x25f00','rx_filesz_new':'0x25f14','runtime_device':'NOT TESTED','empty_frame_handling':'drops frame; does not synthesize display metadata','limit':'not a fix for missing OEM display event interface, sensors or sleep death'}
(O/'patch-metadata.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
