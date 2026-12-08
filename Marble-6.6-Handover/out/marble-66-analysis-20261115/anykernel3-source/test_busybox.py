from pathlib import Path
import json, shutil, subprocess, tempfile
r=Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as td:
 t=Path(td);b=t/'busybox';shutil.copyfile(r/'ksu-busybox',b);b.chmod(0o755);(t/'bin').mkdir()
 base=['qemu-aarch64',str(b)]
 p=subprocess.run([*base,'--install','-s',str(t/'bin')],capture_output=True,timeout=20)
 q=subprocess.run([*base,'ash','-c','printf "ash-ok\\n"'],capture_output=True,timeout=20)
 required=['ash','sha256sum','dd','unzip','awk']
 result={'status':'PASS' if p.returncode==0 and q.returncode==0 and q.stdout==b'ash-ok\n' and all((t/'bin'/x).is_symlink() for x in required) else 'FAIL','install_exit':p.returncode,'ash_exit':q.returncode,'ash_output':q.stdout.decode(errors='replace'),'applets':{x:(t/'bin'/x).is_symlink() for x in required}}
 (r/'busybox-test.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result));assert result['status']=='PASS'
