import json
from pathlib import Path
R=Path(__file__).resolve().parent;L=Path('<WSL_HOME>/marble66-root-build-20261116')
expected={x.name.replace('-','_') for x in (L/'baseline-modules').glob('*.ko')}
found={x.name.replace('-','_') for root in [L/'build',L/'modules'] for x in root.rglob('*.ko')}
state=json.loads((L/'build/external-modules-build.json').read_text()) if (L/'build/external-modules-build.json').exists() else {}
out={'required441':len(expected),'required_names_with_actual_ko':len(expected&found),'missing_required_names':sorted(expected-found),'all_built_names_including_extras':len(found),'module_steps_complete':len(state.get('steps',[])),'external_status':state.get('status'),'last_recorded_failed_step':state.get('failed_step'),'limits':'Filename presence only; CRC/CFI/signature and final output gates pending'}
(R/'actual-build-coverage.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items() if k!='missing_required_names'}))
