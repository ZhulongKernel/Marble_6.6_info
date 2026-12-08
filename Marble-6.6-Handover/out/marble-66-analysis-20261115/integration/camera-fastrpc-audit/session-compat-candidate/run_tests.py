from pathlib import Path
import argparse, hashlib, json, shutil, subprocess

O=Path(__file__).resolve().parent
AUDIT=O.parent
T=Path('/var/tmp/marble-rpc-loader')
F=Path('/var/tmp/marble-rpc-session-compat/rootfs')
p=argparse.ArgumentParser();p.add_argument('--version',choices=['stock','new','candidate'],required=True);p.add_argument('--expect-conflict',type=int,default=14);p.add_argument('--htp',action='store_true');args=p.parse_args()
F.parent.mkdir(exist_ok=True)
if not F.exists(): subprocess.run(['cp','-a',str(T/'rootfs'),str(F)],check=True)
assert subprocess.call(['mountpoint','-q',str(F/'proc')])!=0
source={'stock':AUDIT/'stock-libcdsprpc.so','new':AUDIT/'prepared-rpc/libcdsprpc.so','candidate':O/'libcdsprpc.so'}[args.version]
shutil.copyfile(source,F/'vendor/lib64/libcdsprpc.so')
# Existing binding rootfs contains original dependencies in addition to the new set.
B=Path('/var/tmp/marble-rpc-binding/rootfs/vendor/lib64')
if B.exists():
 for q in B.iterdir():
  if q.is_file() and not (F/'vendor/lib64'/q.name).exists():shutil.copyfile(q,F/'vendor/lib64'/q.name)
if args.htp:
 for name in ['libSnpeHtpV68Stub.so','libSnpeHtpV69Stub.so']:shutil.copyfile(Path('/mnt/marble-vendor-original/lib64')/name,F/'vendor/lib64'/name)
old=args.version=='stock'
defs={'TABLE_POINTER':0x62ad8 if old else 0x78120,'STRIDE':0x218 if old else 0x278,'DEV_OFFSET':0x84 if old else 0xa4,'MODE_OFFSET':0x180 if old else 0x1b8,'DOMAIN_COUNT':8 if old else 16,'EXPECTED_CONFLICT':args.expect_conflict}
cmd=['clang-21','--target=aarch64-linux-android35','-fuse-ld=lld','-nostdlib','-fPIC','-pie','-O2','-Wall','-Wextra','-Werror','-Wl,-e,_start','-Wl,--dynamic-linker,/apex/com.android.runtime/bin/linker64','-Wl,-z,relro,-z,now,-z,noexecstack','-L'+str(T/'namespaces/system'),'-lc','-ldl']
cmd += [f'-D{k}={v}' for k,v in defs.items()]
if args.htp:cmd += ['-DHTP_TEST=1']
cmd += ['-o',str(F/'vendor/bin/rpc_session_compat_probe'),str(O/'test_session_compat.c')]
subprocess.run(cmd,check=True)
subprocess.run(['mount','--bind','/proc',str(F/'proc')],check=True)
try:
 r=subprocess.run(['chroot',str(F),'/qemu','/apex/com.android.runtime/bin/linker64','/vendor/bin/rpc_session_compat_probe'],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=30)
finally:subprocess.run(['umount',str(F/'proc')],check=True)
key=f'{args.version}-expect{args.expect_conflict}'+('-htp' if args.htp else '')
(O/f'{key}.log').write_text(r.stdout)
record={'version':args.version,'expected_conflict':args.expect_conflict,'htp_replay':args.htp,'input_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'exit_code':r.returncode,'case_count':r.stdout.count('CASE '),'output':r.stdout,'synthetic_boundary':'initialized hlist session state; with --htp, capability query result is controlled via test-only GOT interception and session trace delegates to real API. Real exported remote_session_control, original HTP machine code, Bionic linker and libc. No DSP invoke or unsigned-session creation success is simulated.'}
(O/f'{key}.json').write_text(json.dumps(record,indent=2)+'\n')
print(key,'exit',r.returncode,'cases',record['case_count']);print('\n'.join(r.stdout.splitlines()[:4]+r.stdout.splitlines()[-6:]));raise SystemExit(r.returncode)
