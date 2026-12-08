"""Attach recovered evidence without erasing the original boot observation."""
from pathlib import Path
import hashlib, json
root=Path(__file__).resolve().parent.parent
log=root/'device-readonly/crash-record-inventory-20261115T125611Z/last_kmsg.txt'
raw=log.read_bytes(); text=raw.decode(errors='replace')
assert '6.6.144-android15-8-g225ffe72c6f3-4k' in text
assert 'Attempted to kill init! exitcode=0x00007f00' in text
assert 'Causing a QCOM Apps Watchdog bite!' in text
path=root/'device-test/attempt-1-result.json'
report=json.loads(path.read_text())
report.setdefault('original_root_cause_assessment',report['root_cause'])
report['root_cause']='Confirmed failure chain: PID 1 init exits with status 127 at 1.801841 s, kernel panics, gh-watchdog triggers bite at 1.804063 s. Reason for init exit remains unresolved.'
report['recovered_crash_evidence']={
 'device_source':'/data/mqsas/temp/last_kmsg',
 'local_file':str(log.relative_to(root)),
 'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),
 'note':'Recovered later through read-only ADB after Xiaomi exported the crash. Original candidate_kernel_log_captured=false describes the live attempt, not this subsequent recovery.',
 'linux_entry_proven':True,'first_stage_init_proven':True,
 'ufs_enumeration_proven':True,'ramoops_registration_proven':True,
 'init_exit_status':127,'data_decryption_success_proven':False,
 'fix_runtime_validated':False}
path.write_text(json.dumps(report,indent=2)+'\n')
print(report['root_cause'])
