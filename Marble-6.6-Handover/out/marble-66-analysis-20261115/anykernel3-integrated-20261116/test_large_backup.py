from pathlib import Path
import json,subprocess,tempfile,zipfile
R=Path(__file__).resolve().parent;A=R.parent/'anykernel3-source';F=R.parent/'recovery-flash-incremental-20261116/recovery-fixture'
with tempfile.TemporaryDirectory(prefix='marble-large-zip-') as td:
 d=Path(td);big=d/'sparse';tail=d/'tail';out=d/'backup.zip'
 with big.open('wb') as f:f.truncate(2147487744)
 tail.write_bytes(b'recovery-tail-after-two-gib\n')
 p=subprocess.run(['qemu-aarch64',str(A/'zipstore'),str(out),str(big),'images/vendor_a.img',str(tail),'images/recovery_a.img'],capture_output=True,timeout=600)
 assert p.returncode==0,p.stderr.decode(errors='replace')
 with zipfile.ZipFile(out) as z:
  assert z.getinfo('images/recovery_a.img').header_offset>2**31
  assert z.read('images/recovery_a.img')==tail.read_bytes()
 q=subprocess.run(['qemu-aarch64','-E',f'LD_LIBRARY_PATH={F}/system/lib64',str(F/'system/bin/linker64'),str(F/'system/bin/ziptool'),'unzip','-p',str(out),'images/recovery_a.img'],capture_output=True,timeout=60)
 assert q.returncode==0 and q.stdout==tail.read_bytes(),(q.returncode,q.stderr)
 result={'status':'PASS_OVER_2_GIB_TAIL_READ','archive_bytes':out.stat().st_size,'tail_after_2gib':True,'recovery_ziptool_readback':True,'phone_tested':False}
 (R/'large-backup-test.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result))
