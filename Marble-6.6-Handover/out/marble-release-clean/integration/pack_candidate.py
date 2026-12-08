"""Assemble only verified Marble r20 release inputs into an ext4 test candidate."""
import argparse
import base64
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import urllib.request

RELEASE = '6.6.144-4k-marble-r1'
AOSP_FIXTURE_GIT_BLOB = '26db5c3c06ee75de106e07ca47d7b26d7a1d7c6a'
D = Path(__file__).resolve().parent
WORK = Path('<WSL_HOME>/marble-release-clean')
BASE = D.parent.parent / 'marble-66-analysis-20261115'
ORIG = BASE / 'marble-dynamic-cardzip' / 'Marble-5.10-to-6.6-Dynamic-Skyward-r20-VOLUME-LOOP-META.zip'
RECOVERY_BASELINE = 'ff80e20a70eb8f44dc01c7963338156f19a13b2acd0461fde83f296fa5ab96d0'


def sha(p):
    with p.open('rb') as f:
        return hashlib.file_digest(f, 'sha256').hexdigest()


def need(condition, description):
    if not condition:
        raise RuntimeError(description)


def get_fixture(path):
    if not path.exists():
        # This is the intentionally public upstream AVB test fixture, not any OEM production key.
        url = 'https://android.googlesource.com/platform/external/avb/+/refs/heads/main/test/data/testkey_rsa4096.pem?format=TEXT'
        with urllib.request.urlopen(url, timeout=30) as r:
            fixture = base64.b64decode(r.read(32768).strip(), validate=True)
        need(hashlib.sha1(b'blob ' + str(len(fixture)).encode() + b'\0' + fixture).hexdigest() == AOSP_FIXTURE_GIT_BLOB,
             'upstream fixture Git blob differs from historical signing fixture')
        with path.open('xb') as f:
            f.write(fixture)
    return path


def run(script, *args, output=None):
    return subprocess.run([sys.executable, '-B', script, *args], check=True, stdout=output)


