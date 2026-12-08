"""Read only the validated md_kmsg section of the new crash slot."""
from pathlib import Path
import hashlib,json,shlex,struct,subprocess
O=Path(__file__).resolve().parent.parent/'device-test/attempt-2/raw-crash-logs'
h=(O/'minidump-slot-2-header.bin').read_bytes()
assert h[:8]==b'Raw_Dmp!' and b'2026-11-15 21:20:32' in h[:88]
assert h[132:148].split(b'\0',1)[0]==b'md_kmsg'
offset,size=struct.unpack_from('<QQ',h,100)
assert 12583936<offset<18875392 and 0<size<=2097152 and offset+size<=18875392
skip=offset//4096;lead=offset%4096;count=(lead+size+4095)//4096
cmd=f'dd if=/dev/block/by-name/minidump bs=4096 skip={skip} count={count} 2>/dev/null | tail -c +{lead+1} | head -c {size}'
p=subprocess.run([r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','exec-out','su -c '+shlex.quote(cmd)],capture_output=True,timeout=30,check=True)
data=p.stdout;assert len(data)==size
assert b'6.6.144-android15-8-g225ffe72c6f3-4k' in data
(O/'slot2-md_kmsg.bin').write_bytes(data)
text=data[data.index(b'[    0.000000]'):].decode(errors='replace')
(O/'slot2-kernel-log.txt').write_text(text,encoding='utf-8')
report={'section':'md_kmsg','slot':2,'absolute_offset':offset,'bytes':size,'sha256':hashlib.sha256(data).hexdigest(),'new_diag_params_present':all(t in data for t in (b'panic=0',b'printk.devkmsg=on')),'private_dump_sections_extracted':False}
(O/'slot2-kmsg-extraction.json').write_text(json.dumps(report,indent=2));print(json.dumps(report,indent=2))
