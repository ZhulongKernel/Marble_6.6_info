from pathlib import Path
import hashlib,json,os,subprocess,sys,tempfile
O=Path(__file__).resolve().parent;R=O.parent;sys.path.insert(0,str(R/'source-build/root-support'))
from verify_sign_modules import split_signature,versions
from arm64_kcfi import verify_module
run=lambda *args:subprocess.check_output([str(x) for x in args],stderr=subprocess.STDOUT)
sha=lambda p:hashlib.sha256(Path(p).read_bytes()).hexdigest()
build=Path('<WSL_HOME>/marble66-softdep-revision-20261116/build');stage=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441/lib/modules/6.6.144-4k-g225ffe72c6f3-dirty')
base=stage/'machine_dlkm.ko';new=O/'machine_dlkm.ko';un=O/'machine_dlkm.unsigned.ko'
assert sha(base)==json.loads((R/'candidate-new-kernel-final/dlkm-expected-inventory.json').read_text())['lib/modules/machine_dlkm.ko']['sha256']
assert run('modinfo','-F','name',new).decode().strip()=='machine_dlkm'
vm=run('modinfo','-F','vermagic',new).decode().strip();assert vm==run('modinfo','-F','vermagic',base).decode().strip()
old=versions(base);current=versions(new);assert old==current,(set(old)^set(current))
assert 'CONFIG_TARGET_PRODUCT_MARBLE' in (O/'waipio-compile-command.txt').read_text()
data=new.read_bytes();orig=base.read_bytes()
for token in (b'aw882xx_smartpa.15-0034',b'aw882xx_smartpa.15-0035',b'aw882xx-aif-f-34',b'aw882xx-aif-f-35'):
 assert token in data and token not in orig,token
body,sig=split_signature(data);assert body==un.read_bytes() and sig
with tempfile.TemporaryDirectory() as td:
 t=Path(td);(t/'body').write_bytes(body);(t/'signature').write_bytes(sig)
 run('openssl','x509','-inform','DER','-in',build/'certs/signing_key.x509','-out',t/'cert.pem')
 run('openssl','cms','-verify','-binary','-inform','DER','-in',t/'signature','-content',t/'body','-certfile',t/'cert.pem','-nointern','-noverify','-out',os.devnull)
result={'status':'SIGNED_MARBLE_MACHINE_STATIC_PASS_NOT_DEVICE_TESTED','sha256':sha(new),'base_sha256':sha(base),'vermagic':vm,'import_crc_exact_match':True,'compiled_marble_target':True,'both_aw_codec_bindings_present':True,'module_signature_verified':True,'kcfi':verify_module(new),'runtime_card_probe_and_audio_not_tested':True}
(O/'verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
