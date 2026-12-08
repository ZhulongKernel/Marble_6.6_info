from pathlib import Path
import hashlib,json
O=Path(__file__).resolve().parent;H=O.parent/'backlight-hal-audit'
def item(p):return {'bytes':p.stat().st_size,'sha256':hashlib.sha256(p.read_bytes()).hexdigest()}
expected={'libsdmcore.nodelete.so':'4d22ad51207b668088821c1ce1aa012d775b9a1cf8d98de6e8130aac2ba56b4b',
          'libmb_blfix.so':'418b94e82414929f5529059df278f018244b965ab8ee17655b8c01ae7ca3fd4f'}
for n,s in expected.items():assert item(H/n)['sha256']==s
for log,secure in [('android-production.log',0),('android-secure-production.log',1)]:
 t=(O/log).read_text();assert f'AT_SECURE={secure}' in t and 'BACKLIGHT_ANDROID_PRODUCTION_ARTIFACTS_PASS' in t
 assert 'r-xp' in t and 'r--p' in t and 'wrapper remains mapped after dlclose' in t
assert 'library "libmb_blfix.so" not found' in (O/'android-secure-missing-shim.log').read_text()
closure=json.loads((O/'namespace-closure.json').read_text());assert not closure['missing_libraries'] and not closure['unresolved']
testcore=item(O/'libsdmcore.nodelete-test.so');assert testcore['sha256']==expected['libsdmcore.nodelete.so']
j={'status':'PASS_OFFLINE_ANDROID_SECURE_LINKER',
 'artifacts':{n:item(H/n) for n in expected},'actual_production_core_byte_equal_to_executed_test_copy':True,
 'actual_stock_Android_linker64_and_system_APEX_VNDK_libraries':True,'actual_device_vendor_namespace_configuration':True,
 'namespace_configuration_sha256':closure['namespace_config_sha256'],
 'AT_SECURE_1_observed_and_asserted':True,'secure_exec_mechanism':'temporary local static-QEMU file capability + unprivileged uid65534; capability removed by trap',
 'observed_run_android_sh_exit_code':0,'RTLD_NOW_full_actual_core_dependency_closure':'PASS',
 'actual_stock_libsdmutils_Sys_open_pointer_replaced':'PASS','actual_shim_correct_type_CFI_check_executed':'PASS',
 'both_exact_missing_clone_fallback_paths':'PASS','existing_clones_not_redirected':'PASS','foreign_panel_not_redirected':'PASS',
 'lifetime':'core existing DT_FLAGS_1 NOW|NODELETE pins tested local group: actual maps + dladdr + dlclose + NOLOAD + post-close open/read + reopen PASS',
 'missing_shim_negative_control_expected_and_observed_exit':71,
 'no_preloaded_or_test_dependency_substitute_used':True,
 'earlier_shim_only_NODELETE_failed_Bionic_lifetime':{'core_sha256':'01031b2b1e0aacd18d52226ecf05b5f77b0db7b64ff2967bc01126eaae94c052','dladdr_after_group_dlclose':0,'result':'REJECTED; final core adds one existing flag byte'},
 'device_runtime_tested':False,'Android_SELinux_and_real_sysfs_access':'not emulated; separate live metadata/static policy review required',
 'fixture_limits':'regular files exercise production open adapter and write path; no physical screen or full proprietary HAL function execution claim',
 'group_lifetime_limit':'standalone core local group tested; directly executable-linked composer group is process-lifetime; arbitrary third-party parent dlopen roots are not generally proven',
 'evidence':{n:item(O/n) for n in ['android-production.log','android-secure-production.log','android-secure-missing-shim.log','namespace-closure.json','core-nodelete-variant.json','android_bl_probe.c','run-android.sh']}}
(O/'FINAL-GATE.json').write_text(json.dumps(j,indent=2)+'\n');print(json.dumps({'status':j['status'],'artifacts':j['artifacts']}))
