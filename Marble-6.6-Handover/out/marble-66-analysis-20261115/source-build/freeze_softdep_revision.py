import datetime,hashlib,json
from pathlib import Path
R=Path(__file__).resolve().parent;F=Path('<WSL_HOME>/marble66-root-build-20261116');W=Path('<WSL_HOME>/marble66-softdep-revision-20261116');S=W/'staged-441'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
initial=json.loads((R/'ACTUAL-BUILD-FROZEN.json').read_text())
for p,entry in initial['main_files'].items():assert sha(Path(p))==entry['sha256'],'Frozen main changed: '+p
for p,entry in initial['stage_files'].items():assert sha(F/'staged-441'/p)==entry['sha256'],'Frozen stage changed: '+p
gate=json.loads((S/'signed-module-gate.json').read_text());assert gate['staged_modules']==441 and gate['status']=='MATCHED_MODULES_SIGNED_CRC_PASS_RUNTIME_PENDING'
original=json.loads((F/'staged-441/signed-module-gate.json').read_text());prior={x['name']:x for x in original['modules']}
changed=[x['name'] for x in gate['modules'] if x['signed_sha256']!=prior[x['name']]['signed_sha256']]
assert {x.replace('-','_') for x in changed}=={'ipam.ko','msm_video.ko','pinctrl_waipio.ko'},changed
sources=[]
for x in gate['modules']:
 p=Path(x['new_build_source']);assert sha(p)==x['source_sha256'];sources.append({'module':x['name'],'declared_new_build_source':str(p),'resolved_source':str(p.resolve()),'source_sha256':sha(p),'signed_sha256':x['signed_sha256']})
stage={str(p.relative_to(S)):{'sha256':sha(p),'bytes':p.stat().st_size} for p in S.rglob('*') if p.is_file()}
report={'status':'FROZEN_SOFTDEP_SOURCE_REVISION_441_STATIC_PASS','frozen_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'buildroot':str(W),'build':str(W/'build'),'stage':str(S),'root_feature_gate':str(W/'build/root-feature-gate.json'),'root_feature_gate_sha256':sha(W/'build/root-feature-gate.json'),'signed_gate':str(S/'signed-module-gate.json'),'signed_gate_sha256':sha(S/'signed-module-gate.json'),'initial_frozen_manifest_sha256':sha(R/'ACTUAL-BUILD-FROZEN.json'),'initial_main_and_stage_all_hashes_unchanged':True,'changed_signed_modules':changed,'unchanged_signed_modules':441-len(changed),'kernel_release':gate['kernel_release'],'all_executable_sections_and_hard_dependencies_of_three_modules_identical':True,'source_verification_report_sha256':sha(R/'softdep-revision-verification.json'),'source_provenance':sources,'module_symvers_inputs':gate['module_symvers_inputs'],'stage_files':stage,'NFC_dual_ABI_patch_applied':False,'pending':['Independent final load-order/DT/metadata/image gate','Actual device boot/Data/HAL/root/KPM runtime acceptance']}
(R/'SOFTDEP-REVISION-FROZEN.json').write_text(json.dumps(report,indent=2)+'\n');(R/'softdep-signed-module-gate.json').write_bytes((S/'signed-module-gate.json').read_bytes())
for p in S.rglob('*'):
 if p.is_file():p.chmod(0o444)
print(json.dumps({k:v for k,v in report.items() if k in ['status','buildroot','stage','root_feature_gate','signed_gate_sha256','changed_signed_modules','unchanged_signed_modules','initial_main_and_stage_all_hashes_unchanged']}))
