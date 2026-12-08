import pathlib,subprocess,json,re,shutil,hashlib
R=pathlib.Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115');O=R/'integration/camera-fastrpc-audit';T=pathlib.Path('/var/tmp/marble-rpc-loader')
V=pathlib.Path('/mnt/marble-rpc-stock');P=pathlib.Path('/mnt/marble-rpc-pixel');S=pathlib.Path('/mnt/marble-rpc-system/system');A=pathlib.Path('/mnt/marble-rpc-runtime');N=pathlib.Path('/mnt/marble-rpc-vndk')
replacements=['libadsprpc.so','libcdsprpc.so','libsdsprpc.so'];additions=[]
def locate(name):
 if name in replacements:return P/'lib64'/name
 for base in [A/'lib64/bionic',V/'lib64',N/'lib64',S/'lib64']:
  if (base/name).exists():return base/name
 if (P/'lib64'/name).exists():
  additions.append(name);return P/'lib64'/name
 raise FileNotFoundError(name)
def symbols(p):
 s=subprocess.check_output(['llvm-readelf-21','--dyn-syms',str(p)],text=True);ex=set();im=[]
 for line in s.splitlines():
  a=line.split()
  if len(a)<8 or a[3] not in ('FUNC','OBJECT','NOTYPE','TLS'):continue
  name=a[7].replace('@@','@')
  if a[6]=='UND':
   if a[4]!='WEAK':im.append(name)
  elif a[4] in ('GLOBAL','WEAK'):
   ex.add(name);ex.add(name.split('@')[0])
 return ex,im
queue=list(replacements);entries={};missing=[]
while queue:
 name=queue.pop(0)
 if name in entries:continue
 try:p=locate(name)
 except FileNotFoundError:missing.append(name);continue
 dynamic=subprocess.check_output(['llvm-readelf-21','-d',str(p)],text=True);needed=re.findall(r'\(NEEDED\).*\[(.*?)\]',dynamic)
 ex,im=symbols(p);entries[name]={'source':str(p),'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'needed':needed,'exports':sorted(ex),'imports':im};queue.extend(needed)
 target=T/'lib64'/name;target.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,target)
for name,e in entries.items():
 scope=set();seen=set();todo=[name]
 while todo:
  node=todo.pop(0)
  if node in seen or node not in entries:continue
  seen.add(node);scope.update(entries[node]['exports']);todo.extend(entries[node]['needed'])
 e['unresolved_in_recursive_local_scope']=sorted(set(e['imports'])-scope)
data={'status':'static_closure_only_namespace_and_runtime_pending','replacements':replacements,'additions':sorted(set(additions)),'missing_libraries':sorted(set(missing)),'all_imports_resolved':not missing and not any(e['unresolved_in_recursive_local_scope'] for e in entries.values()),'entries':entries}
(O/'recursive-closure.json').write_text(json.dumps(data,indent=2)+'\n');print(json.dumps({k:v for k,v in data.items() if k!='entries'}));print('unresolved',[(n,e['unresolved_in_recursive_local_scope']) for n,e in entries.items() if e['unresolved_in_recursive_local_scope']])
# Retain raw selected linker and actual stock library closure for local probe.
shutil.copyfile(A/'bin/linker64',T/'linker64')
