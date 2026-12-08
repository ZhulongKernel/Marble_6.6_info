import datetime,hashlib,json,subprocess
from pathlib import Path
R=Path(__file__).resolve().parent;L=Path('<WSL_HOME>/marble66-root-build-20261116');B=L/'build';S=L/'staged-441'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
subprocess.run(['python3',str(R/'verify_actual_root_image.py')],check=True)
root=json.loads((B/'root-feature-gate.json').read_text());assert root['status']=='STATIC_ROOT_FEATURES_PASS_ABI_AND_RUNTIME_PENDING'
signed=json.loads((S/'signed-module-gate.json').read_text());assert signed['status']=='MATCHED_MODULES_SIGNED_CRC_PASS_RUNTIME_PENDING' and signed['staged_modules']==441
assert len(list(S.rglob('*.ko')))==441
paths=[B/x for x in ['arch/arm64/boot/Image','Image.SukiSU-SuSFS-KPM','Image.SukiSU-SuSFS-KPM.kpm.json','vmlinux','Module.symvers','System.map','.config','include/config/kernel.release','modules.builtin','modules.builtin.modinfo','modules.order','certs/signing_key.x509','root-feature-gate.json','build-history.log']]
der=(B/'certs/signing_key.x509').read_bytes();cert_binding={str(p):p.read_bytes().count(der) for p in [B/'arch/arm64/boot/Image',B/'Image.SukiSU-SuSFS-KPM']};assert all(v==1 for v in cert_binding.values())
main={str(p):{'sha256':sha(p),'bytes':p.stat().st_size} for p in paths};stage={str(p.relative_to(S)):{'sha256':sha(p),'bytes':p.stat().st_size} for p in sorted(S.rglob('*')) if p.is_file()}
for item in signed['modules']:assert sha(S/'lib/modules'/signed['kernel_release']/item['name'])==item['signed_sha256']
state={'status':'FROZEN_NEW_MAIN_ROOT_IMAGE_AND_441_MATCHED_SIGNED_MODULES_STATIC_PASS','frozen_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'linux_root':str(L),'stage':str(S),'kernel_release':signed['kernel_release'],'kernel_commit':'225ffe72c6f3d2a285bb682b33157d9b85daf52b','toolchain_commit':'921f6da692b1ffc96a0daa7e741373f0089d40b0','clang_version':'r510928 /18.0.0','main_files':main,'stage_files':stage,'sign_gate_sha256':sha(S/'signed-module-gate.json'),'root_gate_sha256':sha(B/'root-feature-gate.json'),'compiled_x509_occurrences_in_raw_and_kpm_images':cert_binding,'kcfI_modules_with_functions':sum(x['cfi']['typed_functions']>0 for x in signed['modules']),'pure_data_modules_without_function_targets':[x['name'] for x in signed['modules'] if x['cfi']['typed_functions']==0],'NFC_dual_ABI_patch_applied':False,'stage_policy':'Frozen initial stage; do not modify. Any later driver adaptation must use a new stage and rerun all gates. Private signing key remains local and is not exported.','pending':['Independent final image/provider/load-order gate','Boot/vendor_boot/vendor_dlkm/DT/AVB assembly and static acceptance','Real boot, stock Data decryption, HAL and SukiSU/SuSFS/KPM runtime acceptance']}
(R/'ACTUAL-BUILD-FROZEN.json').write_text(json.dumps(state,indent=2)+'\n')
for p in S.rglob('*'):
 if p.is_file():p.chmod(0o444)
external=json.loads((B/'external-modules-build.json').read_text());external.update(status='EXTERNAL_BUILDS_COMPLETE_AND_441_SIGN_CRC_PROVIDER_GATE_PASS',final_sign_gate=str(S/'signed-module-gate.json'),final_sign_gate_sha256=state['sign_gate_sha256']);(R/'actual-external-build-state.json').write_text(json.dumps(external,indent=2)+'\n')
print(json.dumps({k:v for k,v in state.items() if k in ['status','stage','kernel_release','root_gate_sha256','sign_gate_sha256','kcfI_modules_with_functions','pure_data_modules_without_function_targets']}))
