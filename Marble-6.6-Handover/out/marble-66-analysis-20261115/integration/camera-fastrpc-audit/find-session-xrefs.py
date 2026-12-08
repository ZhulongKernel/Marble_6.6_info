from pathlib import Path
import struct,json,subprocess
O=Path(__file__).resolve().parent;out={}
for version,p in [('stock',O/'stock-libcdsprpc.so'),('new',O/'prepared-rpc/libcdsprpc.so')]:
 data=p.read_bytes();po=struct.unpack_from('<Q',data,32)[0];ps,pc=struct.unpack_from('<HH',data,54);loads=[]
 for i in range(pc):
  ty,fl,off,va,_,size,mem,align=struct.unpack_from('<IIQQQQQQ',data,po+i*ps)
  if ty==1:loads.append((off,va,size,fl))
 strings=[]
 for needle in [b'session already open',b'set_unsigned_pd_attribute']:
  start=0
  while True:
   found=data.lower().find(needle,start)
   if found<0:break
   lo=data.rfind(b'\0',0,found)+1;hi=data.find(b'\0',found);text=data[lo:hi].decode(errors='replace');va=next(v+lo-o for o,v,s,f in loads if o<=lo<o+s);strings.append((va,text));start=hi+1
 refs=[]
 for off,va,size,flags in loads:
  if not flags&1:continue
  for j in range(0,size-40,4):
   ins=struct.unpack_from('<I',data,off+j)[0]
   if ins&0x9f000000!=0x90000000:continue
   rd=ins&31;imm=((ins>>29)&3)|(((ins>>5)&0x7ffff)<<2)
   if imm&(1<<20):imm-=1<<21
   page=((va+j)&~4095)+(imm<<12)
   for k in range(4,40,4):
    add=struct.unpack_from('<I',data,off+j+k)[0]
    if add&0xff000000!=0x91000000 or (add>>5)&31!=rd:continue
    addr=page+(((add>>10)&4095)<<(12 if add&(1<<22) else 0))
    for target,text in strings:
     if addr==target:refs.append({'adrp':hex(va+j),'add':hex(va+j+k),'string':text,'string_va':hex(target)})
 out[version]={'strings':strings,'references':refs}
 for r in refs:
  name=f'session-guard-{version}-{r["adrp"]}.asm';s=int(r['adrp'],16)
  (O/name).write_text(subprocess.check_output(['llvm-objdump-21','-d','--no-show-raw-insn',f'--start-address={s-160}',f'--stop-address={s+200}',str(p)],text=True))
(O/'session-guard-xrefs.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
