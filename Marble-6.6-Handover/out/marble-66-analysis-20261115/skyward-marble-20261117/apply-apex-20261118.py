#!/usr/bin/env python3
"""Apply the Marble runtime APEX change to the existing ext4 source tree."""
from pathlib import Path
import subprocess

tree = Path("<WSL_HOME>/skyward-src")
assert subprocess.check_output(["findmnt", "-T", str(tree), "-no", "FSTYPE"], text=True).strip() == "ext4"

def replace(text, old, new):
    if text.count(old) != 1:
        raise ValueError(f"expected exactly one match for {old[:100]!r}")
    return text.replace(old, new, 1)

updates = {}
path = tree / "crates/skyward/src/main.rs"
main = path.read_text()
start = main.index("    // Android binaries are dynamically linked against an interpreter like", main.index("fn bring_up("))
end = main.index("    let nodes = skyward_sys::ueventd::apply()?", start)
main = main[:start] + main[end:]
start = main.index("        // The service directory (servicemanager) has to be running before", main.index("fn bring_up("))
end = main.index("        secure::prepare_hardware_directory", start)
main = main[:start] + main[end:]
main = replace(main, '        if !Path::new("/config/usb_gadget").is_dir() {', '        #[cfg(target_os = "android")]\n        if !Path::new("/config/usb_gadget").is_dir() {')
main = replace(main, '    if !told.is_empty() {\n        secure::publish_descriptions(&told)?;', '''    if !told.is_empty() {
        if cfg.device.codename == "marble" {
            setup_binderfs().context("set up binderfs before starting servicemanager")?;
            secure::prepare_runtime()?;
        }
        secure::publish_descriptions(&told, cfg.device.codename == "marble")?;''')
updates[path] = main

path = tree / "crates/skyward/src/secure.rs"
secure = path.read_text()
secure = replace(secure, "    let from = bundle(RUNTIME_BUNDLE)?\n        .map(|at| at.join(BUNDLE_LOADER))\n        .filter(|p| p.is_file())\n        .with_context(|| format!(\"the installed system carries no {RUNTIME_BUNDLE}, which holds the loader its own programs ask for\"))?;", "    let from = prepare_runtime()?;")
secure = replace(secure, '    if loader.exists() {\n        fs::remove_file(loader).with_context(|| format!("take away {}", loader.display()))?;\n    }\n    std::os::unix::fs::symlink(&from, loader).with_context(|| format!("point {} at {}", loader.display(), from.display()))?;', '''    if fs::read_link(loader).ok().as_ref() != Some(&from) {
        if loader.symlink_metadata().is_ok() {
            fs::remove_file(loader).with_context(|| format!("take away {}", loader.display()))?;
        }
        std::os::unix::fs::symlink(&from, loader)
            .with_context(|| format!("point {} at {}", loader.display(), from.display()))?;
    }''')
secure = replace(secure, 'fn bundle(name: &str) -> Result<Option<PathBuf>> {', '''pub fn prepare_runtime() -> Result<PathBuf> {
    let root = bundle(RUNTIME_BUNDLE)?
        .context("the installed system carries no uncompressed com.android.runtime APEX")?;
    let loader = root.join(BUNDLE_LOADER);
    for file in ["bin/linker64", "lib64/bionic/libc.so", "lib64/bionic/libm.so", "lib64/bionic/libdl.so"] {
        ensure!(root.join(file).is_file(), "runtime APEX has no {file}");
    }
    Ok(loader)
}

fn bundle(name: &str) -> Result<Option<PathBuf>> {''')
secure = replace(secure, '''    let device = skyward_block::loopdev::attach(&file, offset, length)?;
    fs::create_dir_all(&at).with_context(|| format!("make {}", at.display()))?;
    skyward_block::mount::mount_ro(&device, &at)?;
    Ok(Some(at))''', '''    fs::create_dir_all(&at).with_context(|| format!("make {}", at.display()))?;
    let device = skyward_block::loopdev::attach(&file, offset, length)?;
    let mounted = if name == RUNTIME_BUNDLE {
        skyward_block::mount::mount(&device, &at, "ext4", &["ro".into(), "noload".into()])
    } else {
        skyward_block::mount::mount_ro(&device, &at).map(|_| ())
    };
    if let Err(error) = mounted {
        if let Err(cleanup) = skyward_block::loopdev::detach(&device) {
            let _ = skyward_sys::kmsg(&format!("detach failed APEX loop {}: {cleanup:#}", device.display()));
        }
        return Err(error).with_context(|| format!("mount installed APEX {}", file.display()));
    }
    skyward_sys::kmsg(&format!("mounted {} read-only at {}", file.display(), at.display()))?;
    Ok(Some(at))''')
