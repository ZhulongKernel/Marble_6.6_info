from pathlib import Path
import hashlib,json,os,shutil,subprocess,sys,tempfile
O=Path(__file__).resolve().parent;R=O.parent
sys.path.insert(0,str(R/'source-build/root-support'))
from verify_sign_modules import split_signature,versions
from arm64_kcfi import verify_module
build=Path('<WSL_HOME>/marble66-softdep-revision-20261116/build')
base=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441/lib/modules/6.6.144-4k-g225ffe72c6f3-dirty/goodix_ts.ko')
unsigned=O/'goodix_ts.unsigned.ko';out=O/'goodix_ts.guard.ko';assert not out.exists()
sha=lambda p:hashlib.sha256(Path(p).read_bytes()).hexdigest()
expected=json.loads((R/'candidate-new-kernel-final/dlkm-expected-inventory.json').read_text())['lib/modules/goodix_ts.ko']['sha256']
assert sha(base)==expected=='6658c1b14f44178cbf8c7144965db350c0c4ad485a7289d34b658f3aeb4f8237'
shutil.copyfile(unsigned,out)
subprocess.run([str(build/'scripts/sign-file'),'sha256',str(build/'certs/signing_key.pem'),str(build/'certs/signing_key.x509'),str(out)],check=True,capture_output=True)
def cmd(*a):return subprocess.check_output([str(x) for x in a],stderr=subprocess.STDOUT).decode().strip()
assert cmd('modinfo','-F','name',out)=='goodix_ts'
assert cmd('modinfo','-F','vermagic',out)==cmd('modinfo','-F','vermagic',base)
assert versions(out)==versions(base),'imported symbol CRCs changed'
body,sig=split_signature(out.read_bytes());assert body==unsigned.read_bytes() and sig
with tempfile.TemporaryDirectory() as td:
 t=Path(td);(t/'body').write_bytes(body);(t/'sig').write_bytes(sig)
 subprocess.run(['openssl','x509','-inform','DER','-in',str(build/'certs/signing_key.x509'),'-out',str(t/'cert.pem')],check=True,capture_output=True)
 subprocess.run(['openssl','cms','-verify','-binary','-inform','DER','-in',str(t/'sig'),'-content',str(t/'body'),'-certfile',str(t/'cert.pem'),'-nointern','-noverify','-out',os.devnull],check=True,capture_output=True)
kcfi=verify_module(out)
report={'status':'SIGNED_STATIC_ONLY_NOT_DEVICE_TESTED','sha256':sha(out),'base_live_module_sha256':sha(base),'vermagic':cmd('modinfo','-F','vermagic',out),'import_crc_exact_match':True,'module_signature_verified_with_existing_kernel_key':True,'kcfi':kcfi,'runtime_verified':False,'firmware_update_guard':'only known valid config and matching firmware/config skip flash; force/mismatch/missing config retain existing behavior'}
(O/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
