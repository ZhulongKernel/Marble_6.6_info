from pathlib import Path
import subprocess,json
p=Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/dt');rows=[]
for f in sorted(p.glob('pixel-dtbo-*.dtb')):
 d={'file':f.name}
 for key,fmt in [('model','s'),('compatible','s'),('qcom,msm-id','x'),('xiaomi,board-id','x')]:
  r=subprocess.run(['fdtget','-t',fmt,str(f),'/',key],capture_output=True,text=True);d[key]=r.stdout.strip() if r.returncode==0 else None
 rows.append(d)
(p/'overlay-selectors.json').write_text(json.dumps(rows,indent=2));print(json.dumps(rows,indent=2))
