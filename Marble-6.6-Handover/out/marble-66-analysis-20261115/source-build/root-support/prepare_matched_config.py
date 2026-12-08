#!/usr/bin/env python3
"""Merge pinned waipio/marble fragments then restore donor security/Data settings.
Must be run before first build in an isolated complete source copy.
"""
import argparse,hashlib,json,re,subprocess
from pathlib import Path
from verify_root_build import config
HERE=Path(__file__).resolve().parent
RETAIN=r'CONFIG_(CFI_|SHADOW_CALL_STACK$|LTO_|MODVERSIONS$|MODULE_SIG|SECURITY_SELINUX|FS_ENCRYPTION|BLK_INLINE_ENCRYPTION|DM_DEFAULT_KEY$|DM_CRYPT$|F2FS_FS|EXT4_FS|SCSI_UFS_CRYPTO$|TRIM_UNUSED_KSYMS$|UNUSED_KSYMS_WHITELIST$)'
def prepare(kernel,build,baseline):
 assert not (build/'.config').exists(),'Fresh output required'
 build.mkdir(parents=True,exist_ok=True);base=config(baseline)
 retain={k:v for k,v in base.items() if re.match(RETAIN,k)}
 fragment=build/'retained-security-data.config';fragment.write_text('\n'.join('# '+k+' is not set' if v=='n' else k+'='+v for k,v in retain.items())+'\n')
 fragments=[baseline,kernel/'arch/arm64/configs/vendor/waipio_perf.config',kernel/'arch/arm64/configs/vendor/marble_GKI.config',HERE/'root-support.config',HERE/'debug.config',fragment]
 # Exact source-derived whitelist; preserve symbol trimming and record the policy.
 source=kernel/'android/abi_gki_aarch64_qcom';symbols=[x.strip() for x in source.read_text().splitlines() if x.strip() and not x.strip().startswith(('#','['))]
 assert symbols and all(re.fullmatch(r'[A-Za-z_][A-Za-z_0-9]*',x) for x in symbols)
 whitelist=kernel/'abi_symbollist.raw';assert not whitelist.exists(),'Refuse to replace pre-existing KMI policy'
 whitelist.write_text('\n'.join(sorted(set(symbols)))+'\n')
 assert base.get('CONFIG_UNUSED_KSYMS_WHITELIST')=='"abi_symbollist.raw"','Unknown donor KMI path'
 with (build/'config-merge.log').open('wb') as log:subprocess.run(['bash',str(kernel/'scripts/kconfig/merge_config.sh'),'-m','-O',str(build)]+[str(x) for x in fragments],stdout=log,stderr=subprocess.STDOUT,check=True)
 with (build/'olddefconfig.log').open('wb') as log:subprocess.run(['make','-C',str(kernel),'O='+str(build),'ARCH=arm64','LLVM=1','LLVM_IAS=1','olddefconfig'],stdout=log,stderr=subprocess.STDOUT,check=True)
 cmd=['python3',str(HERE/'verify_effective_config.py'),'--baseline',str(baseline),'--effective',str(build/'.config'),'--fragment',str(HERE/'root-support.config'),'--fragment',str(HERE/'debug.config'),'--fragment',str(fragment),'--report',str(build/'effective-config-check.json')]
 subprocess.run(cmd,check=True);effective=config(build/'.config')
 assert effective['CONFIG_ARCH_WAIPIO']=='y' and effective['CONFIG_TOUCHSCREEN_XIAOMI_TOUCHFEATURE']=='m'
 report={'status':'MATCHED_CONFIG_PASS_NOT_COMPILED','strategy':'single effective configuration and signing key for main kernel, in-tree vendor modules and external modules; differs from upstream GKI mixed build','fragments':{str(x):hashlib.sha256(x.read_bytes()).hexdigest() for x in fragments},'retained_settings':retain,'touch':'m','whitelist_source':str(source),'whitelist_source_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'whitelist_symbols':len(set(symbols)),'whitelist_output_sha256':hashlib.sha256(whitelist.read_bytes()).hexdigest(),'no_symbol_policy_disabled':True}
 (build/'matched-config-provenance.json').write_text(json.dumps(report,indent=2)+'\n')
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--kernel',type=Path,required=True);p.add_argument('--build',type=Path,required=True);p.add_argument('--baseline',type=Path,required=True);a=p.parse_args();prepare(a.kernel.resolve(),a.build.resolve(),a.baseline.resolve())
