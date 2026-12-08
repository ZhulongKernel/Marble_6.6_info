"""Record verified first-stage repair, later module-loader stall and rollback."""
from pathlib import Path
import datetime,hashlib,json
R=Path(__file__).resolve().parent.parent;O=R/'device-test/attempt-3';C=R/'candidate-v6-recovery-node'
cap=O/'minidump-capture/20261115T135245Z';raw=(cap/'md_kmsg.bin').read_bytes();text=(cap/'kernel-log.txt').read_text()
assert hashlib.sha256(raw).hexdigest()=='a20d362fcc242b359b4903ea92a62c5dd2a7b68273a97a907bff043569527997'
assert 'metadata, recovery_a, super, vbmeta_a, vbmeta_system_a' in text
assert 'init second stage started!' in text
assert "Service 'vendor.modprobe' (pid 284) exited with status 1" in text
assert 'Attempted to kill init!' not in text
rollback=json.loads((O/'rollback-live-verification.json').read_text());assert len(rollback['partitions'])==7
assert all(v['matches_original'] for v in rollback['partitions'].values())
assert rollback['boot_completed']=='1' and rollback['ce_available']=='true'
report={'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'candidate':C.name,'candidate_boot_attempts':1,'result':'FIRST_STAGE_AVB_FIXED_SECOND_STAGE_MODULE_READY_WAIT_ROLLED_BACK',
 'new_crash_log':{'file':str((cap/'md_kmsg.bin').relative_to(R)),'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),'slot':3},
 'confirmed_progress':['recovery_a included in first-stage block initialization','Seven logical filesystems mounted as EROFS with verification mappings','Second-stage init began','Previous PID1 exit127 panic not present in this captured boot'],
 'confirmed_blocker':'Injected all-GKI preload encounters blocklisted modules and exits vendor.modprobe with status 1 before original vendor loading/readiness; init action at init.qti.kernel.rc:49 waits for vendor.all.modules.ready=1',
 'rollback':rollback,'user_observed':'Candidate stayed on first boot screen; after rollback user reports boot completed and requests ADB log analysis',
 'userdata_metadata_recovery_bootloader_flashes':False,'candidate_data_decryption_verified':False}
(O/'result.json').write_text(json.dumps(report,indent=2)+'\n')
(O/'state.json').write_text(json.dumps({'state':'ROLLED_BACK_VERIFIED','candidate_boot_attempts':1,'first_stage_repair_confirmed':True,'result':'result.json'},indent=2)+'\n')
m=json.loads((C/'manifest.json').read_text());m.setdefault('offline_build_status',m['status']);m['status']='FIRST_STAGE_FIX_CONFIRMED_SECOND_STAGE_STALLED_ROLLED_BACK'
m['runtime_test_result']={'attempt':3,'result':report['result'],'record':str((O/'result.json').relative_to(R))};m['runtime_validation']='TESTED_ONCE_SECOND_STAGE_STALL'
(C/'manifest.json').write_text(json.dumps(m,indent=2)+'\n')
print('Recorded first-stage success, later loader stall and verified rollback')
