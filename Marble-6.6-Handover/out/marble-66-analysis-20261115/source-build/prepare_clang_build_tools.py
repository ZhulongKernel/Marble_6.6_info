"""Reorder only this run's incomplete fetch to atomic build-tool objects."""
import json,os,signal,subprocess
from pathlib import Path
R=Path(__file__).resolve().parent
rows=[]
for line in subprocess.check_output(['ps','-eo','pid=,ppid=,args='],text=True).splitlines():
 parts=line.strip().split(None,2)
 if len(parts)==3:rows.append((int(parts[0]),int(parts[1]),parts[2]))
owners=[p for p,_,a in rows if 'fetch_git_blob_chunks.py ' in a and 'priority-resumed-fetch.json' in a and a.startswith('python3 ')]
assert len(owners)<=1,owners
tree=set(owners)
while True:
 more={p for p,parent,_ in rows if parent in tree}
 if more<=tree:break
 tree|=more
for pid in sorted(tree,reverse=True):
 try:os.kill(pid,signal.SIGTERM)
 except ProcessLookupError:pass
tools=['clang','clang++','clang.real','clang++.real','clang-18','ld.lld','lld','llvm-ar','llvm-nm','llvm-objcopy','llvm-objdump','llvm-ranlib','llvm-readelf','llvm-readobj','llvm-strip','llvm-symbolizer']
allpaths=subprocess.check_output(['git','-C',str(R/'clang-metadata.git'),'ls-tree','-rz','921f6da692b1ffc96a0daa7e741373f0089d40b0','--','clang-r510928']).split(b'\0')
available=[p.split(b'\t',1)[1].decode() for p in allpaths if p]
paths=[p for p in available if p in ['clang-r510928/bin/'+x for x in tools] or p.startswith('clang-r510928/lib/clang/18/include/') or p.startswith('clang-r510928/libexec/') or p in ['clang-r510928/lib/libc++.so','clang-r510928/lib/libc++.so.1','clang-r510928/lib/libc++abi.so','clang-r510928/lib/libc++abi.so.1','clang-r510928/AndroidVersion.txt']]
(R/'clang-segments/required-build-paths.txt').write_text('\n'.join(paths)+'\n')
print(json.dumps({'stopped_only_own_resumed_pids':sorted(tree),'required_paths':len(paths)}))
