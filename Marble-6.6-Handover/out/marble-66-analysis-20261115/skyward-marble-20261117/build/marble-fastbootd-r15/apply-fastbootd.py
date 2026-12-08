from pathlib import Path


def replace_once(path, old, new):
    text = path.read_text()
    if text.count(old) != 1:
        raise SystemExit(f"Unexpected source at {path}: {old[:60]}")
    path.write_text(text.replace(old, new, 1))


config = Path("crates/skyward-config/src/lib.rs")
# Shared by the packer and the recovery service.
replace_once(
    config,
    "pub mod ramdisk {",
    '''pub mod ramdisk {
    /// Ramdisk-only modules for the Marble Fastbootd boot path.
    pub const MARBLE_FASTBOOT_MODULES: &str = "lib/skyward-fastboot/modules";
''',
)

main = Path("crates/skyward/src/main.rs")
replace_once(
    main,
    '''fn load_modules(cfg: &DeviceConfig, names: &[String]) -> Result<Vec<PathBuf>> {
    if cfg.modules.kernel_release.is_some() {''',
    '''fn load_modules(cfg: &DeviceConfig, names: &[String]) -> Result<Vec<PathBuf>> {
    let dirs = cfg.modules.sources.iter().map(|s| skyward_modules::source_dir(s)).collect::<Result<Vec<_>>>()?;
    load_configured_modules(cfg, &dirs, names)
}

fn load_configured_modules(cfg: &DeviceConfig, dirs: &[PathBuf], names: &[String]) -> Result<Vec<PathBuf>> {
    if cfg.modules.kernel_release.is_some() {''',
)
replace_once(
    main,
    '''    let dirs = cfg.modules.sources.iter().map(|s| skyward_modules::source_dir(s)).collect::<Result<Vec<_>>>()?;
    skyward_modules::load(&dirs, names)
}''',
    '''    skyward_modules::load(dirs, names)
}''',
)
replace_once(
    main,
    '''            if !matches!(request.work, bcb::Work::Fastboot | bcb::Work::WipeAb { .. } | bcb::Work::UnshareBlocks) {''',
    '''            if cfg.device.codename == "marble" && request.work == bcb::Work::Fastboot {
                prepare_marble_fastboot(&cfg)?;
            } else if !matches!(request.work, bcb::Work::Fastboot | bcb::Work::WipeAb { .. } | bcb::Work::UnshareBlocks) {''',
)
replace_once(
    main,
    '''#[cfg(target_os = "android")]
fn start_marble_usb() -> Result<()> {
    let timeout = std::time::Duration::from_secs(5);''',
    '''#[cfg(target_os = "android")]
fn prepare_marble_fastboot(cfg: &DeviceConfig) -> Result<()> {
    let dir = Path::new("/").join(ramdisk::MARBLE_FASTBOOT_MODULES);
    let load = std::fs::read_to_string(dir.join("modules.load")).context("read Marble Fastbootd module list")?;
    let names: Vec<_> = load.lines().filter(|line| !line.is_empty()).map(str::to_owned).collect();
    anyhow::ensure!(!names.is_empty(), "Marble Fastbootd module list is empty");

    // Fastbootd needs the display and USB before the UI can hand it the
    // gadget. Take the drivers from the ramdisk and leave super unmapped.
    std::fs::write(FIRMWARE_FALLBACK, "1").with_context(|| format!("write 1 to {FIRMWARE_FALLBACK}"))?;
    if let Some(firmware) = &cfg.firmware {
        mount_firmware(&firmware.partition)?;
    }
    for path in load_configured_modules(cfg, &[dir], &names)? {
        skyward_sys::kmsg(&format!("Marble Fastbootd loaded {}", path.display()))?;
    }
    skyward_sys::ueventd::apply()?;
    let timeout = std::time::Duration::from_secs(5);
    skyward_sys::wait_file(Path::new("/dev/dri/card0"), timeout).context("wait for the Marble Fastbootd display")?;
    wait_marble_udc(timeout)?;
    anyhow::ensure!(
        Path::new("/config/usb_gadget/g1/functions/ffs.fastboot").is_dir(),
        "init did not create the Fastboot function"
    );
    skyward_sys::kmsg("Marble Fastbootd display and USB controller are ready")
}

#[cfg(target_os = "android")]
fn wait_marble_udc(timeout: std::time::Duration) -> Result<String> {''',
)
replace_once(
    main,
    '''    skyward_sys::wait_file(&udc, timeout)?;
    let gadget = Path::new("/config/usb_gadget/g1");''',
    '''    skyward_sys::wait_file(&udc, timeout)?;
    Ok(controller)
}

#[cfg(target_os = "android")]
fn start_marble_usb() -> Result<()> {
    let timeout = std::time::Duration::from_secs(5);
    let controller = wait_marble_udc(timeout)?;
    let gadget = Path::new("/config/usb_gadget/g1");''',
)

