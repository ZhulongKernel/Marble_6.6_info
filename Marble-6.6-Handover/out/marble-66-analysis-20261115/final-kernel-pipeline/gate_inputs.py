"""Reject missing/new-kernel/module/signature/CRC/provider failures before packaging.
No device operations and no private key access. Check uses the public X509.
"""
from pathlib import Path
import argparse,hashlib,importlib.util,json,os,struct,subprocess,tempfile,sys
O=Path(__file__).resolve().parent;R=O.parent
def sha(p):
 with Path(p).open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
def run(*args):return subprocess.check_output([str(x) for x in args],stderr=subprocess.STDOUT)
def check(buildroot,stage):
 build=buildroot/'build';image=build/'Image.SukiSU-SuSFS-KPM';cert=build/'certs/signing_key.x509'
 revision=None;provenance={}
 if buildroot.resolve()==Path('<WSL_HOME>/marble66-softdep-revision-20261116'):
  freeze_path=R/'source-build/SOFTDEP-REVISION-FROZEN.json';revision=json.loads(freeze_path.read_text())
  assert revision['status']=='FROZEN_SOFTDEP_SOURCE_REVISION_441_STATIC_PASS' and Path(revision['buildroot']).resolve()==buildroot.resolve() and Path(revision['stage']).resolve()==stage.resolve()
  assert revision['signed_gate_sha256']=='4fbc5a1963a1cc9c23d77ed5fabf6d5f44aead824d4b100644bc514904afd79e' and sha(stage/'signed-module-gate.json')==revision['signed_gate_sha256']
  initial_path=R/'source-build/ACTUAL-BUILD-FROZEN.json';assert sha(initial_path)==revision['initial_frozen_manifest_sha256'];initial=json.loads(initial_path.read_text())
  # Bind the ACTUAL cloned files assembled below, even though the unchanged
  # root feature report still names the original frozen absolute paths.
  critical=['arch/arm64/boot/Image','Image.SukiSU-SuSFS-KPM','Image.SukiSU-SuSFS-KPM.kpm.json','vmlinux','Module.symvers','System.map','.config','include/config/kernel.release','modules.builtin','modules.builtin.modinfo','certs/signing_key.x509']
  for rel in critical:
   matches=[v for p,v in initial['main_files'].items() if p.endswith('/build/'+rel)];assert len(matches)==1 and sha(build/rel)==matches[0]['sha256'],f'Actual revised build artifact not bound: {rel}'
  assert sha(build/'root-feature-gate.json')==revision['root_feature_gate_sha256']
  provenance={v['module']:v for v in revision['source_provenance']};assert len(provenance)==441
 required=[image,build/'arch/arm64/boot/Image',build/'vmlinux',build/'System.map',build/'Module.symvers',build/'modules.builtin',build/'.config',cert,stage/'signed-module-gate.json',build/'root-feature-gate.json',build/'Image.SukiSU-SuSFS-KPM.kpm.json']
 for p in required:assert p.is_file(),f'Missing input: {p}'
 signed=json.loads((stage/'signed-module-gate.json').read_text());assert signed['status']=='MATCHED_MODULES_SIGNED_CRC_PASS_RUNTIME_PENDING'
 assert signed['expected_modules']==signed['staged_modules']==441 and signed['baseline_module_bytes_reused'] is False
 features=json.loads((build/'root-feature-gate.json').read_text());assert features['status']=='STATIC_ROOT_FEATURES_PASS_ABI_AND_RUNTIME_PENDING' and not features['errors']
 for path,digest in features['files'].items():assert sha(Path(path))==digest,f'Stale root gate: {path}'
 for rel in ['.config','vmlinux','Module.symvers','arch/arm64/boot/Image','Image.SukiSU-SuSFS-KPM']:
  matches=[digest for path,digest in features['files'].items() if path.endswith('/'+rel)];assert len(matches)==1 and sha(build/rel)==matches[0],f'Actual assembled feature input not bound: {rel}'
 post=json.loads((build/'Image.SukiSU-SuSFS-KPM.kpm.json').read_text());assert post['input_sha256']==sha(build/'arch/arm64/boot/Image') and post['output_sha256']==sha(image) and post['original_tail64k_preserved'] is True
 release=(build/'include/config/kernel.release').read_text().strip();assert signed['kernel_release']==release
 assert signed['config_sha256']==sha(build/'.config') and signed['vmlinux_sha256']==sha(build/'vmlinux')
 config={k:v for k,v in (line.split('=',1) for line in (build/'.config').read_text().splitlines() if line.startswith('CONFIG_') and '=' in line)}
 for name in ['KSU','KSU_SUSFS','KPM','MODVERSIONS','MODULE_SIG','MODULE_SIG_PROTECT','CFI_CLANG','SHADOW_CALL_STACK','SECURITY_SELINUX','FS_ENCRYPTION','FS_ENCRYPTION_INLINE_CRYPT','BLK_INLINE_ENCRYPTION','DM_DEFAULT_KEY','SCSI_UFS_CRYPTO']:
  assert config.get('CONFIG_'+name)=='y',name
 sys.path.insert(0,str(R/'source-build/root-support'))
 spec=importlib.util.spec_from_file_location('module_gate_lib',R/'source-build/root-support/verify_sign_modules.py');lib=importlib.util.module_from_spec(spec);spec.loader.exec_module(lib)
 trust=lib.certificate_in_vmlinux(build/'vmlinux',cert);assert trust==signed['trust']
 assert (build/'arch/arm64/boot/Image').read_bytes().count(cert.read_bytes())==1 and image.read_bytes().count(cert.read_bytes())==1,'Compiled trusted X509 not uniquely preserved in actual raw and KPM Image'
 baseline=json.loads((O/'baseline-layout.json').read_text());expected=baseline['dlkm']['ko_hashes'];files={p.name:p for p in (stage/'lib/modules'/release).glob('*.ko')}
 assert set(files)==set(expected) and len(files)==441
 records={x['name']:x for x in signed['modules']};assert set(records)==set(files)
 # CRCs may only come from actual generated symvers; a symbol must additionally
 # be exported by vmlinux or one of the exact 441 shipped modules.
 crcs={};kernel_exports=set();symvers={}
 symvers_paths=sorted(buildroot.rglob('Module.symvers'))
 if revision:
  symvers_paths=[build/'Module.symvers']+[Path(x['path']) for x in revision['module_symvers_inputs']]
  for entry in revision['module_symvers_inputs']:assert sha(Path(entry['path']))==entry['sha256'],f'Stale fixed symvers input: {entry}'
 for p in symvers_paths:
  symvers[str(p)]=sha(p)
  for line in p.read_text().splitlines():
   x=line.split()
   if len(x)<4:continue
   crc,name,provider,kind=x[:4];v=int(crc,16)
   assert name not in crcs or crcs[name]==v,f'Conflicting CRC {name}'
   crcs[name]=v
   if p==build/'Module.symvers' and provider=='vmlinux':kernel_exports.add(name)
 actual_exports={};imports={};providers={}
 for name,p in files.items():
  rec=records[name];assert sha(p)==rec['signed_sha256'] and sha(p)!=expected[name],f'Old KO reused: {name}'
  source=Path(rec['new_build_source']).resolve()
  if revision:
   prov=provenance[name];assert rec['new_build_source']==prov['declared_new_build_source'] and str(source)==prov['resolved_source'] and rec['source_sha256']==prov['source_sha256'] and rec['signed_sha256']==prov['signed_sha256'],f'Non-fixed revised KO source {name}'
  else:assert source.is_relative_to(buildroot.resolve()) and not source.is_relative_to((buildroot/'baseline-modules').resolve())
  assert source.is_file() and sha(source)==rec['source_sha256'],f'Stale source {name}'
  raw=run('llvm-nm','--defined-only',p).decode()
  for line in raw.splitlines():
   x=line.split()
   if len(x)>=3 and x[-1].startswith('__ksymtab_'):
    symbol=x[-1][len('__ksymtab_'):];assert symbol not in actual_exports,f'Duplicate shipped export {symbol}';actual_exports[symbol]=name
  vm=run('modinfo','-F','vermagic',p).decode().strip();assert vm==rec['vermagic'] and vm.split()[0]==release
  imports[name]=lib.versions(p)
 with tempfile.TemporaryDirectory(prefix='marble-final-module-gate-') as td:
  td=Path(td);pem=td/'cert.pem';pem.write_bytes(run('openssl','x509','-inform','DER','-in',cert,'-outform','PEM'))
  for name,p in files.items():
   unsigned,sig=lib.split_signature(p.read_bytes());assert sig and unsigned[:6]==b'\x7fELF\x02\x01'
   content=td/'content';signature=td/'signature';content.write_bytes(unsigned);signature.write_bytes(sig)
   run('openssl','cms','-verify','-binary','-inform','DER','-in',signature,'-content',content,'-certfile',pem,'-nointern','-noverify','-out',os.devnull)
   undefined=run('llvm-nm','--undefined-only',p).decode().splitlines();strong={x.split()[-1] for x in undefined if len(x.split())>=2 and x.split()[-2].upper()=='U'}
   assert strong<=set(imports[name]),f'Strong imports missing CRC records: {name}'
   for symbol,crc in imports[name].items():
    assert crcs.get(symbol)==crc,f'CRC mismatch {name}:{symbol}'
    assert symbol in kernel_exports or symbol in actual_exports,f'Provider not delivered {name}:{symbol}'
   providers[name]={s:'vmlinux' if s in kernel_exports else actual_exports[s] for s in strong}
 # Early boot cannot borrow a provider only present in the later vendor_dlkm.
 early={Path(n).name for n in baseline['vendor_boot']['early_module_paths']}
 for name in early:
  missing=set(providers[name].values())-early-{'vmlinux'};assert not missing,f'Early module providers missing: {name}: {sorted(missing)}'
 return {'status':'PASS_NEW_KERNEL_441_INPUTS_ONLY_NOT_IMAGE_OR_DEVICE_ACCEPTANCE','kernel_release':release,'image':str(image),'image_sha256':sha(image),'vmlinux_sha256':sha(build/'vmlinux'),'config_sha256':sha(build/'.config'),'module_stage':str(stage),'modules':{n:{'path':str(p),'sha256':sha(p)} for n,p in files.items()},'module_count':441,'early_copy_count':len(early),'all_signatures_verified':True,'trust':trust,'every_import_crc_matches':True,'providers_limited_to_compiled_vmlinux_or_441_shipped_modules':True,'early_providers_closed':True,'providers':providers,'symvers_inputs':symvers,'new_kpm_image_verified':True,'source_gate_sha256':sha(stage/'signed-module-gate.json'),'baseline_images':baseline['images']}
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--buildroot',type=Path,default=Path('<WSL_HOME>/marble66-root-build-20261116'));p.add_argument('--stage',type=Path,default=Path('<WSL_HOME>/marble66-root-build-20261116/staged-441'));p.add_argument('--report',type=Path,default=O/'latest-input-check.json');a=p.parse_args()
 try:r=check(a.buildroot,a.stage)
 except Exception as e:r={'status':'REFUSE_PACKAGE','reason':f'{type(e).__name__}: {e}','no_images_written':True}
 a.report.write_text(json.dumps(r,indent=2)+'\n');print(r['status']);raise SystemExit(0 if r['status'].startswith('PASS') else 1)
