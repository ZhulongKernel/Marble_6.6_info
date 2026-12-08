from pathlib import Path
import subprocess
R=Path(__file__).resolve().parent/'recovery-fixture';ld=R/'system/bin/linker64';lib=R/'system/lib64'
for name,args in [('ziptool',['--help']),('toybox',['sha256sum','--help']),('bootctl',['--help']),('lpdump',['--help'])]:
 try:p=subprocess.run(['qemu-aarch64','-E',f'LD_LIBRARY_PATH={lib}',str(ld),str(R/'system/bin'/name),*args],capture_output=True,text=True,timeout=8)
 except subprocess.TimeoutExpired:print('===',name,'TIMEOUT ===',flush=True);continue
 print('===',name,'status',p.returncode,'===',flush=True);print((p.stdout+p.stderr)[:6000],flush=True)
