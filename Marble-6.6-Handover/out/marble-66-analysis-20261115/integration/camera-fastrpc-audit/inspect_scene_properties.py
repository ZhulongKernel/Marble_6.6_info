import pathlib,struct
p=pathlib.Path(r'<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\integration\camera-fastrpc-audit\stock-libcamera_scene.so');b=p.read_bytes();ph=struct.unpack_from('<Q',b,32)[0];es,n=struct.unpack_from('<HH',b,54);ps=[struct.unpack_from('<IIQQQQQQ',b,ph+i*es) for i in range(n)]
for va in [0x1b3c4,0x1b3f0,0x1b41c,0x1b448,0x1b474,0x1a73b,0x1a7d6]:
 o=next(p[2]+va-p[3] for p in ps if p[0]==1 and p[3]<=va<p[3]+p[5]);print(hex(va),b[o:b.index(0,o)].decode('utf8','replace'))
for va in [0x1b48d,0x1a86e]:
 o=next(p[2]+va-p[3] for p in ps if p[0]==1 and p[3]<=va<p[3]+p[5]);print(hex(va),b[o:b.index(0,o)].decode('utf8','replace'))
