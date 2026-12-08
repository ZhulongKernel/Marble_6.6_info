#!/usr/bin/env python3
import hashlib
import json
from pathlib import Path
import subprocess
from integrate_root import PINS

HERE=Path(__file__).resolve().parent
entries={}
for name,commit in PINS.items():
    repo=HERE/name
    def git(*args):return subprocess.check_output(['git','-C',str(repo),*args],text=True).strip()
    assert git('rev-parse','HEAD')==commit
    assert not git('status','--porcelain')
    entries[name]={'repository':git('remote','get-url','origin'),'commit':commit,
                   'tree':git('rev-parse','HEAD^{tree}'),'commit_date':git('show','-s','--format=%cI'),
                   'commit_subject':git('show','-s','--format=%s')}
audit_files=['SukiSU-Ultra/kernel/setup.sh','SukiSU-Ultra/kernel/Makefile',
             'SukiSU-Ultra/kernel/Kconfig','SukiSU_KernelPatch_patch/build.sh',
             'SukiSU_KernelPatch_patch/patch/main.cpp','SukiSU_KernelPatch_patch/patch/CMakeLists.txt',
             'SukiSU_KernelPatch_patch/.github/workflows/builddev.yml','susfs4ksu/README.md',
             'susfs4ksu/kernel_patches/50_add_susfs_in_gki-android15-6.6.patch']
report={'sources':entries,'reviewed_files_sha256':{p:hashlib.sha256((HERE/p).read_bytes()).hexdigest() for p in audit_files},
        'selection':'SukiSU official integration guide identifies builtin as SUSFS branch; that branch Makefile references official simonpunk/susfs4ksu; android15-6.6 stable branch selected, not dev',
        'build_status':'main kernel NOT built; exact kernel archive/Android Clang18 download incomplete',
        'constraints':['offline files only; no device writes','one KSU implementation only','CFI/SCS/SELinux/module protection preserved in config',
                       'KPM upstream scopes CFI exceptions to KP/KPM memory; runtime compatibility unverified']}
(HERE/'sources-lock.json').write_text(json.dumps(report,indent=2)+'\n')
print('Pinned sources and reviewed script hashes recorded')
