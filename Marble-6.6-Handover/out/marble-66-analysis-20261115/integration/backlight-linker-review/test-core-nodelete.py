from pathlib import Path
import struct,hashlib,json,shutil
O=Path(__file__).resolve().parent;P=O.parent/'backlight-hal-audit/libsdmcore.private.so'
a=P.read_bytes();b=bytearray(a);assert hashlib.sha256(a).hexdigest()=='01031b2b1e0aacd18d52226ecf05b5f77b0db7b64ff2967bc01126eaae94c052'
phoff=struct.unpack_from('<Q',a,32)[0];phentsize,phnum=struct.unpack_from('<HH',a,54)
dynamic=[]
for i in range(phnum):
 off=phoff+i*phentsize;t,flags,fo,va,pa,fs,ms,al=struct.unpack_from('<IIQQQQQQ',a,off)
 if t==2:
  for d in range(fo,fo+fs,16):
   tag,val=struct.unpack_from('<QQ',a,d)
   if tag==0:break
   if tag==0x6ffffffb:dynamic.append((d,val))
assert len(dynamic)==1,dynamic
d,val=dynamic[0];struct.pack_into('<Q',b,d+8,val|8)
changed=[i for i,(x,y) in enumerate(zip(a,b)) if x!=y];assert changed and all(d+8<=i<d+16 for i in changed)
out=O/'libsdmcore.nodelete-test.so';out.write_bytes(b)
j={'status':'test_variant_only_not_formal_production_artifact','input_sha256':hashlib.sha256(a).hexdigest(),
   'output_sha256':hashlib.sha256(b).hexdigest(),'existing_DT_FLAGS_1_file_offset':d,'old_value':hex(val),'new_value':hex(val|8),
   'changed_byte_offsets':changed,'size_unchanged':len(a)==len(b),'only_existing_DT_FLAGS_1_value_changed':True}
(O/'core-nodelete-variant.json').write_text(json.dumps(j,indent=2)+'\n')
shutil.copyfile(out,Path('/var/tmp/marble-backlight-loader/rootfs/vendor/lib64/libsdmcore.so'))
print(json.dumps(j))
