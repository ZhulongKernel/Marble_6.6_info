"""Assemble new r20 component recipes from freshly built modules, never edit a module."""
import argparse
from collections import Counter
from contextlib import ExitStack
import hashlib
import json
import os
import shutil
from pathlib import Path, PurePosixPath
import tempfile
import zipfile

BASELINE = 'c99c5afd7eb7c445db132e85fe6a11eba2c11ef064d0fc743a857217208a9eb1'

def sha(data):
    return hashlib.sha256(data).hexdigest()

def payloads(recipe):
    return {act['payload'] for rows in (*recipe['filesystem'].values(), recipe['vendor_boot']['paths'])
            for act in rows.values() if 'payload' in act} | {recipe['vendor_boot']['dtb']}

def update(old, new, inputs):
    if old.testzip() is not None or len(old.namelist()) != len(set(old.namelist())):
        raise ValueError('invalid original components archive')
    recipe = json.loads(old.read('recipe.json'))
    if recipe['format'] != 1 or set(recipe['filesystem']) != {'vendor', 'vendor_dlkm'}:
        raise ValueError('unexpected original recipe schema')
    # Both 6.6 Android partitions used the identical byte stream for shared module names.
    # The separate Recovery display variant is deliberately not part of this archive.
    rows = {part: {path: act for path, act in plan.items() if path.endswith('.ko') and 'payload' in act}
            for part, plan in {'vendor_dlkm': recipe['filesystem']['vendor_dlkm'],
                               'vendor_boot': recipe['vendor_boot']['paths']}.items()}
    counts = {part: len(table) for part, table in rows.items()}
    if counts != {'vendor_dlkm': 441, 'vendor_boot': 86}:
        raise ValueError(f'unexpected original module counts: {counts}')
    dlkm = {PurePosixPath(path).name: act['payload'] for path, act in rows['vendor_dlkm'].items()}
    if len(dlkm) != 441 or any(dlkm.get(PurePosixPath(path).name) != act['payload']
                               for path, act in rows['vendor_boot'].items()):
        raise ValueError('same-name Android modules do not share original bytes')
    present = {x.name for x in inputs.iterdir() if x.name.endswith('.ko') and x.is_file() and not x.is_symlink()}
    if present != dlkm.keys():
        raise ValueError(f'expected exactly 441 new modules, missing: {sorted(dlkm.keys() - present)}; extra: {sorted(present - dlkm.keys())}')
    updated = {}
    for name, old_key in sorted(dlkm.items()):
        data = (inputs / name).read_bytes()
        dig = sha(data)
        if old_key != 'files/' + sha(old.read(old_key)) or old_key == 'files/' + dig:
            raise ValueError(f'{name}: bad old hash or input is unchanged original binary')
        new_key = 'files/' + dig
        if new_key in new.NameToInfo:
            raise ValueError(f'non-unique input payload for {name}')
        new.writestr(new_key, data)
        updated[name] = (dig, len(data))
    for table in rows.values():
        for path, act in table.items():
            dig, size = updated[PurePosixPath(path).name]
            act['payload'] = 'files/' + dig
            if 'created_metadata' in act:
                act['created_metadata']['sha256'] = dig
            if 'fields' in act:
                act['fields'][6] = size
    for name in sorted(payloads(recipe) - new.NameToInfo.keys()):
        data = old.read(name)
        if name.split('/')[-1] != sha(data):
            raise ValueError(f'inherited non-module payload hash mismatch: {name}')
        new.writestr(name, data)
    new.writestr('recipe.json', json.dumps(recipe, sort_keys=True, indent=2) + '\n')
    return counts, len(set(updated)), len(new.namelist())

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('baseline', type=Path)
    p.add_argument('module_dir', type=Path)
    p.add_argument('output', type=Path)
    a = p.parse_args()
    if a.output.exists():
        p.error('refusing to overwrite archive')
    with a.baseline.open('rb') as f:
        if hashlib.file_digest(f, 'sha256').hexdigest() != BASELINE:
            raise ValueError('wrong r20 baseline')
    with tempfile.TemporaryDirectory(dir=a.output.parent, prefix='.components-') as work, zipfile.ZipFile(a.baseline) as src:
        stage = Path(work) / a.output.name
        with tempfile.TemporaryFile(dir=work) as prior, src.open('components.zip') as stream:
            shutil.copyfileobj(stream, prior, length=4 << 20)
            prior.seek(0)
            with zipfile.ZipFile(prior) as old, \
                 zipfile.ZipFile(stage, 'x', zipfile.ZIP_DEFLATED, compresslevel=1, allowZip64=False) as new:
                report = update(old, new, a.module_dir)
        with zipfile.ZipFile(stage) as z:
            if z.testzip() is not None:
                raise ValueError('new components archive failed CRC')
        os.link(stage, a.output)
    print('PACK_OK', report)

if __name__ == '__main__':
    main()
