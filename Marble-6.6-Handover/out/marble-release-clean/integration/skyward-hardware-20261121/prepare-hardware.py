from pathlib import Path
import sys

root = Path(sys.argv[1])

def patch(name, *edits):
    path = root / name
    text = path.read_text()
    for old, new in edits:
        if text.count(old) != 1:
            raise ValueError(f"{name}: did not match {old!r}")
        text = text.replace(old, new)
    path.write_text(text)

patch("crates/skyward/src/main.rs", (
    '''    if cfg.device.codename == "marble" {
        let result = start_marble_usb();''',
    '''    if cfg.device.codename == "marble" {
        if cfg.haptics.is_some() {
            match load_modules(cfg, &["qcom-hv-haptics".into()]) {
                Ok(paths) => {
                    for path in paths {
                        skyward_sys::kmsg(&format!("loaded {}", path.display()))?;
                    }
                }
                Err(e) => skyward_sys::kmsg(&format!("Marble haptics driver unavailable: {e:#}"))?,
            }
        }
        let result = start_marble_usb();'''))
patch("crates/skyward-config/src/lib.rs", (
    '''pub struct Haptics {
    /// The driver's number''',
    '''pub struct Haptics {
    /// Prefer the Qualcomm driver's standard constant effect for short pulses.
    #[serde(default)]
    pub constant_pulse: bool,
    /// The driver's number'''))
