#!/usr/bin/env python3
"""Stage only newly built modules; verify all import CRCs and same-key PKCS7.
No baseline .ko bytes are ever copied to the stage. Run under Linux.
"""
import argparse,hashlib,json,os,shutil,struct,subprocess,tempfile
from pathlib import Path
from arm64_kcfi import verify_module
MAGIC=b'~Module signature appended~\n'
def run(*args):return subprocess.check_output([str(x) for x in args],stderr=subprocess.STDOUT)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def cfg(p):
 d={}
 for x in p.read_text().splitlines():
  if x.startswith('CONFIG_') and '=' in x:k,v=x.split('=',1);d[k]=v
 return d
def split_signature(b):
 if not b.endswith(MAGIC):return b,None
 end=len(b)-len(MAGIC);assert end>=12
 header=b[end-12:end];size=struct.unpack('>I',header[8:12])[0]
 assert header[2]==2 and header[3:8]==b'\0'*5 and 0<size<=end-12,'Unsupported signature format'
 return b[:end-12-size],b[end-12-size:end-12]
def versions(p):
 d={}
 for line in run('modprobe','--show-modversions',p).decode().splitlines():
  crc,name=line.split();d[name]=int(crc,16)
 return d
def certificate_in_vmlinux(vmlinux,cert):
 b=vmlinux.read_bytes();assert b[:6]==b'\x7fELF\x02\x01'
 nm=run('llvm-nm','--defined-only',vmlinux).decode();syms={x.split()[-1]:int(x.split()[0],16) for x in nm.splitlines() if len(x.split())>=3}
 ph=struct.unpack_from('<Q',b,32)[0];es,n=struct.unpack_from('<HH',b,54)
 loads=[struct.unpack_from('<IIQQQQQQ',b,ph+i*es) for i in range(n)]
 def off(v):return next(p[2]+v-p[3] for p in loads if p[0]==1 and p[3]<=v<p[3]+p[5])
 start=off(syms['system_certificate_list']);size=struct.unpack_from('<Q',b,off(syms['system_certificate_list_size']))[0]
 module_size=struct.unpack_from('<Q',b,off(syms['module_cert_size']))[0]
 der=cert.read_bytes();assert module_size==len(der) and size>=module_size and b[start:start+module_size]==der,'Candidate signing cert not at compiled trust-list start'
 return {'certificate_sha256':sha(cert),'system_certificate_list_bytes':size,'module_cert_bytes':module_size,'compiled_trust_list_exact_match':True}
