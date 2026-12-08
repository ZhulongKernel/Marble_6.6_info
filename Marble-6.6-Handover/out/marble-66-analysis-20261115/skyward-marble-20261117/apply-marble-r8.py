from pathlib import Path


def edit(path, pairs):
    file = Path(path)
    original = file.read_bytes()
    eol = b'\r\n' if b'\r\n' in original else b'\n'
    source = original.replace(b'\r\n', b'\n').decode()
    for old, new in pairs:
        assert source.count(old) == 1, (path, old)
        source = source.replace(old, new, 1)
    file.write_bytes(source.encode().replace(b'\n', eol))


edit('devices/marble.toml', [
    ('    "spmi-pmic-arb",', '    "spmi-pmic-arb",\n    "pinctrl-spmi-gpio",'),
    ('    # The eUSB2 repeater is an I2C client; its driver does not pull in the bus.',
     '    # The eUSB2 PHY and its I2C repeater need these clocks and regulators.\n'
     '    "gcc-waipio",\n'
     '    "clk-rpmh",\n'
     '    "rpmh-regulator",\n'
     '    # The eUSB2 repeater is an I2C client; its driver does not pull in the bus.'),
])

edit('crates/skyward-pack/src/main.rs', [
    ('    rd.replace(LINKER_CONFIG, config.into_bytes())',
     '    rd.replace(LINKER_CONFIG, config.into_bytes())?;\n'
     '    rd.add("system/etc/skyward-launch-service.sh", 0o644, include_bytes!("marble-launch-service.sh").to_vec())'),
])

edit('crates/skyward-pack/src/marble-runtime.rc', [
    ('service servicemanager /mnt/system/system/bin/servicemanager',
     'service servicemanager /system/bin/sh /system/etc/skyward-launch-service.sh /mnt/system/system/bin/servicemanager'),
    ('service hwservicemanager /mnt/system_ext/bin/hwservicemanager',
     'service hwservicemanager /system/bin/sh /system/etc/skyward-launch-service.sh /mnt/system_ext/bin/hwservicemanager'),
])

Path('crates/skyward-pack/src/marble-launch-service.sh').write_text('''#!/system/bin/sh
# Init applies the service's SELinux domain to the shell first. The shell
# then sets the installed runtime paths and execs in that same domain.
case "$1" in
    /mnt/system/system/bin/servicemanager|/mnt/system_ext/bin/hwservicemanager) ;;
    *) exit 64 ;;
esac

if [ -w /dev/kmsg ]; then
    exec 2>/dev/kmsg
fi
export LD_LIBRARY_PATH=/apex/com.android.runtime/lib64/bionic:/apex/com.android.runtime/lib64:/mnt/system/system/lib64:/mnt/system_ext/lib64
printf '<6>skyward-service: using the installed runtime linker for %s\\n' "$1" >&2
exec /apex/com.android.runtime/bin/linker64 "$@"
''')

edit('crates/skyward/src/secure.rs', [
    ('        let hardware = start_hardware_directory();',
     '        let active = fs::read_to_string("/linkerconfig/ld.config.txt");\n'
     '        let configured = active.as_ref().is_ok_and(|text| text.contains("[skyward_services]"));\n'
     '        skyward_sys::kmsg(&format!("Marble active linker config: readable={}, service paths={configured}", active.is_ok()))?;\n'
     '        let hardware = start_hardware_directory();'),
])

edit('crates/skyward/src/main.rs', [
    ('["init:", "servicemanager", "CANNOT LINK EXECUTABLE", "dwc3", "configfs-gadget", "functionfs", "adbd"]',
     '["init:", "servicemanager", "skyward-service:", "Marble active linker", "CANNOT LINK EXECUTABLE",\n'
     '             "dwc3", "eusb", "hsphy", "994000.i2c", "rpmh-regulator", "spmi-gpio",\n'
     '             "configfs-gadget", "functionfs", "adbd"]'),
])
