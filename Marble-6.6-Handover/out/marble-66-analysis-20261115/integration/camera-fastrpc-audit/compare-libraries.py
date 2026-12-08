import pathlib, subprocess, json, hashlib, re
R=pathlib.Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115')
O=R/'integration/camera-fastrpc-audit'
roots={'stock':pathlib.Path('/mnt/marble-rpc-stock'),'pixel':pathlib.Path('/mnt/marble-rpc-pixel')}
def run(*args): return subprocess.check_output(args,text=True)
def elf(p):
    dynamic=run('llvm-readelf-21','-d',str(p));symbols=run('llvm-readelf-21','--dyn-syms',str(p));versions=run('llvm-readelf-21','-V',str(p))
    exports={}; imports=[]
    for line in symbols.splitlines():
        v=line.split()
        if len(v)<8 or v[3] not in ('FUNC','OBJECT','NOTYPE'):continue
        if v[6]=='UND':imports.append(v[7])
        elif v[4] in ('GLOBAL','WEAK'):exports[v[7]]={'type':v[3],'bind':v[4],'visibility':v[5]}
    return {'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'size':p.stat().st_size,'needed':re.findall(r'\(NEEDED\).*\[(.*?)\]',dynamic),'soname':re.findall(r'\(SONAME\).*\[(.*?)\]',dynamic),'exports':exports,'imports':imports,'versions':versions}
data={}
for bits in ('lib','lib64'):
    for name in ('libadsprpc.so','libcdsprpc.so','libmdsprpc.so','libsdsprpc.so'):
        key=bits+'/'+name;data[key]={}
        for flavor,root in roots.items():
            p=root/key
            if not p.exists():data[key][flavor]={'absent':True};continue
            info=elf(p);data[key][flavor]=info
            d=O/'rpc-library-inputs'/flavor/bits;d.mkdir(parents=True,exist_ok=True);(d/name).write_bytes(p.read_bytes())
        if 'exports' in data[key]['stock'] and 'exports' in data[key]['pixel']:
            a=data[key]['stock']['exports'];b=data[key]['pixel']['exports'];data[key]['comparison']={'missing_exports':sorted(set(a)-set(b)),'added_exports':sorted(set(b)-set(a)),'changed_exports':{s:{'stock':a[s],'pixel':b[s]} for s in set(a)&set(b) if a[s]!=b[s]},'needed_added':sorted(set(data[key]['pixel']['needed'])-set(data[key]['stock']['needed']))}
        for dep in data[key]['pixel'].get('needed',[]):
            for flavor,root in roots.items():
                p=root/bits/dep
                if p.exists():
                    depkey=flavor+'/'+bits+'/'+dep
                    data.setdefault('_dependency_inventory',{})[depkey]=elf(p)
                    if flavor=='pixel':
                        d=O/'rpc-library-inputs'/flavor/bits;d.mkdir(parents=True,exist_ok=True);(d/dep).write_bytes(p.read_bytes())
(O/'rpc-library-comparison.json').write_text(json.dumps(data,indent=2)+'\n')
for k,v in data.items():
    if k.startswith('_'):continue
    print(k,json.dumps(v.get('comparison',v),ensure_ascii=False)[:2500])
