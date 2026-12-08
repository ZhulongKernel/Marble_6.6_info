from pathlib import Path


path = Path('crates/skyward/src/services.rs')
source = path.read_text()


def replace(before, after):
    global source
    assert source.count(before) == 1, before
    source = source.replace(before, after)


replace('''const LIBRARY_PATH: &str = "LD_LIBRARY_PATH";''', '''const LIBRARY_PATH: &str = "LD_LIBRARY_PATH";
const MARBLE_LINKER: &str = "/apex/com.android.runtime/bin/linker64";

fn uses_marble_linker(path: &str) -> bool {
    matches!(path,
        "/vendor/bin/hw/android.hardware.security.keymint-service-qti" |
        "/vendor/bin/hw/android.hardware.gatekeeper@1.0-service-qti")
        && Path::new("/skyward-data-readonly").exists()
}''')
replace('''    let mut cmd = Command::new(&s.path);
    cmd.args(&s.args).current_dir("/").stdin(Stdio::null()).stdout(Stdio::null()).stderr(Stdio::null());
    let mut libraries = s.libraries.clone();''', '''    let marble = uses_marble_linker(&s.path);
    let mut cmd = if marble {
        let mut loader = Command::new(MARBLE_LINKER);
        loader.arg(&s.path);
        loader
    } else {
        Command::new(&s.path)
    };
    cmd.args(&s.args).current_dir("/").stdin(Stdio::null()).stdout(Stdio::null()).stderr(Stdio::null());
    let mut libraries = s.libraries.clone();
    if marble {
        libraries.retain(|path| path != "/system/lib64");
        libraries.insert(0, "/apex/com.android.runtime/lib64/bionic".to_string());
        libraries.push("/mnt/system/system/lib64".to_string());
        if let Ok(kmsg) = fs::OpenOptions::new().write(true).open("/dev/kmsg") {
            cmd.stderr(Stdio::from(kmsg));
        }
    }''')
replace('''        (fs::read_link(e.path().join("exe")).ok()? == Path::new(path)).then_some(pid)''', '''        let directory = e.path();
        let executable = fs::read_link(directory.join("exe")).ok()?;
        if executable == Path::new(path) {
            return Some(pid);
        }
        if executable != Path::new(MARBLE_LINKER) || !uses_marble_linker(path) {
            return None;
        }
        let argv = fs::read(directory.join("cmdline")).ok()?;
        let mut parts = argv.split(|byte| *byte == 0);
        let first = parts.next()?;
        (first == path.as_bytes() || (first == MARBLE_LINKER.as_bytes() && parts.next()? == path.as_bytes())).then_some(pid)''')
path.write_text(source)
