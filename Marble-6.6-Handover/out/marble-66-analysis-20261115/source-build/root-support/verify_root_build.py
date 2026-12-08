#!/usr/bin/env python3
"""Fail closed on config-only, donor-only or unpostprocessed feature claims.

Static output acceptance only. Signed-module trust, symbol CRCs, DT/ramoops,
stock Data decryption and device runtime need their separate acceptance checks.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess

def digest(path):
    h=hashlib.sha256()
    with path.open('rb') as f:
        for chunk in iter(lambda:f.read(1024*1024),b''): h.update(chunk)
    return h.hexdigest()

def config(path):
    result={}
    for line in path.read_text().splitlines():
        if line.startswith('CONFIG_') and '=' in line:
            k,v=line.split('=',1);result[k]=v
        elif line.startswith('# CONFIG_') and line.endswith(' is not set'):
            result[line[2:-11]]='n'
    return result

def verify(a):
    out=a.build.resolve(); cfg=config(out/'.config'); base=config(a.baseline)
    required=['KSU','KSU_SUSFS','KPM','KALLSYMS','KALLSYMS_ALL',
              'PRINTK','PRINTK_TIME','PRINTK_CALLER','IKCONFIG','IKCONFIG_PROC',
              'PSTORE','PSTORE_CONSOLE','PSTORE_PMSG','PSTORE_RAM',
              'FS_ENCRYPTION','FS_ENCRYPTION_ALGS','FS_ENCRYPTION_INLINE_CRYPT',
              'BLK_INLINE_ENCRYPTION','BLK_INLINE_ENCRYPTION_FALLBACK',
              'DM_CRYPT','DM_DEFAULT_KEY','F2FS_FS','F2FS_FS_COMPRESSION','EXT4_FS','SCSI_UFS_CRYPTO']
    errors=[]
    for key in required:
        if cfg.get('CONFIG_'+key)!='y':errors.append('required config missing: '+key)
    protected={k:v for k,v in base.items() if re.match(r'CONFIG_(CFI_|SHADOW_CALL_STACK$|LTO_|MODVERSIONS$|MODULE_SIG|SECURITY_SELINUX)',k)}
    for k,v in protected.items():
        if cfg.get(k,'n')!=v:errors.append(f'donor security/ABI config changed: {k} {v}->{cfg.get(k,"n")}')
    auto=(out/'include/generated/autoconf.h').read_text()
    for key in ['KSU','KSU_SUSFS','KPM']:
        if f'#define CONFIG_{key} 1' not in auto:errors.append('generated autoconf missing '+key)
    symtext=subprocess.check_output([a.nm,'--defined-only',str(out/'vmlinux')],text=True)
    symbols=set(line.split()[-1] for line in symtext.splitlines() if line.split())
    for wanted in ['kernelsu_init','susfs_init','ksu_extension_kpm_get',
                   'ksu_setup_preinit_file','ksu_preinit_handle_post_execveat']:
        if not any(x==wanted or x.startswith(wanted+'.') for x in symbols):errors.append('compiled symbol missing: '+wanted)
    log=a.log.read_text(errors='replace')
    for wanted in ['SukiSU-Ultra version:','KPM is enabled','susfs.o']:
        if wanted not in log:errors.append('build log missing '+wanted)
    if 'preinit disabled' in log:errors.append('SukiSU preinit runner disabled; generate UAPI headers before build')
    if not (out/'Module.symvers').is_file() or not (out/'Module.symvers').stat().st_size:
        errors.append('full-build Module.symvers missing')
    image=out/'arch/arm64/boot/Image'
    post=json.loads(a.postprocessed.with_suffix(a.postprocessed.suffix+'.kpm.json').read_text())
    if post.get('input_sha256')!=digest(image):errors.append('KPM input does not match built Image')
    if post.get('output_sha256')!=digest(a.postprocessed):errors.append('postprocessed Image changed')
    if post.get('kpm_commit')!='1c5b608916357ac86a94cc736e235db1fac4a29d':errors.append('wrong KPM source pin')
    if post.get('original_tail64k_preserved') is not True:errors.append('original kernel tail preservation not verified')
    provenance=json.loads((a.kernel/'integration-provenance.json').read_text())
    expected={'SukiSU-Ultra':'f9aa2fec23c3f4a06a935f69dc04cb85b261e7f3',
              'susfs4ksu':'f98f08223bbf469cc0a1542166383d253557fc32',
              'SukiSU_KernelPatch_patch':'1c5b608916357ac86a94cc736e235db1fac4a29d'}
    if provenance.get('pins')!=expected:errors.append('wrong integrated root-source pins')
    report={'status':'FAIL' if errors else 'STATIC_ROOT_FEATURES_PASS_ABI_AND_RUNTIME_PENDING',
            'errors':errors,'features':{x:cfg.get('CONFIG_'+x,'n') for x in required},
            'files':{str(x):digest(x) for x in [out/'.config',out/'vmlinux',image,a.postprocessed,out/'Module.symvers',a.log] if x.is_file()},
            'security_config_preserved':not any('security/ABI' in x for x in errors),
            'pending':['rebuild/sign all required modules with a trusted candidate key OR prove donor certificate trust retained',
                       'compare symbol export availability and CRCs for every reused donor module',
                       'verify matched DT ramoops region and storage/ICE/SCM load order',
                       'stock Data decryption and SukiSU/SUSFS/KPM device runtime acceptance'],
            'cfi_note':'CONFIG_CFI_CLANG retained; upstream KPM implements scoped KP/KPM-memory CFI exceptions'}
    return report

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--kernel',required=True,type=Path);p.add_argument('--build',required=True,type=Path)
    p.add_argument('--baseline',required=True,type=Path);p.add_argument('--log',required=True,type=Path)
    p.add_argument('--postprocessed',required=True,type=Path);p.add_argument('--report',required=True,type=Path)
    p.add_argument('--nm',default='llvm-nm')
    a=p.parse_args()
    try: result=verify(a)
    except Exception as e: result={'status':'FAIL','errors':[f'{type(e).__name__}: {e}']}
    a.report.write_text(json.dumps(result,indent=2)+'\n')
    print(result['status'])
    raise SystemExit(1 if result['status']=='FAIL' else 0)
