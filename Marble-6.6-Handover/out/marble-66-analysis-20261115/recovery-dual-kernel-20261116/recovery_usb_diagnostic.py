"""Offline Recovery experiment. Never execute on or flash a device from here."""
from pathlib import Path
import copy,hashlib,json,stat,struct,subprocess,sys
O=Path(__file__).resolve().parent;R=O.parent
RELEASE='6.6.144-4k-g225ffe72c6f3-dirty'

def make_loader(mods):
 names=' '.join(mods)
 return f'''#!/system/bin/sh
# Only the exact build on marble is supported. Runs in Recovery, not Android.
if [ "$(getprop ro.boot.hardware.sku)" != marble ] || [ "$(uname -r)" != {RELEASE} ]; then
    exit 0
fi
for mod in {names}; do
    loaded="$(echo "${{mod%.ko}}" | tr '-' '_')"
    if grep -q "^${{loaded}} " /proc/modules; then continue; fi
    if insmod "/recovery66-usb/${{mod}}"; then
        echo "recovery66-usb: loaded ${{mod}}" > /dev/kmsg
    else
        echo "recovery66-usb: failed ${{mod}}" > /dev/kmsg
    fi
done
exit 0
'''

def patch_init(text):
 block='''    mkdir /dev/usb-ffs 0770 shell shell
    mkdir /dev/usb-ffs/adb 0770 shell shell
    mount functionfs adb /dev/usb-ffs/adb uid=2000,gid=2000
    mkdir /dev/usb-ffs/fastboot 0770 system system
    mount functionfs fastboot /dev/usb-ffs/fastboot rmode=0770,fmode=0660,uid=1000,gid=1000
'''
 assert text.count(block)==1
 text=text.replace(block,'    # FunctionFS is mounted after gadget setup in init.recovery.usb.rc.\n')
 text+='''
# Diagnostic data is kept in RAM and copied to the kernel log, not userdata.
on property:init.svc.recovery=restarting
    start recovery66-crash-capture

service recovery66-crash-capture /system/bin/sh /system/bin/recovery66-crash-capture.sh
    user root
    group root log
    seclabel u:r:recovery:s0
    disabled
    oneshot
'''
 return text

def patch_usb(text):
 # v2 already removes the duplicate generic handlers. Retain its device actions.
 assert 'on property:sys.usb.ffs.ready=1 && property:sys.usb.config=adb' in text
 return text

CAPTURE='''#!/system/bin/sh
OUT=/tmp/recovery66-crash-logcat.txt
/system/bin/logcat -b crash -d -v threadtime -t 160 > "$OUT" 2>&1
echo 'recovery66-crash: begin crash buffer' > /dev/kmsg
while IFS= read -r line; do
    echo "recovery66-crash: $line" > /dev/kmsg
done < "$OUT"
echo 'recovery66-crash: end crash buffer' > /dev/kmsg
exit 0
'''

