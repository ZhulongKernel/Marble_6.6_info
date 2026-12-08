import pathlib,subprocess,json,re,hashlib,shutil
R=pathlib.Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115');O=R/'integration/backlight-linker-review';T=pathlib.Path('/var/tmp/marble-backlight-loader')
text=(R/'device-test/attempt-4/confirmed-resume-failure-143951Z/ld.config.txt').read_text();section=text.split('[vendor]\n')[1].split('\n[')[0];cfg={}
for line in section.splitlines():
 m=re.match(r'([^#=+]+?)\s*(\+?=)\s*(.*)',line)
 if not m:continue
 k,op,v=m.groups();k=k.strip();cfg[k]=cfg.get(k,[])+[v] if op=='+=' else [v]
mounts={'/vendor':'/mnt/marble-vendor-original','/system_ext':'/mnt/marble-bl-system-ext','/system':'/mnt/marble-bl-system/system','/apex/com.android.runtime':'/mnt/marble-bl-runtime','/apex/com.android.vndk.v32':'/mnt/marble-bl-vndk'}
replace={'libsdmcore.so'};addition={'libmb_blfix.so'}
def physical(path):
 for prefix,mount in sorted(mounts.items(),key=lambda x:-len(x[0])):
  if path.startswith(prefix+'/'):
   p=pathlib.Path(mount+path[len(prefix):])
   if p.is_symlink():
    target=str(p.readlink())
    if target.startswith('/'):return physical(target)
   return p
 return None
def resolve(ns,name,seen=None):
 seen=set() if seen is None else seen
 if ns in seen:return None
 seen.add(ns)
 if ns=='default' and name in replace|addition:
  p=R/'integration/backlight-hal-audit'/({'libsdmcore.so':'libsdmcore.nodelete.so','libmb_blfix.so':'libmb_blfix.so'}[name])
  if p.exists():return ns,p,'/vendor/lib64/'+name
 for directory in cfg.get('namespace.'+ns+'.search.paths',[]):
  path=directory.replace('${LIB}','lib64')+'/'+name;p=physical(path)
  if p and p.exists():return ns,p,path
 for link in ','.join(cfg.get('namespace.'+ns+'.links',[])).split(','):
  if not link:continue
  allowed=':'.join(cfg.get(f'namespace.{ns}.link.{link}.shared_libs',[])).split(':')
  all_libs=cfg.get(f'namespace.{ns}.link.{link}.allow_all_shared_libs')==['true']
  if name not in allowed and not all_libs:continue
  found=resolve(link,name,seen.copy())
  if found:return found
 return None
def info(p):
 syms=subprocess.check_output(['llvm-readelf-21','--dyn-syms',str(p)],text=True);exports=set();imports=[]
 for line in syms.splitlines():
  v=line.split()
  if len(v)<8:continue
  name=v[7].replace('@@','@')
  if v[6]=='UND':
   if v[4]!='WEAK':imports.append(name)
  elif v[4] in ('GLOBAL','WEAK'):
   exports.add(name);exports.add(name.split('@')[0])
 dynamic=subprocess.check_output(['llvm-readelf-21','-d',str(p)],text=True)
 return re.findall(r'\(NEEDED\).*\[(.*?)\]',dynamic),exports,imports
todo=[('default',n) for n in sorted(replace)];entries={};missing=[]
while todo:
 start,name=todo.pop(0);found=resolve(start,name)
 if not found:missing.append([start,name]);continue
 ns,p,logical=found;key=ns+'/'+name
 if key in entries:continue
 deps,ex,im=info(p);resolved=[]
 for dep in deps:
  f=resolve(ns,dep)
  if f:resolved.append(f[0]+'/'+dep)
  else:missing.append([ns,dep])
  todo.append((ns,dep))
 entries[key]={'source':str(p),'logical':logical,'namespace':ns,'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'needed':deps,'resolved':resolved,'exports':sorted(ex),'imports':im}
 dest=T/'namespaces'/ns/name;dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,dest)
for key,e in entries.items():
 scope=set();seen=set();todo=[key]
 while todo:
  n=todo.pop(0)
  if n in seen or n not in entries:continue
  seen.add(n);scope.update(entries[n]['exports']);todo.extend(entries[n]['resolved'])
 e['unresolved_in_recursive_scope']=sorted(set(e['imports'])-scope)
report={'status':'namespace_aware_static_only','namespace_config_sha256':hashlib.sha256(text.encode()).hexdigest(),'missing_libraries':sorted(set(map(tuple,missing))),'entries':entries,'unresolved':{k:e['unresolved_in_recursive_scope'] for k,e in entries.items() if e['unresolved_in_recursive_scope']}}
(O/'namespace-closure.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({k:v for k,v in report.items() if k!='entries'}))
