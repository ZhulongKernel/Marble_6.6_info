"""Regenerate native metadata and check actual init load graph; no module loads."""
from pathlib import Path
import fnmatch,json,shutil,subprocess,tempfile
norm=lambda n:Path(n).name.removesuffix('.ko').replace('-','_')
def lines(text):return [x.split('#',1)[0].strip() for x in text.splitlines() if x.split('#',1)[0].strip()]
def blocked(text):return {norm(x.split()[1]) for x in lines(text) if x.split()[0]=='blocklist'}
def dependency_graph(text):
 graph={}
 for line in lines(text):
  left,right=line.split(':',1);key=norm(left);assert key not in graph
  graph[key]=[norm(x) for x in right.split()]
 return graph
def closure(graph,roots,banned=()):
 visited=set();active=set();banned=set(banned)
 def visit(name):
  assert name in graph,f'Load dependency missing: {name}'
  assert name not in banned,f'Load dependency blocklisted: {name}'
  assert name not in active,f'Load dependency cycle: {name}'
  if name in visited:return
  active.add(name)
  for dep in graph[name]:visit(dep)
  active.remove(name);visited.add(name)
 for root in roots:visit(root)
 return visited
def soft_dependencies(text,names,builtin,aliases,early_names):
 edges={n:[] for n in names};unresolved=[];early_outside=[]
 for line in lines(text):
  parts=line.split();assert parts[0]=='softdep';owner=norm(parts[1]);assert owner in names
  for target in parts[2:]:
   if target in ['pre:','post:']:continue
   target=norm(target)
   if target in builtin:continue
   targets={target} if target in names else {norm(a[2]) for a in aliases if fnmatch.fnmatchcase(target,a[1]) and norm(a[2]) in names}
   if not targets:unresolved.append({'owner':owner,'dependency':target});continue
   edges[owner]+=sorted(targets)
   if owner in early_names and not targets<=early_names:early_outside.append({'owner':owner,'dependency':target,'late_only_providers':sorted(targets-early_names)})
 return edges,unresolved,early_outside
def derive(stage,release,build,baseline):
 sources=stage/'lib/modules'/release;names={norm(p.name):p.name for p in sources.glob('*.ko')};assert len(names)==441
 with tempfile.TemporaryDirectory(prefix='marble-final-depmod-') as temp:
  root=Path(temp);dest=root/'lib/modules'/release;dest.mkdir(parents=True)
  for name in names.values():shutil.copyfile(sources/name,dest/name)
  for name in ['modules.builtin','modules.builtin.modinfo']:
   if (build/name).exists():shutil.copyfile(build/name,dest/name)
  (dest/'modules.order').write_text('\n'.join(sorted(names.values()))+'\n')
  result=subprocess.run(['depmod','-e','-F',str(build/'System.map'),'-b',str(root),release],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,check=True)
  assert 'needs unknown symbol' not in result.stdout,result.stdout
  new={name:(dest/name).read_text() for name in ['modules.dep','modules.alias','modules.softdep']}
 builtin={norm(x) for x in (build/'modules.builtin').read_text().splitlines()}
 graph=dependency_graph(new['modules.dep']);assert set(graph)==set(names)
 for name,deps in graph.items():assert set(deps)<=set(names),f'Depmod names not shipped: {name}'
 old=baseline['dlkm']['metadata'];banned=blocked(old['modules.blocklist'])
 generic=[norm(x) for x in lines(old['modules.load.gki'])];assert len(generic)==73
 vendor=[norm(x) for x in lines(old['modules.load']) if norm(x) not in banned]
 generic_closure=closure(graph,generic,banned);vendor_closure=closure(graph,vendor,banned)
 early_names={norm(x) for x in baseline['vendor_boot']['early_module_paths']};assert len(early_names)==86
 early_meta=baseline['vendor_boot']['metadata'];early_roots=[norm(x) for x in lines(early_meta['lib/modules/modules.load'])]
 early_banned=blocked(early_meta['lib/modules/modules.blocklist']);early_closure=closure(graph,early_roots,early_banned);assert early_closure<=early_names,f'New early dependencies outside 86: {sorted(early_closure-early_names)}'
 # No metadata may depend on donor-only optional names without resolution.
 aliases=[line.split() for line in lines(new['modules.alias']) if line.startswith('alias ')]
 soft,unresolved,early_outside=soft_dependencies(new['modules.softdep'],set(names),builtin,aliases,early_names)
 audit={'status':'REFUSE_PACKAGE' if unresolved or early_outside else 'HARD_AND_SOFT_GRAPH_PRECHECK_PASS','unresolved_generated_softdeps':unresolved,'early_softdeps_with_only_late_providers':early_outside,'early_unresolved_softdeps':[x for x in unresolved if x['owner'] in early_names],'all_generated_softdep_text':new['modules.softdep'],'hard_graph_nodes':len(graph),'generic_hard_closure':len(generic_closure),'vendor_hard_closure':len(vendor_closure),'early_hard_closure':len(early_closure)}
 (Path(__file__).resolve().parent/'latest-load-check.json').write_text(json.dumps(audit,indent=2)+'\n')
 assert not unresolved,f'Unresolved generated softdeps: {unresolved}'
 assert not early_outside,f'Early softdep only available late: {early_outside}'
 combined={n:list(dict.fromkeys(graph[n]+soft[n])) for n in graph}
 closure(combined,generic,banned);closure(combined,vendor,banned)
 all_early=closure(combined,early_roots,early_banned);assert all_early<=early_names,f'Early hard+soft closure escapes: {sorted(all_early-early_names)}'
 def deptext(prefix,selected):
  return ''.join(prefix+names[n]+':'+''.join(' '+prefix+names[d] for d in graph[n])+'\n' for n in names if n in selected)
 dlkm={'modules.dep':deptext('/vendor_dlkm/lib/modules/',set(names)),'modules.alias':new['modules.alias'],'modules.softdep':new['modules.softdep']}
 early={'lib/modules/modules.dep':deptext('/lib/modules/',early_names),
  'lib/modules/modules.alias':'\n'.join(' '.join(a) for a in aliases if norm(a[2]) in early_names)+'\n',
  'lib/modules/modules.softdep':'\n'.join(line for line in lines(new['modules.softdep']) if norm(line.split()[1]) in early_names)+'\n'}
 return dlkm,early,{'status':'PASS','native_depmod_no_unknown_symbols':True,'441_modules_shipped':True,'generic73_hard_closure':len(generic_closure),'vendor_hard_closure':len(vendor_closure),'early86_hard_closure':len(early_closure),'early_hard_plus_soft_closure':len(all_early),'generated_softdeps_resolved':True,'early_softdeps_limited_to_early_or_builtin':True,'load_and_blocklist_bytes_preserved':True,'metadata_has_no_system_dlkm_paths':all('/system_dlkm/' not in v for v in [*dlkm.values(),*early.values()]),'native_depmod_output':result.stdout}
