"""Read official pinned Git trees only; do not execute any fetched content."""
import json,urllib.request
from pathlib import Path
R=Path(__file__).resolve().parent;OUT=R/'minet-official-source';OUT.mkdir(exist_ok=True)
BASE='https://api.github.com/repos/MiCode/Xiaomi_Kernel_OpenSource/'
def get(path,name):
 req=urllib.request.Request(BASE+path,headers={'User-Agent':'Marble-offline-source-audit','Accept':'application/vnd.github+json'})
 data=urllib.request.urlopen(req,timeout=45).read();(OUT/name).write_bytes(data);return json.loads(data)
ref=get('git/ref/heads/marble-s-oss','branch-ref.json');pin=ref['object']['sha']
commit=get('git/commits/'+pin,'commit.json');root=get('git/trees/'+commit['tree']['sha'],'root-tree.json')
report={'repository':'https://github.com/MiCode/Xiaomi_Kernel_OpenSource','branch':'marble-s-oss','commit':pin,'root_directories':[x['path'] for x in root['tree'] if x['type']=='tree'],'candidates':[]}
for path in ['net','drivers','techpack']:
 entry=next((x for x in root['tree'] if x['path']==path),None)
 if entry:
  tree=get('git/trees/'+entry['sha'],path+'-tree.json')
  report[path+'_children']=[x['path'] for x in tree['tree']]
  report['candidates'] += [{'path':path+'/'+x['path'],'sha':x['sha'],'type':x['type']} for x in tree['tree'] if 'minet' in x['path'].lower()]
(OUT/'tree-source-audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
