from pathlib import Path


packer = Path('crates/skyward-pack/src/main.rs')
source = packer.read_text()
old = '''    init.push_str(include_str!("marble-runtime.rc"));
    rd.replace(INIT, init.into_bytes())'''
new = '''    init.push_str(include_str!("marble-runtime.rc"));
    rd.replace(INIT, init.into_bytes())?;

    // Init domain transitions can ignore LD_LIBRARY_PATH. Describe the
    // installed service binaries' directories to bionic explicitly.
    const LINKER_CONFIG: &str = "system/etc/ld.config.txt";
    let entry = rd.find(LINKER_CONFIG).context("stock Recovery has no linker configuration")?;
    let defaults = std::str::from_utf8(&entry.data).context("read stock Recovery linker configuration")?;
    let (directories, recovery) = defaults.split_once("[recovery]").context("stock linker configuration has no Recovery section")?;
    let mut config = String::from("dir.skyward_services = /mnt/system/system/bin\\ndir.skyward_services = /mnt/system_ext/bin\\n");
    config.push_str(directories);
    config.push_str("[recovery]");
    config.push_str(recovery);
    config.push_str(include_str!("marble-linker.conf"));
    rd.replace(LINKER_CONFIG, config.into_bytes())'''
assert source.count(old) == 1
packer.write_text(source.replace(old, new))

rc = Path('crates/skyward-pack/src/marble-runtime.rc')
data = rc.read_text()
rc.write_text(''.join(line for line in data.splitlines(keepends=True) if not line.lstrip().startswith('setenv LD_LIBRARY_PATH ')))

Path('crates/skyward-pack/src/marble-linker.conf').write_text('''
[skyward_services]
namespace.default.isolated = false
namespace.default.search.paths = /apex/com.android.runtime/${LIB}/bionic
namespace.default.search.paths += /apex/com.android.runtime/${LIB}
namespace.default.search.paths += /mnt/system/system/${LIB}
namespace.default.search.paths += /mnt/system_ext/${LIB}
''')