def assemble(rootless_label, nova_label, key):
    os.umask(0o077)
    need(shutil.disk_usage('/mnt/c').free > 35 * 1024**3, 'insufficient host space for subsequent two-variant offline verification')
    k = WORK / 'kernel' / 'outputs'
    r = WORK / 'recovery'
    reports = D.parent / 'kernel'
    verified = k / 'verified.json'
    rows = json.loads(verified.read_text())
    need(sha(verified) == sha(reports / 'drivers-verified.json'), 'WSL driver report differs from independent readback')
    need(rows['status'] == 'OFFLINE_DUAL_KERNEL_SIGNATURE_KCFI_CRC_PASS_NO_DEVICE_TEST' and rows['release'] == RELEASE and
         set(rows['trust']) == {'rootless', 'nova'} and rows['count_placements'] == 598 and len(rows['stock_unmodified_expected']) == 6,
         'driver ABI/signature verification prerequisite not met')
    recovery_modules = k / 'recovery'
    review = {'all_new_module_signatures_verified': True, 'crc_and_trust_verified_for_rootless_and_nova': True,
              'recovery_display_source_verified': True, 'report': str(verified), 'report_sha256': sha(verified)}
    expected = json.loads((D.parent / 'recovery' / 'packing-baseline.json').read_text())['required_module_baseline_sha256']
    modules = {}
    for location, record in rows['placements'].items():
        if not location.startswith('recovery/'):
            continue
        name = Path(location).name
        need(name in expected and name not in modules and record['old_signed_sha256'] == expected[name] and
             record['signed_by_shared_embedded_certificate'] is True and
             sha(recovery_modules / name) == record['new_signed_sha256'], f'Recovery module not in approved report: {location}')
        modules[name] = {'baseline_sha256': expected[name], 'rebuilt_sha256': record['new_signed_sha256'],
                         'source_revision': '225ffe72c6f3d2a285bb682b33157d9b85daf52b/' + record['source_basis'],
                         'purpose': 'recovery-frozen-display' if name == 'msm_drm.ko' else 'recovery-fastbootd'}
    need(modules.keys() == expected.keys() and len(modules) == 71, 'incomplete Recovery module review')
    staging = WORK / 'integration'
    staging.mkdir()
    need(staging.resolve() == staging and subprocess.check_output(['findmnt', '-T', staging, '-no', 'FSTYPE']).strip() == b'ext4',
         'integration output must be a fresh WSL ext4 directory')
    kernel_dir = staging / 'kernels'
    kernel_dir.mkdir()
    for variant, label in [('rootless', rootless_label), ('nova', nova_label)]:
        source = reports / f'{variant}-{label}-Image'
        proof = reports / f'{variant}-{label}-result.json'
        ob = json.loads(proof.read_text())
        need(ob['sha256'] == sha(source) and ob['release'] == RELEASE and ob['variant'] == variant and
             ob['ksu'] is (variant == 'nova'), f'missing source rebuild for {variant}')
        shutil.copyfile(source, kernel_dir / f'Image-{variant}-OFFLINE')
        shutil.copyfile(proof, kernel_dir / f'{variant}-release-build.json')
    manifest = staging / 'recovery-modules.json'
    manifest.write_text(json.dumps({'baseline_sha256': RECOVERY_BASELINE, 'modules': modules, 'kernel_acceptance': review}, indent=2))
    recovery70 = staging / 'recovery70'
    recovery70.mkdir()
    for name in modules.keys() - {'msm_drm.ko'}:
        os.link(recovery_modules / name, recovery70 / name)
    local_key = key.resolve(strict=True) if key else get_fixture(staging / 'upstream-avb-test-fixture.pem')
    comp = D.parent / 'recovery' / 'components'
    report = staging / 'recovery-pack-report.json'
    with report.open('xb') as log:
        run(D.parent / 'recovery' / 'prepare-recovery.py', '--modules', recovery70, '--recovery-msm-drm', recovery_modules / 'msm_drm.ko',
            '--recovery', comp / 'recovery', '--system-init', comp / 'system-init', '--manifest', manifest,
            '--test-key', local_key, '--write-candidate', output=log)
    img = r / 'recovery-r20-clean-OFFLINE.img'
    rec = json.loads(report.read_text())
    need(rec['signed_candidate_written'] and rec['all_other_members_identical'] and rec['candidate_sha256'] == sha(img), 'Recovery readback failed')
    # build.py reads SHA256SUMS from the same directory, so make an isolated image input.
    rec_dir = staging / 'recovery'
    rec_dir.mkdir()
    inp = rec_dir / img.name
    os.link(img, inp)
    (rec_dir / 'SHA256SUMS').write_text(f'{sha(img)}  {img.name}\n')
    components = staging / 'components.zip'
    run(D / 'rebuild_components.py', ORIG, k / 'android', components)
    output = staging / 'Marble-5.10-to-6.6-Dynamic-Skyward-r20-SOURCE-REBUILT-CANDIDATE.zip'
    run(BASE / 'marble-dynamic-cardzip' / 'build.py', BASE, output, '--kernels', kernel_dir, '--components', components,
        '--recovery', inp, '--release-audit', D / 'audit_release.py', '--release', RELEASE)
    run(D / 'compare_template.py', BASE, '--candidate', output)
    print('STAGED ONLY, no device test or publication:', output, sha(output), flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('rootless_label')
    p.add_argument('nova_label')
    g = p.add_mutually_exclusive_group(required=True)
    g.add_argument('--existing-aosp-test-fixture', type=Path)
    g.add_argument('--fetch-public-aosp-test-fixture', action='store_true')
    v = p.parse_args()
    need(all(label.isascii() and label.isalnum() and len(label) <= 12 for label in (v.rootless_label, v.nova_label)), 'invalid run label')
    assemble(v.rootless_label, v.nova_label, v.existing_aosp_test_fixture)
