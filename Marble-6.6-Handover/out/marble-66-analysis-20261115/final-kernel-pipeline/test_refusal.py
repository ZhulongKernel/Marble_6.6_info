"""Executable negative controls: no output directory on missing inputs/DT consent."""
from pathlib import Path
import json,subprocess,sys
O=Path(__file__).resolve().parent;R=O.parent;out=R/'candidate-new-kernel-negative-must-not-exist'
assert not out.exists()
cases=[('missing441',['--stage',str(O/'missing-module-stage-negative-control')],'Missing input'),('diagnostic_without_confirmation',['--base','candidate-v7-combined-dt-diagnostic'],'requires explicit final selection')]
report={}
for name,args,wanted in cases:
 result=subprocess.run([sys.executable,str(O/'assemble.py'),'--output',str(out),*args],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
 assert result.returncode!=0 and wanted in result.stdout and not out.exists(),(name,result.returncode,result.stdout)
 (O/(name+'-refusal.log')).write_text(result.stdout)
 report[name]={'exit_code':result.returncode,'expected_rejection':wanted,'no_output_directory':True}
(O/'negative-controls.json').write_text(json.dumps({'status':'PASS','cases':report},indent=2)+'\n');print('ASSEMBLER_MISSING441_AND_UNCONFIRMED_DIAGNOSTIC_REFUSALS_PASS')
