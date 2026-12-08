import pathlib,re
p=pathlib.Path(r'<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\integration\camera-fastrpc-audit\pixel-libadsprpc.asm')
a=p.read_text().splitlines();regs={};targets={0x2643b,0x2b879,0x25be8,0x3ec2}
for i,l in enumerate(a):
 m=re.search(r'adrp\s+(x\d+), (0x[0-9a-f]+)',l)
 if m:regs[m[1]]=(int(m[2],16),i)
 m=re.search(r'add\s+(x\d+), (x\d+), #(0x[0-9a-f]+)',l)
 if m and m[2] in regs:
  pg,j=regs[m[2]];v=pg+int(m[3],16)
  if i-j<18 and v in targets:
   print('\nTARGET',hex(v),'line',i+1);print('\n'.join(a[max(0,j-8):i+24]))