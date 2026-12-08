"""Independent current V2 fixture replay; all writes remain in this review directory."""
from pathlib import Path
import hashlib,json,subprocess,tempfile
O=Path(__file__).resolve().parent;C=O.parent/'legacy-smci-v2-candidate';S=O/'snapshot-v2';S.mkdir(exist_ok=True)
names=['smcinvoke_legacy_abi.h','smcinvoke_legacy_resources.h','smcinvoke_legacy_publish.h','smcinvoke_legacy_owner.h','owner_test_kernel_model.h','test_legacy_abi.c','test_publication.c','test_marshal_generated.c']
hashes={}
for name in names:
 d=(C/name).read_bytes();hashes[name]=hashlib.sha256(d).hexdigest();(S/name).write_bytes(d)
for name in ['test_legacy_abi.c','test_publication.c','test_marshal_generated.c']:
 p=S/name;t=p.read_text();t=t.replace('"../new-driver/include/uapi/linux/smcinvoke.h"','"'+str(C.parent/'new-driver/include/uapi/linux/smcinvoke.h')+'"');p.write_text(t)
results={}
with tempfile.TemporaryDirectory(prefix='marble-independent-v2-') as temp:
 for name in ['test_legacy_abi','test_publication','test_marshal_generated']:
  exe=Path(temp)/name
  subprocess.run(['clang-21','-O1','-g','-Wall','-Wextra','-Werror','-Wno-unused-function','-fsanitize=address,undefined','-pthread',str(S/(name+'.c')),'-o',str(exe)],check=True)
  r=subprocess.run([str(exe)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=45)
  assert r.returncode==0,r.stdout
  results[name]={'exit_code':r.returncode,'output':r.stdout}
for name,d in hashes.items():assert hashlib.sha256((C/name).read_bytes()).hexdigest()==d,'Input mutated during independent replay'
report={'status':'PASS_V2_MODELED_RESOURCE_FIXTURES_PROTOCOL_LIFETIME_AND_PROGRESS_UNVERIFIED','author_input_sha256':hashes,'candidate_source_sha256':hashlib.sha256((C/'source/smcinvoke/compat/smcinvoke.c').read_bytes()).hexdigest(),'unsigned_module_sha256':hashlib.sha256((C/'unsigned-smcinvoke_dlkm.ko').read_bytes()).hexdigest(),'tests':results,'scope':'Exact generated marshallers and production helpers with modeled kernel/TEE boundaries; real host pthreads and ASan/UBSan. No secure-world execution. Does not prove prequeue callback ownership or quarantine recovery.'}
(O/'v2-helper-replay.json').write_text(json.dumps(report,indent=2)+'\n');print(report['status'])
