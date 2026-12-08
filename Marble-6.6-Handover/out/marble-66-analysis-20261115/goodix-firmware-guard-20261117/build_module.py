"""Build the patched Goodix module in isolation; no device access."""
from pathlib import Path
import json,os,shutil,subprocess,tempfile
O=Path(__file__).resolve().parent;R=O.parent
old=Path('<WSL_HOME>/marble66-root-build-20261116');rev=Path('<WSL_HOME>/marble66-softdep-revision-20261116')
plan=json.loads((R/'source-build/actual-external-build-state.json').read_text())
step=next(x for x in plan['steps'] if x['path']=='qcom/opensource/touch-drivers')
symbols=next(x.split('=',1)[1] for x in step['command'] if x.startswith('KBUILD_EXTRA_SYMBOLS='))
assert all(Path(x).is_file() for x in symbols.split())
assert (rev/'build/include/config/kernel.release').read_text().strip()=='6.6.144-4k-g225ffe72c6f3-dirty'
out=O/'goodix_ts.unsigned.ko';assert not out.exists()
with tempfile.TemporaryDirectory(prefix='marble-goodix-build-') as td:
 root=Path(td)/'touch-drivers'
 def ignore(p,names):
  return [n for n in names if n.endswith(('.o','.ko','.mod','.mod.c','.cmd','.d','.order','.symvers')) or n in ('.git','Module.symvers','modules.order','core')]
 shutil.copytree(O,root,symlinks=True,ignore=ignore)
 cmd=['make','-C',str(old/'sm8450'),'O='+str(rev/'build'),'ARCH=arm64','LLVM=1','LLVM_IAS=1','-j8','M='+str(root),'KERNEL_SRC='+str(old/'sm8450'),'KBUILD_EXTRA_SYMBOLS='+symbols,'TOUCH_ROOT='+str(root),'CONFIG_MSM_TOUCH=m','CONFIG_QTS_ENABLE=y','CONFIG_TOUCHSCREEN_GOODIX_BRL=y','KCFLAGS=-I'+str(old/'sm8450/drivers/input/touchscreen/xiaomi'),'modules']
 env={**os.environ,'PATH':'<WSL_HOME>/marble66-toolchain-r510928/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin'}
 with (O/'goodix-build.log').open('w') as log:
  p=subprocess.run(cmd,env=env,stdout=log,stderr=subprocess.STDOUT)
  if p.returncode:raise SystemExit('Build failed; see goodix-build.log')
 mod=root/'goodix_ts.ko';assert mod.is_file();shutil.copyfile(mod,out)
print('BUILT unsigned goodix_ts module; no hardware test')