secure = replace(secure, 'pub fn publish_descriptions(wanted: &[String]) -> Result<()> {', 'pub fn publish_descriptions(wanted: &[String], start_directory: bool) -> Result<()> {')
secure = replace(secure, '''    let rewritten = say_framework(into)?;
    // The directory''', '''    let rewritten = say_framework(into)?;
    if start_directory && !crate::services::reachable() {
        skyward_sys::set_prop("ctl.start", DIRECTORY_SERVICE).context("start the installed service directory through init")?;
        answering_again(None)?;
        return Ok(());
    }
    // The directory''')
secure = replace(secure, 'crate::services::running(DIRECTORY_PROGRAM)', 'directory_pid()') if secure.count('crate::services::running(DIRECTORY_PROGRAM)') == 1 else secure.replace('crate::services::running(DIRECTORY_PROGRAM)', 'directory_pid()')
secure = replace(secure, 'fn answering_again(was: Option<u32>) -> Result<()> {', '''fn directory_pid() -> Option<u32> {
    skyward_sys::prop("init.svc_debug_pid.servicemanager")
        .and_then(|pid| pid.parse().ok())
        .filter(|pid| *pid != 0)
        .or_else(|| crate::services::running(DIRECTORY_PROGRAM))
}

fn answering_again(was: Option<u32>) -> Result<()> {''')
updates[path] = secure

path = tree / "crates/skyward-block/src/loopdev.rs"
source = path.read_text()
source = replace(source, '    const CONFIGURE: u32 = 0x4C0A;', '    const CONFIGURE: u32 = 0x4C0A;\n    const CLEAR_FD: u32 = 0x4C01;')
source = replace(source, '    /// Where the kernel put the loop device it just handed out:', '''    /// Release a loop device after a failed mount.
    pub fn detach(path: &Path) -> Result<()> {
        let device = File::options().read(true).write(true).open(path)
            .with_context(|| format!("open {}", path.display()))?;
        if unsafe { libc::ioctl(device.as_raw_fd(), CLEAR_FD as libc::Ioctl, 0) } < 0 {
            return Err(std::io::Error::last_os_error())
                .with_context(|| format!("release {}", path.display()));
        }
        Ok(())
    }

    /// Where the kernel put the loop device it just handed out:''')
updates[path] = source

path = tree / "crates/skyward-bootimg/src/ramdisk.rs"
source = replace(path.read_text(), '    /// Add a root-owned regular file, creating missing parent directories.', '''    /// Ensure a root-owned directory exists in the ramdisk.
    pub fn mkdir(&mut self, name: &str) -> Result<()> {
        match self.find(name) {
            Some(entry) if entry.is_dir() => Ok(()),
            Some(_) => bail!("{name} is in the ramdisk and is not a directory"),
            None => self.insert(name, S_IFDIR | 0o755, Vec::new()),
        }
    }

    /// Add a root-owned regular file, creating missing parent directories.''')
updates[path] = source

path = tree / "crates/skyward-pack/src/main.rs"
source = replace(path.read_text(), '            skyward_config::DeviceConfig::load(&config)?;\n            rd.replace', '''            let device = skyward_config::DeviceConfig::load(&config)?;
            if device.device.codename == "marble" {
                add_marble_runtime(&mut rd)?;
            }
            rd.replace''')
source = replace(source, 'fn take_stock_recovery(', '''fn add_marble_runtime(rd: &mut Ramdisk) -> Result<()> {
    const INIT: &str = "system/etc/init/hw/init.rc";
    rd.mkdir("apex/com.android.runtime")?;
    rd.link("system/bin/bootstrap/linker64", "/apex/com.android.runtime/bin/linker64")?;
    let mut init = rd.find(INIT).context("stock Recovery has no init.rc")?.data.clone();
    anyhow::ensure!(
        !String::from_utf8_lossy(&init).lines().any(|line| line.split_whitespace().take(2).eq(["service", "servicemanager"])),
        "stock Recovery already defines servicemanager"
    );
    init.extend_from_slice(include_bytes!("marble-runtime.rc"));
    rd.replace(INIT, init)
}

fn take_stock_recovery(''')
updates[path] = source
rc = tree / "crates/skyward-pack/src/marble-runtime.rc"
assert not rc.exists()
updates[rc] = """

# Started by Skyward after it mounts the stock runtime APEX and publishes VINTF.
service servicemanager /apex/com.android.runtime/bin/linker64 /mnt/system/system/bin/servicemanager
    disabled
    user system
    group system
    seclabel u:r:recovery:s0
    setenv LD_LIBRARY_PATH /apex/com.android.runtime/lib64/bionic:/apex/com.android.runtime/lib64:/mnt/system/system/lib64
    stdio_to_kmsg
"""
for path, contents in updates.items():
    path.write_text(contents)
print(f"Updated {len(updates)} files in {tree}")