packer = Path("crates/skyward-pack/src/main.rs")
replace_once(
    packer,
    '''        diag: bool,
        #[arg(long)]
        out: PathBuf,''',
    '''        diag: bool,
        /// Marble's staged Fastbootd drivers, dependencies and load list.
        #[arg(long)]
        marble_fastboot_modules: Option<PathBuf>,
        #[arg(long)]
        out: PathBuf,''',
)
replace_once(
    packer,
    "Cmd::Recovery { stock, binary, system_init, config, font, mono, mono_license, diag, out }",
    "Cmd::Recovery { stock, binary, system_init, config, font, mono, mono_license, diag, marble_fastboot_modules, out }",
)
replace_once(
    packer,
    '''            if device.device.codename == "marble" {
                add_marble_runtime(&mut rd)?;''',
    '''            if let Some(modules) = &marble_fastboot_modules {
                ensure!(device.device.codename == "marble", "Marble Fastbootd modules are only for Marble");
                add_marble_fastboot_modules(&mut rd, modules)?;
            }
            if device.device.codename == "marble" {
                add_marble_runtime(&mut rd)?;''',
)
replace_once(
    packer,
    '''fn add_marble_runtime(rd: &mut Ramdisk) -> Result<()> {''',
    '''fn add_marble_fastboot_modules(rd: &mut Ramdisk, directory: &Path) -> Result<()> {
    for name in ["modules.load", "modules.dep", "msm_drm.ko", "dwc3-msm.ko"] {
        ensure!(directory.join(name).is_file(), "Marble Fastbootd modules lack {name}");
    }
    let mut files = std::fs::read_dir(directory)?.collect::<std::io::Result<Vec<_>>>()?;
    files.sort_by_key(|entry| entry.file_name());
    for entry in files {
        ensure!(entry.file_type()?.is_file(), "not a regular file: {}", entry.path().display());
        let name = entry.file_name();
        let name = name.to_str().context("invalid Fastbootd module filename")?;
        ensure!(name.ends_with(".ko") || matches!(name, "modules.load" | "modules.dep" | "modules.options"),
                "unexpected Fastbootd module file {name}");
        rd.add(&format!("{}/{name}", paths::MARBLE_FASTBOOT_MODULES), 0o644, std::fs::read(entry.path())?)?;
    }
    Ok(())
}

fn add_marble_runtime(rd: &mut Ramdisk) -> Result<()> {''',
)
replace_once(
    packer,
    '''    init.push_str(include_str!("marble-runtime.rc"));''',
    '''    // The daemon's linker and FunctionFS errors should remain visible in
    // the kernel ring even when the Android log service is unavailable.
    let fastboot = "    seclabel u:r:fastbootd:s0\\n";
    ensure!(init.matches(fastboot).count() == 1, "unexpected stock Fastbootd service");
    init = init.replacen(fastboot, &format!("{fastboot}    stdio_to_kmsg\\n"), 1);
    init.push_str(include_str!("marble-runtime.rc"));''',
)

