"""Create separate inputs/build for source-backed softdep corrections only."""
import difflib,hashlib,json,shutil,subprocess
from pathlib import Path
R=Path(__file__).resolve().parent;F=Path('<WSL_HOME>/marble66-root-build-20261116');W=Path('<WSL_HOME>/marble66-softdep-revision-20261116')
assert not W.exists();W.mkdir()
subprocess.run(['cp','-a','--reflink=auto',str(F/'build'),str(W/'build')],check=True)
Q=W/'modules/qcom/opensource';Q.mkdir(parents=True)
for p in (F/'modules/qcom/opensource').iterdir():
 dest=Q/p.name
 if p.name in ['dataipa','video-driver']:subprocess.run(['cp','-a','--reflink=auto',str(p),str(dest)],check=True)
 else:dest.symlink_to(p,target_is_directory=p.is_dir())
P=W/'pinctrl';P.mkdir()
source=F/'sm8450/drivers/pinctrl/qcom'
for p in list(source.glob('*.h'))+[source/'pinctrl-waipio.c']:shutil.copy2(p,P/p.name)
(P/'Kbuild').write_text('obj-m += pinctrl-waipio.o\n')
changes=[];patch=[]
def edit(p,needle,replacement,basis):
 old=p.read_text();assert old.count(needle)==1,(p,needle);new=old.replace(needle,replacement);p.write_text(new)
 rel=str(p.relative_to(W));patch.extend(difflib.unified_diff(old.splitlines(True),new.splitlines(True),fromfile='a/'+rel,tofile='b/'+rel))
 changes.append({'path':rel,'before_sha256':hashlib.sha256(old.encode()).hexdigest(),'after_sha256':hashlib.sha256(new.encode()).hexdigest(),'basis':basis})
edit(Q/'dataipa/drivers/platform/msm/ipa/ipa_v3/ipa.c','MODULE_SOFTDEP("pre: subsys-pil-tz");','/* The MDT branch imports its firmware helpers as hard dependencies. */\n#if !IS_ENABLED(CONFIG_QCOM_MDT_LOADER)\nMODULE_SOFTDEP("pre: subsys-pil-tz");\n#endif','CONFIG_QCOM_MDT_LOADER=m selects ipa_firmware_load/qcom_mdt_load/qcom_scm_pas_auth_and_reset; old subsystem_get branch is excluded. Existing real hard dependencies remain, with no invented ordering.')
edit(Q/'dataipa/drivers/platform/msm/ipa/ipa_v3/ipa.c','MODULE_SOFTDEP("pre: qcom-arm-smmu-mod");','#if IS_ENABLED(CONFIG_ARM_SMMU)\nMODULE_SOFTDEP("pre: arm_smmu");\n#else\nMODULE_SOFTDEP("pre: qcom-arm-smmu-mod");\n#endif','Exact Makefile links arm_smmu.o including CONFIG_ARM_SMMU_QCOM objects; delivered arm_smmu.ko aliases arm,smmu-v2/qcom,qsmmu-v500 and implements sm8450-smmu-500. Preserve old branch outside this configuration.')
edit(Q/'video-driver/driver/vidc/src/msm_vidc_probe.c','MODULE_SOFTDEP("pre: subsys-pil-tz msm-mmrm");','/* venus_hfi uses qcom_mdt_load/qcom_scm_pas_* hard dependencies. */\nMODULE_SOFTDEP("pre: msm-mmrm");','Current source firmware load uses MDT/SCM directly and imports both real providers. No subsystem_get/pil API path exists in video-driver. Preserve existing actual MMRM predependency.')
edit(P/'pinctrl-waipio.c','MODULE_SOFTDEP("pre: qcom_tlmm_vm_irqchip");','#if IS_ENABLED(CONFIG_QCOM_TLMM_VM_IRQCHIP)\nMODULE_SOFTDEP("pre: qcom_tlmm_vm_irqchip");\n#endif','Effective CONFIG_QCOM_TLMM_VM_IRQCHIP=n; driver matches only qcom,tlmm-vm-irq. Primary WAIPIO TLMM uses GIC208; virtual parent only appears in waipio-vm.dtsi. Retain predependency when VM driver is actually enabled.')
(R/'softdep-source-revision.patch').write_text(''.join(patch))
(R/'softdep-source-revision.json').write_text(json.dumps({'workspace':str(W),'frozen_input':str(F),'changes':changes,'frozen_build_or_stage_changed':False,'pending':['Actual module compilation/modinfo/negative controls','All441 re-sign/CRC/CFI/provider gate in new stage','Independent final DT/load-order gate'],'no_new_optional_forced_dependency':'MDT/SCM kept as generated hard symbol dependencies; no guessed replacement pre-order'},indent=2)+'\n')
print('Prepared isolated build/source copies and four evidence-backed declaration changes:',W)
