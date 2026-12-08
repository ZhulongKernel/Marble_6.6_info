from pathlib import Path


path = Path('crates/skyward/src/main.rs')
source = path.read_text()
old = '''    skyward_sys::wait_file(&Path::new("/sys/class/udc").join(&controller), timeout)?;
    let gadget = Path::new("/config/usb_gadget/g1");'''
new = '''    let udc = Path::new("/sys/class/udc").join(&controller);
    if !udc.exists() {
        // Stock init asks for peripheral mode before the modular PHY can
        // finish probing. Repeat that request once the mode node exists.
        let platform = skyward_sys::prop("ro.boot.usb.dwc3_msm").unwrap_or_else(|| "a600000.ssusb".into());
        let mode = Path::new("/sys/bus/platform/devices").join(platform).join("mode");
        skyward_sys::wait_file(&mode, timeout).context("wait for the Qualcomm USB role switch")?;
        if !udc.exists() {
            std::fs::write(&mode, "idle").context("take the USB controller out of its early boot role")?;
            std::fs::write(&mode, "peripheral").context("switch the USB controller to peripheral mode")?;
        }
    }
    skyward_sys::wait_file(&udc, timeout)?;
    let gadget = Path::new("/config/usb_gadget/g1");'''
assert source.count(old) == 1
path.write_text(source.replace(old, new))
