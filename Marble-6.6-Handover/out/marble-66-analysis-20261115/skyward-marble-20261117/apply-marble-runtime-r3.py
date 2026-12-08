from pathlib import Path


changes = {}


def read(path):
    return changes.get(path) or Path(path).read_text(encoding='utf-8')


def replace(path, before, after):
    source = read(path)
    if source.count(before) != 1:
        raise ValueError(f'unexpected source in {path}: {before[:100]!r}')
    changes[path] = source.replace(before, after)


packer = 'crates/skyward-pack/src/main.rs'
replace(packer, '''    let mut init = rd.find(INIT).context("stock Recovery has no init.rc")?.data.clone();
    anyhow::ensure!(
        !String::from_utf8_lossy(&init).lines().any(|line| line.split_whitespace().take(2).eq(["service", "servicemanager"])),
        "stock Recovery already defines servicemanager"
    );
    init.extend_from_slice(include_bytes!("marble-runtime.rc"));
    rd.replace(INIT, init)''', '''    let entry = rd.find(INIT).context("stock Recovery has no init.rc")?;
    let init = std::str::from_utf8(&entry.data).context("read stock Recovery init.rc")?;
    anyhow::ensure!(
        !init.lines().any(|line| {
            let mut fields = line.split_whitespace();
            fields.next() == Some("service") && matches!(fields.next(), Some("servicemanager" | "hwservicemanager"))
        }),
        "stock Recovery already defines a Binder service directory"
    );
    let usb_default = "    setprop sys.usb.configfs 0\\n";
    anyhow::ensure!(init.matches(usb_default).count() == 1, "unexpected stock USB setup");
    let mut init = init.replacen(usb_default, "    setprop sys.usb.configfs 1\\n    setprop sys.usb.controller a600000.dwc3\\n", 1);
    init.push_str(include_str!("marble-runtime.rc"));
    rd.replace(INIT, init.into_bytes())''')

rc = 'crates/skyward-pack/src/marble-runtime.rc'
replace(rc, '''    group system
    seclabel u:r:servicemanager:s0''', '''    group system readproc
    seclabel u:r:servicemanager:s0
    file /dev/kmsg w''')
changes[rc] = read(rc) + '''
service hwservicemanager /mnt/system_ext/bin/hwservicemanager
    disabled
    user system
    group system readproc
    seclabel u:r:hwservicemanager:s0
    file /dev/kmsg w
    setenv LD_LIBRARY_PATH /apex/com.android.runtime/lib64/bionic:/apex/com.android.runtime/lib64:/mnt/system/system/lib64:/mnt/system_ext/lib64
    stdio_to_kmsg
'''

main = 'crates/skyward/src/main.rs'
source = read(main)
start = source.index('        // A recovery that ended with a function of its own in the port')
end = source.index('        let misc = bcb::misc();', start)
changes[main] = source[:start] + '''        let cfg = DeviceConfig::load(Path::new("/").join(ramdisk::CONFIG))?;
        // Marble's controller appears only after the vendor modules load.
        if cfg.device.codename != "marble" {
''' + ''.join('    ' + line for line in source[start:end].splitlines(keepends=True)) + '        }\n' + source[end:]
replace(main, '''        let cfg = DeviceConfig::load(Path::new("/").join(ramdisk::CONFIG))?;
        skyward_sys::kmsg(&format!(
            "{} {} recovery up''', '''        skyward_sys::kmsg(&format!(
            "{} {} recovery up''')
