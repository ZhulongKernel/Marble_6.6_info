from pathlib import Path
import os,json,hashlib,subprocess
r=Path('/mnt/marble-vendor-candidate');out=Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/fastrpc-permission-audit')
files=list((r/'lib/rfsa/adsp').glob('*'))+[r/'lib64/camera/libQnnHtpV69Skel.so'];records=[]
for p in files:
 if not p.is_file():continue
 b=p.read_bytes();s=p.stat();record={'path':'/vendor/'+str(p.relative_to(r)),'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest(),'mode':oct(s.st_mode&0o7777),'uid':s.st_uid,'gid':s.st_gid,'selinux':os.getxattr(p,'security.selinux').rstrip(b'\0').decode()}
 if b[:4]==b'\x7fELF':record.update(elf_class=32 if b[4]==1 else 64,e_machine=int.from_bytes(b[18:20],'little'))
 records.append(record)
new=Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/prepared-rpc/libcdsprpc.so');old=r/'lib64/libcdsprpc.so'
def paths(p):return [x for x in subprocess.check_output(['strings',str(p)],text=True).splitlines() if len(x)<160 and (x.startswith('/') or x.startswith(';/') or x.startswith('fastrpc_shell'))]
report={'status':'OFFLINE_STOCK_DSP_ASSETS_AND_PATHS_PRESENT_USER_PD_SHELL_RUNTIME_PENDING','ro_vendor_mount':str(r),'rfsa_adsp_regular_files':sum(x['path'].startswith('/vendor/lib/rfsa/adsp/') for x in records),'assets':records,'old_rpc_paths':paths(old),'new_rpc_paths':paths(new),'root_firmware_mountpoints_in_EROFS':'empty by design; separately mounted partitions, do not infer missing firmware','actual_6_6_successful_boot':{'source':'device-test/attempt-4/user-second-boot-20261115T142847Z/dmesg.txt','firmware_load':['line7050 adsp2.mdt','line7058 cdsp.mdt','line7114 slpi2.mdt'],'CDSP':'line7782 up, line7948 rpmsg opened','ADSP':'line7965 up, line8013 rpmsg opened','SDSP':'line8451 up, line8496 rpmsg opened'},'actual_mount_evidence':'device-test/attempt-4/live-status-1.txt lines72-73: sde7 firmware_mnt vfat ro; sde12 /vendor/dsp ext4 ro','stock_fstab':'vendor-etc/fstab.qcom81-82 modem/dsp slotselect; init.qcom.rc41 /dsp -> /vendor/dsp','remaining':['actual /vendor/dsp/fastrpc_shell_* and unsigned_* filenames/hash/label not yet captured','user PD secure/unsigned shell symbol/protocol compatibility','real new RPC invoke/mmap/FD/session and SNPE camera runtime; presence/ELF architecture alone not sufficient'],'firmware_changes_proposed':False}
(out/'dsp-assets-review.json').write_text(json.dumps(report,indent=2)+'\n');print('rfsa assets',report['rfsa_adsp_regular_files'],'plus QNNV69 camera skeleton; user PD shell pending')
