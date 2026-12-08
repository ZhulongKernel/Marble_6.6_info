"""Capture only timestamp and whitelist event classes, never raw card data."""
from pathlib import Path
import argparse,datetime,json,re,subprocess,threading,time
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=int,default=240);a=p.parse_args();assert 1<=a.seconds<=600
O=a.output;O.mkdir(parents=True,exist_ok=False)
classes=[('activation',r'\bactivat(?:ed|ion)\b|RF_INTF_ACTIVATED'),('discovery',r'\bdiscover(?:ed|y)?\b|RF_DISCOVER'),('deactivation',r'\bdeactivat(?:ed|ion)\b|RF_DEACTIVATE'),('transceive',r'\btransceive\b|\btransmit\b'),('timeout',r'\btime[ -]?out\b|\btimed out\b'),('error',r'\b(?:error|exception|fail(?:ed|ure)?|reject(?:ed)?|denied)\b'),('disconnect',r'\bdisconnect(?:ed)?\b|binder.*died'),('connect',r'\bconnect(?:ed|ion)?\b')]
compiled=[(n,re.compile(x,re.I)) for n,x in classes];prefix=re.compile(r'^(\d\d-\d\d\s+\d\d:\d\d:\d\d\.\d+)\s+\d+\s+\d+\s+([VDIWEF])\s+([^:]{1,80}):\s*(.*)$');tagpat=re.compile(r'nfc|nci|nxp|ese|wallet|card',re.I)
q=subprocess.Popen([r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','logcat','-b','main','-b','system','-b','crash','-v','threadtime','-T','1'],stdout=subprocess.PIPE,stderr=subprocess.PIPE,bufsize=0)
events=[]
def reader():
 for raw in iter(q.stdout.readline,b''):
  s=raw.decode('utf8',errors='replace');m=prefix.match(s)
  if not m or not tagpat.search(m.group(3)):continue
  kinds=[n for n,r in compiled if r.search(m.group(4))]
  if not kinds:continue
  component=m.group(3).strip()
  if not re.fullmatch(r'[A-Za-z0-9_.@/-]{1,80}',component):component='unclassified'
  item={'time':m.group(1),'level':m.group(2),'component':component,'events':kinds}
  msg=m.group(4)
  reasons=[]
  for name,pattern in [('tag_lost',r'taglost|tag lost'),('io_exception',r'ioexception|i/o error'),('security_exception',r'securityexception|permission denied'),('binder_failure',r'deadobjectexception|remoteexception|binder.*died'),('service_unavailable',r'service (?:not found|unavailable|null)|cannot.*service'),('not_supported',r'unsupported|not support'),('timeout',r'timed? ?out|timeout')]:
   if re.search(pattern,msg,re.I):reasons.append(name)
  if reasons:item['reason_classes']=reasons
  # Record only numerical status/error/errno where an explicit name precedes it.
  z=re.search(r'\b(?:status|error|errno|result)\s*[:=]\s*(-?(?:0x[0-9a-fA-F]{1,8}|\d{1,9}))\b',m.group(4))
  if z:item['status_code']=z.group(1)
  events.append(item)
  with (O/'events.jsonl').open('a',encoding='utf8') as f:f.write(json.dumps(item)+'\n')
t=threading.Thread(target=reader,daemon=True);t.start();(O/'ready.json').write_text(json.dumps({'start_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'scope':'whitelisted event classes and optional numeric error codes; raw log lines, card IDs and APDU payload are not persisted'})+'\n');print('NFC SANITIZED WATCH READY',flush=True)
try:q.wait(timeout=a.seconds)
except subprocess.TimeoutExpired:q.terminate();q.wait(timeout=5)
t.join(timeout=3);(O/'capture.json').write_text(json.dumps({'end_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'events':len(events),'returncode':q.returncode,'scope':'sanitized whitelist only'},indent=2)+'\n');print('NFC SANITIZED EVENTS',len(events),flush=True)
