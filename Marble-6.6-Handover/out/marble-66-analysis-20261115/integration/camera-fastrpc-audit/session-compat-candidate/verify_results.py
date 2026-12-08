from pathlib import Path
import hashlib,json,re,struct
O=Path(__file__).resolve().parent
manifest=json.loads((O/'manifest.json').read_text());candidate=(O/'libcdsprpc.so').read_bytes();original=(O.parent/'prepared-rpc/libcdsprpc.so').read_bytes()
assert hashlib.sha256(candidate).hexdigest()==manifest['output_sha256']
delta=[i for i,(a,b) in enumerate(zip(candidate,original)) if a!=b]
assert delta==[0x45f94,0x45f95,0x45fa0,0x45fa1] and len(candidate)==len(original)
records={v:json.loads((O/f'{v}-expect{5 if v=="new" else 14}-htp.json').read_text()) for v in ['stock','new','candidate']}
for v,r in records.items():
 assert r['exit_code']==0 and r['htp_replay'] and r['case_count']==(96 if v=='stock' else 192)
 assert r['output'].count('HTP library=')==6 and 'RESULT failures=0' in r['output']
for v,result,caller in [('stock',14,0),('new',5,6),('candidate',14,0)]:
 for stub in [68,69]:assert f'HTP library=libSnpeHtpV{stub}Stub.so signed_conflict=1 rpc_result={result} caller_result={caller} state_unchanged=1' in records[v]['output']
def lines(v,prefix):return [s for s in records[v]['output'].splitlines() if s.startswith(prefix)]
base=lines('new','CASE ');cand=lines('candidate','CASE ');stock=lines('stock','CASE ')
assert len(base)==len(cand)==192
changed=0
for a,b in zip(base,cand):
 if a!=b:
  assert 'opened=1' in a and 'result=5' in a and b==a.replace('result=5','result=14') and 'unchanged=1' in b
  changed+=1
assert changed==64
assert stock==cand[:96]
for prefix in ['INVALID_DOMAIN','SHORT_LENGTH','NULL_DATA','UNKNOWN_REQUEST']:assert lines('new',prefix)==lines('candidate',prefix)==lines('stock',prefix)
red=json.loads((O/'new-expect14.json').read_text());assert red['exit_code']==80 and red['case_count']==192 and 'RESULT failures=64' in red['output']
secure=json.loads((O/'secure-loader-results.json').read_text());assert secure['cases']['positive']['exit_code']==0
for n in ['libmrpc_heap.so','android.hardware.common-V2-ndk.so']:assert secure['cases'][n]['exit_code']==71
report={'status':'OFFLINE_COMPATIBILITY_CANDIDATE_VERIFIED_NOT_CAMERA_ACCEPTED','candidate_sha256':manifest['output_sha256'],'changed_bytes':len(delta),'actual_public_API_cases':{'stock':96,'new':192,'candidate':192},'only_behavioral_deltas':64,'matched_stock_common_cases':96,'real_original_HTP_caller_versions':[68,69],'HTP_conflict_behavior':{'stock':'14 -> caller0','new':'5 -> caller6','candidate':'14 -> caller0'},'secure_sphal_positive_ELFs':5,'secure_missing_dependency_negatives':2,'red_baseline_exit':80,'device_or_image_writes':False,'runtime_acceptance_required':['Candidate hash present in independently built signed candidate; preserve sensor guard patch and other required ROM changes','First real camera invocation without either bypass: preview, capture and repeated app/provider restart','Actual DSP capability query, signed session creation, true unsigned/signed fallback behavior and RPC invokes must work; returning14 does not create unsigned PD','Confirm no SNPE error5 at this guard, no provider death or unwind crash, and actual camera output in logs','Exercise unrelated real SNPE failures and exception unwinding; this test proves only the original HTP error-code branch returns normally','Check final kernel/module ABI, actual SELinux labels, SPHAL dependencies and retained OEM Fastboot recovery']}
(O/'review.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
