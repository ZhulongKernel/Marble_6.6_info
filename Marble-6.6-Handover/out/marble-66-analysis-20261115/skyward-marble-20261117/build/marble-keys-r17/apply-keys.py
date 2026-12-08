from pathlib import Path
import sys


def edit(name, before, after):
    file = source / name
    raw = file.read_bytes()
    newline = b"\r\n" if b"\r\n" in raw else b"\n"
    before, after = (text.encode().replace(b"\n", newline) for text in (before, after))
    assert raw.count(before) == 1, name
    file.write_bytes(raw.replace(before, after, 1))


source = Path(sys.argv[1])
edit("devices/marble.toml", """# Refuse to load these modules on anything but the 6.6 kernel they were built
# against: an ABI mismatch here is a silent, fatal module load failure.
kernel_release = "6.6.144-4k-g225ffe72c6f3-dirty"
""", """# The kernel checks each module's vermagic and symbol CRCs on insertion.
kernel_series = "6.6"
""")
edit("devices/marble.toml", """    "spmi-pmic-arb",
    "pinctrl-spmi-gpio",
""", """    "spmi-pmic-arb",
    # The PMIC creates the GPIO provider for Volume Up and the PON parent
    # for the Power and Volume Down input devices.
    "qcom-spmi-pmic",
    "pinctrl-spmi-gpio",
    "qcom-pon",
    "pm8941-pwrkey",
""")
edit("crates/skyward-config/src/lib.rs", """    pub kernel_release: Option<String>,
""", """    pub kernel_release: Option<String>,
    /// When specified, require this kernel major.minor series. Module ABI
    /// validation remains the kernel's responsibility.
    #[serde(default)]
    pub kernel_series: Option<String>,
""")
edit("crates/skyward-config/src/lib.rs",
     "kernel_release: None, sources:", "kernel_release: None, kernel_series: None, sources:")
edit("crates/skyward-config/src/lib.rs",
     "        self.kernel_release.as_deref().is_none_or(|expected| expected == running.trim())",
     """        let running = running.trim();
        self.kernel_release.as_deref().is_none_or(|expected| expected == running)
            && self.kernel_series.as_deref().is_none_or(|series| {
                running.strip_prefix(series)
                    .and_then(|rest| rest.strip_prefix('.'))
                    .and_then(|patch| patch.as_bytes().first())
                    .is_some_and(u8::is_ascii_digit)
            })""")
edit("crates/skyward/src/main.rs", "    if cfg.modules.kernel_release.is_some() {",
     "    if cfg.modules.kernel_release.is_some() || cfg.modules.kernel_series.is_some() {")
edit("crates/skyward-config/tests/marble.rs", """    assert_eq!(cfg.modules.kernel_release.as_deref(), Some("6.6.144-4k-g225ffe72c6f3-dirty"));
    assert!(cfg.modules.supports_kernel("6.6.144-4k-g225ffe72c6f3-dirty\n"));
    assert!(!cfg.modules.supports_kernel("5.10.0"));
    assert!(!cfg.modules.supports_kernel("6.6.144-android15-8-g225ffe72c6f3-4k"));
""".replace('dirty\n"', 'dirty\\n"'), """    assert!(cfg.modules.kernel_release.is_none());
    assert_eq!(cfg.modules.kernel_series.as_deref(), Some("6.6"));
    for release in ["6.6.144-4k-g225ffe72c6f3-dirty", "6.6.144-4k-marble-r1", "6.6.231-next\n"] {
        assert!(cfg.modules.supports_kernel(release));
    }
    for release in ["5.10.0", "6.60.1", "6.6", "6.6.fake"] {
        assert!(!cfg.modules.supports_kernel(release));
    }
""".replace('next\n"', 'next\\n"'))
edit("crates/skyward-config/tests/marble.rs", """    let modules = &cfg.modules.load;
    let pos = |name: &str| modules.iter().position(|m| m == name).expect("module is listed");
""", """    let modules = &cfg.modules.load;
    let pos = |name: &str| modules.iter().position(|m| m == name).expect("module is listed");
    assert!(pos("spmi-pmic-arb") < pos("qcom-spmi-pmic"));
    assert!(pos("qcom-spmi-pmic") < pos("pinctrl-spmi-gpio"));
    assert!(pos("qcom-spmi-pmic") < pos("qcom-pon"));
    assert!(pos("qcom-pon") < pos("pm8941-pwrkey"));
""")
edit("crates/skyward-ui/src/app/input.rs", """    pub fn key(&mut self, key: Key, now: u64) -> Vec<Effect> {
""", """    pub fn key(&mut self, key: Key, now: u64) -> Vec<Effect> {
        // A running install script can read evdev itself for its menu.
        // Leave its keys to it while keeping its output visible.
        if matches!(self.state.install, Install::Scripting { running: true, .. }) && key != Key::Back {
            if !self.display_on {
                self.wake(now);
            }
            self.dismiss_charging(now);
            return Vec::new();
        }
""")
edit("crates/skyward-ui/src/app/install.rs",
     "            Event::Print(line) => {\n",
     """            Event::Print(line) => {
                if self.display_on {
                    self.stir(now);
                } else {
                    self.wake(now);
                }
""")
edit("crates/skyward-ui/src/app/install.rs",
     '        assert_eq!(app.deadline(1000), Some(1000 + TOAST_MS), "it says why");\n',
     '''        assert_eq!(app.deadline(1000), Some(1000 + TOAST_MS), "it says why");
        for key in [Key::VolumeUp, Key::VolumeDown, Key::Power] {
            assert!(app.key(key, 3000).is_empty());
            assert!(app.key_up(key, 3010).is_empty());
        }
        assert!(app.display_on(), "the package's menu stays visible after power");
        assert_eq!(app.screen(), Screen::Installing);
''')
