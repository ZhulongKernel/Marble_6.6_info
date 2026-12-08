import re
import sys
from pathlib import Path


def edit(path, before, after):
    file = Path(path)
    data = file.read_text()
    assert data.count(before) == 1, (path, before)
    file.write_text(data.replace(before, after, 1))


stock = Path(sys.argv[1]).read_text()
section = re.search(r'^\[vendor\]\n(.*?)(?=^\[|\Z)', stock, re.MULTILINE | re.DOTALL)
assert section, 'stock vendor namespace not found'
allowed = {'default', 'system', 'vndk'}
lines = ['\n[skyward_vendor]', 'additional.namespaces = system,vndk']
for line in section[1].splitlines():
    match = re.match(r'namespace\.(default|system|vndk)\.(.+?)\s*(\+?=)\s*(.*)', line)
    if not match:
        continue
    namespace, property_name, operator, value = match.groups()
    if property_name == 'links':
        value = ','.join(name.strip() for name in value.split(',') if name.strip() in allowed)
        if not value:
            continue
    if property_name.startswith('link.') and property_name.split('.')[1] not in allowed:
        continue
    if value.startswith('/'):
        value = re.sub(r'(^|:)/system/vendor(?=/|:|$)', r'\1/vendor', value)
        value = re.sub(r'(^|:)/system_ext(?=/|:|$)', r'\1/mnt/system_ext', value)
        value = re.sub(r'(^|:)/system(?=/|:|$)', r'\1/mnt/system/system', value)
        value = re.sub(r'(^|:)/product(?=/|:|$)', r'\1/mnt/product', value)
    if namespace == 'system' and property_name == 'search.paths' and operator == '=':
        value = '/apex/com.android.runtime/${LIB}/bionic:' + value
    lines.append(f'namespace.{namespace}.{property_name} {operator} {value}')
assert any('namespace.default.link.vndk.shared_libs = ' in line for line in lines)
assert any('namespace.vndk.search.paths += /apex/com.android.vndk.v32/' in line for line in lines)
Path('crates/skyward-pack/src/marble-vendor-linker.conf').write_text('\n'.join(lines) + '\n')

packer = 'crates/skyward-pack/src/main.rs'
edit(packer, '''dir.skyward_services = /mnt/system_ext/bin\\n");''',
     '''dir.skyward_services = /mnt/system_ext/bin\\ndir.skyward_vendor = /vendor/bin/hw/\\n");''')
edit(packer, '''    config.push_str(include_str!("marble-linker.conf"));''',
     '''    config.push_str(include_str!("marble-linker.conf"));
    config.push_str(include_str!("marble-vendor-linker.conf"));''')

services = 'crates/skyward/src/services.rs'
edit(services, '''const MARBLE_PLATFORM_BINDER: &str = "/mnt/system/system/lib64/libbinder.so";\n''', '')
edit(services, '''    if !libraries.is_empty() {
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
    }''',
     '''    if marble && s.path.starts_with("/vendor/bin/hw/") {
        // The packed vendor namespace keeps VNDK and system ABI libraries
        // separate, as they are in the installed system.
        cmd.env_remove(LIBRARY_PATH).env_remove("LD_PRELOAD");
    } else {
        if !libraries.is_empty() {
            cmd.env(LIBRARY_PATH, libraries.join(":"));
        }
        if marble {
            cmd.env("LD_PRELOAD", MARBLE_CXX);
        }
    }''')
