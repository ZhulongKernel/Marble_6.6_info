from pathlib import Path
import sys


source = Path(sys.argv[1])


def edit(path, before, after):
    file = source / path
    raw = file.read_bytes()
    newline = b"\r\n" if b"\r\n" in raw else b"\n"
    before, after = (text.encode().replace(b"\n", newline) for text in (before, after))
    assert raw.count(before) == 1, path
    file.write_bytes(raw.replace(before, after, 1))


edit("crates/skyward/Cargo.toml", '[dev-dependencies]\ntempfile = "3.27.0"\n',
     'tempfile = "3.27.0"\n\n[dev-dependencies]\n')
edit("crates/skyward-block/src/loopdev.rs",
     """        let backing = File::open(file).with_context(|| format!("open {}", file.display()))?;
        let control""",
     """        let backing = File::open(file).with_context(|| format!("open {}", file.display()))?;
        attach_file(&backing, offset, length)
            .with_context(|| format!("attach {}", file.display()))
    }

    /// Attach an open file. The loop device keeps its own reference to it.
    pub fn attach_file(backing: &File, offset: u64, length: u64) -> Result<PathBuf> {
        let control""")
edit("crates/skyward-block/src/loopdev.rs",
     'with_context(|| format!("point {} at {}", path.display(), file.display()))',
     'with_context(|| format!("configure loop device {}", path.display()))')
edit("crates/skyward/src/secure.rs", "use std::fs;\n",
     "use std::fs;\nuse std::io::{self, Read, Seek, SeekFrom};\n")
edit("crates/skyward/src/secure.rs",
     """    let device = skyward_block::loopdev::attach(&file, offset, length)?;
""",
     """    let device = if Path::new("/skyward-platform-binder").exists() {
        // A loop over a file on the installed system pins that mount even
        // when no userspace process has the archive open. Keep the payload
        // on recovery's tmpfs so OTA can unmount the source partition.
        let mut source = fs::File::open(&file)?;
        source.seek(SeekFrom::Start(offset))?;
        let mut image = tempfile::tempfile_in("/tmp").context("create APEX backing file in RAM")?;
        let copied = io::copy(&mut source.take(length), &mut image)
            .with_context(|| format!("copy {} to RAM", file.display()))?;
        ensure!(copied == length, "APEX payload is truncated: {}", file.display());
        let device = skyward_block::loopdev::attach_file(&image, 0, length)?;
        let _ = skyward_sys::kmsg(&format!("APEX {name} uses a {length}-byte RAM backing file"));
        device
    } else {
        skyward_block::loopdev::attach(&file, offset, length)?
    };
""")
edit("crates/skyward/src/services.rs",
     """    for s in services.iter().filter(|s| !s.oneshot) {
        let Some(pid) = running(&s.path) else { continue };
        let process = Process::new(pid as i32).with_context(|| format!("open process {pid}"))?;
        for map in process.maps().with_context(|| format!("read the mappings of {}", s.path))? {""",
     """    let mut running: Vec<_> = services.iter().filter(|s| !s.oneshot)
        .filter_map(|s| running(&s.path).map(|pid| (s.path.as_str(), pid)))
        .collect();
    // Marble starts these through init in their proper SELinux domains.
    // They are not in the recovery's list of supervised vendor services.
    if Path::new("/skyward-platform-binder").exists() {
        for service in ["servicemanager", "hwservicemanager"] {
            if let Some(pid) = skyward_sys::prop(&format!("init.svc_debug_pid.{service}"))
                .and_then(|pid| pid.parse::<u32>().ok())
                .filter(|&pid| pid > 1)
            {
                running.push((service, pid));
            }
        }
    }
    for (name, pid) in running {
        let process = Process::new(pid as i32).with_context(|| format!("open {name}, pid {pid}"))?;
        for map in process.maps().with_context(|| format!("read the mappings of {name}"))? {""")
edit("crates/skyward/src/services.rs",
     'format!("read the files {} has open", s.path)', 'format!("read the files {name} has open")')
edit("crates/skyward/src/services.rs",
     'format!("read a file {} has open", s.path)', 'format!("read a file {name} has open")')
