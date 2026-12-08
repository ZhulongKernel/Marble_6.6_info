#!/usr/bin/env python3
"""Offline native Kbuild continuation. All modules are rebuilt, never reused.
A plan is explicit and source-pinned; unresolved plan gates abort before build.
Do not point --modules at the immutable verified source baseline: use a copy.
"""
import argparse,hashlib,json,os,re,subprocess,time
from pathlib import Path
HERE=Path(__file__).resolve().parent
KERNEL='225ffe72c6f3d2a285bb682b33157d9b85daf52b'
def run(argv,log,env):
 if log.exists():log.rename(log.with_name(log.stem+'.previous-'+str(time.time_ns())+log.suffix))
 with log.open('wb') as f:
  p=subprocess.run([str(x) for x in argv],stdout=f,stderr=subprocess.STDOUT,env=env)
 assert p.returncode==0,f'Failed ({p.returncode}); see {log}'
def main(a):
 assert os.name=='posix'
 kernel=a.kernel.resolve();build=a.build.resolve();modules=a.modules.resolve();out=a.report.resolve();clang=a.clang_bin.resolve()
 for p in [kernel,build,modules]:assert not str(p).startswith('/mnt/'),'Linux source/build copies required'
 assert kernel.is_dir() and build.is_dir() and modules.is_dir()
 assert subprocess.check_output(['git','-C',str(kernel),'rev-parse','HEAD'],text=True).strip()==KERNEL
 deleted=subprocess.check_output(['git','-C',str(kernel),'ls-files','--deleted'],text=True).splitlines();assert all(x.startswith('drivers/kernelsu/') for x in deleted),'Incomplete kernel outside intentionally replaced donor KSU'
 assert a.plan.is_file();plan=json.loads(a.plan.read_text());assert plan['kernel_commit']==KERNEL
 assert plan['modules_commit']=='65014260f19ab34922f2a3a2069a90fc0191bf95'
 env=dict(os.environ);env['PATH']=str(clang)+':'+env['PATH']
 for flag in ('KCFLAGS', 'KAFLAGS'):
  env[flag] = ' '.join(filter(None, [env.get(flag), f'-ffile-prefix-map={modules}=/src/modules',
                                    f'-ffile-prefix-map={kernel}=/src/kernel', f'-ffile-prefix-map={Path.home()}=/build']))
 version=subprocess.check_output([str(clang/'clang'),'--version'],text=True);assert 'r510928' in version and '18.0.0' in version
 cfg=(build/'.config').read_text();assert 'CONFIG_ARCH_WAIPIO=y' in cfg and 'CONFIG_TOUCHSCREEN_XIAOMI_TOUCHFEATURE=m' in cfg
 for s in ['CONFIG_MODULE_SIG_PROTECT=y','CONFIG_CFI_CLANG=y','CONFIG_SHADOW_CALL_STACK=y']:assert s in cfg,s
 assert (build/'vmlinux').is_file() and (build/'Module.symvers').stat().st_size
 logs=build/'external-build-logs';logs.mkdir(exist_ok=True)
 manifest={'status':'BUILDING','kernel_commit':KERNEL,'modules_commit':plan['modules_commit'],'config_sha256':hashlib.sha256((build/'.config').read_bytes()).hexdigest(),'steps':[]}
 # Check ALL gates first, before modifying any module object tree.
 for step in plan['steps']:
  root=(modules/step['path']).resolve();assert root.is_relative_to(modules) and (root/'Kbuild').is_file(),step['path']
  assert hashlib.sha256((root/'Kbuild').read_bytes()).hexdigest()==step['Kbuild_sha256'],'Kbuild changed; audit and update pinned plan first'
  for gate in step.get('source_gates',[]):
   data=(modules/gate['path']).read_text()
   if 'must_not_contain' in gate:assert gate['must_not_contain'] not in data,gate['explanation']
   if 'must_contain' in gate:assert gate['must_contain'] in data,gate['explanation']
 symvers=[build/'Module.symvers'];roots=[]
 for i,step in enumerate(plan['steps']):
  root=(modules/step['path']).resolve();roots.append(root)
  configvars={}
  for file in step.get('config_files',[]):
   for line in (modules/file).read_text().splitlines():
    m=re.fullmatch(r'\s*(CONFIG_\w+)\s*[:?]?=\s*([ym]|[0-9]+)\s*',line)
    if m:configvars[m[1]]=m[2]
  args={k:str(v).replace('{MODULES}',str(modules)).replace('{ROOT}',str(root)).replace('{KERNEL}',str(kernel)) for k,v in (configvars|step.get('make_vars',{})).items()}
  # M is relative to source kernel; per-driver ROOT variables are absolute.
  cmd=['make','-C',kernel,'O='+str(build),'ARCH=arm64','LLVM=1','LLVM_IAS=1','-j'+str(a.jobs),'M='+os.path.relpath(root,kernel),'KERNEL_SRC='+str(kernel),'KBUILD_EXTRA_SYMBOLS='+' '.join(str(x) for x in symvers if x!=build/'Module.symvers')]+[k+'='+v for k,v in args.items()]+['modules']
  log=logs/(str(i).zfill(2)+'-'+step['path'].replace('/','_')+'.log');start=time.time()
  try:run(cmd,log,env)
  except Exception:
   manifest.update(status='FAIL',failed_step=step['path'],log=str(log));out.write_text(json.dumps(manifest,indent=2)+'\n');raise
  sym=root/'Module.symvers';assert sym.is_file(),'No symbol metadata: '+str(root)
  symvers.append(sym);kos=list(root.rglob('*.ko'));assert kos,'No modules produced: '+str(root)
  manifest['steps'].append({'path':step['path'],'command':[str(x) for x in cmd],'log':str(log),'seconds':round(time.time()-start,2),'modules':[{'path':str(p),'sha256':hashlib.sha256(p.read_bytes()).hexdigest()} for p in kos]})
  out.write_text(json.dumps(manifest,indent=2)+'\n')
 manifest['status']='EXTERNAL_BUILDS_COMPLETE_SIGN_CRC_GATE_REQUIRED';out.write_text(json.dumps(manifest,indent=2)+'\n')
 cmd=['python3',HERE/'verify_sign_modules.py','--build',build,'--built-root',build,'--baseline-modules',a.baseline_modules,'--stage',a.stage]
 for r in roots:cmd+=['--built-root',r]
 run(cmd,logs/'final-sign-crc-gate.log',env)
 print('External builds and same-key/module-CRC gate PASS; KPM/AVB/runtime remain pending')
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__)
 for n in ['kernel','build','modules','clang-bin','plan','baseline-modules','stage','report']:p.add_argument('--'+n,type=Path,required=True)
 p.add_argument('--jobs',type=int,default=8);a=p.parse_args();assert 1<=a.jobs<=8;main(a)