def main():
 sys.path[:0]=[str(R/'final-kernel-pipeline'),str(R/'tools')]
 from image_layout import boot_parts,raw_cpio,parse_cpio,make_cpio,pad
 import avbtool
 from usb_recovery_fix import apply
 A=avbtool.Avb(); stage=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441')
 moddir=stage/'lib/modules'/RELEASE
 gate=json.loads((stage/'signed-module-gate.json').read_text())
 inv=json.loads((R/'candidate-new-kernel-final/dlkm-expected-inventory.json').read_text())
 assert gate['kernel_release']==RELEASE and gate['trust']['compiled_trust_list_exact_match']
 hashes={x['name']:x['signed_sha256'] for x in gate['modules']}
 mods=json.loads((O/'usb-early-audit.json').read_text())['closure_topological']
 source=O/'recovery-6.6-touch-usb-v2-NOT-TESTED.img'; rawsource=source.read_bytes()
 assert hashlib.sha256(rawsource).hexdigest()=='172e747187f8f4f997deee6114a6fed574dddb067be45eb3b101b75da50838db'
 h,k,ram=boot_parts(rawsource);assert not k
 before=parse_cpio(raw_cpio(ram));after=copy.deepcopy(before)
 gi='system/etc/init/hw/init.rc';ui='init.recovery.usb.rc';bi='system/bin/beforemodules.sh'
 after[gi]=(after[gi][0],patch_init(after[gi][1].decode()).encode())
 after[ui]=(after[ui][0],patch_usb(after[ui][1].decode()).encode())
 b=after[bi][1];assert b.endswith(b'\nexit 0\n')
 after[bi]=(after[bi][0],b[:-len(b'exit 0\n')]+b'/system/bin/sh /system/bin/recovery66-usb-modules.sh\nexit 0\n')
 template=after[bi][0];inode=max(x[0][0] for x in after.values())+1
 def add(path,data,mode=0o644):
  nonlocal inode
  assert path not in after
  f=list(template);f[0]=inode;inode+=1;f[1]=stat.S_IFREG|mode;f[2]=f[3]=0;f[4]=1;f[6]=len(data);f[11]=len(path.encode())+1
  after[path]=(f,data)
 # Add an explicit directory to avoid relying on implicit extraction behavior.
 f=list(template);f[0]=inode;inode+=1;f[1]=stat.S_IFDIR|0o755;f[2]=f[3]=0;f[4]=2;f[6]=0;f[11]=len('recovery66-usb')+1
 after['recovery66-usb']=(f,b'')
 add('system/bin/recovery66-usb-modules.sh',make_loader(mods).encode(),0o755)
 add('system/bin/recovery66-crash-capture.sh',CAPTURE.encode(),0o755)
 for name in mods:
  data=(moddir/name).read_bytes();sha=hashlib.sha256(data).hexdigest()
  assert sha==hashes[name]==inv['lib/modules/'+name]['sha256'],name
  assert ('vermagic='+RELEASE).encode() in data and data.endswith(b'~Module signature appended~\n'),name
  add('recovery66-usb/'+name,data)
 for path,(fields,data) in after.items():
  fields[6]=len(data);fields[11]=len(path.encode())+1
 raw=make_cpio(after);assert parse_cpio(raw)==after
 compressed=subprocess.check_output(['lz4','-l','-9','-c'],input=raw);assert raw_cpio(compressed)==raw
 head=bytearray(h);struct.pack_into('<I',head,12,len(compressed));image=bytes(head)+pad(compressed)
 out=O/'recovery66-usb-crash-DIAGNOSTIC-DO-NOT-FLASH.img';assert not out.exists();out.write_bytes(image)
 orig=avbtool.ImageHandler(str(source),read_only=True);_,oh,descs,_=A._parse_image(orig)
 hd=next(x for x in descs if isinstance(x,avbtool.AvbHashDescriptor));props=[x for x in descs if isinstance(x,avbtool.AvbPropertyDescriptor)]
 key=R/'candidate-v2-avb-lab/keys/lab.pem'
 cmd=[sys.executable,str(R/'tools/avbtool.py'),'add_hash_footer','--image',str(out),'--partition_size',str(len(rawsource)),'--partition_name','recovery','--hash_algorithm',hd.hash_algorithm,'--salt',hd.salt.hex(),'--algorithm','SHA256_RSA2048','--key',str(key),'--rollback_index',str(oh.rollback_index),'--rollback_index_location',str(oh.rollback_index_location),'--flags',str(oh.flags)]
 for p in props:cmd+=['--prop',p.key+':'+p.value.decode()]
 subprocess.run(cmd,check=True)
 assert out.stat().st_size==len(rawsource)
 parsed=avbtool.ImageHandler(str(out),read_only=True);footer,hdr,nd,_=A._parse_image(parsed)
 parsed.seek(footer.vbmeta_offset);vb=parsed.read(hdr.SIZE+hdr.authentication_data_block_size+hdr.auxiliary_data_block_size)
 assert avbtool.verify_vbmeta_signature(hdr,vb)
 desc=next(x for x in nd if isinstance(x,avbtool.AvbHashDescriptor));assert hashlib.new(desc.hash_algorithm,desc.salt+image).digest()==desc.digest
 _,_,rr=boot_parts(out.read_bytes());assert parse_cpio(raw_cpio(rr))==after
 root=O/'vbmeta-6.6-touch-usb-v2-NOT-TESTED.img'
 ri=avbtool.ImageHandler(str(root),read_only=True);_,rh,rd,_=A._parse_image(ri)
 chain=next(x for x in rd if isinstance(x,avbtool.AvbChainPartitionDescriptor) and x.partition_name=='recovery')
 assert chain.public_key==avbtool.RSAPublicKey(str(key)).encode()
 result={'status':'DIAGNOSTIC_ONLY_DO_NOT_FLASH','sha256':hashlib.sha256(out.read_bytes()).hexdigest(),'recovery_bytes':out.stat().st_size,'kernel_bytes':len(k),'signed_module_count':len(mods),'verified_signed_inventory_and_release':True,'archive_round_trip':True,'recovery_avb_signature_and_digest':True,'paired_previous_test_vbmeta_key_matches':True,'paired_vbmeta_sha256':hashlib.sha256(root.read_bytes()).hexdigest(),'runtime_usb_or_segv_fixed':False,'crash_capture':'tmpfs and kernel ring only; retention and crash buffer availability not guaranteed','warning':'unverified on device; prior candidate crashed; no userdata or metadata writes performed'}
 (O/'candidate-usb-diagnostic-verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
if __name__=='__main__':main()
