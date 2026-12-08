"""Offline-only untested crash-collection Recovery variant; never flashes."""
from pathlib import Path
import copy,hashlib,json,stat,struct,subprocess,sys
O=Path(__file__).resolve().parent;R=O.parent

def patch_tombstoned(data):
 for src,dst in ((b'/data/tombstones\0',b'/tmp/tombstones\0'),(b'/data/anr\0',b'/tmp/anr\0')):
  assert data.count(src)==1 and len(dst)<=len(src)
  data=data.replace(src,dst+b'\0'*(len(src)-len(dst)))
 return data

def patch_init(text):
 needle='    mount tmpfs tmpfs /tmp\n'
 assert text.count(needle)==1 and 'service tombstoned ' not in text
 text=text.replace(needle,needle+'''    mkdir /tmp/tombstones 0700 root root
    mkdir /tmp/anr 0700 root root
    start tombstoned
''')
 text+='''
# The executable has its output paths redirected to /tmp, which is tmpfs.
service tombstoned /system/bin/tombstoned
    user root
    group root system
    seclabel u:r:recovery:s0
    socket tombstoned_crash seqpacket 0666 system system
    socket tombstoned_intercept seqpacket 0666 system system
    socket tombstoned_java_trace seqpacket 0666 system system
    disabled
'''
 return text

CAPTURE='''#!/system/bin/sh
OUT=/tmp/recovery66-crash-logcat.txt
/system/bin/logcat -b crash -d -v threadtime -t 160 > "$OUT" 2>&1
echo 'recovery66-crash: begin logcat crash buffer' > /dev/kmsg
while IFS= read -r line; do echo "recovery66-crash: $line" > /dev/kmsg; done < "$OUT"
echo 'recovery66-crash: end logcat crash buffer' > /dev/kmsg
# Capture text dumps in RAM and mirror a bounded prefix into the kernel ring.
for file in /tmp/tombstones/tombstone_[0-9][0-9]; do
    [ -f "$file" ] || continue
    echo "recovery66-tombstone: begin $file" > /dev/kmsg
    count=0
    while IFS= read -r line; do
        echo "recovery66-tombstone: $line" > /dev/kmsg
        count=$((count+1))
        [ "$count" -lt 160 ] || break
    done < "$file"
    echo "recovery66-tombstone: end $file" > /dev/kmsg
done
exit 0
'''

def main():
 sys.path[:0]=[str(R/'final-kernel-pipeline'),str(R/'tools')]
 from image_layout import boot_parts,raw_cpio,parse_cpio,make_cpio,pad
 import avbtool
 source=O/'recovery66-usb-crash-DIAGNOSTIC-DO-NOT-FLASH.img';sourcebytes=source.read_bytes()
 assert hashlib.sha256(sourcebytes).hexdigest()=='016f461f7841ae9e99dc58fc513a7d45cade03c7edb05efe55a1645f11dd588a'
 stock=O/'diagnostics-offline/stock-system';original=stock.read_bytes()
 h,k,ram=boot_parts(sourcebytes);assert not k
 before=parse_cpio(raw_cpio(ram));after=copy.deepcopy(before)
 ini='system/etc/init/hw/init.rc';collector='system/bin/recovery66-crash-capture.sh'
 after[ini]=(after[ini][0],patch_init(after[ini][1].decode()).encode())
 after[collector]=(after[collector][0],CAPTURE.encode())
 template=after[collector][0];f=list(template);f[0]=max(x[0][0] for x in after.values())+1;f[1]=stat.S_IFREG|0o755;f[2]=f[3]=0;f[4]=1
 assert 'system/bin/tombstoned' not in after
 after['system/bin/tombstoned']=(f,patch_tombstoned(original))
 for path,(fields,data) in after.items():fields[6]=len(data);fields[11]=len(path.encode())+1
 raw=make_cpio(after);assert parse_cpio(raw)==after
 compressed=subprocess.check_output(['lz4','-l','-9','-c'],input=raw);assert raw_cpio(compressed)==raw
 head=bytearray(h);struct.pack_into('<I',head,12,len(compressed));image=bytes(head)+pad(compressed)
 out=O/'recovery66-tombstone-DIAGNOSTIC-DO-NOT-FLASH.img';assert not out.exists();out.write_bytes(image)
 A=avbtool.Avb();src=avbtool.ImageHandler(str(source),read_only=True);_,oh,ds,_=A._parse_image(src)
 hd=next(x for x in ds if isinstance(x,avbtool.AvbHashDescriptor));props=[x for x in ds if isinstance(x,avbtool.AvbPropertyDescriptor)]
 key=R/'candidate-v2-avb-lab/keys/lab.pem'
 cmd=[sys.executable,str(R/'tools/avbtool.py'),'add_hash_footer','--image',str(out),'--partition_size',str(len(sourcebytes)),'--partition_name','recovery','--hash_algorithm',hd.hash_algorithm,'--salt',hd.salt.hex(),'--algorithm','SHA256_RSA2048','--key',str(key),'--rollback_index',str(oh.rollback_index),'--rollback_index_location',str(oh.rollback_index_location),'--flags',str(oh.flags)]
 for p in props:cmd+=['--prop',p.key+':'+p.value.decode()]
 subprocess.run(cmd,check=True)
 assert out.stat().st_size==len(sourcebytes)
 im=avbtool.ImageHandler(str(out),read_only=True);foot,hh,ds,_=A._parse_image(im);im.seek(foot.vbmeta_offset);vb=im.read(hh.SIZE+hh.authentication_data_block_size+hh.auxiliary_data_block_size);assert avbtool.verify_vbmeta_signature(hh,vb)
 desc=next(x for x in ds if isinstance(x,avbtool.AvbHashDescriptor));assert hashlib.new(desc.hash_algorithm,desc.salt+image).digest()==desc.digest
 _,_,ram2=boot_parts(out.read_bytes());assert parse_cpio(raw_cpio(ram2))==after
 result={'status':'DIAGNOSTIC_ONLY_DO_NOT_FLASH','sha256':hashlib.sha256(out.read_bytes()).hexdigest(),'stock_tombstoned_sha256':hashlib.sha256(original).hexdigest(),'patched_tombstoned_sha256':hashlib.sha256(after['system/bin/tombstoned'][1]).hexdigest(),'paths':'/tmp/tombstones and /tmp/anr only','recovery_avb_signature_and_digest_valid':True,'cpio_roundtrip':True,'kernel_bytes':len(k),'runtime_compatibility':False,'complete_segv_backtrace_obtained':False,'warning':'ELF path-patched stock binary; service startup, debuggerd protocol and crash logging unverified on target; no userdata or metadata writes'}
 (O/'candidate-tombstone-diagnostic-verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
if __name__=='__main__':main()
