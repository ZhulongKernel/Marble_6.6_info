#!/usr/bin/env python3
"""Strict offline integration, only into an isolated complete Linux checkout.

No network, no phone commands, no removal of security settings/export lists.
The upstream SUSFS KernelSU patch is intentionally not applied: SukiSU builtin
already carries those hooks; applying the official-KernelSU patch duplicates them.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess

HERE = Path(__file__).resolve().parent
PINS = {'SukiSU-Ultra': 'f9aa2fec23c3f4a06a935f69dc04cb85b261e7f3',
        'susfs4ksu': 'f98f08223bbf469cc0a1542166383d253557fc32',
        'SukiSU_KernelPatch_patch': '1c5b608916357ac86a94cc736e235db1fac4a29d'}
KERNEL_PIN = '225ffe72c6f3d2a285bb682b33157d9b85daf52b'

def run(*args, cwd=None):
    return subprocess.check_output(args, cwd=cwd, text=True, stderr=subprocess.STDOUT)

def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()

def verify_pins():
    for name, commit in PINS.items():
        repo = HERE / name
        assert run('git', '-C', str(repo), 'rev-parse', 'HEAD').strip() == commit, name
        assert not run('git', '-C', str(repo), 'status', '--porcelain').strip(), name+' modified/untracked'

def local_version_makefile(path):
    text = path.read_text()
    start = text.index('REPO_OWNER  := SukiSU-Ultra')
    end = text.index('KERNEL_VERSION :=', start)
    # Selected builtin SHA has 4691 commits, recorded from pinned-SHA GitHub
    # API pagination in sukisu-commit-count.headers (not today's moving main).
    # Apply upstream VERSION_BASE + count - VERSION_OFFSET: 40000+4691-2815.
    version = '4.2.1'
    replacement = ('# Local reproducible version; upstream network queries removed.\n'
                   'KSU_VERSION := 41876\n'
                   f'KSU_VERSION_FULL := v{version}-f9aa2fec@builtin-local\n'
                   '$(info -- SukiSU-Ultra version: $(KSU_VERSION) [$(KSU_VERSION_FULL)])\n'
                   'ccflags-y += -DKSU_VERSION=$(KSU_VERSION)\n'
                   'ccflags-y += -DKSU_VERSION_FULL=\\"$(KSU_VERSION_FULL)\\"\n')
    path.write_text(text[:start]+replacement+text[end:])

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--kernel', required=True, type=Path)
    p.add_argument('--apply', action='store_true', help='mutate isolated checkout after all preflights')
    a = p.parse_args()
    verify_pins()
    root = a.kernel.resolve()
    assert os.name == 'posix', 'Run under Linux to preserve modes/symlinks/case.'
    assert not str(root).startswith('/mnt/'), 'Use the Linux filesystem, not a Windows mount.'
    assert run('git', '-C', str(root), 'rev-parse', 'HEAD').strip() == KERNEL_PIN
    # Fail closed on a partial checkout or unreviewed existing KSU implementation.
    assert not run('git', '-C', str(root), 'ls-files', '--deleted').strip(), 'Incomplete kernel checkout'
    for target in ['KernelSU', 'drivers/KernelSU', '.root-integration-backup']:
        assert not (root/target).exists() and not (root/target).is_symlink(), 'Existing KSU: '+target
    mk = (root/'drivers/Makefile').read_text()
    kc = (root/'drivers/Kconfig').read_text()
    donor_ksu=root/'drivers/kernelsu'
    # Exact donor has in-tree KernelSU under drivers/, not top-level KernelSU.
    # Validate that implementation before replacing it; never compile two KSUs.
    assert donor_ksu.is_dir() and not donor_ksu.is_symlink(), 'Unexpected donor KSU layout'
    assert not run('git','-C',str(root),'diff','HEAD','--','drivers/kernelsu').strip(), 'Donor KSU modified'
    assert not run('git','-C',str(root),'ls-files','--others','--exclude-standard','--','drivers/kernelsu').strip(), 'Untracked donor KSU files'
    assert len(re.findall(r'^obj-\$\(CONFIG_KSU\)\s*\+=\s*kernelsu/\s*$',mk,re.M))==1
    assert kc.count('source "drivers/kernelsu/Kconfig"')==1
    patch = HERE/'susfs4ksu/kernel_patches/50_add_susfs_in_gki-android15-6.6.patch'
    patch_bytes = patch.read_bytes()
    print(run('git', 'apply', '--check', '--verbose', str(patch), cwd=root))
    if not a.apply:
        print('PREFLIGHT PASS; no changes applied')
        return
    # All operations below stay within the caller-specified isolated checkout.
    (root/'.root-integration-backup').mkdir()
    donor_ksu.rename(root/'.root-integration-backup/donor-kernelsu')
    shutil.copytree(HERE/'SukiSU-Ultra/kernel', root/'KernelSU/kernel', symlinks=True)
    # Upstream top-level uapi is a convenience symlink into kernel/include/uapi;
    # all actual headers have already been copied with kernel/ above.
    local_version_makefile(root/'KernelSU/kernel/Makefile')
    (root/'drivers/kernelsu').symlink_to('../KernelSU/kernel', target_is_directory=True)
    # Preserve the donor's existing single Makefile/Kconfig entry verbatim.
    run('git', 'apply', str(patch), cwd=root)
    for sub in ['fs', 'include/linux']:
        for src in (HERE/'susfs4ksu/kernel_patches'/sub).iterdir():
            shutil.copy2(src, root/sub/src.name)
    report = {'status': 'SOURCE_INTEGRATED_NOT_BUILT', 'kernel_commit': KERNEL_PIN, 'pins': PINS,
              'susfs_patch_sha256': hashlib.sha256(patch_bytes).hexdigest(),
              'local_sukisu_makefile_sha256': sha(root/'KernelSU/kernel/Makefile'),
              'local_change': 'offline deterministic version metadata; no security flags modified',
              'local_version_code':41876,
              'local_version_basis':'40000 + pinned builtin commit count 4691 - 2815; pinned API evidence saved alongside installer; 4.2.1 is upstream fallback display tag, not an asserted release tag',
              'donor_ksu_replacement':'original drivers/kernelsu moved to .root-integration-backup/donor-kernelsu; existing single build entry reused',
              'pending': ['olddefconfig+effective config checks', 'full kernel and matched modules build',
                          'KPM kpimg postprocessing', 'symbol CRC and signing trust review', 'device acceptance']}
    (root/'integration-provenance.json').write_text(json.dumps(report, indent=2)+'\n')
    print('SOURCE INTEGRATED; this is not evidence of a compiled or working feature')

if __name__ == '__main__':
    main()
