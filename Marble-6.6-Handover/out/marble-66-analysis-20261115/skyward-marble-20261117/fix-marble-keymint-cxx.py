from pathlib import Path


def edit(path, before, after):
    file = Path(path)
    data = file.read_text()
    assert data.count(before) == 1, (path, before)
    file.write_text(data.replace(before, after, 1))


services = 'crates/skyward/src/services.rs'
edit(services, '''const MARBLE_LINKER: &str = "/apex/com.android.runtime/bin/linker64";''',
     '''const MARBLE_LINKER: &str = "/apex/com.android.runtime/bin/linker64";
const MARBLE_KEYMINT: &str = "/vendor/bin/hw/android.hardware.security.keymint-service-qti";
const MARBLE_CXX: &str = "/mnt/system/system/lib64/libc++.so";
const MARBLE_PLATFORM_BINDER: &str = "/mnt/system/system/lib64/libbinder.so";''')
edit(services, '''        "/vendor/bin/hw/android.hardware.security.keymint-service-qti" |
        "/vendor/bin/hw/android.hardware.gatekeeper@1.0-service-qti")''',
     '''        MARBLE_KEYMINT | "/vendor/bin/ssgtzd" |
        "/vendor/bin/hw/android.hardware.gatekeeper@1.0-service-qti")''')
edit(services, '''    if !libraries.is_empty() {
        cmd.env(LIBRARY_PATH, libraries.join(":"));
    }
    for (variable, socket) in handed {''',
     '''    if !libraries.is_empty() {
        cmd.env(LIBRARY_PATH, libraries.join(":"));
    }
    if marble {
        // The installed liblog and dlopened platform libraries need the
        // installed libc++ ABI. KeyMint's AIDL side also uses the platform
        // libbinder in the installed system.
        let mut preload = MARBLE_CXX.to_string();
        if s.path == MARBLE_KEYMINT {
            preload.push(':');
            preload.push_str(MARBLE_PLATFORM_BINDER);
        }
        cmd.env("LD_PRELOAD", preload);
    }
    for (variable, socket) in handed {''')

main = 'crates/skyward/src/main.rs'
edit(main, '''"Marble active linker", "CANNOT LINK EXECUTABLE",''',
     '''"Marble active linker", "CANNOT LINK EXECUTABLE", "cannot locate symbol", "keymint-service-qti", "ssgtzd",''')
