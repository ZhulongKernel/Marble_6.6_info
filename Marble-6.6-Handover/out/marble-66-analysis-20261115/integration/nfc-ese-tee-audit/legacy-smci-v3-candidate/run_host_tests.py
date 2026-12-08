from pathlib import Path
import hashlib,json,subprocess
O=Path(__file__).resolve().parent;out={}
for name in ['test_legacy_abi','test_publication']:
 binary=Path('/var/tmp')/('marble-smci-'+name)
 cmd=['clang-21','-O1','-g','-Wall','-Wextra','-Werror','-Wno-unused-function','-fsanitize=address,undefined','-pthread',str(O/(name+'.c')),'-o',str(binary)]
 subprocess.run(cmd,check=True);r=subprocess.run([str(binary)],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
 (O/(name+'.log')).write_text(r.stdout);out[name]={'exit_code':r.returncode,'source_sha256':hashlib.sha256((O/(name+'.c')).read_bytes()).hexdigest(),'compiler_flags':cmd,'output':r.stdout};print(r.stdout);assert r.returncode==0
out['actual_production_helpers_sha256']={n:hashlib.sha256((O/n).read_bytes()).hexdigest() for n in ['smcinvoke_legacy_abi.h','smcinvoke_legacy_resources.h','smcinvoke_legacy_publish.h']}
out['limits']='Actual helper code with modeled kernel copy/fd/hash/refcount boundaries; publication uses real host pthreads. No secure-world or full running kernel proof.'
(O/'host-tests.json').write_text(json.dumps(out,indent=2)+'\n')
