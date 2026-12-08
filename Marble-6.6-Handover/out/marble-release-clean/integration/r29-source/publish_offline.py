"""Copy an already audited and fully reconstructed candidate to a new Windows ZIP."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import tempfile
from zipfile import ZipFile

EXPECTED_TARGETS = {'boot', 'vendor_boot', 'vendor_dlkm', 'vendor', 'recovery', 'dtbo', 'vbmeta'}


def sha(path):
    with path.open('rb') as f:
        return hashlib.file_digest(f, 'sha256').hexdigest()


def check(cond, error):
    if not cond:
        raise RuntimeError(error)


def prepare_release(source, target, digest, work):
    candidate = work / target.name
    with source.open("rb") as src, candidate.open("xb") as dst:
        shutil.copyfileobj(src, dst, 4 << 20)
        dst.flush()
        os.fsync(dst.fileno())
    check(sha(candidate) == digest, f"copied {target.name} SHA-256 differs")
    with ZipFile(candidate) as zip_file:
        check(zip_file.testzip() is None, f"a member of {target.name} has a CRC error")
    checksum = candidate.with_suffix(".sha256")
    checksum.write_text(f"{digest}  {target.name}\n", encoding="utf8", newline="\n")
    return candidate, checksum


def publish(a):
    ver = json.loads(a.verification.read_text(encoding='utf8'))
    audit = json.loads(a.audit.read_text(encoding='utf8'))
    digest = sha(a.candidate)
    check(ver['package_sha256'] == audit['sha256'] == digest and not audit['issues'], 'release audit and reconstruction must refer to the same ZIP')
    check(ver['device_tested'] is False and set(ver['images']) == {'rootless', 'nova'} and
          all(set(parts) == EXPECTED_TARGETS for parts in ver['images'].values()), 'required stock-based full reconstruction is incomplete')
    with ZipFile(a.candidate) as archive:
        config = json.loads(archive.read('profile.json'))
        avb_disabled = config.get('disable_avb') is True
        has_overwrite = config.get('overwrite_installed') is True
        installer = archive.read('install.sh')
        preserves_vbmeta = b'preserve-vbmeta' in installer
        shared_backup_directory = b'chmod 0755 "$backup_dir"' in installer
        profiles = {name.split('/')[1] for name in archive.namelist()
                    if name.startswith('profiles/') and name.endswith('/profile.json')}
    if avb_disabled:
        check(ver.get('vbmeta_flags') == 3 and a.disabled_source_verification,
              'AVB-OFF output requires verification of flags and the disabled-source path')
        reports = [json.loads(path.read_text(encoding='utf8')) for path in a.disabled_source_verification]
        check(all(report.get('package_sha256') == digest and report.get('vbmeta_flags') == 3
                  for report in reports),
              'disabled-source verification does not cover the candidate')
        if profiles:
            check({report.get('rom_profile') for report in reports if not report.get('clean_hypert_fixture')} == profiles and
                  all(set(report['images']) == {'rootless', 'nova'} and
                      all(set(parts) == EXPECTED_TARGETS for parts in report['images'].values())
                      for report in reports),
                  'not all packaged ROM profiles were verified for both variants')
            check(a.resize_report is not None and
                  'PASS profile resize and restore' in a.resize_report.read_text(encoding='utf8'),
                  'offline resize and rollback evidence required for the profile')
        else:
            check(len(reports) == 1 and reports[0].get('disabled_source_fixture') is True and
                  set(reports[0]['images']) == {'rootless'} and
                  set(reports[0]['images']['rootless']) == EXPECTED_TARGETS,
                  'disabled-source fixture is incomplete')
    fixture = (a.verification.parent / 'installer-fixture.log').read_text(encoding='utf8')
    expected_cases = (24 if avb_disabled else 22) + (3 if preserves_vbmeta else 0) + (2 if shared_backup_directory else 0)
    if has_overwrite:
        check(a.overwrite_verification is not None, 'missing migrated source verification')
        result = json.loads(a.overwrite_verification.read_text(encoding='utf8'))
        paths = result.get('overwrite', {})
        expected_edges = {f'{revision}-{first}-to-r29-{second}' for revision in ('r28', 'r29')
                          for first, second in (('rootless', 'nova'), ('nova', 'rootless'))}
        check(result.get('package_sha256') == digest and set(paths) == expected_edges
              and all(row.get('writes') == ['vendor_dlkm', 'vendor_boot', 'boot', 'recovery']
                      and row.get('retained_vbmeta') and row.get('sizes_unchanged')
                      for row in paths.values()), 'overwrite matrix is incomplete')
        expected_cases += 7
    check(sum(line.startswith('PASS ') for line in fixture.splitlines()) == expected_cases and
          'PASS TWRP empty lock properties, kernel orange\n' in fixture, 'installer cases incomplete')
    rollback = json.loads(a.rollback_verification.read_text(encoding='utf8'))
    rollback_sha = sha(a.rollback_path)
    record = rollback.get('rollback', {}).get('nova', {})
    check(rollback.get('package_sha256') == digest and rollback.get('rollback_sha256') == rollback_sha and
          record.get('writes') == ['vendor_dlkm', 'vendor_boot', 'boot', 'recovery'] and
          record.get('retained_vbmeta') and record.get('sizes_unchanged'), 'rollback did not pass its installation test')
    rollback_out = a.output.with_name(a.rollback_path.name)
    check(not rollback_out.exists() and not rollback_out.with_suffix('.sha256').exists(), 'rollback already published')
    check(not a.output.exists() and not a.output.with_suffix('.sha256').exists(), 'do not overwrite an existing release')
    with tempfile.TemporaryDirectory(dir=a.output.parent, prefix=".checked-r29-") as directory:
        work = Path(directory)
        releases = [(a.candidate, a.output, digest), (a.rollback_path, rollback_out, rollback_sha)]
        staged = [(target, *prepare_release(source, target, sha256, work))
                  for source, target, sha256 in releases]
        for target, candidate, checksum in staged:
            os.link(candidate, target)
            os.link(checksum, target.with_suffix(".sha256"))
    print('PUBLISHED rollback', rollback_out.stat().st_size, rollback_sha)
    print('PUBLISHED', a.output.stat().st_size, digest)


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    for option in ('candidate', 'audit', 'verification', 'output'):
        p.add_argument(option, type=Path)
    p.add_argument('--disabled-source-verification', type=Path, action='append', default=[])
    p.add_argument('--resize-report', type=Path)
    p.add_argument('--overwrite-verification', type=Path)
    p.add_argument('--rollback-path', type=Path, required=True)
    p.add_argument('--rollback-verification', type=Path, required=True)
    publish(p.parse_args())

