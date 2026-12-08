import base64,hashlib,json
from pathlib import Path
R=Path(__file__).resolve().parent;rows=json.loads((R/'minet-connector-complete.json').read_text());records={}
for row in rows:
 blob=base64.b64decode(row['base64']);actual=hashlib.sha1(b'blob '+str(len(blob)).encode()+b'\0'+blob).hexdigest();assert actual==row['expected_blob'] and len(blob)==row['bytes'],row['path']
 out=R/'minet-research-sources'/row['label']/'tree'/row['path'];out.parent.mkdir(parents=True,exist_ok=True)
 if out.exists():assert out.read_bytes()==blob
 else:out.write_bytes(blob)
 records.setdefault(row['label'],[]).append({k:v for k,v in row.items() if k!='base64'}|{'sha256':hashlib.sha256(blob).hexdigest(),'local_path':str(out)})
for label,items in records.items():(R/'minet-research-sources'/label/'connector-source-lock.json').write_text(json.dumps({'files':items,'all_git_blob_hashes_verified':True,'transport':'GitHub connector base64 bytes','executed':False,'scope':'Research only; no phone module, fake CRC or frozen-stage changes'},indent=2)+'\n')
print('Verified',len(rows),'pinned Git blobs; sources are data only')
