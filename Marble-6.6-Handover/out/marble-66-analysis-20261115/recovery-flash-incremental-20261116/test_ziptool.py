from pathlib import Path
import subprocess,zipfile,hashlib,json
R=Path(__file__).resolve().parent;root=R/'recovery-fixture'; zpath=R/'ziptool-fixture.zip'; sample=b'abc-123\0'*10000
with zipfile.ZipFile(zpath,'w',compression=zipfile.ZIP_STORED,allowZip64=False) as z:z.writestr('images/test.img',sample)
def run(*args):return subprocess.run(['qemu-aarch64','-E',f'LD_LIBRARY_PATH={root}/system/lib64',str(root/'system/bin/linker64'),str(root/'system/bin/ziptool'),'unzip',*map(str,args)],capture_output=True,timeout=15)
p=run('-p',zpath,'images/test.img');ok=p.returncode==0 and p.stdout==sample
q=run('-p',zpath,'images/absent.img');digest_guard=hashlib.sha256(q.stdout).digest()!=hashlib.sha256(sample).digest()
print(json.dumps({'extract_match':ok,'missing_entry_returncode':q.returncode,'missing_entry_sha_guard_rejects':digest_guard,'stderr':p.stderr.decode(errors='replace')[-500:]}));assert ok and digest_guard
