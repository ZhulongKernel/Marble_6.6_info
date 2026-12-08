from pathlib import Path
import hashlib,json,subprocess
O=Path(__file__).resolve().parent
source=O/'source/smcinvoke/compat/smcinvoke.c'
s=source.read_text()
names=['get_fd_for_obj_pending','get_fd_for_obj','get_uhandle_from_tzhandle','smci_get_uhandle_pending','marshal_in_tzcb_req','marshal_out_invoke_req']
functions={}
for name in names:
 start=s.index('static int '+name+'(');brace=s.index('{',start);depth=1;end=brace+1
 while depth:
  if s[end]=='{':depth+=1
  if s[end]=='}':depth-=1
  end+=1
 functions[name]=s[start:end]
generated=O/'test_marshal_generated.c'
generated.write_text((O/'test_marshal_prefix.c').read_text()+'\n'+'\n\n'.join(functions.values())+'\n'+(O/'test_marshal_suffix.c').read_text())
cmd=['clang-21','-O1','-g','-Wall','-Wextra','-Werror','-Wno-unused-function','-fsanitize=address,undefined',str(generated),'-o','/var/tmp/marble-smci-marshal-test']
subprocess.run(cmd,check=True)
r=subprocess.run([cmd[-1]],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30)
(O/'marshal-tests.log').write_text(r.stdout)
result={'exit_code':r.returncode,'candidate_source_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'extracted_functions_sha256':{n:hashlib.sha256(v.encode()).hexdigest() for n,v in functions.items()},'production_headers_sha256':{h:hashlib.sha256((O/h).read_bytes()).hexdigest() for h in ['smcinvoke_legacy_abi.h','smcinvoke_legacy_resources.h','smcinvoke_legacy_owner.h']},'model_source_sha256':{h:hashlib.sha256((O/h).read_bytes()).hexdigest() for h in ['test_marshal_prefix.c','owner_test_kernel_model.h','test_marshal_suffix.c']},'command':cmd,'output':r.stdout,'limits':'Exact production functions; kernel allocation/file/user-copy/memory-region/CB ref boundaries modeled, secure-world not executed. Both strides use pending ownership mode; real pthread producer concurrency with the exact owner worker, deferred-fput boundary model and 4096-node limit. Native NULL pending publication remains original and has known pre-existing failure cleanup limits. Quarantine test teardown is a harness-only external resolution; production retains the owner and module reference.'}
(O/'marshal-tests.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2));raise SystemExit(r.returncode)
