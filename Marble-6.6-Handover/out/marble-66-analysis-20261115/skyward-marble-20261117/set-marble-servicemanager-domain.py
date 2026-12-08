from pathlib import Path


def update(path, old, new):
    source = Path(path)
    data = source.read_bytes()
    old, new = old.encode(), new.encode()
    assert data.count(old) == 1, f"unexpected contents in {source}"
    source.write_bytes(data.replace(old, new))


update(
    'crates/skyward-pack/src/marble-runtime.rc',
    'service servicemanager /apex/com.android.runtime/bin/linker64 /mnt/system/system/bin/servicemanager',
    'service servicemanager /mnt/system/system/bin/servicemanager',
)
update(
    'crates/skyward-pack/src/marble-runtime.rc',
    'seclabel u:r:recovery:s0',
    'seclabel u:r:servicemanager:s0',
)
update(
    'crates/skyward/src/secure.rs',
    '        .or_else(|| crate::services::running(DIRECTORY_PROGRAM))',
    '        .or_else(|| crate::services::running(DIRECTORY_PROGRAM))\n'
    '        .or_else(|| crate::services::running("/mnt/system/system/bin/servicemanager"))',
)