patch("crates/skyward/src/haptics.rs",
    ('const FF_PERIODIC: u16 = 0x51;', 'const FF_PERIODIC: u16 = 0x51;\nconst FF_CONSTANT: u16 = 0x52;'),
    ('enum Click {', 'enum Click {\n    Constant(u16),'),
    ('''        let (path, dev) = motor()?;
        let hz = resonance(&cfg.resonance)?;''',
     '''        let (path, dev) = motor(cfg.constant_pulse)?;
        let (click, ticks) = if cfg.constant_pulse {
            eprintln!("haptics {}: Qualcomm force-feedback pulses", path.display());
            (Click::Constant(18), Click::Constant(12))
        } else {
        let hz = resonance(&cfg.resonance)?;'''),
    ('''        let ticks = Click::Samples { data: ticks(hz), rate: TICKS_RATE };
        Ok(Haptics''',
     '''        (click, Click::Samples { data: ticks(hz), rate: TICKS_RATE })
        };
        Ok(Haptics'''),
    ('''        play(&mut self.dev, loaded.slot).context("play the click")?;''',
     '''        if let Err(error) = play(&mut self.dev, loaded.slot) {
            let _ = erase(&self.dev, loaded.slot);
            return Err(error).context("play the click");
        }'''),
    ('''fn motor() -> Result<(PathBuf, File)> {
    for (path, dev) in evdev::raw_stream::enumerate() {
        if takes_periodic(&dev) {''',
     '''fn motor(constant_pulse: bool) -> Result<(PathBuf, File)> {
    for (path, dev) in evdev::raw_stream::enumerate() {
        let suitable = if constant_pulse {
            dev.name() == Some("qcom-hv-haptics") &&
                dev.supported_ff().is_some_and(|ff| ff.contains(evdev::FFEffectCode::FF_CONSTANT))
        } else {
            takes_periodic(&dev)
        };
        if suitable {'''),
    ('''    let (len, data) = match click {
        Click::Kept''',
     '''    let (len, data) = match click {
        Click::Constant(ms) => return upload_constant(dev, *ms, share),
        Click::Kept'''),
    ('''    // EVIOCSFF: _IOW('E', 0x80, struct ff_effect)
    let size = std::mem::size_of::<libc::ff_effect>() as u32;
    let request = (1u32 << 30) | (size << 16) | (u32::from(b'E') << 8) | 0x80;
    if unsafe { libc::ioctl(dev.as_raw_fd(), request as _, &mut effect) } < 0 {
        return Err(io::Error::last_os_error().into());
    }
    let length = match click {
        Click::Kept''',
     '''    upload_effect(dev, &mut effect)?;
    let length = match click {
        Click::Constant(ms) => Duration::from_millis(u64::from(*ms)),
        Click::Kept'''),
    ('''/// Start the loaded effect in slot `id`.''',
     '''fn upload_constant(dev: &File, ms: u16, share: f32) -> Result<Loaded> {
    let mut effect = libc::ff_effect {
        type_: FF_CONSTANT,
        id: -1,
        direction: 0,
        trigger: libc::ff_trigger { button: 0, interval: 0 },
        replay: libc::ff_replay { length: ms, delay: 0 },
        u: [0; 4],
    };
    let data = libc::ff_constant_effect {
        level: (share.clamp(0.0, 1.0) * f32::from(i16::MAX)).round() as i16,
        envelope: libc::ff_envelope { attack_length: 0, attack_level: 0, fade_length: 0, fade_level: 0 },
    };
    // The union is zero-initialized, and ff_constant_effect has no padding.
    const _: () = assert!(std::mem::size_of::<libc::ff_constant_effect>() == 10);
    unsafe { effect.u.as_mut_ptr().cast::<libc::ff_constant_effect>().write(data) };
    upload_effect(dev, &mut effect)?;
    Ok(Loaded { slot: effect.id, length: Duration::from_millis(u64::from(ms)) })
}

fn upload_effect(dev: &File, effect: &mut libc::ff_effect) -> io::Result<()> {
    let size = std::mem::size_of::<libc::ff_effect>() as u32;
    let request = (1u32 << 30) | (size << 16) | (u32::from(b'E') << 8) | 0x80;
    if unsafe { libc::ioctl(dev.as_raw_fd(), request as _, effect) } < 0 {
        Err(io::Error::last_os_error())
    } else {
        Ok(())
    }
}

/// Start the loaded effect in slot `id`.'''))
patch("crates/skyward/src/ui.rs",
    ('    fn open() -> Result<Self> {\n        let mut dirs: Vec<PathBuf> = fs::read_dir("/sys/class/backlight")',
     '    fn open(marble: bool) -> Result<Self> {\n        let mut dirs: Vec<PathBuf> = fs::read_dir("/sys/class/backlight")'),
    ('let top = normal_max(read("max_brightness")?)?;',
     'let top = normal_max(read("max_brightness")?, marble)?;'),
    ('fn normal_max(max: u32) -> Result<u32> {', 'fn normal_max(max: u32, marble: bool) -> Result<u32> {\n    ensure!(max > 0, "the backlight reports no usable brightness range");'),
    ('''    let (normal, full) = NORMAL_MAX
        .iter()
        .find(|(normal, _)| node.join(normal).exists())
        .with_context(|| format!("panel {name} gives its normal maximum as none of {NORMAL_MAX:?}"))?;''',
     '''    let Some((normal, full)) = NORMAL_MAX.iter().find(|(normal, _)| node.join(normal).exists()) else {
        ensure!(marble, "panel {name} gives no supported normal maximum");
        let normal = cell("qcom,mdss-brightness-max-level")?;
        let hardware = cell("qcom,mdss-dsi-bl-max-level")?;
        ensure!(normal > 0 && hardware > 0, "panel {name} gives an empty brightness range");
        return Ok(max.min(normal).min(hardware));
    };'''),
    ('match Backlight::open() {', 'match Backlight::open(cfg.device.codename == "marble") {'),
    ('''        if let Some(h) = &mut self.haptics {
            h.click(self.app.state.vibration)?;
        }''',
     '''        if let Some(h) = &mut self.haptics
            && let Err(e) = h.click(self.app.state.vibration)
        {
            let _ = skyward_sys::kmsg(&format!("haptics click failed: {e:#}"));
            self.haptics = None;
        }'''),
    ('''        if let Some(h) = &mut self.haptics {
            h.ticks()?;
        }''',
     '''        if let Some(h) = &mut self.haptics
            && let Err(e) = h.ticks()
        {
            let _ = skyward_sys::kmsg(&format!("haptics ticks failed: {e:#}"));
            self.haptics = None;
        }'''))

