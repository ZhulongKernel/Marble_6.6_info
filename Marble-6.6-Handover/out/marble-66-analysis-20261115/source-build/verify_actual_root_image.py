import hashlib,json,subprocess
from pathlib import Path
R=Path(__file__).resolve().parent;L=Path('<WSL_HOME>/marble66-root-build-20261116');B=L/'build'
logs=sorted(B.glob('build.previous-*.log'),key=lambda p:int(p.stem.split('-')[-1]))+[B/'build.log']
out=B/'build-history.log'
with out.open('wb') as f:
 for p in logs:f.write(('\nBUILD LOG '+p.name+'\n').encode());f.write(p.read_bytes())
cmd=['python3',str(R/'root-support/verify_root_build.py'),'--kernel',str(L/'sm8450'),'--build',str(B),'--baseline',str(R/'../pixel/kernel-config.txt'),'--log',str(out),'--postprocessed',str(B/'Image.SukiSU-SuSFS-KPM'),'--report',str(B/'root-feature-gate.json'),'--nm','<WSL_HOME>/marble66-toolchain-r510928/bin/llvm-nm']
p=subprocess.run(cmd)
report=B/'root-feature-gate.json'
if report.exists():(R/'actual-root-feature-gate.json').write_bytes(report.read_bytes())
raise SystemExit(p.returncode)
