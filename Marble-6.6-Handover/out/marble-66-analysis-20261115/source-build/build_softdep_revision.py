import hashlib,json,os,subprocess,time
from pathlib import Path
R=Path(__file__).resolve().parent;F=Path('<WSL_HOME>/marble66-root-build-20261116');W=Path('<WSL_HOME>/marble66-softdep-revision-20261116');T=Path('<WSL_HOME>/marble66-toolchain-r510928/bin')
env={**os.environ,'PATH':str(T)+':/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin'}
gate=json.loads((F/'staged-441/signed-module-gate.json').read_text());symvers=[Path(x['path']) for x in gate['module_symvers_inputs'] if Path(x['path'])!=F/'build/Module.symvers']
plan=json.loads((R/'actual-native-module-plan.json').read_text());report={'status':'BUILDING_ISOLATED_SOFTDEP_REVISION','steps':[],'frozen_build_or_stage_modified':False}
tasks=[('dataipa','qcom/opensource/dataipa/drivers/platform/msm'),('video','qcom/opensource/video-driver'),('pinctrl',None)]
for label,rel in tasks:
 root=W/'modules'/rel if rel else W/'pinctrl';vars={}
 if rel:
  step=next(x for x in plan['steps'] if x['path']==rel)
  vars={k:str(v).replace('{MODULES}',str(W/'modules')).replace('{ROOT}',str(root)).replace('{KERNEL}',str(F/'sm8450')) for k,v in step.get('make_vars',{}).items()}
 extras=[p for p in symvers if not rel or not p.is_relative_to(F/'modules'/rel)]
 cmd=['make','-C',str(F/'sm8450'),'O='+str(W/'build'),'ARCH=arm64','LLVM=1','LLVM_IAS=1','-j8','M='+os.path.relpath(root,F/'sm8450'),'KERNEL_SRC='+str(F/'sm8450'),'KBUILD_EXTRA_SYMBOLS='+' '.join(map(str,extras))]+[k+'='+v for k,v in vars.items()]+['modules']
 log=W/(label+'-build.log');start=time.time()
 with log.open('wb') as f:p=subprocess.run(cmd,env=env,stdout=f,stderr=subprocess.STDOUT)
 report['steps'].append({'target':label,'returncode':p.returncode,'log':str(log),'seconds':round(time.time()-start,2),'command':cmd})
 (R/'softdep-revision-build.json').write_text(json.dumps(report,indent=2)+'\n')
 assert p.returncode==0,str(log)
report['status']='ISOLATED_SOFTDEP_MODULES_COMPILED_STATIC_GATES_PENDING';(R/'softdep-revision-build.json').write_text(json.dumps(report,indent=2)+'\n');print(report['status'])
