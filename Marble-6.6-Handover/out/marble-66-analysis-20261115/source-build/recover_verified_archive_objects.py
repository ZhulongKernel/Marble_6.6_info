"""Recover only complete, pinned-Git-verified blobs from an incomplete archive.

Never checks out files or declares the source complete. Does not modify refs.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tarfile

p = argparse.ArgumentParser()
p.add_argument('repository', type=Path)
p.add_argument('commit')
p.add_argument('archive', type=Path)
p.add_argument('--prefix', default='')
p.add_argument('--strip-components', type=int, default=1,
               help='number of leading archive path components to remove (0 for rootless Gitiles archives)')
p.add_argument('--report', type=Path, required=True)
a = p.parse_args()
if a.strip_components < 0:
    p.error('--strip-components must be nonnegative')
repo = str(a.repository.resolve())
git = ['git', '-c', 'safe.directory=' + repo, '-C', repo]
env = dict(os.environ, GIT_NO_LAZY_FETCH='1', GIT_TERMINAL_PROMPT='0')
raw = subprocess.check_output(git + ['ls-tree', '-rz', '--full-tree', a.commit] + (['--', a.prefix] if a.prefix else []), env=env)
expected = {}
for row in raw.split(b'\0'):
    if not row:
        continue
    head, name = row.split(b'\t', 1)
    mode, kind, oid = head.decode().split()
    if kind == 'blob':
        expected[name.decode()] = (mode, oid)
assert expected
oids = sorted({row[1] for row in expected.values()})
def present_objects():
    # Enumerate only objects that exist: querying every missing promised object
    # individually causes costly negative lookups on the Windows filesystem.
    status = subprocess.check_output(git + ['cat-file', '--batch-all-objects', '--batch-check=%(objectname) %(objecttype)'], env=env)
    return {row.split()[0].decode() for row in status.splitlines() if row.endswith(b' blob')} & set(oids)
before = present_objects()
present = set(before)
checked = recovered_bytes = 0
recovered = []
termination = 'archive_end'
proc = subprocess.Popen(git + ['fast-import', '--quiet', '--done'], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE, env=env)
try:
    with tarfile.open(a.archive, 'r|gz') as archive:
        for member in archive:
            if member.isdir():
                continue
            components = member.name.split('/')
            name = '/'.join(components[a.strip_components:])
            if a.prefix:
                name = a.prefix.rstrip('/') + '/' + name
            assert name in expected, ('unexpected member', name)
            mode, oid = expected[name]
            assert member.issym() == (mode == '120000'), name
            if member.issym():
                data = member.linkname.encode()
            else:
                assert member.isfile() and bool(member.mode & 0o111) == (mode == '100755'), name
                data = archive.extractfile(member).read()
                assert len(data) == member.size, ('incomplete member', name)
            assert hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest() == oid, name
            checked += 1
            if oid not in present:
                proc.stdin.write(b'blob\ndata ' + str(len(data)).encode() + b'\n' + data + b'\n')
                present.add(oid)
                recovered.append({'path': name, 'oid': oid, 'bytes': len(data)})
                recovered_bytes += len(data)
            if checked % 5000 == 0:
                print('verified', checked, 'recovered', len(recovered), flush=True)
except (tarfile.TarError, EOFError, OSError, AssertionError) as exc:
    termination = type(exc).__name__ + ': ' + str(exc)
finally:
    proc.stdin.write(b'done\n')
    proc.stdin.close()
    stderr = proc.stderr.read()
    assert proc.wait() == 0, stderr.decode(errors='replace')
after = present_objects()
assert all(row['oid'] in after for row in recovered)
report = {'commit': a.commit, 'archive': str(a.archive), 'prefix': a.prefix, 'expected_unique_blobs': len(oids), 'verified_archive_members': checked, 'already_present': len(before), 'recovered_unique_blobs': len(recovered), 'recovered_uncompressed_bytes': recovered_bytes, 'present_after': len(after), 'missing_after': len(set(oids)-after), 'archive_termination': termination, 'source_complete': len(set(oids)-after) == 0, 'worktree_or_refs_modified': False, 'recovered': recovered}
a.report.write_text(json.dumps(report, indent=2)+'\n')
print(json.dumps({k:v for k,v in report.items() if k!='recovered'}, indent=2), flush=True)
