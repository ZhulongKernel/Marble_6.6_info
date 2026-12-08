"""Create independent, hash-verified copies; never connect to or change a phone."""
from pathlib import Path
import datetime,hashlib,json,shutil
R=Path(__file__).resolve().parent.parent
O=R/'stable-20261116-brightness-camera'
assert not O.exists(),'Never overwrite an existing recovery point'
O.mkdir();plan=json.loads((R/'device-test/attempt-6/preflight.json').read_text())
manifest={'created_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'status':'BUILDING','device':'marble','serial':'<DEVICE_SERIAL_1>','slot':'a','images':{},'independent_copies':True,'camera_properties':{'persist.vendor.camera.facesdk.fddisable':'1','persist.vendor.camera.aiscene.disable.function':'1'},'camera_original_properties':json.loads((R/'device-test/attempt-6/camera-optional-ai-properties-original.json').read_text())['properties'],'limitations':['face detection disabled','AI scene detection disabled','signed/unsigned DSP and SNPE exception compatibility unresolved','SukiSU Ultra/SuSFS/KPM rebuilt kernel not included'],'never_write':['userdata','metadata','recovery','abl','xbl','gpt']}
def digest(p):
 with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
for group,key in [('stable','candidate'),('original','rollback')]:
 (O/group).mkdir()
 for partition,row in plan[key].items():
  source=Path(row['path']);dest=O/group/(partition+'.img')
  assert source.stat().st_size==row['bytes'] and digest(source)==row['sha256']
  shutil.copy2(source,dest)
  assert not source.samefile(dest) and dest.stat().st_size==row['bytes'] and digest(dest)==row['sha256']
  manifest['images'][group+'/'+dest.name]={'bytes':row['bytes'],'sha256':row['sha256'],'partition':partition,'original_source':str(source)}
  print(group,partition,'independent copy SHA256 PASS',flush=True)
  (O/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
recovery=R/'device-readonly/boot-backups/20261115T114714Z/recovery_a.img';dest=O/'original/recovery_a_REFERENCE_ONLY.img';shutil.copy2(recovery,dest)
assert digest(dest)=='5af2485e67ac04310b1f285571509b1adc8af082524cfe9652747a4ac17c0724'
manifest['images']['original/'+dest.name]={'bytes':dest.stat().st_size,'sha256':digest(dest),'partition':'recovery_a','reference_only_never_flash':True}
(O/'evidence').mkdir()
for source in [R/'device-test/attempt-6'/n for n in ['camera-basic-acceptance.json','candidate-live-verification.json','freeze-live-status.json','camera-optional-ai-properties-original.json','camera-optional-ai-test-applied.json']]+[R/'candidate-v7-backlight-camera-rpc'/n for n in ['manifest.json','FINAL-GATE.json','independent-camera-final-review.json']]:
 label=('candidate-' if source.parent.name.startswith('candidate') else '')+source.name;shutil.copy2(source,O/'evidence'/label)
manifest['status']='FROZEN_IMAGES_VERIFIED_CAMERA_REQUIRES_RECORDED_PERSISTENT_PROPERTIES'
manifest['total_image_bytes']=sum(x['bytes'] for x in manifest['images'].values())
(O/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
print('FROZEN:',O,'bytes:',manifest['total_image_bytes'])
