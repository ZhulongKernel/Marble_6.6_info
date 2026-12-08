"""Apply the r19 log changes to the r18 source tree."""
from pathlib import Path
import shutil
import sys


source = Path(sys.argv[1])


def edit(name, before, after):
    file = source / name
    data = file.read_bytes()
    newline = b"\r\n" if b"\r\n" in data else b"\n"
    before, after = (text.encode().replace(b"\n", newline) for text in (before, after))
    assert data.count(before) == 1, name
    file.write_bytes(data.replace(before, after, 1))


syslib = "crates/skyward-sys/src/lib.rs"
file = source / syslib
text = file.read_text()
start = text.index("/// Where the recovery service keeps the lines")
end = text.index("/// Whether the recovery service runs again", start)
edit(syslib, text[start:end], """/// Where checkpoints of the Recovery log are saved.
pub const LOG: &str = "/metadata/ota/skyward/run/recovery.log";

/// The active recovery log is on a tmpfs and never pins /metadata.
pub const LIVE_LOG: &str = "/tmp/skyward-recovery.log";

#[derive(Default)]
struct LogFiles {
    live: Option<File>,
    diagnostics: Vec<PathBuf>,
    paused: usize,
}

static LOG_FILES: OnceLock<Mutex<LogFiles>> = OnceLock::new();
static RUNS_AGAIN: OnceLock<bool> = OnceLock::new();

fn log_files() -> &'static Mutex<LogFiles> {
    LOG_FILES.get_or_init(|| Mutex::new(LogFiles::default()))
}

/// Append to the RAM log, including lines an earlier recovery process
/// already wrote during this boot.
pub fn keep_log(path: &Path) -> Result<()> {
    let mut logs = log_files().lock().expect("nothing panics while writing the log");
    let again = path.exists();
    let file = OpenOptions::new().create(true).read(true).append(true)
        .mode(0o600).open(path).with_context(|| format!("open {}", path.display()))?;
    RUNS_AGAIN.set(again).map_err(|_| anyhow!("the log is kept in a file already"))?;
    logs.live = Some(file);
    Ok(())
}

/// A diagnostic build may still keep an immediate on-disk copy. Open it
/// for each write, so a log can never hold a persistent mount open.
pub fn keep_log_also(path: &Path) -> Result<()> {
    let mut logs = log_files().lock().expect("nothing panics while writing the log");
    drop(OpenOptions::new().create(true).append(true).open(path)
        .with_context(|| format!("open {}", path.display()))?);
    logs.diagnostics.push(path.to_owned());
    Ok(())
}

/// Pause writes to diagnostic destinations until update_engine has returned
/// /metadata. Taking the same lock as the writer waits for its file to close.
pub fn pause_disk_logs() -> DiskLogPause {
    log_files().lock().expect("nothing panics while writing the log").paused += 1;
    DiskLogPause(())
}

#[must_use = "keep diagnostic logging paused for the entire OTA"]
pub struct DiskLogPause(());

impl Drop for DiskLogPause {
    fn drop(&mut self) {
        log_files().lock().expect("nothing panics while writing the log").paused -= 1;
    }
}

/// Read a consistent snapshot without depending on the tmpfs path still
/// existing. Some third-party install scripts clear files under /tmp.
pub fn recovery_log() -> Result<Vec<u8>> {
    let logs = log_files().lock().expect("nothing panics while writing the log");
    let Some(file) = &logs.live else {
        return Ok(std::fs::read(LOG)?);
    };
    let mut bytes = vec![0; file.metadata()?.len().try_into()?];
    file.read_exact_at(&mut bytes, 0)?;
    Ok(bytes)
}

impl LogFiles {
    fn append(&mut self, text: &str) -> Result<()> {
        if let Some(file) = &mut self.live {
            file.write_all(text.as_bytes()).context("write the Recovery RAM log")?;
        }
        if self.paused == 0 {
            for path in &self.diagnostics {
                // An optional diagnostic log may sit on read-only storage
                // after an update. Keep the RAM and kernel logs usable.
                let _ = OpenOptions::new().append(true).open(path)
                    .and_then(|mut file| file.write_all(text.as_bytes()));
            }
        }
        Ok(())
    }
}

""")
edit(syslib, "use std::path::Path;\n",
     "use std::os::unix::fs::{FileExt, OpenOptionsExt};\nuse std::path::{Path, PathBuf};\n")
edit(syslib, """    let kept = {
        let mut files = kept().lock().expect("nothing panics while writing the log");
        let mut failed = Ok(());
        for file in files.iter_mut() {
            if let Err(e) = since_boot().and_then(|at| writeln!(file, "[{:>12.6}] {text}", at.as_secs_f64()).with_context(|| format!("write {LOG}"))) {
                failed = Err(e);
            }
        }
        failed
    };
""", """    let kept = since_boot().and_then(|at| {
        log_files().lock().expect("nothing panics while writing the log")
            .append(&format!("[{:>12.6}] {text}\\n", at.as_secs_f64()))
    });
""")

