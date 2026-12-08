import difflib,hashlib,json
from pathlib import Path
R=Path(__file__).resolve().parent;M=Path('<WSL_HOME>/marble66-root-build-20261116/modules');P=R/'actual-native-module-plan.json';plan=json.loads(P.read_text())
def edit(rel,oldneedle,newneedle):
 p=M/rel;old=p.read_text();assert old.count(oldneedle)==1,(rel,oldneedle)
 new=old.replace(oldneedle,newneedle);p.write_text(new)
 (R/(rel.replace('/','_')+'.patch')).write_text(''.join(difflib.unified_diff(old.splitlines(True),new.splitlines(True),fromfile='a/'+rel,tofile='b/'+rel)))
 return hashlib.sha256(old.encode()).hexdigest(),hashlib.sha256(new.encode()).hexdigest()
before,after=edit('qcom/opensource/dsp-kernel/Kbuild','obj-m := frpc-adsprpc.o # cdsp-loader.o','obj-m := frpc-adsprpc.o cdsp-loader.o # fixed define_modules.bzl requires both')
step=next(x for x in plan['steps'] if x['path']=='qcom/opensource/dsp-kernel');step.update(original_Kbuild_sha256=before,Kbuild_sha256=after,selection_basis='Fixed define_modules.bzl declares cdsp-loader and frpc-adsprpc; native Kbuild had first target commented out,441 requires it')
rel='qcom/opensource/datarmnet/core/Kbuild';p=M/rel;old=p.read_text();anchor='ifneq (, $(filter y, $(CONFIG_ARCH_PINEAPPLE) $(CONFIG_ARCH_SUN) $(CONFIG_ARCH_PARROT) $(CONFIG_ARCH_MONACO)))';assert old.count(anchor)==2
offset=old.rfind(anchor);new=old[:offset]+old[offset:].replace(anchor,anchor.replace('$(CONFIG_ARCH_MONACO)','$(CONFIG_ARCH_MONACO) $(CONFIG_ARCH_WAIPIO)'),1);p.write_text(new)
(R/'rmnet-ctl-native-waipio-selection.patch').write_text(''.join(difflib.unified_diff(old.splitlines(True),new.splitlines(True),fromfile='a/'+rel,tofile='b/'+rel)))
step=next(x for x in plan['steps'] if x['path']=='qcom/opensource/datarmnet/core');step.update(original_Kbuild_sha256=hashlib.sha256(old.encode()).hexdigest(),Kbuild_sha256=hashlib.sha256(new.encode()).hexdigest(),selection_basis='Fixed datarmnet/define_modules.bzl declares rmnet_ctl_client for CONFIG_ARCH_WAIPIO and emits rmnet_ctl.ko; enable only missing native target, no CONFIG_RMNET_LA_PLATFORM change')
mem=next(x for x in plan['steps'] if x['path']=='qcom/opensource/datarmnet-ext/mem');plan['steps'].remove(mem)
index=next(i for i,x in enumerate(plan['steps']) if x['path']=='qcom/opensource/datarmnet/core')
ipa='qcom/opensource/dataipa/drivers/platform/msm'
dataipa={'path':ipa,'make_vars':{'CONFIG_IPA_KERNEL_TESTS_MODULE':'n'},'config_files':[],'Kbuild_sha256':hashlib.sha256((M/ipa/'Kbuild').read_bytes()).hexdigest(),'dependency_basis':'Pinned DataIPA define_modules.bzl emits gsim,ipam,ipanetm for perf, depends on rmnet_mem; datarmnet explicitly depends on ipam. Native entry supports WAIPIO config. Test-only ipatestm excluded by perf variant.'}
plan['steps'][index:index]=[mem,dataipa]
P.write_text(json.dumps(plan,indent=2)+'\n');print('Added missing required CDSP/RMNET_CTL targets; reordered rmnet_mem -> DataIPA -> rmnet_core')
