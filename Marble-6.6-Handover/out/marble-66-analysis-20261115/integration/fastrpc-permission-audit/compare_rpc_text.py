import pathlib,struct,hashlib,json
r=pathlib.Path(r'<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\integration\camera-fastrpc-audit')
def sections(b):
 shoff=struct.unpack_from('<Q',b,40)[0];es,n,si=struct.unpack_from('<HHH',b,58);h=[struct.unpack_from('<IIQQQQIIQQ',b,shoff+i*es) for i in range(n)];s=h[si];names=b[s[4]:s[4]+s[5]];return {names[z[0]:names.index(0,z[0])].decode():b[z[4]:z[4]+z[5]] for z in h}
a=(r/'pixel-libadsprpc.so').read_bytes();sa=sections(a)
for f in ['pixel-libcdsprpc.so','rpc-library-inputs/libsdsprpc.so','prepared-rpc/libsdsprpc.so']:
 p=r/f
 if p.exists():
  b=p.read_bytes();s=sections(b);print(f,'text',len(s.get('.text',b'')),hashlib.sha256(s.get('.text',b'')).hexdigest(),'equal',s.get('.text')==sa['.text'])
  aa=sa['.text'];bb=s.get('.text',b'');diff=[i for i in range(min(len(aa),len(bb))) if aa[i]!=bb[i]];print('diff',len(diff),diff[:40])
print('adsprpc text',len(sa['.text']),hashlib.sha256(sa['.text']).hexdigest())