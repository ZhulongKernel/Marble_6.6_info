"""Verify pinned GitHub tar archive against locally pinned Git object tree; no extraction."""
import argparse,hashlib,json,subprocess,tarfile
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('repository');p.add_argument('commit');p.add_argument('archive');p.add_argument('--report',required=True);a=p.parse_args()
run=subprocess.run(['git','-C',a.repository,'ls-tree','-rz','--full-tree',a.commit],check=True,capture_output=True)
expected={}
for line in run.stdout.split(b'\0'):
 if not line:continue
 head,name=line.split(b'\t',1);mode,kind,sha=head.decode().split()
 if kind=='blob':expected[name.decode()]={'mode':mode,'sha':sha}
seen=set();errors=[]
try:
 with tarfile.open(a.archive,'r:gz') as t:
  for m in t:
   name=m.name.split('/',1)[1] if '/' in m.name else ''
   if m.isdir():continue
   if name not in expected:errors.append('unexpected '+name);continue
   if name in seen:errors.append('duplicate '+name);continue
   seen.add(name)
   if m.issym():data=m.linkname.encode()
   elif m.isfile():data=t.extractfile(m).read()
   else:errors.append('unsupported type '+name);continue
   digest=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
   if digest!=expected[name]['sha']:errors.append('blob mismatch '+name)
   want=expected[name]['mode']
   if (want=='120000')!=m.issym():errors.append('symlink mismatch '+name)
   if m.isfile() and bool(m.mode&0o111)!=(want=='100755'):errors.append('execute bit mismatch '+name)
except (tarfile.TarError,EOFError,OSError) as e:errors.append(type(e).__name__+': '+str(e))
missing=sorted(set(expected)-seen)
report={'commit':a.commit,'archive':a.archive,'expected_blobs':len(expected),'checked_members':len(seen),'missing_count':len(missing),'missing_first20':missing[:20],'errors':errors,'passed':not errors and not missing}
Path(a.report).write_text(json.dumps(report,indent=2),encoding='utf8');print(json.dumps(report,indent=2));raise SystemExit(0 if report['passed'] else 1)
