"""Read bounded dump-slot metadata only; no key/RAM payload extraction."""
from pathlib import Path
import json,re,shlex,struct,subprocess
O=Path(__file__).resolve().parent.parent/'device-test/attempt-2/raw-crash-logs';rows=[]
for slot in range(16):
 offset=1024+slot*6291456
 cmd=f'dd if=/dev/block/by-name/minidump bs=1024 skip={offset//1024} count=1 2>/dev/null'
 p=subprocess.run([r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','exec-out','su -c '+shlex.quote(cmd)],capture_output=True,timeout=10,check=True)
 data=p.stdout;assert len(data)==1024
 (O/f'minidump-slot-{slot}-header.bin').write_bytes(data)
 dates=re.findall(rb'20\d\d-\d\d-\d\d \d\d:\d\d:\d\d',data)
 row={'slot':slot,'offset':offset,'magic':data[:8].hex(),'dates':[d.decode() for d in dates],'has_md_kmsg':b'md_kmsg' in data}
 rows.append(row);print(row,flush=True)
(O/'minidump-ring-headers.json').write_text(json.dumps(rows,indent=2))
