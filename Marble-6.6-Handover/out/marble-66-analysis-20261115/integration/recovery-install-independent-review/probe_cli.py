from pathlib import Path,PurePosixPath
import struct,subprocess,hashlib,os,tempfile,stat,json,shutil
R=Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115');O=R/'integration/recovery-install-independent-review'
p=R/'stable-20261116-brightness-camera/original/recovery_a_REFERENCE_ONLY.img';b=p.read_bytes();assert hashlib.sha256(b).hexdigest()=='5af2485e67ac04310b1f285571509b1adc8af082524cfe9652747a4ac17c0724'
ks,rs=struct.unpack_from('<II',b,8);off=4096+(ks+4095)//4096*4096;raw=subprocess.check_output(['lz4','-dc'],input=b[off:off+rs]);items={};off=0
while off+110<=len(raw):
 assert raw[off:off+6] in [b'070701',b'070702'];f=[int(raw[off+6+i*8:off+14+i*8],16) for i in range(13)];name=raw[off+110:off+110+f[11]-1].decode();start=(off+110+f[11]+3)&~3;data=raw[start:start+f[6]];off=(start+f[6]+3)&~3
 if name=='TRAILER!!!':break
 pp=PurePosixPath(name);assert not pp.is_absolute() and '..' not in pp.parts
 if name!='.':items[name]=(f,data)
root=Path(tempfile.mkdtemp(prefix='marble-recovery-cli-review-',dir='/var/tmp'))
# No /dev, /proc or /sys from host is mounted or exposed.
for name,(f,data) in items.items():
 dest=root/name;mode=stat.S_IFMT(f[1])
 if mode==stat.S_IFDIR:dest.mkdir(parents=True,exist_ok=True)
for name,(f,data) in items.items():
 dest=root/name;mode=stat.S_IFMT(f[1]);dest.parent.mkdir(parents=True,exist_ok=True)
 if mode==stat.S_IFREG:dest.write_bytes(data);dest.chmod(f[1]&0o777)
 elif mode==stat.S_IFLNK:dest.symlink_to(data.decode())
q=shutil.which('qemu-aarch64-static') or '/var/tmp/marble-backlight-loader/rootfs/qemu';assert Path(q).is_file();shutil.copy2(q,root/'qemu-aarch64-static')
results={}
for cmd in ['unzip','sha256sum','dd','blockdev','mount','findmnt','lpdump','lptools']:
 candidates=[n for n in items if n in ['system/bin/'+cmd,'sbin/'+cmd]]
 record={'archive_paths':candidates}
 for name in candidates:
  f,data=items[name];record[name]={'mode':oct(f[1]),'sha256':hashlib.sha256(data).hexdigest(),'symlink_target':data.decode() if stat.S_IFMT(f[1])==stat.S_IFLNK else None}
 if candidates:
  path='/'+candidates[0]
  try:
   cp=subprocess.run(['chroot',str(root),'/qemu-aarch64-static',path,'--help'],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=20)
   record['help_exit_code']=cp.returncode;record['help_output']=cp.stdout
  except subprocess.TimeoutExpired:record['help_timeout']=True
 results[cmd]=record
report={'status':'ACTUAL_RECOVERY_TOOL_CLI_PROBED_OFFLINE_NO_DEVICE','recovery_sha256':hashlib.sha256(b).hexdigest(),'rootfs':str(root),'host_block_device_access':False,'host_mounts_added':False,'source_files_modified':False,'archive_uncompressed_bytes':len(raw),'tools':results,'limit':'--help only; actual block writes and LP modifications were not invoked. Tool presence and help do not establish failure atomicity or slot semantics.'}
(O/'actual-tool-cli.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(results,indent=2))