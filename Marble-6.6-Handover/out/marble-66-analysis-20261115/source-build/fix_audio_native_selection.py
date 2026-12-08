import difflib,hashlib,json
from pathlib import Path
R=Path(__file__).resolve().parent;P=Path('<WSL_HOME>/marble66-root-build-20261116/modules/qcom/opensource/audio-kernel/Kbuild')
old=P.read_text();token=' asoc/codecs/cs35l43/';assert old.count(token)==1
new=old.replace(token,'')+'\n# Match fixed build/waipio.bzl: CS35L43 is not a waipio target.\nifneq ($(CONFIG_ARCH_WAIPIO), y)\nobj-y += asoc/codecs/cs35l43/\nendif\n';P.write_text(new)
patch=''.join(difflib.unified_diff(old.splitlines(True),new.splitlines(True),fromfile='a/qcom/opensource/audio-kernel/Kbuild',tofile='b/qcom/opensource/audio-kernel/Kbuild'))
(R/'audio-native-waipio-selection.patch').write_text(patch)
plan=R/'actual-native-module-plan.json';data=json.loads(plan.read_text());step=next(x for x in data['steps'] if x['path']=='qcom/opensource/audio-kernel');step['original_Kbuild_sha256']=step['Kbuild_sha256'];step['Kbuild_sha256']=hashlib.sha256(P.read_bytes()).hexdigest();step['target_selection_basis']='Pinned build/waipio.bzl selects cs35l41, not cs35l43;441 baseline confirms no cs35l43. Restrict extra native subdir for waipio only; retain -Werror/CFI and all441 required modules.';plan.write_text(json.dumps(data,indent=2)+'\n')
print(step['target_selection_basis'])
