import pathlib,struct,json,hashlib
O=pathlib.Path(__file__).resolve().parent;D=O/'prepared-rpc';D.mkdir(exist_ok=True)
report={}
for name in ['libadsprpc.so','libcdsprpc.so','libsdsprpc.so']:
 src=O/'rpc-library-inputs/pixel/lib64'/name;a=src.read_bytes();b=bytearray(a)
 phoff=struct.unpack_from('<Q',a,32)[0];phsize,phcount=struct.unpack_from('<HH',a,54);ph=[struct.unpack_from('<IIQQQQQQ',a,phoff+i*phsize) for i in range(phcount)]
 dyn=next(p for p in ph if p[0]==2);tags=[struct.unpack_from('<qQ',a,i) for i in range(dyn[2],dyn[2]+dyn[5],16)]
 strva=next(v for t,v in tags if t==5);load=next(p for p in ph if p[0]==1 and p[3]<=strva<p[3]+p[5]);stroff=load[2]+strva-load[3]
 matches=[]
 for t,v in tags:
  if t!=1:continue
  off=stroff+v;end=a.index(b'\0',off)
  if a[off:end]==b'libdmabufheap.so':matches.append((off,end))
 assert len(matches)==1
 lo,hi=matches[0];replacement=b'libmrpc_heap.so';assert len(replacement)<=hi-lo
 b[lo:hi+1]=replacement+b'\0'*(hi-lo+1-len(replacement))
 changed=[i for i,(x,y) in enumerate(zip(a,b)) if x!=y]
 assert len(a)==len(b) and all(lo<=i<=hi for i in changed)
 assert a[:lo]==b[:lo] and a[hi+1:]==b[hi+1:]
 for p in ph:
  if p[0]==1 and p[1]&1:assert a[p[2]:p[2]+p[5]]==b[p[2]:p[2]+p[5]]
 (D/name).write_bytes(b)
 report[name]={'source_sha256':hashlib.sha256(a).hexdigest(),'output_sha256':hashlib.sha256(b).hexdigest(),'only_changed_dynstr_range':[lo,hi],'changed_byte_count':len(changed),'size_unchanged':True,'elf_and_program_headers_unchanged':True,'all_executable_segments_unchanged':True,'dynamic_and_relro_locations_unchanged':True,'old_needed':'libdmabufheap.so','new_needed':'libmrpc_heap.so'}
(O/'rpc-dynstr-only-delta.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
