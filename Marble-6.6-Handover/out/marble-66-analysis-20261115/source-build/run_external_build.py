"""Reproducible entry point to the isolated native module build."""
import json,subprocess
from pathlib import Path
R=Path(__file__).resolve().parent;P=Path('<WSL_HOME>/marble66-root-build-20261116')
cmd=['python3',str(R/'root-support/build_matched_modules.py'),'--kernel',str(P/'sm8450'),'--build',str(P/'build'),'--modules',str(P/'modules'),'--clang-bin','<WSL_HOME>/marble66-toolchain-r510928/bin','--plan',str(R/'actual-native-module-plan.json'),'--baseline-modules',str(P/'baseline-modules'),'--stage',str(P/'staged-441'),'--report',str(P/'build/external-modules-build.json'),'--jobs','8']
p=subprocess.run(cmd)
report=P/'build/external-modules-build.json'
if report.exists():(R/'actual-external-build-state.json').write_bytes(report.read_bytes())
raise SystemExit(p.returncode)
