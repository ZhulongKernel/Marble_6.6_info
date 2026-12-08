"""Read Xiaomi dump-slot metadata and only the newest md_kmsg payload.

No mounts, device writes, raw RAM reads, or extraction of other dump sections.
The container layout is validated against the observed Marble dump format.
"""
from pathlib import Path
import argparse,datetime,hashlib,json,re,shlex,struct,subprocess

def parse_slot(data, offset, slot_size, partition_size):
    if data[:8] != b'Raw_Dmp!': return None
    stamp=data[56:88].split(b'\0',1)[0].decode('ascii',errors='replace')
    if not re.fullmatch(r'20\d\d-\d\d-\d\d \d\d:\d\d:\d\d',stamp): return None
    datetime.datetime.strptime(stamp,'%Y-%m-%d %H:%M:%S')
    count=struct.unpack_from('<I',data,52)[0]
    assert 0<count<=14 and 88+64*count<=len(data)
    sections=[]
    for i in range(count):
        s=data[88+64*i:88+64*(i+1)]
        name=s[44:60].split(b'\0',1)[0].decode('ascii',errors='replace')
        if name!='md_kmsg': continue
        start,length=struct.unpack_from('<QQ',s,12)
        assert offset+88+count*64<=start and 0<length<=2097152
        assert start+length<=min(offset+slot_size,partition_size)
        sections.append({'offset':start,'bytes':length,'name':name})
    assert len(sections)<=1
    return {'timestamp':stamp,'kmsg':sections[0] if sections else None}

def main():
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    out=a.output/datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ');out.mkdir(parents=True,exist_ok=False)
    def read(command):
        return subprocess.run([r'C:\adb\platform-tools\adb.exe','-s','<DEVICE_SERIAL_1>','exec-out','su -c '+shlex.quote(command)],capture_output=True,timeout=30,check=True).stdout
    assert b'uid=0(' in read('id')
    size=int(read('blockdev --getsize64 /dev/block/by-name/minidump').strip())
    assert size==100663296
    def region(start,length):
        assert start>=0 and 0<length<=2097152 and start+length<=size
        skip=start//4096;lead=start%4096;blocks=(lead+length+4095)//4096
        cmd=f'dd if=/dev/block/by-name/minidump bs=4096 skip={skip} count={blocks} 2>/dev/null | tail -c +{lead+1} | head -c {length}'
        b=read(cmd);assert len(b)==length;return b
    header=region(0,1024);assert header[:8]==b'cigamgol'
    header_word8,count,start,unused,slot_size=struct.unpack_from('<5I',header,8)
    assert 1<=count<=16 and start==1024 and unused==0 and slot_size==6291456
    assert start+(count-1)*slot_size+1024<=size
    (out/'container-header.bin').write_bytes(header)
    rows=[]
    for slot in range(count):
        offset=start+slot*slot_size;h=region(offset,1024)
        (out/f'slot-{slot}-header.bin').write_bytes(h)
        row=parse_slot(h,offset,slot_size,size)
        if row:rows.append({'slot':slot,**row})
    eligible=[r for r in rows if r['kmsg']]
    assert eligible,'No validated md_kmsg slot available'
    # Do not infer a write-index meaning from an undocumented container word.
    # Caller must compare timestamp, hash and actual cmdline with the test baseline.
    newest=max(eligible,key=lambda r:(r['timestamp'],r['slot']))
    entry=newest['kmsg'];data=region(entry['offset'],entry['bytes'])
    (out/'md_kmsg.bin').write_bytes(data)
    first=data.find(b'[    0.000000]');text=data[max(first,0):].decode(errors='replace')
    (out/'kernel-log.txt').write_text(text,encoding='utf-8')
    report={'scope':'read-only slot metadata and md_kmsg only','slots':rows,'selected':newest,'container_word_at_8':header_word8,'selection':'newest valid timestamp; test attribution requires separate hash/cmdline comparison','sha256':hashlib.sha256(data).hexdigest(),'bytes':len(data),'linux_banner_present':b'Linux version ' in data,'devkmsg_on_present':b'printk.devkmsg=on' in data,'private_dump_sections_extracted':False}
    (out/'collection.json').write_text(json.dumps(report,indent=2))
    print(out);print(json.dumps({k:v for k,v in report.items() if k!='slots'},indent=2))

if __name__=='__main__':main()
