from pathlib import Path
import hashlib,json,os,subprocess,sys,tempfile
O=Path(__file__).resolve().parent;R=O.parent
sys.path.insert(0,str(R/'source-build/root-support'))
from verify_sign_modules import split_signature,versions
from arm64_kcfi import verify_module
run=lambda *args:subprocess.check_output([str(x) for x in args],stderr=subprocess.STDOUT)
sha=lambda p:hashlib.sha256(Path(p).read_bytes()).hexdigest()
build=Path('<WSL_HOME>/marble66-softdep-revision-20261116/build')
stage=Path('<WSL_HOME>/marble66-softdep-revision-20261116/staged-441/lib/modules/6.6.144-4k-g225ffe72c6f3-dirty')
base=stage/'stub_dlkm.ko';new=O/'stub_dlkm.ko';un=O/'stub_dlkm.unsigned.ko'
expected=json.loads((R/'candidate-new-kernel-final/dlkm-expected-inventory.json').read_text())['lib/modules/stub_dlkm.ko']['sha256'];assert sha(base)==expected
vm=run('modinfo','-F','vermagic',new).decode().strip();oldvm=run('modinfo','-F','vermagic',base).decode().strip();assert vm==oldvm
assert run('modinfo','-F','name',new).decode().strip()==run('modinfo','-F','name',base).decode().strip()=='stub_dlkm'
oldcrc=versions(base);newcrc=versions(new);assert oldcrc==newcrc,(oldcrc,newcrc)
body,sig=split_signature(new.read_bytes());assert body==un.read_bytes() and sig
with tempfile.TemporaryDirectory() as td:
 t=Path(td);(t/'body').write_bytes(body);(t/'signature').write_bytes(sig)
 run('openssl','x509','-inform','DER','-in',build/'certs/signing_key.x509','-out',t/'cert.pem')
 run('openssl','cms','-verify','-binary','-inform','DER','-in',t/'signature','-content',t/'body','-certfile',t/'cert.pem','-nointern','-noverify','-out',os.devnull)
cfi=verify_module(new)
orig=Path('<WSL_HOME>/marble66-root-build-20261116/modules/qcom/opensource/audio-kernel/asoc/codecs/msm_stub.c').read_text()
expected_source=orig.replace('.formats = SNDRV_PCM_FMTBIT_S16_LE,','.formats = (SNDRV_PCM_FMTBIT_S16_LE |\n\t\t\t\t    SNDRV_PCM_FMTBIT_S32_LE),',1).replace('SNDRV_PCM_FMTBIT_S24_LE),','SNDRV_PCM_FMTBIT_S24_LE |\n\t\t\t\t    SNDRV_PCM_FMTBIT_S32_LE),',1)
assert (O/'msm_stub.c').read_text()==expected_source
result={'status':'SIGNED_MODULE_STATIC_PASS_NOT_DEVICE_TESTED','module_sha256':sha(new),'original_module_sha256':sha(base),'vermagic':vm,'import_crc_exactly_equal':True,'imports':len(newcrc),'module_certificate_verified':True,'kcfi':cfi,'source_diff':'add S32_LE to playback and capture formats only','runtime_pcm_acceptance':False,'installable_images_built':False}
(O/'verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
