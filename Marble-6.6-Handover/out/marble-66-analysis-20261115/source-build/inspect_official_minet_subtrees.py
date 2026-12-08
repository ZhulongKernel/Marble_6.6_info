import json,urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
R=Path(__file__).resolve().parent/'minet-official-source';tree=json.loads((R/'drivers-tree.json').read_text())
entries=[('drivers/'+x['path'],x['sha']) for x in tree['tree'] if x['path'] in ['mihw','net','misc','staging']]
net=json.loads((R/'root-tree.json').read_text());entries += [('net',next(x['sha'] for x in net['tree'] if x['path']=='net'))]
def inspect(item):
 name,oid=item;req=urllib.request.Request('https://api.github.com/repos/MiCode/Xiaomi_Kernel_OpenSource/git/trees/'+oid+'?recursive=1',headers={'User-Agent':'Marble-offline-source-audit'})
 data=urllib.request.urlopen(req,timeout=60).read();obj=json.loads(data);(R/(name.replace('/','_')+'-recursive-tree.json')).write_bytes(data)
 return {'subtree':name,'entries':len(obj['tree']),'truncated':obj.get('truncated',False),'matches':[{'path':name+'/'+x['path'],'type':x['type'],'sha':x['sha']} for x in obj['tree'] if any(v in x['path'].lower() for v in ['minet','mi_net','mi-net'])]}
with ThreadPoolExecutor(max_workers=3) as p:result=list(p.map(inspect,entries))
(R/'recursive-source-search.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
