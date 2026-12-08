from pathlib import Path
import json,os,shutil,subprocess,tempfile
O=Path(__file__).resolve().parent;R=O.parent
old=Path('<WSL_HOME>/marble66-root-build-20261116');revision=Path('<WSL_HOME>/marble66-softdep-revision-20261116')
src=old/'modules/qcom/opensource/camera-kernel';synx=old/'modules/qcom/opensource/synx-kernel-v1'
plan=json.loads((R/'source-build/actual-external-build-state.json').read_text());step=next(x for x in plan['steps'] if x['path']=='qcom/opensource/camera-kernel')
symbols=next(x.split('=',1)[1] for x in step['command'] if x.startswith('KBUILD_EXTRA_SYMBOLS='))
assert all(Path(x).is_file() for x in symbols.split())
out=O/'camera.unsigned.ko';assert not out.exists()
with tempfile.TemporaryDirectory(prefix='marble-camera-synx-') as td:
 root=Path(td)/'camera-kernel'
 def ignore(p,names):return [n for n in names if n.endswith(('.o','.ko','.mod','.mod.c','.cmd','.d','.order','.symvers')) or n in ('.git','Module.symvers','modules.order')]
 shutil.copytree(src,root,symlinks=True,ignore=ignore)
 flags='-DCONFIG_MSM_GLOBAL_SYNX=1 -I'+str(synx/'msm/synx')+' -I'+str(synx/'include')+' -I'+str(synx/'include/uapi')+' -I'+str(synx/'include/uapi/synx')
 cmd=['make','-C',str(old/'sm8450'),'O='+str(revision/'build'),'ARCH=arm64','LLVM=1','LLVM_IAS=1','-j8','M='+str(root),'KERNEL_SRC='+str(old/'sm8450'),'KBUILD_EXTRA_SYMBOLS='+symbols,'CAMERA_KERNEL_ROOT='+str(root),'KERNEL_ROOT='+str(old/'sm8450'),'CONFIG_MSM_GLOBAL_SYNX=y','KCFLAGS='+flags,'modules']
 env={**os.environ,'PATH':'<WSL_HOME>/marble66-toolchain-r510928/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin'}
 with (O/'build.log').open('w') as log:
  proc=subprocess.run(cmd,env=env,stdout=log,stderr=subprocess.STDOUT)
  if proc.returncode:raise SystemExit('Build failed; inspect build.log')
 mod=root/'camera.ko';assert mod.is_file();shutil.copyfile(mod,out)
print('BUILT unsigned offline camera candidate; runtime not tested')
