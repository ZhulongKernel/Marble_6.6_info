from pathlib import Path
import json,subprocess,tempfile
R=Path(__file__).resolve().parent;F=R.parent/'recovery-flash-incremental-20261116/recovery-fixture';archive=R/'Marble-6.6-camera-audio-recovery-AK3-EXPERIMENTAL.zip'
with tempfile.TemporaryDirectory(prefix='marble-ak3-unpack-') as td:
 t=Path(td);cmd=['qemu-aarch64','-E',f'LD_LIBRARY_PATH={F}/system/lib64',str(F/'system/bin/linker64'),str(F/'system/bin/ziptool'),'unzip','-o',str(archive),'-x','images/*']
 p=subprocess.run(cmd,cwd=t,capture_output=True,timeout=60)
 assert p.returncode==0,(p.stdout,p.stderr)
 assert (t/'anykernel.sh').read_bytes()==(R/'anykernel.sh').read_bytes()
 assert all((t/'tools'/n).is_file() for n in ('busybox','keychoice','zipstore')) and not (t/'images').exists()
 update=t/'META-INF/com/google/android/update-binary';assert update.is_file() and 'unzip -o "$ZIPFILE" -x "images/*";' in update.read_text()
 result={'status':'PASS_REAL_RECOVERY_UNPACK_QEMU','payload_not_extracted_to_tmp':True,'phone_tested':False}
 (R/'recovery-unpack-test.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result))
