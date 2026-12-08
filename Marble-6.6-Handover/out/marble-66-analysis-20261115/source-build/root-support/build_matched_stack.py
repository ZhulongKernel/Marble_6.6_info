#!/usr/bin/env python3
"""Continuous offline root kernel + all matched modules + KPM gate. No device I/O.
Preflight source/plan/toolchain completeness first. Never use donor modules as outputs.
"""
import argparse,json,os,subprocess
from pathlib import Path
HERE=Path(__file__).resolve().parent
def main(a):
 assert os.name=='posix'
 for name in ['kernel','build','modules','stage']:
  p=getattr(a,name).resolve();assert not str(p).startswith('/mnt/');setattr(a,name,p)
 assert not a.build.exists() and not a.stage.exists(),'New outputs required'
 assert a.kernel.name=='sm8450' or (a.kernel.parent/'sm8450').resolve()==a.kernel,'Keep verified modules symlink root/sm8450 valid'
 assert not list(a.modules.rglob('*.ko')),'External source copy has existing KO files; avoid stale artifact reuse'
 version=subprocess.check_output([str(a.clang_bin/'clang'),'--version'],text=True);assert 'r510928' in version and '18.0.0' in version
 env=dict(os.environ);env['PATH']=str(a.clang_bin)+':'+env['PATH']
 for x in ['clang','ld.lld','llvm-ar','llvm-nm','llvm-readelf','make','pahole','openssl','modprobe','depmod']:
  subprocess.run(['sh','-c','command -v "$1"','sh',x],env=env,check=True,stdout=subprocess.DEVNULL)
 # Fail early for unresolved source adaptations; never spend a full main build first.
 plan=json.loads(a.plan.read_text())
 for step in plan['steps']:
  for gate in step.get('source_gates',[]):
   data=(a.modules/gate['path']).read_text()
   if 'must_not_contain' in gate:assert gate['must_not_contain'] not in data,gate['explanation']
 subprocess.run(['python3',str(HERE/'integrate_root.py'),'--kernel',str(a.kernel),'--apply'],env=env,check=True)
 subprocess.run(['python3',str(HERE/'prepare_matched_config.py'),'--kernel',str(a.kernel),'--build',str(a.build),'--baseline',str(a.baseline)],env=env,check=True)
 # Caller supplies isolated source with audited legacy touch UAPI fix already applied.
 expected=(HERE/'../../integration/hal-audit/touch-legacy-compat.patch').resolve();assert expected.is_file()
 subprocess.run(['git','-C',str(a.kernel),'apply','--reverse','--check',str(expected)],env=env,check=True)
 def make(log,*targets,extra=[]):
  with (a.build/log).open('wb') as f:subprocess.run(['make','-C',str(a.kernel),'O='+str(a.build),'ARCH=arm64','LLVM=1','LLVM_IAS=1','-j8']+extra+list(targets),env=env,stdout=f,stderr=subprocess.STDOUT,check=True)
 make('headers-install.log','headers_install',extra=['INSTALL_HDR_PATH='+str(a.build/'usr')]);assert (a.build/'usr/include/linux/unistd.h').is_file()
 make('build.log','Image','modules')
 subprocess.run(['python3',str(HERE/'build_matched_modules.py'),'--kernel',str(a.kernel),'--build',str(a.build),'--modules',str(a.modules),'--clang-bin',str(a.clang_bin),'--plan',str(a.plan),'--baseline-modules',str(a.baseline_modules),'--stage',str(a.stage),'--report',str(a.build/'external-modules-build.json')],env=env,check=True)
 image=a.build/'arch/arm64/boot/Image';post=a.build/'Image.SukiSU-SuSFS-KPM'
 subprocess.run(['python3',str(HERE/'postprocess_kpm.py'),'--tools-dir',str(a.kpm_tools),'--image',str(image),'--output',str(post)],env=env,check=True)
 subprocess.run(['python3',str(HERE/'verify_root_build.py'),'--kernel',str(a.kernel),'--build',str(a.build),'--baseline',str(a.baseline),'--log',str(a.build/'build.log'),'--postprocessed',str(post),'--report',str(a.build/'root-feature-gate.json')],env=env,check=True)
 print('Actual kernel, matched signed modules and KPM static gates PASS; final image/AVB/runtime pending')
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__)
 for n in ['kernel','build','modules','stage','clang-bin','plan','baseline','baseline-modules','kpm-tools']:p.add_argument('--'+n,type=Path,required=True)
 a=p.parse_args();main(a)
