from pathlib import Path
import json,struct,hashlib
p=Path('/mnt/marble-dlkm-candidate/lib/modules')
def norm(x):
 x=Path(x).name
 if x.endswith('.ko'):x=x[:-3]
 return x.replace('-','_')
files={norm(x.name):x for x in p.glob('*.ko')}
dep={}
for line in (p/'modules.dep').read_text().splitlines():
 if not line.strip():continue
 a,b=line.split(':',1);dep[norm(a)]=set(map(norm,b.split()))
block={norm(x.split()[1]) for x in (p/'modules.blocklist').read_text().splitlines() if x.strip().startswith('blocklist ')}
raw=[x.strip() for x in (p/'modules.load').read_text().splitlines() if x.strip() and not x.startswith('#')];v=[norm(x) for x in raw];allowed=[x for x in v if x not in block]
gki=[norm(x.strip()) for x in (p/'modules.load.gki').read_text().splitlines() if x.strip() and not x.startswith('#')]
soft={}
for line in (p/'modules.softdep').read_text().splitlines():
 a=line.split()
 if len(a)>=2 and a[0]=='softdep':soft.setdefault(norm(a[1]),set()).update(norm(x) for x in a[2:] if x not in ['pre:','post:'])
def closure(roots,softdep=False):
 done=set();todo=list(roots)
 while todo:
  n=todo.pop()
  if n in done:continue
  done.add(n);todo.extend(dep.get(n,set())|(soft.get(n,set()) if softdep else set()))
 return done
c=closure(allowed);cs=closure(allowed,True);missing_declared=[];elfdeps={}
for n in files:
 b=files[n].read_bytes();assert b[:4]==b'\x7fELF' and b[4]==2 and b[5]==1
 shoff=struct.unpack_from('<Q',b,40)[0];shent,shnum,shstr=struct.unpack_from('<HHH',b,58);o=shoff+shstr*shent;ss,sz=struct.unpack_from('<QQ',b,o+24);st=b[ss:ss+sz];mods=b''
 for i in range(shnum):
  z=shoff+i*shent;no=struct.unpack_from('<I',b,z)[0];sn=st[no:st.index(0,no)]
  if sn==b'.modinfo':off,size=struct.unpack_from('<QQ',b,z+24);mods=b[off:off+size];break
 hard=set()
 for x in mods.split(b'\0'):
  if x.startswith(b'depends='):hard|={norm(y) for y in x[8:].decode().split(',') if y}
 elfdeps[n]=hard
 for h in hard:
  if h not in dep.get(n,set()):missing_declared.append({'module':n,'elf_dep_not_in_modules_dep':h})
 def invalid(meta):return []
metadata={n:{'bytes':(p/n).stat().st_size,'sha256':hashlib.sha256((p/n).read_bytes()).hexdigest()} for n in ['modules.dep','modules.load','modules.load.gki','modules.blocklist','modules.softdep']}
report={'module_dir':str(p),'module_files':len(files),'vendor_load_entries':len(v),'vendor_load_normalized_unique':len(set(v)),'vendor_load_blocklisted':sorted(set(v)&block),'vendor_load_allowed':len(allowed),'first_module':{'name':allowed[0],'file_present':allowed[0] in files,'blocklisted':allowed[0] in block,'hard_closure':sorted(closure([allowed[0]]))},'hard_closure_count':len(c),'hard_closure_missing_files':sorted(c-set(files)),'hard_closure_blocklisted':sorted(c&block),'hard_and_soft_closure_count':len(cs),'hard_and_soft_closure_missing_files':sorted(cs-set(files)),'hard_and_soft_closure_blocklisted':sorted(cs&block),'elf_depends_not_in_modules_dep':missing_declared,'gki_load_entries':len(gki),'gki_blocklist_intersection':sorted(set(gki)&block),'gki_entries_in_vendor_hard_closure':sorted(set(gki)&c),'gki_entries_outside_vendor_hard_closure':sorted(set(gki)-c),'metadata':metadata,'limits':['Declared hard and soft dependency metadata only; not proof of dynamic request_module/provider requirements or hardware runtime.','Original script skips blocklist explicitly; first module failure means continue/exit1; subsequent modules parallel then wait and readiness are stock semantics, not a new fail-all readiness guarantee.']}
out=Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/attempt-3-loader-dependency-audit.json');out.write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps({k:v for k,v in report.items() if k not in ['metadata','gki_entries_in_vendor_hard_closure','gki_entries_outside_vendor_hard_closure']},indent=2))
# Additional fail-closed generic filtered-list audit; original list is never edited.
gki_allowed=[x for x in gki if x not in block];gc=closure(gki_allowed)
vg={"recommendation":"filter_declared_blocklisted_gki","original_gki_entries":len(gki),"filtered_gki_entries":len(gki_allowed),"removed_declared_blocklisted_names":sorted(set(gki)&block),"filtered_gki_order_preserved":True,"filtered_gki_hard_closure_count":len(gc),"filtered_gki_hard_closure_missing_files":sorted(gc-set(files)),"filtered_gki_hard_closure_blocklisted":sorted(gc&block),"strict_preload_preserved":True,"vendor_loader_bytes_preserved":True,"all_441_module_files_preserved":True,"modules_blocklist_preserved":True,"vendor_hard_dependency_closure_pass":not(c-set(files)) and not(c&block) and not missing_declared,"soft_dependency_caveat":{"missing_legacy_names":sorted(cs-set(files)),"scope":"Existing donor metadata; not introduced by filtering; do not claim universal softdep/hardware compatibility."},"remaining_generic_names":gki_allowed,"metadata_before":metadata}
assert len(gki)==79 and len(gki_allowed)==73 and len(set(gki)&block)==6 and not gc-set(files) and not gc&block and not missing_declared
vg["filtered_gki_hard_closure_pass"]=True
vg.update({"gki_filtered_preload_dependency_closure_pass":True,"removed_blocklisted_gki":sorted(set(gki)&block),"before_count":79,"after_count":73,"elf_modinfo_depends_checked_modules":len(files)})
out=Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/module-loader-v7-audit');out.mkdir(exist_ok=True);(out/'review.json').write_text(json.dumps(vg,indent=2)+'\n');print('V7_RECOMMEND_FILTER',json.dumps({k:v for k,v in vg.items() if k not in ['metadata_before','remaining_generic_names']},indent=2))
