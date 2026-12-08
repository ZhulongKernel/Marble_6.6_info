from pathlib import Path
import hashlib,json,subprocess,tempfile
O=Path(__file__).resolve().parent;C=O.parent/'legacy-smci-v2-candidate';p=C/'test_prepare_phase_generated.c';data=p.read_text();data=data.replace('"../new-driver/include/uapi/linux/smcinvoke.h"','"'+str(C.parent/'new-driver/include/uapi/linux/smcinvoke.h')+'"')
with tempfile.TemporaryDirectory(prefix='marble-independent-smci-phase-') as temp:
 t=Path(temp);src=t/'phase.c';src.write_text(data);binary=t/'phase'
 subprocess.run(['clang-21','-O1','-g','-Wall','-Wextra','-Werror','-fsanitize=address,undefined',str(src),'-o',str(binary)],check=True)
 r=subprocess.run([str(binary)],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=30);assert r.returncode==0,r.stdout
 report={'status':'PASS_ACK_FALSE_IS_NOT_NONEXECUTION_PROOF','generated_test_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'actual_prepare_source_sha256':json.loads((C/'prepare-phase-test.json').read_text())['actual_prepare_function_sha256'],'owner_header_sha256':hashlib.sha256((C/'smcinvoke_legacy_owner.h').read_bytes()).hexdigest(),'exit_code':r.returncode,'output':r.stdout,'independent_output_only':True,'scope':'Exact prepare function with modeled SCM/callback boundaries; no secure-world execution'}
 (O/'prepare-phase-replay.json').write_text(json.dumps(report,indent=2)+'\n');print(report['status'])
