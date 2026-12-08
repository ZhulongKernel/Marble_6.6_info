"""ADB read-only boot/decryption diagnostics. All output is written on the PC.

Never clears logs, changes properties, mounts filesystems, loads modules,
reboots, flashes, or reads encryption key files / dm tables.
"""
import argparse, datetime, hashlib, json, re, shlex, subprocess
from pathlib import Path

COMMANDS={
 # Copy previous-boot records before collecting the current boot's diagnostics.
 'pstore-list':'ls -1 /sys/fs/pstore',
 # Xiaomi may have already exported and consumed pstore during normal boot.
 # Capture only these named diagnostic files, not the whole directory.
 'xiaomi-crash-files':'ls -l /data/mqsas/temp/last_kmsg /data/mqsas/temp/last_tzlog /data/mqsas/temp/md_history',
 'xiaomi-last-kmsg':'cat /data/mqsas/temp/last_kmsg',
 'xiaomi-last-tzlog':'cat /data/mqsas/temp/last_tzlog',
 'xiaomi-md-history':'cat /data/mqsas/temp/md_history',
 'identity':'id; uname -a; getprop ro.build.version.incremental; getprop ro.boot.slot_suffix',
 'crypto-status':'getprop ro.crypto.state; getprop ro.crypto.type; getprop ro.crypto.volume.filenames_mode; getprop sys.user.0.ce_available; getprop sys.boot_completed',
 'mounts':'cat /proc/mounts',
 'kernel-command-line':'cat /proc/cmdline; cat /proc/bootconfig',
 'modules':'cat /proc/modules',
 'dmesg':'dmesg',
 'boot-services':'getprop init.svc.vold; getprop init.svc.keystore2; getprop init.svc.vendor.keymaster-4-1; getprop init.svc.vendor.gatekeeper-1-0',
 'storage-services-log':"logcat -b system -b crash -d -v threadtime -s 'vold:*' 'fs_mgr:*' 'Keymaster:*' 'KeyMint:*' 'keystore2:*' 'init:*' '*:S'",
}

def main():
 p=argparse.ArgumentParser();p.add_argument('--adb',default=r'C:\adb\platform-tools\adb.exe')
 p.add_argument('--serial',default='<DEVICE_SERIAL_1>');p.add_argument('--output',type=Path,required=True)
 a=p.parse_args();stamp=datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ')
 out=a.output/stamp;out.mkdir(parents=True,exist_ok=False)
 base=[a.adb,'-s',a.serial,'exec-out'];results={}
 identity=subprocess.run(base+['id'],capture_output=True,timeout=10)
 direct_root=identity.returncode==0 and re.search(rb'\buid=0\(',identity.stdout) is not None
 def root_command(command):
  return ('sh -c ' if direct_root else 'su -c ')+shlex.quote(command)
 def run(label,command):
  try:
   r=subprocess.run(base+[root_command(command)],capture_output=True,timeout=15)
   (out/(label+'.txt')).write_bytes(r.stdout)
   (out/(label+'.stderr.txt')).write_bytes(r.stderr)
   results[label]={'exit_code':r.returncode,'bytes':len(r.stdout),'sha256':hashlib.sha256(r.stdout).hexdigest()}
   return r.stdout if r.returncode==0 else b''
  except subprocess.TimeoutExpired:
   results[label]={'timeout':True};return b''
 for label,command in COMMANDS.items():
  data=run(label,command)
  if label=='pstore-list':
   for name in data.decode('utf8',errors='replace').splitlines():
    if re.fullmatch(r'[A-Za-z0-9_.-]+',name) and name not in ('.','..'):
     run('pstore-'+name,'cat /sys/fs/pstore/'+name)
 (out/'collection.json').write_text(json.dumps({'utc':stamp,'scope':'read-only; pstore first, followed by current boot; no decryption success inferred','direct_root_shell':direct_root,'results':results},indent=2))
 print(out)
 print(json.dumps(results,indent=2))

if __name__=='__main__':main()
