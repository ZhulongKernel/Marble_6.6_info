from pathlib import Path
import json,os,shutil,subprocess,tempfile
O=Path(__file__).resolve().parent;R=O.parent
old=Path('<WSL_HOME>/marble66-root-build-20261116');revision=Path('<WSL_HOME>/marble66-softdep-revision-20261116');src=old/'modules/qcom/opensource/audio-kernel'
plan=json.loads((R/'source-build/actual-external-build-state.json').read_text());step=next(x for x in plan['steps'] if x['path']=='qcom/opensource/audio-kernel')
symbols=next(x.split('=',1)[1] for x in step['command'] if x.startswith('KBUILD_EXTRA_SYMBOLS='));assert all(Path(x).is_file() for x in symbols.split())
out=O/'machine_dlkm.unsigned.ko';assert not out.exists()
with tempfile.TemporaryDirectory(prefix='marble-audio-target-') as td:
 root=Path(td)/'audio-kernel'
 def ignore(p,names):return [n for n in names if n.endswith(('.o','.ko','.mod','.mod.c','.cmd','.d','.order','.symvers')) or n in ('.git','Module.symvers','modules.order')]
 shutil.copytree(src,root,symlinks=True,ignore=ignore)
 cmd=['make','-C',str(old/'sm8450'),'O='+str(revision/'build'),'ARCH=arm64','LLVM=1','LLVM_IAS=1','-j8','M='+str(root),'KERNEL_SRC='+str(old/'sm8450'),'KBUILD_EXTRA_SYMBOLS='+symbols,'AUDIO_ROOT='+str(root),'MODNAME=audio_dlkm','TARGET_PRODUCT=marble','KCFLAGS=-I'+str(old/'modules/qcom/opensource/mm-drivers/msm_ext_display/include'),'modules']
 env={**os.environ,'PATH':'<WSL_HOME>/marble66-toolchain-r510928/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin'}
 with (O/'build.log').open('w') as log:
  proc=subprocess.run(cmd,env=env,stdout=log,stderr=subprocess.STDOUT)
  if proc.returncode:raise SystemExit('Build failed; inspect build.log')
 obj=root/'asoc/.waipio.o.cmd';assert 'CONFIG_TARGET_PRODUCT_MARBLE' in obj.read_text()
 (O/'waipio-compile-command.txt').write_text(obj.read_text())
 mod=root/'asoc/machine_dlkm.ko';assert mod.is_file();shutil.copyfile(mod,out)
print('BUILT unsigned Marble machine candidate; runtime not tested')