main = "crates/skyward/src/main.rs"
edit(main, """    use std::os::unix::fs::PermissionsExt;
    // Keep the log somewhere that outlives the ramdisk before anything else
    // runs: a recovery that ends before it can say why is a phone with a dark
    // screen and nothing to read, which is what happened here twice. This
    // path writes to the metadata partition, which is mounted by the kernel's
    // own fstab read, so it does not depend on any of the setup below.
    //
    // Off unless /skyward-diag is in the ramdisk, so an ordinary build
    // behaves as it always has.
""", """    use std::os::unix::fs::PermissionsExt;
    skyward_sys::keep_log(Path::new(skyward_sys::LIVE_LOG))?;
    // An optional diagnostic image may also persist early startup lines.
""")
edit(main, "        skyward_sys::keep_log(Path::new(skyward_sys::LOG))?;\n", "")
edit(main, """            let root = Path::new("/");
            ui::run(&cfg, &programs,""", """            skyward_install::save_run_logs_best_effort();
            let root = Path::new("/");
            ui::run(&cfg, &programs,""")
edit("crates/skyward/src/ui.rs", '''        save("recovery.log", &fs::read(skyward_sys::LOG).with_context(|| format!("read {}", skyward_sys::LOG))?)?;
        for (name, path) in [("update_engine.log", skyward_install::ENGINE_LOG), ("install-script.log", skyward_install::SCRIPT_LOG)] {
            match fs::read(path) {
''', '''        save("recovery.log", &skyward_sys::recovery_log()?)?;
        for (name, log) in [
            ("update_engine.log", skyward_install::engine_log()),
            ("install-script.log", fs::read(skyward_install::SCRIPT_LOG)),
        ] {
            match log {
''')
edit("crates/skyward/src/ui.rs", '                Err(e) => return Err(e).with_context(|| format!("read {path}")),\n        }'.replace('        }','            }'),
     '                Err(e) => return Err(e).with_context(|| format!("read {name}")),\n            }')

install = "crates/skyward-install/src/lib.rs"
edit(install, "pub mod keep;\n", "pub mod keep;\n#[cfg(any(target_os = \"android\", test))]\nmod logs;\n")
edit(install, "pub use image::{ImageKind, Ramdisk};\n",
     "pub use image::{ImageKind, Ramdisk};\n#[cfg(target_os = \"android\")]\npub use logs::{engine_log, save_run_logs_best_effort};\n")
cargo = "crates/skyward-install/Cargo.toml"
edit(cargo, 'x509-cert = "0.2.5"', 'tempfile = "3.27.0"\nx509-cert = "0.2.5"')
edit(cargo, 'skyward-bootimg = { path = "../skyward-bootimg" }\ntempfile = "3.27.0"\n',
     'skyward-bootimg = { path = "../skyward-bootimg" }\n')
shutil.copyfile(Path(__file__).with_name("logs.rs"), source / "crates/skyward-install/src/logs.rs")
shutil.copyfile(Path(__file__).with_name("test-metadata-logging.rs"), source / "crates/skyward/tests/metadata_logging.rs")

run = "crates/skyward-install/src/run.rs"
edit(run, "Refusal, Stage, ENGINE_LOG, SCRIPT_LOG", "Refusal, Stage, SCRIPT_LOG")
edit(run, """    let metadata = Path::new(METADATA);
    if skyward_block::mount::is_mount_point(metadata)? {
        skyward_block::mount::umount(metadata)?;
    }
    let code = apply(ctx, mount, update);
    if let Err(e) = remount_metadata() {
        let _ = kmsg(&format!("install: /metadata not mounted again: {e:#}"));
    }
""", """    let disk_logs = skyward_sys::pause_disk_logs();
    let metadata = Path::new(METADATA);
    let code = (|| {
        if skyward_block::mount::is_mount_point(metadata)? {
            skyward_block::mount::umount(metadata)?;
        }
        let _ = kmsg("install: /metadata released to update_engine");
        apply(ctx, mount, update)
    })();
    match remount_metadata() {
        Ok(()) => {
            let _ = kmsg(&format!("install: /metadata mounted again; OTA result: {code:?}"));
            crate::save_run_logs_best_effort();
        }
        Err(e) => {
            let _ = kmsg(&format!("install: /metadata not mounted again; logs retained in RAM: {e:#}"));
        }
    }
    drop(disk_logs);
""")
edit(run, """    let mut child = command.spawn().with_context(|| format!("start {}", ota::PROGRAM))?;
    drop(status_write);
    let stderr = child.stderr.take().expect("stderr is piped");
    let mut log = File::create(ENGINE_LOG).with_context(|| format!("create {ENGINE_LOG}"))?;
""", """    let mut log = crate::logs::new_engine_log()?;
    let mut child = command.spawn().with_context(|| format!("start {}", ota::PROGRAM))?;
    drop(status_write);
    let stderr = child.stderr.take().expect("stderr is piped");
""")
