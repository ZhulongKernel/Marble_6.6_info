"""Record the one completed test and validated rollback without altering images."""
from pathlib import Path
import datetime,hashlib,json
R=Path(__file__).resolve().parent.parent;O=R/'device-test/attempt-2';C=R/'candidate-v5-pstore'
rollback=json.loads((O/'rollback-live-verification.json').read_text())
assert len(rollback['partitions'])==7 and all(p['matches_original'] for p in rollback['partitions'].values())
assert rollback['boot_completed']=='1' and rollback['ce_available']=='true'
raw=O/'raw-crash-logs/slot2-md_kmsg.bin';data=raw.read_bytes()
assert b'printk.devkmsg=on' in data and b'panic=0' in data
assert b'Device path not found: /dev/block/by-name/recovery_a' in data
assert b'Failed to mount required partitions early' in data
assert b'Attempted to kill init! exitcode=0x00007f00' in data
report={'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'candidate':'candidate-v5-pstore','candidate_boot_attempts':1,'result':'FAILED_FIRST_STAGE_AVB_RECOVERY_PATH_ROLLED_BACK',
 'user_observed':'Stuck on first boot screen, no boot animation',
 'new_crash_log':{'file':str(raw.relative_to(R)),'sha256':hashlib.sha256(data).hexdigest(),'bytes':len(data),'source':'minidump slot 2 md_kmsg; export timestamp 2026-11-15 21:20:32'},
 'confirmed_failure_chain':['First-stage init loaded all 86 modules','Created seven A-slot logical partitions','libfs_avb could not find /dev/block/by-name/recovery_a','AvbHandle / verity setup / required /system mount failed','PID 1 init exited status 127 and kernel panicked at 1.759841 seconds'],
 'limits':['Exact code-level reason recovery_a device path was unavailable still requires offline boot configuration/source tracing','No proof of 6.6 Data decryption or full HAL compatibility','No second candidate boot performed'],
 'rollback':rollback,'user_confirmed':'已恢复正常，数据可用',
 'userdata_metadata_recovery_bootloader_flashes':False,'phone_current_state':'Restored original system; no further test authorized in this attempt'}
(O/'result.json').write_text(json.dumps(report,indent=2,ensure_ascii=False)+'\n')
(O/'state.json').write_text(json.dumps({'state':'ROLLED_BACK_VERIFIED_USER_CONFIRMED','candidate_boot_attempts':1,'new_crash_log_recovered':True,'result':'result.json'},indent=2)+'\n')
manifest=json.loads((C/'manifest.json').read_text())
manifest.setdefault('offline_build_status',manifest['status'])
manifest['status']='FAILED_DEVICE_BOOT_ROLLED_BACK_DO_NOT_REFLASH_UNCHANGED'
manifest['runtime_validation']='TESTED_ONCE_FAILED_FIRST_STAGE_AVB_RECOVERY_PATH'
manifest['runtime_test_result']=str((O/'result.json').relative_to(R))
(C/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
print('Recorded confirmed AVB failure and seven-partition verified rollback; no images modified')
