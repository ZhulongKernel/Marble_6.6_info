#!/bin/bash
set -euo pipefail
O=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit
for name in libadsprpc.so libcdsprpc.so libsdsprpc.so; do
 llvm-readelf-21 --version-info "$O/rpc-library-inputs/stock/lib64/$name" > "$O/versions-stock-$name.txt"
 llvm-readelf-21 --version-info "$O/prepared-rpc/$name" > "$O/versions-prepared-$name.txt"
done
llvm-readelf-21 -h -l -d -s "$O/libmrpc_heap.so" > "$O/bridge-elf.txt"
python3 - <<'PY'
import pathlib,json,hashlib,subprocess
O=pathlib.Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit')
F=pathlib.Path('/var/tmp/marble-rpc-loader/rootfs')
def item(p):return {'size':p.stat().st_size,'sha256':hashlib.sha256(p.read_bytes()).hexdigest()}
paths=[p for base in ['vendor/lib64','system/lib64','apex','linkerconfig'] for p in (F/base).rglob('*') if p.is_file()]
paths += [F/'vendor/bin/rpc_link_probe',F/'vendor/bin/rpc_single_probe',F/'qemu']
j={'scope':'Actual isolated Android namespace test inputs; not candidate image contents or DSP hardware execution',
   'input_files':{str(p.relative_to(F)):item(p) for p in sorted(paths)},
   'tools':{'clang':subprocess.check_output(['clang-21','--version'],text=True).splitlines()[0],
            'qemu':subprocess.check_output(['/usr/bin/qemu-aarch64','--version'],text=True).splitlines()[0]}}
(O/'android-loader-inputs.json').write_text(json.dumps(j,indent=2)+'\n')
def exports(p):
 out={}
 for line in subprocess.check_output(['llvm-readelf-21','--dyn-syms','--wide',str(p)],text=True).splitlines():
  a=line.split()
  if len(a)>=8 and a[0].endswith(':') and a[6]!='UND' and a[4] in ['GLOBAL','WEAK']:
   out[a[7]]={'type':a[3],'bind':a[4],'visibility':a[5]}
 return out
proof={}
for name in ['libadsprpc.so','libcdsprpc.so','libsdsprpc.so']:
 old=exports(O/'rpc-library-inputs/stock/lib64'/name);new=exports(O/'prepared-rpc'/name)
 missing=sorted(set(old)-set(new));changed={n:[v,new[n]] for n,v in old.items() if n in new and v!=new[n]}
 assert not missing and not changed,(name,missing,changed)
 proof[name]={'old_export_count':len(old),'new_export_count':len(new),'comparison_includes_symbol_versions':True,
              'missing':missing,'changed_binding_type_or_visibility':changed,'old_exports':old,'new_exports':new}
(O/'exports-final.json').write_text(json.dumps(proof,indent=2)+'\n')
PY
