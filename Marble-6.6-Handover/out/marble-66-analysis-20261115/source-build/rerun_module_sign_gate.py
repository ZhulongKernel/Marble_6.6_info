import json,os,subprocess,time
from pathlib import Path
R=Path(__file__).resolve().parent;L=Path('<WSL_HOME>/marble66-root-build-20261116');stage=L/'staged-441'
if stage.exists():
 assert not (stage/'signed-module-gate.json').exists(),'Never replace accepted stage'
 target=L/('staged-441-rejected-'+str(time.time_ns()));assert target.parent.resolve()==L.resolve();stage.rename(target)
plan=json.loads((R/'actual-native-module-plan.json').read_text())
cmd=['python3',str(R/'root-support/verify_sign_modules.py'),'--build',str(L/'build'),'--baseline-modules',str(L/'baseline-modules'),'--stage',str(stage),'--built-root',str(L/'build')]
for step in plan['steps']:cmd+=['--built-root',str(L/'modules'/step['path'])]
env={**os.environ,'PATH':'<WSL_HOME>/marble66-toolchain-r510928/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin'}
log=L/'build/external-build-logs'/('final-sign-crc-gate-rerun-'+str(time.time_ns())+'.log')
with log.open('wb') as f:p=subprocess.run(cmd,env=env,stdout=f,stderr=subprocess.STDOUT)
if (stage/'signed-module-gate.json').exists():(R/'actual-signed-module-gate.json').write_bytes((stage/'signed-module-gate.json').read_bytes())
print('sign gate rc',p.returncode,'log',log)
raise SystemExit(p.returncode)
