"""Offline experimental DTBO layout: no phone write or DTBO image creation."""
from pathlib import Path
import hashlib,json,struct,subprocess,tempfile
O=Path(__file__).resolve().parent;R=O.parents[1];C=R/'candidate-v7-backlight-camera-rpc';be=lambda d,o:struct.unpack_from('>I',d,o)[0];le=lambda d,o:struct.unpack_from('<I',d,o)[0];al=lambda n:(n+4095)//4096*4096
def tree(data):
 off=be(data,8);strings=be(data,12);stack=[];out={}
 while True:
  t=be(data,off);off+=4
  if t==1:
   end=data.index(0,off);stack.append(data[off:end].decode());off=(end+4)&~3;out['/'.join(stack)+'/@node']=''
  elif t==2:stack.pop()
  elif t==3:
   size=be(data,off);name=be(data,off+4)+strings;off+=8;end=data.index(0,name);out[('/'.join(stack)+'/'+data[name:end].decode()).replace('//','/')]=data[off:off+size].hex();off=(off+size+3)&~3
  elif t==4:continue
  elif t==9:break
  else:raise ValueError(t)
 return out
def changes(a,b):
 x=tree(a);y=tree(b);return {'added':{k:v for k,v in y.items() if k not in x},'removed':{k:v for k,v in x.items() if k not in y},'changed':{k:[v,y[k]] for k,v in x.items() if k in y and y[k]!=v}}
with (C/'dtbo.img').open('rb') as f:
 h=f.read(32);assert be(h,0)==0xd7b7ab1e;size,count,start=[be(h,k) for k in [12,16,20]];f.seek(start);entries=f.read(size*count);overlays=[]
 for i in range(count):n,p=[be(entries,i*size+k) for k in [0,4]];f.seek(p);overlays.append(f.read(n))
with (C/'vendor_boot.img').open('rb') as f:
 h=f.read(4096);assert h[:8]==b'VNDRBOOT';f.seek(4096+al(le(h,24)));bundle=f.read(le(h,2100))
bases=[];off=0
while off<len(bundle):
 assert be(bundle,off)==0xd00dfeed;n=be(bundle,off+4);bases.append(bundle[off:off+n]);off+=n
assert len(bases)==4 and len(overlays)==9
rows=[];new_overlays=[]
with tempfile.TemporaryDirectory(prefix='marble-ramoops-layout-') as temp:
 d=Path(temp)
 for i,raw in enumerate(overlays):
  assert raw==(R/f'integration/dt/pixel-dtbo-{i}.dtb').read_bytes()
  props=tree(raw);targets={}
  for name in ['ramoops@0xa7000000','mtdoops_pmsg@0xa7000000']:
   matches=[k[:-6] for k in props if k.endswith('/'+name+'/@node')];assert len(matches)==1,(i,name,matches);targets[name]=matches[0]
  a=targets['ramoops@0xa7000000'];b=targets['mtdoops_pmsg@0xa7000000']
  for path in [a,b]:assert props[path+'/pmsg-size']=='00200000' and props[path+'/console-size']=='00200000'
  p=d/f'ov-{i}.dtb';p.write_bytes(raw)
  for path,name,value in [(a,'pmsg-size','100000'),(a,'record-size','100000'),(b,'pmsg-size','100000')]:subprocess.run(['fdtput','-t','x',str(p),path,name,value],check=True)
  new=p.read_bytes();delta=changes(raw,new);assert delta=={'added':{a+'/record-size':'00100000'},'removed':{},'changed':{a+'/pmsg-size':['00200000','00100000'],b+'/pmsg-size':['00200000','00100000']}}
  new_overlays.append(new);(O/f'overlay-{i}.dtb').write_bytes(new);rows.append({'overlay':i,'ramoops_node':a,'mtdoops_node':b,'semantic_diff':delta,'sha256':hashlib.sha256(new).hexdigest()})
 matrix=[]
 for i,base in enumerate(bases):
  bp=d/'base.dtb';bp.write_bytes(base)
  for j,(old,new) in enumerate(zip(overlays,new_overlays)):
   op=d/'old.dtb';np=d/'new.dtb';op.write_bytes(old);np.write_bytes(new);a=d/'oldmerged.dtb';b=d/'newmerged.dtb'
   x=subprocess.run(['fdtoverlay','-i',str(bp),'-o',str(a),str(op)],capture_output=True);y=subprocess.run(['fdtoverlay','-i',str(bp),'-o',str(b),str(np)],capture_output=True);assert x.returncode==y.returncode
   row={'base':i,'overlay':j,'applicable':x.returncode==0}
   if x.returncode==0:
    delta=changes(a.read_bytes(),b.read_bytes());assert not delta['removed'] and len(delta['added'])==1 and len(delta['changed'])==2
    assert list(delta['added'].values())==['00100000'] and all(v==['00200000','00100000'] for v in delta['changed'].values());row['semantic_diff']=delta
   matrix.append(row)
assert sum(x['applicable'] for x in matrix)==17 and len(matrix)==36
report={'status':'OFFLINE_DTB_LAYOUT_TESTED_NOT_PACKAGED_NOT_BOOTED','current_live':{'address':'0xa7000000','size':4194304,'console':2097152,'pmsg':2097152,'record':0},'experiment':{'address':'0xa7000000','size':4194304,'record':1048576,'console':2097152,'pmsg':1048576,'mtdoops_pmsg':1048576},'overlay_count':len(rows),'matrix_pairs':len(matrix),'applicable_pairs':17,'all_other_properties_unchanged':True,'based_on_kernel_layout':'fs/pstore/ram.c: dmesg then console then pmsg; drivers/mtd/mtdoops.c locates pmsg from end of reserved region','limitations':['prior console/pmsg data will be reinterpreted by changed layout; old contents may be lost','RAM persistence across power cycles or hard resets is unproven','must ensure firmware/bootloader does not depend on old layout','does not capture an unresponsive kernel without a panic or reset preserving memory','no on-device test, no boot image or DTBO created'],'overlays':rows,'matrix':matrix}
(O/'layout-verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({k:report[k] for k in ['status','current_live','experiment','overlay_count','matrix_pairs','applicable_pairs','limitations']},indent=2))
