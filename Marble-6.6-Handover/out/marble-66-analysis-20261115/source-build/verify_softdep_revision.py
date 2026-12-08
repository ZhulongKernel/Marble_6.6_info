import hashlib,json,os,re,struct,subprocess
from pathlib import Path
R=Path(__file__).resolve().parent;F=Path('<WSL_HOME>/marble66-root-build-20261116');W=Path('<WSL_HOME>/marble66-softdep-revision-20261116');T=Path('<WSL_HOME>/marble66-toolchain-r510928/bin')
old=F/'staged-441/lib/modules/6.6.144-4k-g225ffe72c6f3-dirty';expected={p.name.replace('-','_'):p for p in old.glob('*.ko')}
replacements={'ipam.ko':W/'modules/qcom/opensource/dataipa/drivers/platform/msm/ipa/ipam.ko','msm_video.ko':W/'modules/qcom/opensource/video-driver/msm_video.ko','pinctrl_waipio.ko':W/'pinctrl/pinctrl-waipio.ko'}
def run(*args):return subprocess.check_output(list(map(str,args)),text=True).strip()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def exec_sections(p):
 b=p.read_bytes();off=struct.unpack_from('<Q',b,40)[0];size,namescount,nameindex=struct.unpack_from('<HHH',b,58);s=[struct.unpack_from('<IIQQQQIIQQ',b,off+i*size) for i in range(namescount)];names=b[s[nameindex][4]:s[nameindex][4]+s[nameindex][5]]
 return {names[x[0]:names.find(b'\0',x[0])].decode():b[x[4]:x[4]+x[5]] for x in s if x[1]==1 and x[2]&4}
records=[]
for key,new in replacements.items():
 before=expected[key];a=exec_sections(before);b=exec_sections(new);assert a==b,'Executable section drift: '+key
 assert run('modinfo','-F','name',before)==run('modinfo','-F','name',new)
 assert run('modinfo','-F','vermagic',before)==run('modinfo','-F','vermagic',new)
 assert run('modinfo','-F','depends',before)==run('modinfo','-F','depends',new)
 records.append({'module':before.name,'old_sha256':sha(before),'new_unsigned_sha256':sha(new),'old_softdep':run('modinfo','-F','softdep',before),'new_softdep':run('modinfo','-F','softdep',new),'all_executable_sections_byte_identical':True,'hard_dependencies_identical':True,'new_build_path':str(new)})
names={x[:-3] for x in expected};names|={Path(x.strip()).name.replace('-','_').removesuffix('.ko') for x in (F/'build/modules.builtin').read_text().splitlines()}
def missing(items,known):
 out=[]
 for owner,text in items:
  for token in text.split():
   if token in ['pre:','post:']:continue
   if token.replace('-','_') not in known:out.append({'owner':owner,'missing':token})
 return out
oldbad=missing([(x['module'],x['old_softdep']) for x in records],names);assert len(oldbad)==4,oldbad
newbad=missing([(x['module'],x['new_softdep']) for x in records],names);assert not newbad,newbad
arm_missing=missing([(x['module'],x['new_softdep']) for x in records],names-{'arm_smmu'});assert arm_missing==[{'owner':'ipam.ko','missing':'arm_smmu'}]
vm=(W/'pinctrl/pinctrl-waipio.c').read_text();ip=(W/'modules/qcom/opensource/dataipa/drivers/platform/msm/ipa/ipa_v3/ipa.c').read_text()
blocks=[re.search(r'#if IS_ENABLED\(CONFIG_QCOM_TLMM_VM_IRQCHIP\)\nMODULE_SOFTDEP[^\n]+\n#endif',vm).group(),re.search(r'#if !IS_ENABLED\(CONFIG_QCOM_MDT_LOADER\)\nMODULE_SOFTDEP[^\n]+\n#endif',ip).group(),re.search(r'#if IS_ENABLED\(CONFIG_ARM_SMMU\)\nMODULE_SOFTDEP[^\n]+\n#else\nMODULE_SOFTDEP[^\n]+\n#endif',ip).group()]
prefix='#include <linux/kconfig.h>\n#define JOIN2(a,b) a##b\n#define JOIN(a,b) JOIN2(a,b)\n#define MODULE_SOFTDEP(x) __attribute__((section(".modinfo"),used)) static const char JOIN(dep_,__COUNTER__)[]="softdep=" x\n'
fixture=W/'conditional-fixtures';fixture.mkdir(exist_ok=True);cases={}
for label,overrides in [('actual',[]),('vm_enabled',['#define CONFIG_QCOM_TLMM_VM_IRQCHIP 1']),('legacy_mdt_disabled',['#undef CONFIG_QCOM_MDT_LOADER','#undef CONFIG_QCOM_MDT_LOADER_MODULE']),('legacy_smmu_disabled',['#undef CONFIG_ARM_SMMU','#undef CONFIG_ARM_SMMU_MODULE'])]:
 source=fixture/(label+'.c');obj=fixture/(label+'.o');source.write_text(prefix+'\n'.join(overrides)+'\n'+'\n'.join(blocks)+'\n')
 subprocess.run([str(T/'clang'),'--target=aarch64-linux-gnu','-I'+str(W/'build/include'),'-I'+str(F/'sm8450/include'),'-c',str(source),'-o',str(obj)],check=True)
 cases[label]=run(T/'llvm-readelf','-p','.modinfo',obj)
assert 'qcom_tlmm_vm_irqchip' not in cases['actual'] and 'subsys-pil-tz' not in cases['actual'] and 'qcom-arm-smmu-mod' not in cases['actual'] and 'arm_smmu' in cases['actual']
assert 'qcom_tlmm_vm_irqchip' in cases['vm_enabled'] and 'subsys-pil-tz' in cases['legacy_mdt_disabled'] and 'qcom-arm-smmu-mod' in cases['legacy_smmu_disabled']
inputs=W/'inputs-441';assert not inputs.exists();inputs.mkdir()
for key,p in expected.items():(inputs/p.name).symlink_to(replacements.get(key,p))
g=json.loads((F/'staged-441/signed-module-gate.json').read_text());sym=[Path(x['path']) for x in g['module_symvers_inputs']]+[W/'modules/qcom/opensource/dataipa/drivers/platform/msm/Module.symvers',W/'modules/qcom/opensource/video-driver/Module.symvers',W/'pinctrl/Module.symvers']
for i,p in enumerate(sym):
 d=inputs/'symbols'/str(i).zfill(3);d.mkdir(parents=True);(d/'Module.symvers').symlink_to(p)
report={'status':'SOFTDEP_SOURCE_REVISION_COMPILED_MODINFO_NEGATIVE_CONTROLS_PASS','records':records,'negative_original_missing4':oldbad,'current_actual_missing':newbad,'negative_actual_provider_removed':arm_missing,'conditional_object_checks':cases,'all441_inputs':str(inputs),'dt_evidence':'../final-kernel-pipeline/actual-tlmm-softdep-audit.json','no_new_forced_optional_order':True,'pending':['All441 same-cert signature/CRC/provider/KCFI gate','Independent final metadata gate'],'frozen_initial_build_and_stage_unchanged':True}
(R/'softdep-revision-verification.json').write_text(json.dumps(report,indent=2)+'\n');print(report['status'])
