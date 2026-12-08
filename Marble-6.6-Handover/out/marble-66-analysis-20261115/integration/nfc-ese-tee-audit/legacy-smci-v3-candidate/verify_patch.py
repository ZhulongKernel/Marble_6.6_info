from pathlib import Path
import hashlib,json,re,subprocess,tempfile
O=Path(__file__).resolve().parent;B=O.parent/'new-driver/smcinvoke/compat/smcinvoke.c'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
baseline=B.read_text();current=(O/'source/smcinvoke/compat/smcinvoke.c').read_text()
def function(text,name):
 m=re.search(r'^static [^\n]+ '+re.escape(name)+r'\(',text,re.M);assert m,name
 a=m.start();b=text.index('{',a);n=1;e=b+1
 while n:
  if text[e]=='{':n+=1
  if text[e]=='}':n-=1
  e+=1
 return text[a:e]
preserved={}
for n in ['get_tzhandle_from_uhandle','get_uhandle_from_tzhandle','invoke_cmd_handler','marshal_in_invoke_req','process_ack_local_obj','release_tzhandle_locked','release_tzhandles']:
 a=function(baseline,n);b=function(current,n);assert a==b,n;preserved[n]=hashlib.sha256(a.encode()).hexdigest()
for guard in ['if (req.op == IClientEnv_OP_notifyDomainChange ||','if (req.op == IClientEnv_OP_registerWithCredentials) {','if (req.counts != OBJECT_COUNTS_PACK(0, 0, 1, 1)) {']:
 assert guard in baseline and guard in current
with tempfile.TemporaryDirectory(prefix='/var/tmp/marble-smci-patch-') as t:
 root=Path(t);p=root/'smcinvoke/compat';p.mkdir(parents=True);(p/'smcinvoke.c').write_bytes(B.read_bytes())
 r=subprocess.run(['patch','--batch','--fuzz=0','-p1','-d',str(root),'-i',str(O/'legacy-smcinvoke.patch')],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT);assert r.returncode==0,r.stdout
 files={n.name:sha(n) for n in (O/'source/smcinvoke/compat').iterdir() if n.is_file()}
 assert all(sha(p/n)==v for n,v in files.items())
result={'status':'EXACT_PATCH_APPLY_AND_SECURITY_INPUT_FUNCTIONS_UNCHANGED','baseline_sha256':sha(B),'files_sha256':files,'unchanged_production_function_sha256':preserved,'patch_sha256':sha(O/'legacy-smcinvoke.patch'),'patch_output':r.stdout,'scope':'Static equality of listed input/security functions and rootenv guards. Does not prove whole-kernel or secure-world correctness.'}
(O/'patch-verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
