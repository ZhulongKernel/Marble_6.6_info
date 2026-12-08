import os,posixpath,subprocess,json
from pathlib import Path
R=Path(__file__).resolve().parent;repo=R/'clang-metadata.git';env={**os.environ,'GIT_NO_LAZY_FETCH':'1'}
def git(*args):return subprocess.check_output(['git','-C',str(repo),*args],env=env)
tree={}
for record in git('ls-tree','-rz','921f6da692b1ffc96a0daa7e741373f0089d40b0','--','clang-r510928').split(b'\0'):
 if record:
  head,p=record.split(b'\t',1);mode,kind,oid=head.decode().split();tree[p.decode()]=(mode,oid)
paths=set((R/'clang-segments/required-build-paths.txt').read_text().splitlines());initial=set(paths)
todo=list(paths)
while todo:
 p=todo.pop();mode,oid=tree[p]
 if mode=='120000':
  try:link=git('cat-file','blob',oid).decode()
  except subprocess.CalledProcessError:continue
  target=posixpath.normpath(posixpath.join(posixpath.dirname(p),link));assert target in tree,(p,target)
  if target not in paths:paths.add(target);todo.append(target)
extra=sorted(paths-initial);(R/'clang-segments/required-symlink-targets.txt').write_text('\n'.join(extra)+'\n')
print(json.dumps({'additional_required_paths':extra},indent=2))
