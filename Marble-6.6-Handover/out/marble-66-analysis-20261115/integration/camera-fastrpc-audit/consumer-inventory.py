import pathlib,struct,json
R=pathlib.Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115');O=R/'integration/camera-fastrpc-audit';V=pathlib.Path('/mnt/marble-rpc-stock')
rpc={'libadsprpc.so','libcdsprpc.so','libmdsprpc.so','libsdsprpc.so'}
def dependencies(path):
 with path.open('rb') as f:
  h=f.read(64)
  if h[:4]!=b'\x7fELF' or h[5]!=1:return None
  is64=h[4]==2
  off=struct.unpack_from('<Q' if is64 else '<I',h,32 if is64 else 28)[0];ps,pc=struct.unpack_from('<HH',h,54 if is64 else 42)
  f.seek(off);ph=[]
  for n in range(pc):
   p=struct.unpack('<IIQQQQQQ' if is64 else '<IIIIIIII',f.read(ps))
   if is64:ph.append((p[0],p[2],p[3],p[5]))
   else:ph.append((p[0],p[1],p[2],p[4]))
  dyn=next((p for p in ph if p[0]==2),None)
  if not dyn:return (64 if is64 else 32,[])
  f.seek(dyn[1]);db=f.read(dyn[3]);tags=[struct.unpack_from('<qQ' if is64 else '<iI',db,n) for n in range(0,len(db),16 if is64 else 8)]
  st=next((v for t,v in tags if t==5),None)
  if st is None:return (64 if is64 else 32,[])
  seg=next(p for p in ph if p[0]==1 and p[2]<=st<p[2]+p[3]);base=seg[1]+st-seg[2];needed=[]
  for tag,val in tags:
   if tag!=1:continue
   f.seek(base+val);needed.append(f.read(512).split(b'\0',1)[0].decode())
  return (64 if is64 else 32,needed)
found=[];errors=[];counts={32:0,64:0}
for dirname in ['lib','lib64','bin']:
 for p in (V/dirname).rglob('*'):
  if not p.is_file() or p.is_symlink():continue
  try:
   result=dependencies(p)
   if result is None:continue
   bits,needed=result;counts[bits]+=1;matches=sorted(set(needed)&rpc)
   if matches:found.append({'path':'/vendor/'+str(p.relative_to(V)),'bits':bits,'rpc_needed':matches})
  except Exception as e:errors.append({'path':str(p),'error':str(e)})
report={'scope':'Actual frozen v7 vendor ELF DT_NEEDED only; excludes runtime dlopen names, APK archives and other partitions.','elf_scanned':counts,'errors':errors,'consumers':found,'consumer_counts':{str(bits):sum(x['bits']==bits for x in found) for bits in [32,64]}}
(O/'stock-vendor-rpc-consumers.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({k:v for k,v in report.items() if k!='consumers'}));print('32-bit consumers',*[x for x in found if x['bits']==32],sep='\n')
