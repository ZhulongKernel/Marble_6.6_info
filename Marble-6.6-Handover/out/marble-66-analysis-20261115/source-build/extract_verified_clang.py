"""Export only locally present pinned Clang blobs, hash/mode verify every path."""
import hashlib,json,os,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parent
REPO=ROOT/'clang-metadata.git'
PIN='921f6da692b1ffc96a0daa7e741373f0089d40b0'
DEST=Path('<WSL_HOME>/marble66-toolchain-r510928')
env={**os.environ,'GIT_NO_LAZY_FETCH':'1'}
def git(*args):return subprocess.check_output(['git','-C',str(REPO),*args],env=env)
present=set(x.split()[0] for x in git('cat-file','--batch-all-objects','--batch-check=%(objectname) %(objecttype)').decode().splitlines())
rows=[];missing=[]
for record in git('ls-tree','-rz',PIN,'--','clang-r510928').split(b'\0'):
 if not record:continue
 head,path=record.split(b'\t',1);mode,kind,oid=head.decode().split()
 if kind!='blob':continue
 path=path.decode();target=DEST/Path(path).relative_to('clang-r510928')
 if oid not in present:missing.append(path);continue
 if mode=='120000' and target.is_symlink():data=os.readlink(target).encode()
 elif mode!='120000' and target.is_file() and not target.is_symlink():data=target.read_bytes()
 else:data=git('cat-file','blob',oid)
 actual=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest();assert actual==oid
 target.parent.mkdir(parents=True,exist_ok=True)
 if mode=='120000':
  link=data.decode()
  if target.is_symlink():assert os.readlink(target)==link
  else:assert not target.exists();target.symlink_to(link)
  check=os.readlink(target).encode()
 else:
  assert not target.is_symlink()
  if target.exists():assert target.read_bytes()==data
  else:target.write_bytes(data)
  target.chmod(0o755 if mode=='100755' else 0o644);check=target.read_bytes()
 assert hashlib.sha1(b'blob '+str(len(check)).encode()+b'\0'+check).hexdigest()==oid
 rows.append({'path':path,'git_blob':oid,'bytes':len(data),'mode':mode})
report={'commit':PIN,'destination':str(DEST),'verified_paths':len(rows),'verified_bytes':sum(x['bytes'] for x in rows),'files':rows,'missing_paths':missing,'whole_toolchain_complete':not missing}
(ROOT/'clang-segments/extracted-present-verification.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps({k:v for k,v in report.items() if k not in ['files','missing_paths']}))
print('missing paths',len(missing))
