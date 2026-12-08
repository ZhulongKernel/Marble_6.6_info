from pathlib import Path
import json,subprocess
p=Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/dt');rows=[]
for base in sorted(p.glob('pixel_vendor-*.dtb')):
 for ov in sorted(p.glob('pixel-dtbo-*.dtb')):
  dest=p/(base.stem+'_'+ov.stem+'.merged.dtb');run=subprocess.run(['fdtoverlay','-i',str(base),'-o',str(dest),str(ov)],capture_output=True,text=True)
  def prop(path,key):
   v=subprocess.run(['fdtget','-t','x',str(path),'/',key],capture_output=True,text=True);return v.stdout.strip() if v.returncode==0 else None
  rows.append({'base':base.name,'overlay':ov.name,'result':run.returncode,'error':run.stderr.strip(),'base_msm_id':prop(base,'qcom,msm-id'),'overlay_board_id':prop(ov,'qcom,board-id')})
(p/'overlay-matrix.json').write_text(json.dumps(rows,indent=2));print('combinations',len(rows),'apply_ok',sum(x['result']==0 for x in rows));print(json.dumps(rows[:4],indent=2))
