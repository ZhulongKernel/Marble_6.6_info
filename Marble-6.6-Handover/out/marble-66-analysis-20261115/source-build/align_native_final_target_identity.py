import difflib,hashlib,json
from pathlib import Path
R=Path(__file__).resolve().parent;M=Path('<WSL_HOME>/marble66-root-build-20261116/modules');P=R/'actual-native-module-plan.json';plan=json.loads(P.read_text());proof=[]
base=M/'qcom/opensource/touch-drivers/config'
contents={'gki_waipiotouch.conf':'# Match pinned target.bzl define_waipio Goodix/QTS module selectors.\nexport CONFIG_MSM_TOUCH=m\nexport CONFIG_QTS_ENABLE=y\nexport CONFIG_TOUCHSCREEN_GOODIX_BRL=y\n',
'gki_waipiotouchconf.h':'/* Match pinned target.bzl define_waipio local_defines. */\n#define TOUCH_DLKM_ENABLE 1\n#define CONFIG_MSM_TOUCH 1\n#define CONFIG_QTS_ENABLE 1\n#define CONFIG_TOUCHSCREEN_GOODIX_BRL 1\n'}
patch=[]
for name,new in contents.items():
 p=base/name;old=p.read_text();assert old!=new;p.write_text(new)
 rel='qcom/opensource/touch-drivers/config/'+name
 patch+=difflib.unified_diff(old.splitlines(True),new.splitlines(True),fromfile='a/'+rel,tofile='b/'+rel)
 proof.append({'path':rel,'before_sha256':hashlib.sha256(old.encode()).hexdigest(),'after_sha256':hashlib.sha256(new.encode()).hexdigest()})
(R/'touch-native-waipio-target.patch').write_text(''.join(patch))
(R/'touch-native-waipio-target.json').write_text(json.dumps({'basis':'Pinned target.bzl define_waipio selects Goodix/QTS and listed local_defines; native config mistakenly selected old FTS/Synaptics/Novatek. Exact441 requires goodix_ts and qts. No global kernel config changed.','files':proof},indent=2)+'\n')
plan['steps']=[x for x in plan['steps'] if x['path']!='st/opensource/driver']
step=next(x for x in plan['steps'] if x['path']=='qcom/opensource/wlan/qcacld-3.0');step['make_vars']['MODNAME']='qca_cld3_qca6490';step['module_identity_basis']='modinfo donor441 qca_cld3_qca6490.ko has name qca_cld3_qca6490; build that actual KBUILD module identity, never rename qca_cld3 artifact.'
step=next(x for x in plan['steps'] if x['path']=='qcom/opensource/touch-drivers');step['target_configuration_proof']='touch-native-waipio-target.json';step['make_vars']['CONFIG_MSM_TOUCH']='m';step['make_vars']['CONFIG_QTS_ENABLE']='y';step['make_vars']['CONFIG_TOUCHSCREEN_GOODIX_BRL']='y';step['source_gates']=[{'path':'qcom/opensource/touch-drivers/config/gki_waipiotouch.conf','must_contain':'export CONFIG_TOUCHSCREEN_GOODIX_BRL=y','explanation':'Must build actual official WAIPIO Goodix/QTS target instead of stale native other touch targets'}]
plan['omitted_non_target_steps']=[{'path':'st/opensource/driver','reason':'stm_nfc_i2c absent from all441 expected module names and donor actual layout; this phone requires nxp-nci. Do not add unrelated ST module or its API to this candidate.'}]
P.write_text(json.dumps(plan,indent=2)+'\n');print('Aligned true WLAN module name; selected official Goodix/QTS; omitted unrelated ST module')
