from pathlib import Path
import base64,hashlib,json
R=Path(__file__).resolve().parent;dest=R/'verified';dest.mkdir(exist_ok=True)
items={'META-INF/com/google/android/update-binary':'8c7006e7e3f6ef10f8f4117b291d6df204ef285e','META-INF/com/google/android/updater-script':'4ce773f0e65ce3c764d0d6ea964f31d03435d948','tools/ak3-core.sh':'82562aacefa78906925371ba3ffb90f65973e21b','anykernel.sh':'0ac823ada2be18fe9c2aa75810116e7c08eea605','LICENSE':'20a447ebe28baf309eeed88eac8cd86a4c3eeeec','tools/lptools_static':'7e17e9873d81dcd145a5e0be34182b5870828ca0','tools/magiskboot':'f13d59e44a422bfd7bb22166c305a38c6e5ca358','tools/fec':'5507b6e43e77e4f65e641589c3dd5f00198f2b61','tools/httools_static':'574fcfb9c3113c414ea9b055ea2ff8a6e8011d6a','tools/magiskpolicy':'71f372522629de0cce080edad790e27735c18dfd'}
report=[]
for name,expected in items.items():
 encoded=(R/(name.replace('/','__')+'.b64')) if '/' in name and not name.startswith('tools/') else (R/(name.split('/')[-1]+'.b64'))
 if not encoded.exists():encoded=R/(name.replace('/','__')+'.b64')
 data=base64.b64decode(encoded.read_text());actual=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest();assert actual==expected,(name,actual)
 out=dest/name;out.parent.mkdir(parents=True,exist_ok=True);assert not out.exists();out.write_bytes(data);report.append({'path':name,'git_blob_sha1':actual,'sha256':hashlib.sha256(data).hexdigest(),'bytes':len(data)})
(R/'source-verification.json').write_text(json.dumps({'commit':'41f04bdb4ee30a44e429c2c1131d5e8bb32b15f1','files':report,'busybox_upstream_missing':True,'snapshotupdater_upstream_missing':True},indent=2)+'\n');print('VERIFIED_UPSTREAM_BLOBS',len(report))
