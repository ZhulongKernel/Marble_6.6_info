"""Check actual r20 boot/Recovery load roots against sources available to each mode."""
import argparse
import functools
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import tomllib
from zipfile import ZipFile


def normalized(name):
    return Path(name).name.removesuffix('.ko').replace('-', '_')


def roots(txt):
    return [normalized(x) for line in txt.splitlines() if (x := line.split('#', 1)[0].strip())]


def closure(available, requested, builtin, field):
    done, visiting, order = set(), set(), []

    def dfs(name):
        if name in builtin or name in done:
            return
        if name in visiting or name not in available:
            raise ValueError(f'root/dependency {name} missing or cyclic in {field}; path {sorted(visiting)}')
        visiting.add(name)
        for dep in dependencies(available[name]):
            dfs(dep)
        visiting.remove(name)
        done.add(name)
        order.append(name)

    for name in requested:
        dfs(name)
    return {'roots': requested, 'visible_modules': len(available), 'resolved_dependency_load_order': order}


@functools.cache
def dependencies(file):
    out = subprocess.check_output(['modinfo', '-F', 'depends', file], text=True).strip()
    return [normalized(v) for v in out.split(',') if v]


def files(directory):
    pairs = [(normalized(p.name), p) for p in directory.glob('*.ko') if p.is_file() and not p.is_symlink()]
    if len({k for k, _ in pairs}) != len(pairs):
        raise ValueError(f'duplicate normalized names in {directory}')
    return dict(pairs)


def verify(p):
    sys.path.insert(0, str(p.base / 'final-kernel-pipeline'))
    from image_layout import boot_parts, parse_cpio, raw_cpio
    android, recovery = files(p.outputs / 'android'), files(p.outputs / 'recovery')
    if (len(android), len(recovery)) != (441, 71):
        raise ValueError('expected 441 Android and 71 Recovery modules')
    with ZipFile(p.baseline) as zip, tempfile.TemporaryFile() as tf, zip.open('components.zip') as source:
        shutil.copyfileobj(source, tf, length=4 << 20)
        tf.seek(0)
        with ZipFile(tf) as z:
            data = json.loads(z.read('recipe.json'))['vendor_boot']['paths']
            early = {normalized(x): android[normalized(x)] for x, action in data.items() if x.endswith('.ko') and 'payload' in action}
            early_list = roots(z.read(data['lib/modules/modules.load']['payload']).decode())
        cp = parse_cpio(raw_cpio(boot_parts(zip.read('recovery/skyward-v4'))[2]))
    if len(early) != 86:
        raise ValueError('incorrect early modules list')
    cfg = tomllib.loads(cp['skyward/device.toml'][1].decode())['modules']
    if cfg['kernel_series'] != '6.6' or cfg['sources'] != ['vendor_dlkm', 'vendor', 'system_dlkm']:
        raise ValueError('unexpected normal Recovery lookup configuration')
    normal = [normalized(x) for x in cfg['load']]
    fastboot = roots(cp['lib/skyward-fastboot/modules/modules.load'][1].decode())
    summary = {}
    for variant, builtins in [('rootless', p.rootless), ('nova', p.nova)]:
        builtin = set(roots(builtins.read_text()))
        summary[variant] = {
            'vendor_boot': closure(early, early_list, builtin, 'vendor_boot'),
            'normal_recovery_vendor_dlkm': closure(android, normal, builtin, 'normal Recovery'),
            'fastbootd_without_vendor_dlkm': closure(recovery, fastboot, builtin, 'Recovery Fastbootd')}
    with p.output.open('x', encoding='utf8') as f:
        json.dump(summary, f, indent=2)
    print('PASS: each r20 load-list hard dependency resolves in its own stage, both kernels')


if __name__ == '__main__':
    a = argparse.ArgumentParser(description=__doc__)
    for arg in ('base','baseline','outputs','rootless','nova','output'):
        a.add_argument(arg, type=Path)
    verify(a.parse_args())
