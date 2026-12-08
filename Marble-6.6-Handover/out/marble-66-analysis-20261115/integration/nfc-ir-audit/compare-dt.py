from pathlib import Path
import hashlib,json,struct
O=Path(__file__).resolve().parent;R=O.parent.parent

def decode(p):
 b=p.read_bytes();assert b[:4]==bytes.fromhex('d00dfeed')
 off,strings=struct.unpack_from('>II',b,8);stack=[];nodes={}
 while True:
  t=struct.unpack_from('>I',b,off)[0];off+=4
  if t==1:
   end=b.index(0,off);stack.append(b[off:end].decode());off=(end+4)&~3;nodes['/'.join(stack) or '/']={}
  elif t==2:stack.pop()
  elif t==3:
   n,s=struct.unpack_from('>II',b,off);off+=8;name=b[strings+s:b.index(0,strings+s)].decode()
   nodes['/'.join(stack) or '/'][name]=b[off:off+n];off=(off+n+3)&~3
  elif t==4:continue
  elif t==9:break
  else:raise AssertionError(t)
 return nodes
def cells(v):return list(struct.unpack('>'+str(len(v)//4)+'I',v))
def printable(v):
 if v and v[-1]==0 and all(c in [0,9,10,13] or 32<=c<127 for c in v):return v.rstrip(b'\0').decode().split('\0')
 return cells(v) if len(v)%4==0 else v.hex()
def semantics(nodes,suffix):
 path,props=next((p,v) for p,v in nodes.items() if p.endswith(suffix))
 handles={cells(v['phandle'])[0]:p for p,v in nodes.items() if 'phandle' in v}
 def subtree(p):
  return {n[len(p):] or '/':{k:printable(v) for k,v in row.items() if k not in ['phandle','linux,phandle']} for n,row in nodes.items() if n==p or n.startswith(p+'/')}
 def resolved(k,v):
  if k.startswith('pinctrl-') and k!='pinctrl-names':return [subtree(handles[x]) for x in cells(v)]
  if k in ['qcom,sn-irq','qcom,sn-ven','qcom,sn-firm','qcom,sn-clkreq','interrupt-parent']:
   x=cells(v);ref=nodes[handles[x[0]]]
   return {'controller_compatible':printable(ref.get('compatible',b'')),'specifier':x[1:]}
  if k.endswith('-supply'):
   ref=nodes[handles[cells(v)[0]]]
   return {n:printable(ref[n]) for n in ['regulator-name','regulator-min-microvolt','regulator-max-microvolt','regulator-always-on','regulator-boot-on'] if n in ref}
  return printable(v)
 return {'path':path,'properties':{k:resolved(k,v) for k,v in props.items() if k not in ['phandle','linux,phandle']},
         'bus_pinctrl':{k:resolved(k,v) for k,v in nodes[path.rsplit('/',1)[0]].items() if k in ['pinctrl-0','pinctrl-1','pinctrl-names','qcom,clk-freq-out']}}
oldp=R/'device-readonly/log-access-20261115T125034Z/current-fdt.dtb'
newp=R/'integration/dt/pixel_vendor-2_pixel-dtbo-7.merged.dtb'
a,b=decode(oldp),decode(newp);report={
 'scope':'stock actual 5.10 live FDT versus precomputed applicable donor DTB2+DTBO7; v6/v7 only add recovery dependency to donor DT. Not a captured 6.6 live FDT.',
 'inputs':{str(p.relative_to(R)):{'size':p.stat().st_size,'sha256':hashlib.sha256(p.read_bytes()).hexdigest()} for p in [oldp,newp]},'nodes':{}}
for suffix in ['/nq@28','/ir-spi@0']:
 x,y=semantics(a,suffix),semantics(b,suffix);xp,yp=x['properties'],y['properties']
 delta={k:{'stock':xp.get(k),'candidate':yp.get(k)} for k in sorted(xp.keys()|yp.keys()) if xp.get(k)!=yp.get(k)}
 report['nodes'][suffix]={'stock':x,'candidate':y,'resolved_property_differences':delta,'bus_pinctrl_equal':x['bus_pinctrl']==y['bus_pinctrl']}
(O/'dt-comparison.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps({k:{'resolved_property_differences':v['resolved_property_differences'],'bus_pinctrl_equal':v['bus_pinctrl_equal']} for k,v in report['nodes'].items()},indent=2))
