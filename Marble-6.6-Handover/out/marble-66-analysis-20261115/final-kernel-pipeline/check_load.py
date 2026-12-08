from pathlib import Path
import json
from module_metadata import derive
O=Path(__file__).resolve().parent
root=Path('<WSL_HOME>/marble66-root-build-20261116');stage=root/'staged-441';release=(root/'build/include/config/kernel.release').read_text().strip()
try:
 _,_,report=derive(stage,release,root/'build',json.loads((O/'baseline-layout.json').read_text()))
 (O/'latest-load-check.json').write_text(json.dumps(report,indent=2)+'\n');print('PASS')
except Exception as e:
 print('REFUSE_PACKAGE:',type(e).__name__,str(e));raise SystemExit(1)
