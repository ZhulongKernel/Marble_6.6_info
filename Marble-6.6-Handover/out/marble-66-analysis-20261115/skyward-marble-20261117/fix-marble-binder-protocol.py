from pathlib import Path


def edit(path, before, after):
    file = Path(path)
    data = file.read_text()
    assert data.count(before) == 1, (path, before)
    file.write_text(data.replace(before, after, 1))


edit('crates/skyward-pack/src/main.rs',
     '''                rd.add("skyward-data-readonly", 0o644, Vec::new())?;''',
     '''                rd.add("skyward-data-readonly", 0o644, Vec::new())?;
                rd.add("skyward-platform-binder", 0o644, Vec::new())?;''')

edit('crates/skyward-binder/src/parcel.rs',
     '''const HEADER: i32 = i32::from_be_bytes(*b"RECO");''',
     '''const HEADER: i32 = i32::from_be_bytes(*b"RECO");

fn call_header() -> i32 {
    #[cfg(target_os = "android")]
    {
        static PLATFORM: std::sync::OnceLock<bool> = std::sync::OnceLock::new();
        if *PLATFORM.get_or_init(|| std::path::Path::new("/skyward-platform-binder").exists()) {
            return i32::from_be_bytes(*b"SYST");
        }
    }
    HEADER
}''')
edit('crates/skyward-binder/src/parcel.rs', '        p.i32(HEADER);', '        p.i32(call_header());')

edit('crates/skyward/src/secure.rs',
     '''    fs::create_dir_all(manifest_dir).with_context(|| format!("make {}", manifest_dir.display()))?;
    fs::write(RECOVERY_MANIFEST''',
     '''    fs::create_dir_all(manifest_dir).with_context(|| format!("make {}", manifest_dir.display()))?;
    fs::set_permissions(manifest_dir, std::os::unix::fs::PermissionsExt::from_mode(0o755))
        .with_context(|| format!("open {} to the hardware directory", manifest_dir.display()))?;
    fs::write(RECOVERY_MANIFEST''')
