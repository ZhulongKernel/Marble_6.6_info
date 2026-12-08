"""Add a second RELRO header only in verified unreferenced PHDR slack.
Does not relocate segments or enlarge the original RELRO across executable pages.
"""
import struct,sys,json,hashlib
from pathlib import Path
src,dst=map(Path,sys.argv[1:3]); b=bytearray(src.read_bytes())
h=struct.unpack_from('<16sHHIQQQIHHHHHH',b)
assert h[0][:6]==b'\x7fELF\x02\x01' and h[2]==183 and h[9]==56
off,count=h[5],h[10]
ph=[list(struct.unpack_from('<IIQQQQQQ',b,off+i*56)) for i in range(count)]
sh=[struct.unpack_from('<IIQQQQIIQQ',b,h[6]+i*h[11]) for i in range(h[12])]
dyn=next(p for p in ph if p[0]==2)
load=next(p for p in ph if p[0]==1 and p[3]<=dyn[3] and dyn[3]+dyn[6]<=p[3]+p[6])
assert load[1]==6 and load[3]%4096==0
assert not any(p[0]==0x6474e552 and p[3]<=dyn[3]<p[3]+p[6] for p in ph)
start=off+count*56; end=start+56
assert end<=len(b)
# All active section bytes, section table and ELF header must stay untouched.
occupied=[(s[4],s[4]+s[5]) for s in sh if s[1]!=8 and s[5]]
occupied += [(0,h[8]),(h[6],h[6]+h[11]*h[12])]
assert all(end<=a or start>=z for a,z in occupied), 'no safe PHDR slack'
assert any(p[0]==1 and p[2]<=off and end<=p[2]+p[5] for p in ph)
# New protected segment must contain metadata only, never code or writable data.
names=sh[h[13]]; ns=b[names[4]:names[4]+names[5]]
allowed={'.interp','.note.android.ident','.note.gnu.build-id','.note.gnu.property','.dynsym','.dynstr','.dynamic'}
covered=[]
for s in sh:
    if s[2]&2 and s[5] and load[3]<=s[3]<load[3]+load[6]:
        name=bytes(ns[s[0]:]).split(b'\0',1)[0].decode()
        assert name in allowed,name
        covered.append(name)
new=[0x6474e552,4,load[2],load[3],load[4],load[5],(load[6]+4095)&~4095,1]
struct.pack_into('<IIQQQQQQ',b,start,*new)
struct.pack_into('<H',b,56,count+1)
for i,p in enumerate(ph):
    if p[0]==6:
        assert p[2]==off and p[5]==count*56
        p[5]=p[6]=(count+1)*56
        struct.pack_into('<IIQQQQQQ',b,off+i*56,*p)
dst.write_bytes(b)
report={'input_sha256':hashlib.sha256(src.read_bytes()).hexdigest(),'output_sha256':hashlib.sha256(b).hexdigest(),'header_slack':[start,end],'new_relro':[new[3],new[3]+new[6]],'metadata_only':covered,'program_headers':count+1}
dst.with_suffix(dst.suffix+'.relro.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps(report))