def finalize(a):
 assert os.name=='posix';build=a.build.resolve();stage=a.stage.resolve();base=a.baseline_modules.resolve()
 assert not str(stage).startswith('/mnt/') and not stage.exists(),'New Linux stage required'
 c=cfg(build/'.config');assert c['CONFIG_MODVERSIONS']=='y' and c['CONFIG_MODULE_SIG']=='y' and c['CONFIG_MODULE_SIG_PROTECT']=='y'
 assert c['CONFIG_CFI_CLANG']=='y' and c['CONFIG_SHADOW_CALL_STACK']=='y'
 assert c['CONFIG_TOUCHSCREEN_XIAOMI_TOUCHFEATURE']=='m'
 cert=build/'certs/signing_key.x509';key=build/'certs/signing_key.pem'
 trust=certificate_in_vmlinux(build/'vmlinux',cert)
 sources={};exports={};export_providers={};symvers_inputs=[]
 for root in a.built_root:
  root=root.resolve();assert not str(root).startswith('/mnt/'),'Use isolated Linux build/module source copies'
  for p in root.rglob('*.ko'):
   name=p.name.replace('-','_');assert name not in sources or sha(sources[name])==sha(p),'Conflicting built module: '+name
   sources[name]=p
  for p in root.rglob('Module.symvers'):
   symvers_inputs.append({'path':str(p),'sha256':sha(p)})
   for line in p.read_text().splitlines():
    x=line.split()
    if len(x)<4:continue
    crc,name,provider,kind=x[:4];v=int(crc,16)
    assert name not in exports or exports[name]==v,'Conflicting symbol CRC: '+name
    exports[name]=v;export_providers[name]=provider
 assert (build/'Module.symvers').is_file() and exports
 expected={p.name.replace('-','_'):p for p in base.glob('*.ko')}
 assert len(expected)==a.expected_count,f'Baseline count {len(expected)} != {a.expected_count}'
 missing=sorted(set(expected)-set(sources));assert not missing,'New builds missing modules: '+','.join(missing)
 stage.mkdir(parents=True);(stage/'lib/modules').mkdir(parents=True)
 release=(build/'include/config/kernel.release').read_text().strip();destdir=stage/'lib/modules'/release;destdir.mkdir();records=[];crc_changes={}
 with tempfile.TemporaryDirectory(prefix='marble-module-verify-') as td:
  td=Path(td);pem=td/'certificate.pem';pem.write_bytes(run('openssl','x509','-inform','DER','-in',cert,'-outform','PEM'))
  # The private key is only read by OpenSSL; no key material is recorded.
  pubkey=run('openssl','pkey','-in',key,'-pubout');pubcert=run('openssl','x509','-in',pem,'-pubkey','-noout');assert pubkey==pubcert,'Signing key/cert mismatch'
  for name in sorted(expected):
   src=sources[name];new=versions(src);old=versions(expected[name]);bad={s:{'module':hex(v),'provider':hex(exports[s]) if s in exports else None} for s,v in new.items() if exports.get(s)!=v};assert not bad,f'Import CRC mismatch {name}: {bad}'
   undefined=run('llvm-nm','--undefined-only',src).decode().splitlines();strong={x.split()[-1] for x in undefined if len(x.split())>=2 and x.split()[-2].upper()=='U'}
   assert not (strong-set(exports)),f'Unresolved imports in {name}: {sorted(strong-set(exports))}'
   assert not (strong-set(new)),f'Strong imports lack version records: {name}: {sorted(strong-set(new))}'
   undelivered={s:export_providers[s] for s in strong if Path(export_providers[s]).name!='vmlinux' and Path(export_providers[s]).name.replace('-','_')+'.ko' not in expected}
   assert not undelivered,f'Imports depend on non-delivered module providers {name}: {undelivered}'
   vm=run('modinfo','-F','vermagic',src).decode().strip();assert vm.split()[0]==release,(name,vm,release)
   module_name=run('modinfo','-F','name',src).decode().strip();assert module_name.replace('-','_')+'.ko'==name,(name,module_name)
   cfi=verify_module(src)
   unsigned,_=split_signature(src.read_bytes());assert unsigned[:4]==b'\x7fELF'
   dest=destdir/expected[name].name;dest.write_bytes(unsigned)
   run(build/'scripts/sign-file',c['CONFIG_MODULE_SIG_HASH'].strip('"'),key,cert,dest)
   body,sig=split_signature(dest.read_bytes());assert body==unsigned and sig
   content=td/'content';content.write_bytes(body);signature=td/'signature.der';signature.write_bytes(sig)
   run('openssl','cms','-verify','-binary','-inform','DER','-in',signature,'-content',content,'-certfile',pem,'-nointern','-noverify','-out',os.devnull)
   signer=run('modinfo','-F','signer',dest).decode().strip();assert signer
   changed={s:{'donor':hex(old[s]) if s in old else None,'new':hex(v)} for s,v in new.items() if old.get(s)!=v}
   removed=sorted(set(old)-set(new));crc_changes[name]={'changed_or_added':changed,'removed':removed}
   records.append({'name':dest.name,'elf_module_name':module_name,'new_build_source':str(src),'source_sha256':sha(src),'signed_sha256':sha(dest),'vermagic':vm,'imports':len(new),'cfi':cfi,'signature_crypto_verified_with_compiled_kernel_key':True,'signer':signer})
  for meta in ['modules.order','modules.builtin','modules.builtin.modinfo']:
   if (build/meta).exists():shutil.copy2(build/meta,destdir/meta)
  run('depmod','-b',stage,release)
 report={'status':'MATCHED_MODULES_SIGNED_CRC_PASS_RUNTIME_PENDING','expected_modules':len(expected),'staged_modules':len(records),'kernel_release':release,'config_sha256':sha(build/'.config'),'vmlinux_sha256':sha(build/'vmlinux'),'trust':trust,'modules':records,'donor_import_crc_changes':crc_changes,'baseline_module_bytes_reused':False,'strong_import_provider_delivery_closure_pass':True,'module_symvers_inputs':symvers_inputs,'symbol_export_providers':export_providers,'pending':['depmod using final layout plus module load/blocklist closure','new Image KPM/source-feature validation','AVB/DT/boot/Data/HAL runtime acceptance']}
 (stage/'signed-module-gate.json').write_text(json.dumps(report,indent=2)+'\n');print(report['status'])
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--build',type=Path,required=True);p.add_argument('--built-root',type=Path,action='append',required=True);p.add_argument('--baseline-modules',type=Path,required=True);p.add_argument('--stage',type=Path,required=True);p.add_argument('--expected-count',type=int,default=441);a=p.parse_args();finalize(a)
