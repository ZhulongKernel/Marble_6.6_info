"""Rebuild the two OS3.0.5.0 imagesets with packaged code on WSL regular files only."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shlex
import shutil
import struct
import subprocess
import sys
import tempfile
from zipfile import ZipFile

WRITES = ('vendor_dlkm', 'vendor', 'dtbo', 'vendor_boot', 'boot', 'recovery', 'vbmeta')
FIXED = ('vbmeta_system', 'system', 'system_ext', 'product', 'odm', 'mi_ext')
CAPS = {'dtbo': 25165824, 'vbmeta': 131072, 'vbmeta_system': 131072}
CODE = ('stage.py', 'recipes.py', 'image_layout.py', 'avbtool.py')
INTEGRATION = Path(__file__).resolve().parents[2]


def sha(path):
    with path.open('rb') as f:
        return hashlib.file_digest(f, 'sha256').hexdigest()


def checked(value, error):
    if not value:
        raise RuntimeError(error)


def check_overwrite(package, stage, source, prior, variant, root, env, options, log_path,
                    *, patch_vendor=False):
    root.mkdir()
    output, state = root / "images", root / "state"
    output.mkdir()
    state.mkdir()
    inputs = {**source, **{part: prior / f"{part}.img" for part in WRITES}}
    mapping = root / "partitions"
    mapping.write_text("".join(f"{name} {CAPS.get(name, path.stat().st_size)} {path}\n"
                               for name, path in inputs.items()))
    cmd = [sys.executable, "-Bu", stage / "stage.py", package, variant, mapping, output, state, *options]
    mode = "overwrite-vendor" if patch_vendor else "overwrite"
    inspect = subprocess.check_output([*cmd, "--inspect"], env=env, text=True).splitlines()
    checked(inspect and inspect[-1] == mode,
            "migrated fixture did not select overwrite")
    with log_path.open("xb") as log:
        subprocess.run([*cmd, "--expect", mode], check=True, env=env,
                       stdout=log, stderr=subprocess.STDOUT)
    writes = ("vendor_dlkm", "vendor_boot", "boot", "recovery")
    if patch_vendor:
        writes = ("vendor_dlkm", "vendor", *writes[1:])
    targets = {name: (int(size), sha256) for name, size, sha256 in
               (row.split() for row in (state / "targets").read_text().splitlines())}
    checked(tuple(targets) == (*writes, "vbmeta"), "unexpected overwrite plan")
    checked((state / "preserve-vbmeta").is_file() and not (state / "avb-disabled").exists(),
            "overwrite did not preserve original vbmeta")
    avb = (state / "avb-results").read_text()
    checked(all(f"{name}:" in avb for name in writes)
            and all(f"{name}:" not in avb for name in ("dtbo", "vbmeta_system")),
            "wrong overwrite AVB verification scope")
    for name, (size, digest) in targets.items():
        image = output / f"{name}.img"
        checked(image.is_file() and not image.is_symlink() and image.stat().st_size == size
                and size == inputs[name].stat().st_size and sha(image) == digest, f"wrong overwrite image: {name}")
    for name in {"vendor", "dtbo"} - set(writes):
        checked(not (output / f"{name}.img").exists(), f"overwrite staged untouched {name}")
    checked(sha(output / "vbmeta.img") == sha(inputs["vbmeta"]), "overwrite changed original vbmeta")
    checked(not any(output.glob("*.tar")) and not (output / "components.zip").exists(),
            "unexpected full tar or nested ZIP in staging")
    sys.path.insert(0, str(stage))
    from image_layout import vendor_parts
    from recipes import raw_cpio, parse_cpio
    _, old_ramdisk, old_dtb, old_table, old_config = vendor_parts(inputs["vendor_boot"].read_bytes())
    _, new_ramdisk, new_dtb, new_table, new_config = vendor_parts((output / "vendor_boot.img").read_bytes())
    checked((old_dtb, old_table[4:], old_config) == (new_dtb, new_table[4:], new_config),
            "overwrite altered vendor_boot DTB, fragment metadata or bootconfig")
    before = parse_cpio(raw_cpio(old_ramdisk))
    after = parse_cpio(raw_cpio(new_ramdisk))
    with ZipFile(package) as archive, (output / "boot.img").open("rb") as image:
        image.seek(4096)
        kernel = archive.read("kernels/" + variant)
        checked(image.read(len(kernel)) == kernel, "overwrite selected wrong boot kernel")
        manifest = json.loads(archive.read("overwrite.json"))
    allowed = set(manifest["prior"]["vendor_boot"])
    changes = {path for path in before.keys() | after.keys() if before.get(path) != after.get(path)}
    checked(before.keys() == after.keys() and changes <= allowed, "overwrite changed unrelated ramdisk content")
    checked(all(hashlib.sha256(after[path][1]).hexdigest() == manifest["vendor_boot"][path]
                for path in allowed), "first-stage UFS modules differ from the release manifest")
    return {"writes": list(writes), "retained_vbmeta": True, "sizes_unchanged": True}


def check_fixes(base, source_vendor, images, package):
    import xml.etree.ElementTree as ET

    dump = base / "erofs-tools/root/usr/bin/dump.erofs"

    def read(image, path):
        return subprocess.check_output([dump, "--cat", "--path=/" + path, image])

    path = "etc/pwr/StandbyFeature.xml"
    before = read(source_vendor, path)
    vendor = images / "vendor.img"
    after = read(vendor, path) if vendor.exists() else before
    config = ET.fromstring(after).find("Configs")
    checked([config.findtext(key).strip() for key in ("DefaultLevel", "PowersaveLevel")] == ["2", "2"],
            "UFS standby levels did not round-trip")
    expected = re.sub(rb"(<(?:Default|Powersave)Level>\s*)[0-6](\s*</(?:Default|Powersave)Level>)",
                      rb"\g<1>2\g<2>", before)
    checked(after == expected, "unrelated StandbyFeature configuration changed")
    module = "lib/modules/msm_drm.ko"
    with ZipFile(package) as archive:
        expected_module = json.loads(archive.read("overwrite.json"))["vendor_dlkm"][module]
    checked(hashlib.sha256(read(images / "vendor_dlkm.img", module)).hexdigest() == expected_module,
            "Sixzone module payload did not round-trip")


def verify(a):
    package, base = a.package.resolve(strict=True), a.base.resolve(strict=True)
    a.output.mkdir()
    os.umask(0o077)
    code = base / 'marble-dynamic-cardzip'
    manifest = json.loads((base / 'stock-full-verification-manifest.json').read_text())
    expected = {part['name']: part['sha256'] for part in manifest['partitions']}
    stock = {name: base / 'stock' / (name + '.img') for name in WRITES + FIXED}
    if a.os2_images:
        manifest = json.loads((INTEGRATION / 'os2-ota-manifest.json').read_text())
        expected = {part['name']: part['sha256'] for part in manifest['partitions']}
        stock = {name: a.os2_images / (name + '.img') for name in WRITES + FIXED}
    for name, path in stock.items():
        checked(path.is_file() and not path.is_symlink(), f'invalid stock {name}')
    phase = subprocess.check_output(['findmnt', '-T', str(a.scratch), '-no', 'FSTYPE'], text=True).strip()
    checked(phase == 'ext4', 'work must be on WSL ext4')
    required = sum(p.stat().st_size for p in stock.values()) + 35 * 1024**3
    checked(shutil.disk_usage('/mnt/c').free > required, 'host disk space below verification safe threshold')
    with tempfile.TemporaryDirectory(dir=a.scratch, prefix='marble-os3050-') as tmp:
        scratch = Path(tmp)
        stage = scratch / 'stage'
        stage.mkdir()
        if a.overwrite_from:
            older = scratch / "older-stage"
            older.mkdir()
            with ZipFile(a.overwrite_from) as archive:
                previous_release = json.loads(archive.read("profile.json")).get("release_revision", "previous")
                checked(re.fullmatch(r"[a-z0-9][a-z0-9-]{0,59}", previous_release), "invalid previous release label")
                for name in CODE:
                    (older / name).write_bytes(archive.read("stage/" + name))
        if a.rollback_to:
            rollback = a.rollback_to.resolve(strict=True)
            rollback_stage = scratch / "rollback-stage"
            rollback_stage.mkdir()
            with ZipFile(rollback) as archive:
                config = json.loads(archive.read("profile.json"))
                checked(config.get("migrated_only") is True, "rollback would permit a new migration")
                for name in CODE:
                    (rollback_stage / name).write_bytes(archive.read("stage/" + name))
        with ZipFile(package) as z:
            checked(z.testzip() is None, 'candidate ZIP CRC failure')
            package_profile = json.loads(z.read('profile.json'))
            current_release = package_profile.get("release_revision", "current")
            checked(re.fullmatch(r"[a-z0-9][a-z0-9-]{0,59}", current_release), "invalid current release label")
            if a.overwrite_from and previous_release == current_release:
                previous_release += "-previous"
            avb_flags = 3 if package_profile.get('disable_avb') is True else 0
            preserves_vbmeta = b'preserve-vbmeta' in z.read('stage/stage.py')
            profile = None
            if a.os2_images:
                profile = json.loads(z.read('profiles/os2-215-marble/profile.json'))
                if 'source' in profile:
                    for name, row in profile['source'].items():
                        checked(expected[name] == row['sha256'], f'OS2 profile fingerprint differs from the OTA: {name}')
            if a.hypert_capture:
                profile = json.loads(z.read('profiles/hypert-os406-marble/profile.json'))
                # Verify test input provenance independently of the installer's
                # selection policy, which no longer pins source modules.
                verified_source = json.loads((INTEGRATION /
                                             'hypert-profile/profile.json').read_text())['source']
                for name, row in verified_source.items():
                    path = a.hypert_capture / (name + '.img')
                    checked(path.is_file() and not path.is_symlink() and
                            path.stat().st_size == row['bytes'] and sha(path) == row['sha256'],
                            f'invalid HyperT capture for {name}')
                    stock[name] = path
                    expected[name] = row['sha256']
            if a.hypert_clean:
                provenance = json.loads((a.hypert_clean / 'verified-source.json').read_text())
                for name, row in provenance.items():
                    path = a.hypert_clean / (name + '.img')
                    checked(path.is_file() and not path.is_symlink() and
                            path.stat().st_size == row['bytes'] and sha(path) == row['sha256'],
                            f'invalid clean HyperT ZIP input: {name}')
                    stock[name] = path
                    expected[name] = row['sha256']
            for name in (*CODE, "standby.py", "compat.py"):
                (stage / name).write_bytes(z.read('stage/' + name))
        # Cache verified stock images once on ext4. EROFS and AVB reread
        # them extensively, and repeated reads over the Windows mount are slow.
        for name, original in stock.items():
            dest = scratch / original.name
            shutil.copyfile(original, dest)
            checked(sha(dest) == expected[name], f'{name}: copy mismatch')
            stock[name] = dest
        if a.disabled_source_fixture:
            checked(avb_flags == 3, 'disabled source fixture requires an AVB-OFF candidate')
            for name in ('vbmeta', 'vbmeta_system'):
                with stock[name].open('r+b') as image:
                    image.seek(120)
                    image.write(struct.pack('>I', 3))
            # Model a repack whose fixed partition no longer fits the old
            # descriptor. Only the WSL scratch copy is shortened.
            with stock['mi_ext'].open('r+b') as image:
                image.truncate(4096)
            for name in ('vbmeta_system', 'mi_ext'):
                expected[name] = sha(stock[name])
        partitions = scratch / 'partitions'
        partitions.write_text(''.join(f'{n} {CAPS.get(n, p.stat().st_size)} {p}\n' for n, p in stock.items()))
        bin_dir = scratch / 'bin'
        bin_dir.mkdir()
        native_mkfs = base / 'erofs-tools/root/usr/bin/mkfs.erofs'
        wrapper = bin_dir / 'mkfs.erofs'
        wrapper.write_text('#!/bin/sh\nexec ' + shlex.quote(str(native_mkfs)) + ' --workers=2 "$@"\n')
        wrapper.chmod(0o700)
        env = dict(os.environ, PATH=str(bin_dir) + ':/usr/bin:/bin', PYTHONDONTWRITEBYTECODE='1')
        env.pop('MARBLE_PYTHON', None)
        summary = {}
        overwrites = {}
        retained_vbmeta = []
        rollback_rounds = {}
        variants = ('rootless',) if a.disabled_source_fixture else ('rootless', 'nova')
        if a.variant:
            checked(a.variant in variants, 'requested variant conflicts with this fixture')
            variants = (a.variant,)
        stage_options = []
        if profile and profile.get('hardware'):
            # Only an offline fixture supplies synthetic device-tree files.
            hardware = scratch / 'device-tree'
            hardware.mkdir()
            for name, value in profile['hardware'].items():
                (hardware / name).write_bytes(bytes.fromhex(value))
            stage_options = ['--hardware-root', str(hardware)]
        if a.rollback_to:
            reject = subprocess.run(
                [sys.executable, "-Bu", rollback_stage / "stage.py", rollback, variants[0],
                 partitions, scratch, scratch, *stage_options, "--inspect"],
                env=env, text=True, capture_output=True,
            )
            checked(reject.returncode != 0 and "requires an eligible migrated Marble slot" in reject.stderr,
                    "5.10 input was not blocked by the rollback preflight")
        for variant in variants:
            with tempfile.TemporaryDirectory(dir=scratch, prefix=variant + '-') as test:
                images, state = Path(test) / 'checked', Path(test) / 'state'
                images.mkdir()
                state.mkdir()
                with (a.output / f'{variant}-stage.log').open('xb') as log:
                    subprocess.run([sys.executable, '-Bu', stage / 'stage.py', package, variant, partitions, images, state, *stage_options],
                                   check=True, env=env, stdout=log, stderr=subprocess.STDOUT)
                avb_log = (state / 'avb-results').read_text()
                disabled_source = a.disabled_source_fixture or a.hypert_capture or a.hypert_clean
                if disabled_source:
                    checked('recovery:' in avb_log and 'vbmeta_system:' not in avb_log,
                            'disabled-source fixture did not use the shortened output chain')
                if profile:
                    log_text = (a.output / f'{variant}-stage.log').read_text()
                    checked(f"ROM compatibility profile: {profile['id']}" in log_text, 'wrong ROM profile selected')
                checked(not (state / 'avb-signing.pem').exists(), 'unexpected ephemeral test-key retention')
                with (images / 'vbmeta.img').open('rb') as root_avb:
                    header = root_avb.read(256)
                preserved = (state / 'preserve-vbmeta').is_file()
                checked(preserved == bool(disabled_source and preserves_vbmeta),
                        'incorrect handling of installed disabled vbmeta')
                if preserved:
                    checked(disabled_source and avb_flags == 3, 'cannot preserve signed source vbmeta')
                    installed = stock['vbmeta'].read_bytes()
                    checked((images / 'vbmeta.img').read_bytes() == installed.ljust(CAPS['vbmeta'], b'\0'),
                            'installed disabled vbmeta changed')
                checked(header[:4] == b'AVB0' and struct.unpack_from('>I', header, 120)[0] == avb_flags and
                        (state / 'avb-disabled').exists() == (avb_flags == 3 and not preserved),
                        'unexpected AVB flags or installer marker')
                rows = (state / 'targets').read_text().splitlines()
                checked(len(rows) == len(WRITES), 'target count mismatch')
                targets = {}
                for row in rows:
                    name, size, digest = row.split()
                    checked(name in WRITES and name not in targets, f'invalid target {name}')
                    path = images / f'{name}.img'
                    checked(path.is_file() and not path.is_symlink() and path.stat().st_size == int(size) and sha(path) == digest,
                            f'{name}: payload readback mismatch')
                    targets[name] = {'bytes': int(size), 'sha256': digest}
                checked(targets['recovery']['sha256'] == package_profile['recovery_sha256'],
                        'staged Skyward differs from the release image')
                check_fixes(base, stock["vendor"], images, package)
                with ZipFile(package) as archive, (images / 'boot.img').open('rb') as boot:
                    kernel_size, = struct.unpack_from('<I', boot.read(4096), 8)
                    kernel = archive.read('kernels/' + variant)
                    checked(kernel_size == len(kernel) and boot.read(kernel_size) == kernel,
                            'release boot image contains the wrong kernel')
                for name in FIXED:
                    link = images / f'{name}.img'
                    checked(link.is_symlink() and link.resolve() == stock[name] and sha(link) == expected[name], f'fixed image differs: {name}')
                if profile:
                    sys.path.insert(0, str(stage))
                    from image_layout import align, vendor_parts
                    with (images / 'dtbo.img').open('rb') as dtbo:
                        size = struct.unpack('>II', dtbo.read(8))[1]
                        dtbo.seek(0)
                        checked(hashlib.sha256(dtbo.read(size)).hexdigest() == profile['trees']['dtbo'], 'wrong DTBO')
                    output_boot = (images / 'vendor_boot.img').read_bytes()
                    checked(hashlib.sha256(vendor_parts(output_boot)[2]).hexdigest() == profile['trees']['dtb'], 'wrong vendor DTB')
                    # The boot ramdisk must remain the HyperT ramdisk.
                    def boot_ramdisk(path):
                        with path.open('rb') as data:
                            header = data.read(4096)
                            kernel, ramdisk = struct.unpack_from('<II', header, 8)
                            data.seek(4096 + align(kernel))
                            return data.read(ramdisk)
                    checked(boot_ramdisk(images / 'boot.img') == boot_ramdisk(stock['boot']), 'source boot ramdisk changed')
                (a.output / f'{variant}-avb.log').write_text(avb_log)
                summary[variant] = targets
                if preserved:
                    retained_vbmeta.append(variant)
                    print('Verified original disabled vbmeta is byte-for-byte preserved', flush=True)
                print(variant, 'full staged and read back offline', flush=True)
                if a.rollback_to:
                    rollback_rounds[variant] = check_overwrite(
                        rollback, rollback_stage, stock, images, variant, Path(test) / "rollback",
                        env, stage_options, a.output / f"{variant}-rollback.log",
                    )
                    print(f"{variant} r29 to r28 rollback passed", flush=True)
                if a.overwrite_from:
                    peer = "nova" if variant == "rootless" else "rootless"
                    prior, prior_state = Path(test) / "prior", Path(test) / "prior-state"
                    prior.mkdir()
                    prior_state.mkdir()
                    with (a.output / f"{previous_release}-{variant}-stage.log").open("xb") as log:
                        subprocess.run([sys.executable, "-Bu", older / "stage.py", a.overwrite_from, variant,
                                        partitions, prior, prior_state, *stage_options], check=True,
                                       env=env, stdout=log, stderr=subprocess.STDOUT)
                    for revision, migrated in ((previous_release, prior), (current_release, images)):
                        key = f"{revision}-{variant}-to-{current_release}-{peer}"
                        roundtrip = Path(test) / key
                        overwrites[key] = check_overwrite(package, stage, stock, migrated, peer, roundtrip,
                                                           env, stage_options, a.output / f"{key}.log",
                                                           patch_vendor=revision == previous_release)
                        check_fixes(base, migrated / "vendor.img", roundtrip / "images", package)
                        print(key, "passed", flush=True)
        with (a.output / 'installer-fixture.log').open('xb') as log:
            fixture_script = a.installer_fixture or code / "verify-installer.py"
            subprocess.run([sys.executable, '-B', fixture_script, package], check=True,
                           env=env, stdout=log, stderr=subprocess.STDOUT)
    (a.output / 'verified.json').write_text(json.dumps({'package_sha256': sha(package), 'images': summary,
                                                       'vbmeta_flags': avb_flags,
                                                       'retained_vbmeta': retained_vbmeta,
                                                       'disabled_source_fixture': a.disabled_source_fixture,
                                                       'rom_profile': profile['id'] if profile else None,
                                                       'clean_hypert_fixture': bool(a.hypert_clean),
                                                       **({"overwrite": overwrites} if a.overwrite_from else {}),
                                                       **({"rollback": rollback_rounds, "rollback_sha256": sha(rollback)}
                                                          if a.rollback_to else {}),
                                                       'device_tested': False}, indent=2) + '\n')


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('base', type=Path)
    p.add_argument('package', type=Path)
    p.add_argument('output', type=Path, help='new evidence directory')
    p.add_argument('--scratch', type=Path, default=Path('/var/tmp'))
    p.add_argument('--installer-fixture', type=Path)
    p.add_argument('--rollback-to', type=Path, help='validate a separate migrated-slot rollback ZIP')
    p.add_argument('--overwrite-from', type=Path, help='repeat from both previous and current staged variants')
    p.add_argument('--variant', choices=('rootless', 'nova'), help='test one variant for a scoped device test')
    fixture = p.add_mutually_exclusive_group()
    fixture.add_argument('--disabled-source-fixture', action='store_true', help='simulate a repack on WSL image copies only')
    fixture.add_argument('--hypert-capture', type=Path, help='verify against captured HyperT patch inputs')
    fixture.add_argument('--os2-images', type=Path, help='verify against all extracted OS2 OTA partitions')
    fixture.add_argument('--hypert-clean', type=Path, help='verify against verified clean HyperT ZIP inputs')
    a = p.parse_args()
    checked(os.geteuid() == 0, 'offline loop-mount test needs WSL root; never run it on the phone')
    verify(a)

