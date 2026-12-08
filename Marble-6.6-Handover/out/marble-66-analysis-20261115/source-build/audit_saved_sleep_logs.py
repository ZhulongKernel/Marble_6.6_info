"""Read saved evidence only; no device access and no causal attribution."""
import collections,hashlib,json,re,statistics
from pathlib import Path
R=Path(__file__).resolve().parent;SOURCE=R/'../device-test/sleep-diagnostics-20261116';D=R/'saved-sleep-log-snapshot'
if not D.exists():
 D.mkdir();snap=[]
 for p in SOURCE.rglob('*'):
  if not p.is_file():continue
  before=p.stat();blob=p.read_bytes();after=p.stat();q=D/p.relative_to(SOURCE);q.parent.mkdir(parents=True,exist_ok=True);q.write_bytes(blob)
  snap.append({'source':str(p.resolve()),'snapshot':str(q),'bytes':len(blob),'sha256':hashlib.sha256(blob).hexdigest(),'source_size_before':before.st_size,'source_size_after':after.st_size,'source_changed_during_read':before.st_size!=after.st_size or before.st_mtime_ns!=after.st_mtime_ns})
 (D/'snapshot-manifest.json').write_text(json.dumps(snap,indent=2)+'\n')
ansi=re.compile(r'\x1b\[[0-?]*[ -/]*[@-~]');uptime=re.compile(r'\[\s*(\d+\.\d+)\]')
kernel={};power={};unique={}
patterns={'suspend_markers':r'PM: suspend (entry|exit)|suspend_enter|suspend_exit|Failed to freeze|suspend.*abort|Abort.*suspend','kernel_fault_markers':r'Kernel panic|\bBUG:|INFO: task .*blocked|rcu:.*stall|watchdog:.*(lockup|BUG)|Call trace:', 'updatable_crash_context':r'updatable process|updatable.*crash|crash.*updatable'}
for p in sorted(D.rglob('*.txt')):
 if 'kernel' not in p.name and 'power' not in p.name:continue
 text=ansi.sub('',p.read_text(errors='replace'));lines=text.splitlines();rel=str(p.relative_to(D));digest=hashlib.sha256(p.read_bytes()).hexdigest()
 if 'kernel' in p.name:
  stamps=[float(m[1]) for l in lines if (m:=uptime.search(l))]
  samples={k:[{'line':i+1,'text':l} for i,l in enumerate(lines) if re.search(v,l,re.I)] for k,v in patterns.items()}
  starts=[(i+1,l) for i,l in enumerate(lines) if re.search(r"starting service 'exec \d+ \(/system/bin/flags_health_check UPDATABLE_CRASHING\)",l)]
  exits=[(i+1,l) for i,l in enumerate(lines) if 'flags_health_check UPDATABLE_CRASHING' in l and 'exited with status' in l]
  statuses=collections.Counter(re.search(r'exited with status (\d+)',l)[1] for i,l in exits)
  kernel[rel]={'sha256':digest,'lines':len(lines),'uptime_range':[min(stamps),max(stamps)] if stamps else None,'flag_service_start_count':len(starts),'flag_service_exit_status_counts':dict(statuses),'flag_service_examples':[{'line':i,'text':l} for i,l in (starts[:2]+exits[:2]+exits[-2:])],'markers':{k:{'count':len(v),'examples':v[:8]+(v[-4:] if len(v)>8 else [])} for k,v in samples.items()}}
  for i,l in enumerate(lines):
   if (m:=uptime.search(l)):unique.setdefault(l,{'file':rel,'line':i+1,'uptime':float(m[1]),'text':l})
 else:
  counts=collections.Counter();sources=collections.Counter();events=[];stamps=[]
  for i,l in enumerate(lines):
   m=re.search(r'\s(\d+\.\d+):\s+(\w+):\s+(.*)',l)
   if not m:continue
   stamps.append(float(m[1]));counts[m[2]]+=1
   if m[2]=='wakeup_source_activate':sources[m[3].split(' state=',1)[0]]+=1
   if m[2]=='suspend_resume':events.append({'line':i+1,'uptime':float(m[1]),'text':m[3]})
  power[rel]={'sha256':digest,'lines':len(lines),'trace_time_range':[min(stamps),max(stamps)] if stamps else None,'event_counts':dict(counts),'activation_counts_not_duration':sources.most_common(12),'suspend_resume_events':events}
flags_start=[];flags_exit=[];crashes=collections.Counter();crash_examples={};context=[];pm=[];fault=[]
for x in sorted(unique.values(),key=lambda x:x['uptime']):
 l=x['text']
 if re.search(r"starting service 'exec \d+ \(/system/bin/flags_health_check UPDATABLE_CRASHING\)",l):flags_start.append(x)
 if 'flags_health_check UPDATABLE_CRASHING' in l and 'exited with status' in l:flags_exit.append(x)
 m=re.search(r"Service '([^']+)' \(pid \d+\) (?:exited with status (\d+)|received signal (\d+))",l)
 if m and (m[2] not in [None,'0'] or m[3]):
  key=m[1]+' '+('exit='+m[2] if m[2] else 'signal='+m[3]);crashes[key]+=1;crash_examples.setdefault(key,x)
 if re.search(patterns['updatable_crash_context'],l,re.I):context.append(x)
 if re.search(patterns['suspend_markers'],l,re.I):pm.append(x)
 if re.search(patterns['kernel_fault_markers'],l,re.I):fault.append(x)
status=collections.Counter(re.search(r'exited with status (\d+)',x['text'])[1] for x in flags_exit)
dur=[float(m[1]) for x in flags_exit if (m:=re.search(r'waiting took (\d+\.\d+) seconds',x['text']))]
out={'status':'READ_ONLY_SAVED_EVIDENCE_AUDIT','evidence_directory':str(SOURCE.resolve()),'analysis_snapshot_directory':str(D.resolve()),'kernel_inputs':kernel,'power_inputs':power,'deduplication':'Kernel lines stripped of ANSI and deduplicated exact line text across overlapping captures; counts are observations within saved windows, not whole-boot totals','unique_flag_starts':len(flags_start),'unique_flag_exits':len(flags_exit),'unique_flag_exit_status_counts':dict(status),'flag_exit_wait_seconds':{'min':min(dur),'median':statistics.median(dur),'max':max(dur)} if dur else None,'unique_nonzero_or_signal_service_counts':crashes.most_common(15),'service_failure_examples':crash_examples,'updatable_crash_context_examples':context[:12]+context[-6:],'kernel_suspend_marker_count':len(pm),'kernel_suspend_marker_examples':pm[:10]+pm[-10:],'kernel_fault_marker_count':len(fault),'kernel_fault_marker_examples':fault[:10]+fault[-6:],'limits':['Original capture files were still appending; analysis uses one local byte snapshot per file, not a globally simultaneous device sample','Overlapping saved windows and truncated trace buffers do not cover every sleep or failed wake','Repeated flags_health_check execution is supported; no causation of sleep failure follows','Activation counts are not lock hold times or power measurements','No phone commands, no frozen build/stage edits']}
(R/'saved-sleep-evidence-audit.json').write_text(json.dumps(out,indent=2,ensure_ascii=False)+'\n')
print(json.dumps({k:v for k,v in out.items() if k in ['status','unique_flag_starts','unique_flag_exits','unique_flag_exit_status_counts','flag_exit_wait_seconds','unique_nonzero_or_signal_service_counts','kernel_suspend_marker_count','kernel_fault_marker_count']},ensure_ascii=False))
print('power event counts',json.dumps({k:v['event_counts'] for k,v in power.items()}))
