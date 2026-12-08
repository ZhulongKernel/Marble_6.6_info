import difflib,hashlib,json,re
from pathlib import Path
R=Path(__file__).resolve().parent;D=Path('<WSL_HOME>/marble66-root-build-20261116/modules/qcom/opensource/audio-kernel/config')
keys=['CONFIG_SND_SOC_WSA881X','CONFIG_SND_SOC_WCD937X','CONFIG_SND_SOC_WCD937X_SLAVE','CONFIG_SND_SOC_CS35L43']
patch=[];proof=[]
for filename in ['waipioauto.conf','waipioautoconf.h']:
 p=D/filename;old=p.read_text();new=old
 for key in keys:
  pattern=(r'^export '+key+r'=m$') if filename.endswith('.conf') else (r'^#define '+key+r' 1$')
  replacement=('export '+key+'=n') if filename.endswith('.conf') else ('/* '+key+' is not selected by fixed build/waipio.bzl. */')
  new,n=re.subn(pattern,replacement,new,flags=re.M);assert n==1,(filename,key,n)
 p.write_text(new);rel='qcom/opensource/audio-kernel/config/'+filename
 patch+=difflib.unified_diff(old.splitlines(True),new.splitlines(True),fromfile='a/'+rel,tofile='b/'+rel)
 proof.append({'path':rel,'before_sha256':hashlib.sha256(old.encode()).hexdigest(),'after_sha256':hashlib.sha256(new.encode()).hexdigest()})
(R/'audio-native-exact-codec-config.patch').write_text(''.join(patch))
(R/'audio-native-exact-codec-config.json').write_text(json.dumps({'basis':'Fixed build/waipio.bzl emits wcd938x and wsa883x/cs35l41, excludes wcd937x,wsa881x,cs35l43; native auto config had all enabled causing machine_dlkm imports on modules absent from441 delivery','keys_removed_from_local_defines':keys,'files':proof,'global_kernel_security_config_unchanged':True},indent=2)+'\n')
print('Aligned native local codec macros to fixed waipio DDK/441 targets; no global config change')
