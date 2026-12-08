"""Independent replay into our own snapshot/output; never rewrite author files."""
from pathlib import Path
import hashlib,json,subprocess,tempfile
O=Path(__file__).resolve().parent;C=O.parent/'legacy-smci-candidate';snapshot=O/'snapshot';snapshot.mkdir(exist_ok=True)
inputs=['smcinvoke_legacy_abi.h','smcinvoke_legacy_resources.h','smcinvoke_legacy_publish.h','test_legacy_abi.c','test_publication.c','test_marshal_generated.c']
hashes={}
for name in inputs:
 data=(C/name).read_bytes();(snapshot/name).write_bytes(data);hashes[name]=hashlib.sha256(data).hexdigest()
# Preserve the fixed original native UAPI include path used by these tests.
for name in ['test_legacy_abi.c','test_publication.c','test_marshal_generated.c']:
 data=(snapshot/name).read_text();data=data.replace('"../new-driver/include/uapi/linux/smcinvoke.h"','"'+str(C.parent/'new-driver/include/uapi/linux/smcinvoke.h')+'"');(snapshot/name).write_text(data)
results={}
with tempfile.TemporaryDirectory(prefix='marble-independent-smci-') as temp:
 for name in ['test_legacy_abi','test_publication','test_marshal_generated']:
  target=Path(temp)/name;cmd=['clang-21','-O1','-g','-Wall','-Wextra','-Werror','-Wno-unused-function','-fsanitize=address,undefined','-pthread',str(snapshot/(name+'.c')),'-o',str(target)]
  subprocess.run(cmd,check=True);r=subprocess.run([str(target)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=30);assert r.returncode==0,r.stdout;results[name]={'exit_code':r.returncode,'output':r.stdout}
for name,digest in hashes.items():assert hashlib.sha256((C/name).read_bytes()).hexdigest()==digest,'Author input changed during independent replay'
report={'status':'PASS_EXISTING_HELPER_TESTS_DO_NOT_COVER_UNCLAIMED_SECURE_REFS','author_input_sha256':hashes,'candidate_source_sha256':hashlib.sha256((C/'source/smcinvoke/compat/smcinvoke.c').read_bytes()).hexdigest(),'tests':results,'limit':'Exact helper/function fixtures and model boundaries; no secure-world execution; passed tests do not resolve missing unclaimed remote OO/OI reference ownership.'}
(O/'helper-replay.json').write_text(json.dumps(report,indent=2)+'\n');print(report['status'])
