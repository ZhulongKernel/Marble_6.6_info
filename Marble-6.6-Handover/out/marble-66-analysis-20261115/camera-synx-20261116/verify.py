from pathlib import Path
import hashlib,json,os,subprocess,sys,tempfile
O=Path(__file__).resolve().parent;R=O.parent;sys.path.insert(0,str(R/'source-build/root-support'))
from verify_sign_modules import split_signature,versions
from arm64_kcfi import verify_module
run=lambda *args:subprocess.check_output([str(x) for x in args],stderr=subprocess.STDOUT)
sha=lambda p:hashlib.sha256(Path(p).read_bytes()).hexdigest()
build=Path('<WSL_HOME>/marble66-softdep-revision-20261116/build');stage=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441/lib/modules/6.6.144-4k-g225ffe72c6f3-dirty')
base=stage/'camera.ko';new=O/'camera.ko';un=O/'camera.unsigned.ko'
assert sha(base)==json.loads((R/'candidate-new-kernel-final/dlkm-expected-inventory.json').read_text())['lib/modules/camera.ko']['sha256']
assert run('modinfo','-F','name',new).decode().strip()=='camera'
vm=run('modinfo','-F','vermagic',new).decode().strip();assert vm==run('modinfo','-F','vermagic',base).decode().strip()
old=versions(base);current=versions(new);changed={k for k in old if current.get(k)!=old[k]};assert not changed
added=set(current)-set(old);assert added=={'synx_register_ops','synx_deregister_ops'},added
symbols=Path('<WSL_HOME>/marble66-root-build-20261116/modules/qcom/opensource/synx-kernel-v1/Module.symvers').read_text().splitlines()
provider={line.split()[1]:int(line.split()[0],16) for line in symbols if len(line.split())>=4}
assert all(current[k]==provider[k] for k in added)
nm=run('llvm-nm','-u',new).decode();assert all(s in nm for s in added)
body,sig=split_signature(new.read_bytes());assert body==un.read_bytes() and sig
with tempfile.TemporaryDirectory() as td:
 t=Path(td);(t/'body').write_bytes(body);(t/'signature').write_bytes(sig)
 run('openssl','x509','-inform','DER','-in',build/'certs/signing_key.x509','-out',t/'cert.pem')
 run('openssl','cms','-verify','-binary','-inform','DER','-in',t/'signature','-content',t/'body','-certfile',t/'cert.pem','-nointern','-noverify','-out',os.devnull)
cfi=verify_module(new)
result={'status':'SIGNED_CAMERA_SYNX_STATIC_PASS_NOT_DEVICE_TESTED','sha256':sha(new),'base_sha256':sha(base),'vermagic':vm,'all_previous_import_crcs_unchanged':True,'new_imports':sorted(added),'new_imports_match_synx_provider_crc':True,'module_signature_verified':True,'kcfi':cfi,'runtime_camera_validation':False,'images_built':False}
(O/'verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