replace(main, '''            // The USB port was asked for adb before the modules were
            // loaded, so its controller was not there for init to bind
            // the gadget to. Ask again now that the controller exists.
            let _ = skyward_sys::set_prop("sys.usb.ffs.ready", "1");
            match skyward_sys::set_prop("sys.usb.config", "adb") {
                Ok(()) => {}
                Err(e) => skyward_sys::kmsg(&format!("the USB port was not asked for adb again: {e:#}"))?,
            }
''', '''            if cfg.device.codename == "marble" {
                keep_marble_boot_log();
            } else {
                let _ = skyward_sys::set_prop("sys.usb.ffs.ready", "1");
                if let Err(e) = skyward_sys::set_prop("sys.usb.config", "adb") {
                    skyward_sys::kmsg(&format!("the USB port was not asked for adb again: {e:#}"))?;
                }
            }
''')
replace(main, '''    for path in load_modules(cfg, &cfg.modules.load)? {
        skyward_sys::kmsg(&format!("loaded {}", path.display()))?;
    }
''', '''    for path in load_modules(cfg, &cfg.modules.load)? {
        skyward_sys::kmsg(&format!("loaded {}", path.display()))?;
    }
    if cfg.device.codename == "marble" {
        let result = start_marble_usb();
        skyward_sys::kmsg(&format!("Marble USB after controller load: {result:#?}"))?;
    }
''')
replace(main, '''fn info(config: &str) -> Result<()> {''', '''#[cfg(target_os = "android")]
fn start_marble_usb() -> Result<()> {
    let timeout = std::time::Duration::from_secs(5);
    let controller = skyward_sys::prop("sys.usb.controller").context("init set no USB controller")?;
    skyward_sys::wait_file(&Path::new("/sys/class/udc").join(&controller), timeout)?;
    let gadget = Path::new("/config/usb_gadget/g1");
    anyhow::ensure!(gadget.join("functions/ffs.adb").is_dir(), "init did not create the ADB function");
    skyward_sys::usb::switch("adb", timeout)?;
    let binding = std::fs::read_to_string(gadget.join("UDC")).context("read the USB gadget's UDC binding")?;
    anyhow::ensure!(binding.trim() == controller, "USB gadget bound to {:?}, expected {controller}", binding.trim());
    Ok(())
}

#[cfg(target_os = "android")]
fn keep_marble_boot_log() {
    let saved = (|| -> Result<()> {
        let log = skyward_sys::kernel_log()?;
        let mut report = String::new();
        for line in log.lines().filter(|line| {
            ["init:", "servicemanager", "CANNOT LINK EXECUTABLE", "dwc3", "configfs-gadget", "functionfs", "adbd"]
                .iter().any(|needle| line.contains(needle))
        }) {
            report.push_str(line);
            report.push('\\n');
        }
        let path = Path::new(skyward_sys::RUN).join("marble-boot.log");
        std::fs::write(&path, report).with_context(|| format!("write {}", path.display()))
    })();
    if let Err(e) = saved {
        let _ = skyward_sys::kmsg(&format!("Marble boot log could not be saved: {e:#}"));
    }
}

fn info(config: &str) -> Result<()> {''')

secure = 'crates/skyward/src/secure.rs'
replace(secure, '''        skyward_sys::set_prop("ctl.start", DIRECTORY_SERVICE).context("start the installed service directory through init")?;
        answering_again(None)?;''', '''        let labels = Path::new(RECOVERY_LABELS).join("plat_service_contexts");
        let installed = Path::new("/mnt/system/system/etc/selinux/plat_service_contexts");
        fs::copy(installed, &labels).with_context(|| format!("copy {} to {}", installed.display(), labels.display()))?;
        let hardware = start_hardware_directory();
        let aidl = skyward_sys::set_prop("ctl.start", DIRECTORY_SERVICE)
            .context("start the installed service directory through init")
            .and_then(|_| answering_again(None));
        skyward_sys::kmsg(&format!("AIDL directory: {}; HIDL directory: {}",
            directory_state(DIRECTORY_SERVICE), directory_state("hwservicemanager")))?;
        aidl?;
        hardware?;''')
replace(secure, '''fn answering_again(was: Option<u32>) -> Result<()> {''', '''fn directory_state(name: &str) -> String {
    let state = skyward_sys::prop(&format!("init.svc.{name}"));
    let pid = skyward_sys::prop(&format!("{SERVICE_PIDS}{name}"));
    format!("{name} state={state:?} pid={pid:?}")
}

fn start_hardware_directory() -> Result<()> {
    const NAME: &str = "hwservicemanager";
    skyward_sys::set_prop("ctl.start", NAME).context("start the hardware service directory through init")?;
    let until = Instant::now() + REGISTER_TIMEOUT;
    while Instant::now() < until {
        if crate::services::registered_hardware(HARDWARE_DIRECTORY) {
            return Ok(());
        }
        std::thread::sleep(Duration::from_millis(100));
    }
    anyhow::bail!("the hardware service directory did not answer: {}", directory_state(NAME));
}

fn answering_again(was: Option<u32>) -> Result<()> {''')
replace(secure, '''        if now.is_some() && now != was && crate::services::reachable() {''', '''        if (was.is_none() || now.is_some() && now != was) && crate::services::reachable() {''')
replace(secure, '''            anyhow::bail!("the service directory did not come back");''', '''            anyhow::bail!("the service directory did not answer: {}", directory_state(DIRECTORY_SERVICE));''')

