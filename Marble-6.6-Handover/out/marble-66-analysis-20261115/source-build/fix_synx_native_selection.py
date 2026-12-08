import difflib,hashlib,json
from pathlib import Path
R=Path(__file__).resolve().parent;P=Path('<WSL_HOME>/marble66-root-build-20261116/modules/qcom/opensource/synx-kernel-v1/msm/Kbuild')
old=P.read_text();needle='else\nobj-m += synx/ipclite.o\nobj-m += synx/qcom_ipc_lite.o';assert old.count(needle)==1
new=old.replace(needle,'else\n# Match official waipio.bzl: legacy ipclite is not a waipio target.\nifneq ($(CONFIG_ARCH_WAIPIO), y)\nobj-m += synx/ipclite.o\nendif\nobj-m += synx/qcom_ipc_lite.o');P.write_text(new)
(R/'synx-native-waipio-selection.patch').write_text(''.join(difflib.unified_diff(old.splitlines(True),new.splitlines(True),fromfile='a/qcom/opensource/synx-kernel-v1/msm/Kbuild',tofile='b/qcom/opensource/synx-kernel-v1/msm/Kbuild')))
report={'reason':'Fixed official waipio.bzl selects qcom_ipc_lite and synx-driver only; native Kbuild additionally selected legacy ipclite with obsolete linux/qcom_scm.h dependency','before_sha256':hashlib.sha256(old.encode()).hexdigest(),'after_sha256':hashlib.sha256(new.encode()).hexdigest(),'scope':'Only exact CONFIG_ARCH_WAIPIO=y omits module absent from441 baseline; no actual441 target removed'}
(R/'synx-native-waipio-selection.json').write_text(json.dumps(report,indent=2)+'\n')
print(report['scope'])
