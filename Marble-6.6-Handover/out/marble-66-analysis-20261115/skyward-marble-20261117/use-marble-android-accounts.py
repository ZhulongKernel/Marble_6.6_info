from pathlib import Path


path = Path('crates/skyward-sys/src/ueventd.rs')
original = path.read_bytes()
eol = b'\r\n' if b'\r\n' in original else b'\n'
data = original.replace(b'\r\n', b'\n').decode()
old = '''    name.strip_prefix("oem_").and_then(|n| n.parse().ok())
}

/// The device-node rules'''
new = '''    if let Some(id) = name.strip_prefix("oem_").and_then(|n| n.parse().ok()) {
        return Some(id);
    }
    #[cfg(target_os = "android")]
    return platform_account(name);
    #[cfg(not(target_os = "android"))]
    None
}

#[cfg(target_os = "android")]
fn platform_account(name: &str) -> Option<u32> {
    use std::{ffi::CString, mem::MaybeUninit, ptr};
    // Android's built-in AIDs (such as inet) may not appear in the phone's
    // vendor files. Bionic supplies them through the normal account APIs.
    let name = CString::new(name).ok()?;
    let mut buffer = [0; 4096];
    let mut entry = MaybeUninit::<libc::group>::uninit();
    let mut found = ptr::null_mut();
    let status = unsafe { libc::getgrnam_r(name.as_ptr(), entry.as_mut_ptr(), buffer.as_mut_ptr(), buffer.len(), &mut found) };
    if status == 0 && !found.is_null() {
        return Some(unsafe { entry.assume_init() }.gr_gid);
    }
    let mut entry = MaybeUninit::<libc::passwd>::uninit();
    let mut found = ptr::null_mut();
    let status = unsafe { libc::getpwnam_r(name.as_ptr(), entry.as_mut_ptr(), buffer.as_mut_ptr(), buffer.len(), &mut found) };
    (status == 0 && !found.is_null()).then(|| unsafe { entry.assume_init() }.pw_uid)
}

/// The device-node rules'''
assert data.count(old) == 1
path.write_bytes(data.replace(old, new).encode().replace(b'\n', eol))
