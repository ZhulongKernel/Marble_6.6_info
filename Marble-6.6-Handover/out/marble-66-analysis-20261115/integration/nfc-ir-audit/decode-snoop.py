"""Decode saved NFC snooz v1 only; performs no device I/O.
Format reference: AOSP packages/apps/Nfc 48882339999bf3a6cc13620a4aed1a9747b8558c/testutils/parse_log.py.
"""
from pathlib import Path
import base64,collections,datetime,json,re,struct,zlib
O=Path(__file__).resolve().parent
R=O.parent.parent
p=R/'device-test/attempt-4/hardware-failures-150414Z/nfc.txt'
s=p.read_text(encoding='utf-8')
m=re.search(r'--- BEGIN:NFCSNOOP_LOG_SUMMARY \((\d+) bytes in\) ---\s*(.*?)--- END:NFCSNOOP_LOG_SUMMARY ---',s,re.S)
b=base64.b64decode(m[2]);assert b[0]==1
data=zlib.decompress(b[9:]);assert len(data)==int(m[1])
last=struct.unpack_from('<Q',b,1)[0];pos=0;frames=[]
while pos<len(data):
 length,delta,rx=struct.unpack_from('<HIB',data,pos);pos+=7
 pkt=data[pos:pos+length];assert len(pkt)==length and len(pkt)>=3 and rx in [0,1]
 pos+=length
 # Snoop only stores header bytes for data frames, full control frames otherwise.
 assert ((pkt[0]>>5)==0 and length==3) or pkt[2]+3==length
 frames.append({'delta_us':delta,'direction':'RX' if rx else 'TX','mt':pkt[0]>>5,'gid':pkt[0]&15,
                'oid':pkt[1]&63,'hex':pkt.hex(),'payload_hex':pkt[3:].hex()})
assert pos==len(data)
t=last-sum(f['delta_us'] for f in frames)
for i,f in enumerate(frames):
 t+=f['delta_us'];f['index']=i;f['timestamp_us']=t
 f['local_time']=datetime.datetime.fromtimestamp(t/1e6,datetime.timezone(datetime.timedelta(hours=8))).isoformat(timespec='milliseconds')
counts=collections.Counter((f['direction'],f['mt'],f['gid'],f['oid']) for f in frames)
result={'source':'device-test/attempt-4/hardware-failures-150414Z/nfc.txt', 'version':1,'inflated_size':len(data),
        'frame_count':len(frames),'start':frames[0]['local_time'],'end':frames[-1]['local_time'],
        'counts':[{'direction':k[0],'mt':k[1],'gid':k[2],'oid':k[3],'count':v} for k,v in sorted(counts.items())],
        'frames':frames}
(O/'nfc-snoop-decoded.json').write_text(json.dumps(result,indent=2)+'\n')
(O/'nfc-snoop-decoded.txt').write_text('\n'.join(f"{f['index']:03} {f['local_time']} {f['direction']} {f['hex']}" for f in frames)+'\n')
print(json.dumps({k:v for k,v in result.items() if k!='frames'},indent=2))
