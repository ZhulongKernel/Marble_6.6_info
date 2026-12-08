from pathlib import Path
import hashlib,json,shutil,subprocess,time
O=Path(__file__).resolve().parent;S=Path('<WSL_HOME>/marble66-root-build-20261116');T=Path('/var/tmp/marble-smci-legacy-kbuild');B=T/'build';M=T/'securemsm-kernel'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
T.mkdir(exist_ok=True)
critical=['.config','Module.symvers','include/generated/autoconf.h','include/generated/utsrelease.h']
before={r:sha(S/'build'/r) for r in critical}
if not B.exists():subprocess.run(['cp','-a','--reflink=auto',str(S/'build'),str(B)],check=True)
assert all(sha(B/r)==digest for r,digest in before.items())
if not M.exists():shutil.copytree('<WSL_HOME>/marble66-build-sources-20261115/modules/qcom/opensource/securemsm-kernel',M)
for name in ['smcinvoke.c','smcinvoke_legacy_abi.h','smcinvoke_legacy_resources.h','smcinvoke_legacy_publish.h','smcinvoke_legacy_owner.h']:shutil.copyfile(O/'source/smcinvoke/compat'/name,M/'smcinvoke/compat'/name)
extra=T/'mmrm-Module.symvers';shutil.copyfile(S/'modules/qcom/opensource/mmrm-driver/Module.symvers',extra)
toolchain=Path('<WSL_HOME>/marble66-toolchain-r510928/bin');assert (toolchain/'clang').exists()
cmd=['make','-C',str(S/'sm8450'),'O='+str(B),'ARCH=arm64','LLVM='+str(toolchain)+'/','LLVM_IAS=1','-j4','M='+str(M),'KERNEL_SRC='+str(S/'sm8450'),'KBUILD_EXTRA_SYMBOLS='+str(extra),'SSG_MODULE_ROOT='+str(M),'CONFIG_DISABLE_TEST_MODULES=y','KCFLAGS=-DSMCINVOKE_TRACE_INCLUDE_PATH='+str(M/'smcinvoke/compat'),'CONFIG_CRYPTO_DEV_QCRYPTO=n','CONFIG_HW_RANDOM_MSM_LEGACY=n','modules']
started=time.monotonic()
with (O/'isolated-build.log').open('w') as log:r=subprocess.run(cmd,text=True,stdout=log,stderr=subprocess.STDOUT,timeout=900)
after={r:sha(S/'build'/r) for r in critical};assert after==before,'Shared critical input changed during read-only copy/independent compilation'
artifact=M/'smcinvoke_dlkm.ko';result={'exit_code':r.returncode,'elapsed_seconds':round(time.monotonic()-started,3),'command':cmd,'compiler_version':subprocess.check_output([str(toolchain/'clang'),'--version'],text=True),'compiler_sha256':sha(toolchain/'clang'),'copied_kernel_inputs_sha256':before,'shared_critical_inputs_unchanged':True,'shared_build_tree_writes':False,'patched_source_sha256':sha(M/'smcinvoke/compat/smcinvoke.c'),'legacy_abi_header_sha256':sha(M/'smcinvoke/compat/smcinvoke_legacy_abi.h'),'legacy_resources_header_sha256':sha(M/'smcinvoke/compat/smcinvoke_legacy_resources.h'),'legacy_publish_header_sha256':sha(M/'smcinvoke/compat/smcinvoke_legacy_publish.h'),'legacy_owner_header_sha256':sha(M/'smcinvoke/compat/smcinvoke_legacy_owner.h'),'module':str(artifact),'module_sha256':sha(artifact) if artifact.exists() else None,'signed_or_device_accepted':False}
if r.returncode==0:
 dest=O/'unsigned-smcinvoke_dlkm.ko';shutil.copyfile(artifact,dest);result['retained_artifact']=str(dest);result['retained_artifact_sha256']=sha(dest)
(O/'isolated-build.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2));print('\n'.join((O/'isolated-build.log').read_text().splitlines()[-30:]));raise SystemExit(r.returncode)
