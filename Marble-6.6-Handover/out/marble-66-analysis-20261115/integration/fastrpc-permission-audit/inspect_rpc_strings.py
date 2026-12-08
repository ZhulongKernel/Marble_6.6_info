import pathlib,struct,json
r=pathlib.Path(r'<WORKSPACE_ROOT>\out\marble-66-analysis-20261115')
b=(r/'integration/camera-fastrpc-audit/pixel-libadsprpc.so').read_bytes()
phoff=struct.unpack_from('<Q',b,32)[0]; ents,num=struct.unpack_from('<HH',b,54)
segs=[]
for i in range(num):
 p=struct.unpack_from('<IIQQQQQQ',b,phoff+i*ents)
 if p[0]==1: segs.append(p)
def off(va):
 for p in segs:
  if p[3]<=va<p[3]+p[5]:return p[2]+va-p[3]
def st(va):
 o=off(va);return b[o:b.index(0,o)].decode('utf-8','replace')
for va in [0x78f4,0x17cf3,0x6cf9,0x6d31,0x1d2ff,0x1e749,0x1e70d,0x78bc,0x18afb,0x1214f,0x15e2b]:print(hex(va),repr(st(va)))
for term in [b'fastrpc_shell_',b'/vendor/dsp/',b'/vendor/dsp/xdsp/',b'ADSP_LIBRARY_PATH',b'DSP_LIBRARY_PATH']:
 start=0
 while True:
  o=b.find(term,start)
  if o<0:break
  va=next(p[3]+o-p[2] for p in segs if p[2]<=o<p[2]+p[5])
  print(hex(va),repr(b[o:b.index(0,o)].decode('utf8','replace')));start=o+1
for va in [0xe34d,0xc441,0x21ea9,0x20460,0xce76,0x2150a]: print(hex(va),repr(st(va)))
for va in [0x740f8,0x74100,0x74108,0x74110]:
 o=off(va);print('ptr',hex(va),hex(struct.unpack_from('<Q',b,o)[0]))

for va in [0x22316,0x29d86,0x2871a,0xc92a]:print(hex(va),repr(st(va)))