replace(packer, '''                add_marble_runtime(&mut rd)?;''', '''                add_marble_runtime(&mut rd)?;
                rd.add("skyward-data-readonly", 0o644, Vec::new())?;''')

data = 'crates/skyward-crypto/src/data.rs'
replace(data, '''fn open(service: &KeyMint) -> Result<Opened> {
    let (entries, mapped) = map(service)?;''', '''fn open(service: &KeyMint, read_only: bool) -> Result<Opened> {
    let (entries, mapped) = map(service, read_only)?;''')
replace(data, '''        let checked = match entry.extras.iter().any(|e| e == "check") {''', '''        let checked = match !read_only && entry.extras.iter().any(|e| e == "check") {''')
replace(data, '''        mount::mount(&mapped, Path::new(MOUNT), &entry.filesystem, &entry.options)?;''', '''        let mut options = entry.options.clone();
        if read_only {
            options.retain(|option| option != "rw" && option != "ro");
            options.push("ro".into());
            let no_replay = match entry.filesystem.as_str() {
                "ext4" => "noload",
                "f2fs" => "norecovery",
                filesystem => anyhow::bail!("no read-only decryption mode for {filesystem}"),
            };
            options.push(no_replay.into());
        }
        mount::mount(&mapped, Path::new(MOUNT), &entry.filesystem, &options)?;''')
replace(data, '''fn map(service: &KeyMint) -> Result<(Vec<Entry>, PathBuf)> {''', '''fn map(service: &KeyMint, read_only: bool) -> Result<(Vec<Entry>, PathBuf)> {''')
replace(data, '''&[target(&device, sectors, &key, &encryption)], false)?;''', '''&[target(&device, sectors, &key, &encryption)], read_only)?;''')
replace(data, '''    map(service).map(|(_, mapped)| mapped)''', '''    anyhow::ensure!(!read_only(), "this Recovery allows read-only Data access");
    map(service, false).map(|(_, mapped)| mapped)''')
replace(data, '''pub fn open_without_credential(service: &KeyMint) -> Result<Opening> {
    let mounted = match mount::is_mount_point(Path::new(MOUNT))? {
        true => None,
        false => Some(open(service)?),''', '''pub fn open_without_credential(service: &KeyMint) -> Result<Opening> {
    let read_only = read_only();
    let mounted = match mount::is_mount_point(Path::new(MOUNT))? {
        true => {
            if read_only {
                let readonly = mount::is_read_only(Path::new(MOUNT)).context("inspect the existing Data mount")?;
                anyhow::ensure!(readonly, "Data is already mounted writable");
            }
            None
        }
        false => Some(open(service, read_only)?),''')
replace(data, '''/// Open the phone's data partition: unwrap the key it is encrypted with,''', '''fn read_only() -> bool {
    Path::new("/skyward-data-readonly").exists()
}

/// Open the phone's data partition: unwrap the key it is encrypted with,''')
replace(data, '''/// phone's table asks for it, and mount it writable, as the phone mounts
/// it. The names''', '''/// phone's table asks for it in writable mode, then mount it. A read-only
/// mount skips the check and disables journal replay. The names''')

mount = 'crates/skyward-block/src/mount.rs'
replace(mount, '''/// What the kernel says of the filesystem that holds `path`.
fn statvfs''', '''/// Whether the filesystem visible at `path` is mounted read-only.
pub fn is_read_only(path: &Path) -> io::Result<bool> {
    Ok(statvfs(path)?.f_flag & libc::ST_RDONLY != 0)
}

/// What the kernel says of the filesystem that holds `path`.
fn statvfs''')

for path, source in changes.items():
    Path(path).write_text(source, encoding='utf-8')
print('\n'.join(changes))
