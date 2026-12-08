from pathlib import Path
import json, subprocess, tempfile, zipfile
r=Path(__file__).resolve().parent
f=r.parent/'recovery-flash-incremental-20261116/recovery-fixture'
q=['qemu-aarch64','-E',f'LD_LIBRARY_PATH={f}/system/lib64',str(f/'system/bin/linker64'),str(f/'system/bin/ziptool'),'unzip']
with tempfile.TemporaryDirectory() as tmp:
 t=Path(tmp); archive=t/'small.zip'; target=t/'target';target.mkdir()
 with zipfile.ZipFile(archive,'w') as z:
  z.writestr('images/payload.img',b'payload bytes');z.writestr('anykernel.sh',b'script bytes')
 p=subprocess.run([*q,'-o',str(archive),'-x','images/*'],cwd=target,capture_output=True,timeout=20)
 actual=r/'Marble-6.6-no-KPM-AK3-experimental.zip'; target2=t/'actual';target2.mkdir()
 p2=subprocess.run([*q,'-o',str(actual),'-x','images/*'],cwd=target2,capture_output=True,timeout=60)
 correct=(target2/'anykernel.sh').is_file() and (target2/'anykernel.sh').read_bytes()==(r/'anykernel-marble.sh').read_bytes() and not (target2/'images').exists() and all((target2/'tools'/x).is_file() for x in ('busybox','keychoice','zipstore'))
 result={'status':'PASS' if p.returncode==0 and (target/'anykernel.sh').is_file() and not (target/'images/payload.img').exists() and p2.returncode==0 and correct else 'FAIL','returncode':p.returncode,'actual_package_returncode':p2.returncode,'actual_package_correct':correct,'stdout':p.stdout.decode(errors='replace'),'stderr':p.stderr.decode(errors='replace'),'files':[str(x.relative_to(target)) for x in target.rglob('*') if x.is_file()]}
 (r/'recovery-unpack-test.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result));assert result['status']=='PASS'
