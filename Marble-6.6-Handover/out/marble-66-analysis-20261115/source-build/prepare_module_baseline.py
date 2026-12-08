"""Read-only symlink aggregation of donor system/vendor modules for comparisons."""
import hashlib,json
from pathlib import Path
R=Path(__file__).resolve().parent;P=R/'../pixel';D=Path('<WSL_HOME>/marble66-root-build-20261116/baseline-modules')
assert not D.exists();files=list((P/'system_dlkm').rglob('*.ko'))+list((P/'vendor_dlkm').rglob('*.ko'))
assert len(files)==441;assert len({p.name.replace('-','_') for p in files})==441
D.mkdir();records=[]
for p in files:
 target=p.resolve();(D/p.name).symlink_to(target)
 records.append({'name':p.name,'baseline_path':str(target),'sha256':hashlib.sha256(p.read_bytes()).hexdigest()})
(R/'donor-441-module-baseline.json').write_text(json.dumps({'count':len(records),'comparison_only_directory':str(D),'baseline_bytes_not_staged':True,'modules':records},indent=2)+'\n')
print('441 unique donor comparison symlinks created; no module bytes staged')
