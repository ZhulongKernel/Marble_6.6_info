from pathlib import Path
import hashlib,json,subprocess,tempfile,zipfile
R=Path(__file__).resolve().parent;fixture=R.parent/'recovery-flash-incremental-20261116/recovery-fixture';tool=R/'zipstore'
with tempfile.TemporaryDirectory() as td:
 d=Path(td);a=d/'a';b=d/'b';a.write_bytes(bytes(range(256))*1000);b.write_bytes(b'kernel-backup'+bytes(12345));out=d/'test.zip'
 def run(*args):return subprocess.run(['qemu-aarch64',str(tool),*map(str,args)],capture_output=True,timeout=20)
 p=run(out,a,'images/boot_a.img',b,'META-INF/com/google/android/update-binary');assert p.returncode==0,p.stderr
 with zipfile.ZipFile(out) as z:
  assert z.read('images/boot_a.img')==a.read_bytes() and z.read('META-INF/com/google/android/update-binary')==b.read_bytes() and z.testzip() is None
  assert (z.getinfo('META-INF/com/google/android/update-binary').external_attr >> 16) & 0o111
 cmd=['qemu-aarch64','-E',f'LD_LIBRARY_PATH={fixture}/system/lib64',str(fixture/'system/bin/linker64'),str(fixture/'system/bin/ziptool'),'unzip','-p',str(out),'images/boot_a.img']
 q=subprocess.run(cmd,capture_output=True,timeout=20);assert q.returncode==0 and q.stdout==a.read_bytes()
 original=hashlib.sha256(out.read_bytes()).hexdigest();assert run(out,a,'x').returncode!=0 and hashlib.sha256(out.read_bytes()).hexdigest()==original
 assert run(d/'bad.zip',a,'../escape').returncode!=0
 assert run(d/'duplicate.zip',a,'same',b,'same').returncode!=0
 result={'status':'PASS_QEMU_STATIC_ZIP_AND_REAL_RECOVERY_UNZIP','device_tested':False,'file_sha256':original,'tests':['two entries exact','CRC readback','real recovery ziptool','no overwrite','path traversal rejected','duplicate rejected']};(R/'zipstore-test.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result))
