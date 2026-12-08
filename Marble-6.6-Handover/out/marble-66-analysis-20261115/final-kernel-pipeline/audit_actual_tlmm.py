"""Inspect actual signed default DTB/DTBO binaries, not a source-tree guess."""
from pathlib import Path
import hashlib,json,struct,subprocess,tempfile
from image_layout import vendor_parts
O=Path(__file__).resolve().parent;B=O.parent/'candidate-v7-combined-hal'
def decode(b):
 assert b[:4]==bytes.fromhex('d00dfeed');off,strings=struct.unpack_from('>II',b,8);stack=[];nodes={}
 while True:
  token=struct.unpack_from('>I',b,off)[0];off+=4
  if token==1:
   end=b.index(0,off);stack.append(b[off:end].decode());off=(end+4)&~3;nodes['/'.join(stack) or '/']={}
  elif token==2:stack.pop()
  elif token==3:
   length,nameoff=struct.unpack_from('>II',b,off);off+=8;name=b[strings+nameoff:b.index(0,strings+nameoff)].decode();nodes['/'.join(stack) or '/'][name]=b[off:off+length];off=(off+length+3)&~3
  elif token==4:continue
  elif token==9:return nodes
  else:raise AssertionError(token)
def cells(b):return list(struct.unpack('>'+str(len(b)//4)+'I',b))
def strings(b):return b.rstrip(b'\0').decode().split('\0') if b else []
_,_,bundle,_,_=vendor_parts((B/'vendor_boot.img').read_bytes());data=(B/'dtbo.img').read_bytes();head=struct.unpack_from('>8I',data);assert head[0]==0xd7b7ab1e and head[4]==9
bases=[];offset=0
while offset<len(bundle):
 length=struct.unpack_from('>I',bundle,offset+4)[0];bases.append(bundle[offset:offset+length]);offset+=length
overlays=[]
for i in range(head[4]):
 size,start,*_=struct.unpack_from('>8I',data,head[5]+i*head[3]);overlays.append(data[start:start+size])
rows=[]
with tempfile.TemporaryDirectory(prefix='marble-actual-tlmm-') as temp:
 t=Path(temp)
 for bi,base in enumerate(bases):
  (t/'base').write_bytes(base)
  for oi,overlay in enumerate(overlays):
   (t/'overlay').write_bytes(overlay);r=subprocess.run(['fdtoverlay','-i',t/'base','-o',t/'merged',t/'overlay'],stdout=subprocess.PIPE,stderr=subprocess.PIPE)
   if r.returncode:continue
   nodes=decode((t/'merged').read_bytes());handles={cells(v['phandle'])[0]:path for path,v in nodes.items() if 'phandle' in v}
   vm=[path for path,v in nodes.items() if b'qcom,tlmm-vm-irq\0' in v.get('compatible',b'')]
   pins=[]
   for path,v in nodes.items():
    if not path.endswith('/pinctrl@f000000'):continue
    parentpath=path
    while 'interrupt-parent' not in nodes[parentpath] and parentpath!='/':parentpath=parentpath.rsplit('/',1)[0] or '/'
    irq_parent=handles[cells(nodes[parentpath]['interrupt-parent'])[0]]
    pins.append({'path':path,'compatible':strings(v.get('compatible',b'')),'status':strings(v.get('status',b'')),'interrupts':cells(v.get('interrupts',b'')),'interrupt_parent':irq_parent,'interrupt_parent_compatible':strings(nodes[irq_parent].get('compatible',b''))})
   rows.append({'base':bi,'overlay':oi,'tlmm_vm_irq_compatible_nodes':vm,'pinctrl':pins})
assert len(rows)==17 and all(not row['tlmm_vm_irq_compatible_nodes'] for row in rows)
assert all(len(row['pinctrl'])==1 and row['pinctrl'][0]['interrupts']==[0,208,4] and 'arm,gic-v3' in row['pinctrl'][0]['interrupt_parent_compatible'] for row in rows)
report={'status':'PASS_ACTUAL_SIGNED_DEFAULT_DT_NO_TLMM_VM_IRQ_DEPENDENCY','input_sha256':{n:hashlib.sha256((B/n).read_bytes()).hexdigest() for n in ['vendor_boot.img','dtbo.img']},'base_count':len(bases),'overlay_count':len(overlays),'applicable_combinations':len(rows),'all_no_qcom_tlmm_vm_irq_compatible':True,'all_primary_tlmm_irq_parent_gic_spi208':True,'selected_default_source':'candidate-v7-combined-hal','rows':rows,'limit':'Binary topology only; not new-kernel live DT capture or proof for an alternate DTBO'}
(O/'actual-tlmm-softdep-audit.json').write_text(json.dumps(report,indent=2)+'\n');print(report['status'])
