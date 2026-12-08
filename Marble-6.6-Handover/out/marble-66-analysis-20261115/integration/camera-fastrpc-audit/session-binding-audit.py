from pathlib import Path
import subprocess,re,json,hashlib
O=Path(__file__).resolve().parent
interesting={'remote_session_control','remote_handle64_open','remote_handle64_close','remote_handle64_invoke','remote_handle_open','remote_handle_invoke','rpcmem_alloc','rpcmem_free'}
report={}
for version,folder in [('stock',O/'rpc-library-inputs/stock/lib64'),('new',O/'prepared-rpc')]:
 for name in ['libadsprpc.so','libcdsprpc.so','libsdsprpc.so']:
  p=folder/name
  if not p.exists():
   p=Path('/mnt/marble-vendor-original/lib64')/name
  dynamic=subprocess.check_output(['readelf','-dW',str(p)],text=True)
  reloc=subprocess.check_output(['readelf','-rW',str(p)],text=True)
  symbols=subprocess.check_output(['readelf','-Ws',str(p)],text=True)
  slots={}
  for line in reloc.splitlines():
   vals=line.split()
   if len(vals)>=5 and vals[2]=='R_AARCH64_JUMP_SLOT' and vals[4].split('@')[0] in interesting:slots[vals[4].split('@')[0]]=int(vals[0],16)
  exports={}
  for line in symbols.splitlines():
   vals=line.split()
   if len(vals)>=8 and vals[7].split('@')[0] in interesting and vals[6]!='UND':exports[vals[7].split('@')[0]]={'address':int(vals[1],16),'binding':vals[4],'visibility':vals[5],'name':vals[7]}
  report[version+'/'+name]={'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'needed':re.findall(r'\(NEEDED\).*\[(.*?)\]',dynamic),'soname':re.findall(r'\(SONAME\).*\[(.*?)\]',dynamic),'symbolic':bool(re.search(r'\(SYMBOLIC\)|FLAGS.*SYMBOLIC',dynamic)),'flags':[x.strip() for x in dynamic.splitlines() if '(FLAGS)' in x or '(FLAGS_1)' in x],'jump_slots':slots,'exports':exports}
(O/'session-binding-static.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps({k:{q:v[q] for q in ['soname','symbolic','jump_slots']} for k,v in report.items()},indent=2))
