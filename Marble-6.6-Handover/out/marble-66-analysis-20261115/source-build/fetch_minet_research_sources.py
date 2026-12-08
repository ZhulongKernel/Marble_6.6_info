"""Fetch only pinned research source/metadata, verify Git blobs, execute nothing."""
import hashlib,json,urllib.error,urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
R=Path(__file__).resolve().parent/'minet-research-sources';R.mkdir(exist_ok=True)
SPECS=[('dash','Project-Hikari-MewType/android_kernel_xiaomi_dash_device_modules-EX','0bb531a3429272962a05e5bd750c39cb726c2792','drivers/misc/xiaomi/minet'),('dada','klarnet2009/dada-closed-modules','3c6328d3485aa7a630fe39af99f5a7d3e6e4f58e','ported/minet')]
def fetch(url):
 req=urllib.request.Request(url,headers={'User-Agent':'Marble-isolated-protocol-review','Accept':'application/vnd.github+json'})
 return urllib.request.urlopen(req,timeout=45).read()
def one(spec):
 label,repo,pin,path=spec;out=R/label;out.mkdir(exist_ok=True);base='https://api.github.com/repos/'+repo+'/'
 commit=json.loads(fetch(base+'commits/'+pin));(out/'commit.json').write_text(json.dumps(commit,indent=2)+'\n')
 files=[];trees=[]
 def walk(folder):
  rows=json.loads(fetch(base+'contents/'+folder+'?ref='+pin));assert isinstance(rows,list)
  trees.extend(rows)
  for item in rows:
   if item['type']=='dir':walk(item['path'])
   elif item['type']=='file':files.append(item)
   else:raise AssertionError('Review unsupported source object '+str(item))
 walk(path)
 for extra in ['README.md','LICENSE','COPYING']:
  try:item=json.loads(fetch(base+'contents/'+extra+'?ref='+pin))
  except urllib.error.HTTPError as e:
   if e.code==404:continue
   raise
  if item.get('type')=='file':files.append(item)
 records=[]
 for item in files:
  url='https://raw.githubusercontent.com/'+repo+'/'+pin+'/'+item['path'];blob=fetch(url);actual=hashlib.sha1(b'blob '+str(len(blob)).encode()+b'\0'+blob).hexdigest();assert actual==item['sha'],item['path']
  dest=out/'tree'/item['path'];dest.parent.mkdir(parents=True,exist_ok=True);dest.write_bytes(blob);records.append({'path':item['path'],'git_blob':actual,'sha256':hashlib.sha256(blob).hexdigest(),'bytes':len(blob),'url':url})
 report={'source_label':label,'repository':repo,'commit':pin,'subtree':path,'files':records,'all_git_blob_hashes_verified':True,'downloaded_source_executed':False,'review_only_not_phone_module':True}
 (out/'source-lock.json').write_text(json.dumps(report,indent=2)+'\n');return {'source':label,'files':len(records),'bytes':sum(x['bytes'] for x in records),'commit':pin}
with ThreadPoolExecutor(max_workers=2) as p:results=list(p.map(one,SPECS))
(R/'fetch-summary.json').write_text(json.dumps(results,indent=2)+'\n');print(json.dumps(results,indent=2))
