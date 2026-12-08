"""Load the stock BootControl dependency and use update_engine progress."""
from pathlib import Path
import sys


source = Path(sys.argv[1])


def edit(name, before, after):
    path = source / name
    data = path.read_bytes()
    newline = b"\r\n" if b"\r\n" in data else b"\n"
    before, after = (text.encode().replace(b"\n", newline) for text in (before, after))
    assert data.count(before) == 1, name
    path.write_bytes(data.replace(before, after))


edit("devices/marble.toml", '    "pm8941-pwrkey",\n', '''    "pm8941-pwrkey",
    # Xiaomi's BootControl HAL discovers the UFS boot LUN through scsi_generic.
    "sg",
''')
ota = "crates/skyward-install/src/ota.rs"
edit(ota, "    Partition(String),\n", """    Partition(String),
    /// Progress reported by update_engine while applying the payload.
    Applying(u8),
""")
edit(ota, '''    if line.contains("Will overwrite existing partitions.") {
        return Some(Log::Overwriting);
    }
''', '''    if line.contains("Will overwrite existing partitions.") {
        return Some(Log::Overwriting);
    }
    if let Some((operations, progress)) = line.rsplit_once(", overall progress ")
        && operations.contains(" operations (")
    {
        let percent = progress.trim().strip_suffix('%')?.parse::<u8>().ok()?;
        return (percent <= 100).then_some(Log::Applying(percent));
    }
''')
edit(ota, """    #[test]
    fn error_codes_come_down_to_their_trouble() {
""", """    #[test]
    fn progress_comes_from_the_engine_instead_of_the_zip_read_offset() {
        let line = "[INFO:delta_performer.cc(115)] Completed 2367/4280 operations (55%), 3764371456/6426820150 bytes downloaded (58%), overall progress 56%";
        assert_eq!(log(line), Some(Log::Applying(56)));
        let complete = line.replace("progress 56%", "progress 100%");
        assert_eq!(log(&complete), Some(Log::Applying(100)));
        assert_eq!(log(&line.replace("progress 56%", "progress 255%")), None);
        assert_eq!(log("[INFO] zip reader reached 100%"), None);
    }

    #[test]
    fn error_codes_come_down_to_their_trouble() {
""")
run = "crates/skyward-install/src/run.rs"
edit(run, "fn update_system<S>(ctx: &mut Context, mount: &Mount<S>, update: &Update)",
     "fn update_system<S>(ctx: &mut Context, _mount: &Mount<S>, update: &Update)")
edit(run, "        apply(ctx, mount, update)\n", "        apply(ctx, update)\n")
edit(run, "fn apply<S>(ctx: &Context, mount: &Mount<S>, update: &Update)",
     "fn apply(ctx: &Context, update: &Update)")
edit(run, "    let total = update.payload_size;\n    let mut stage = Stage::Writing { done: 0, total };\n",
     "    let mut applied = 0u8;\n    let mut stage = Stage::Writing { done: 0, total: 100 };\n")
edit(run, "            Ok(Line::Log(Log::Partition(_))) => partitions += 1,\n",
     "            Ok(Line::Log(Log::Partition(_))) => partitions += 1,\n"
     "            Ok(Line::Log(Log::Applying(percent))) => applied = applied.max(percent),\n")
edit(run, "            Stage::Writing { done: mount.served().saturating_sub(update.payload_offset).min(total), total }",
     "            Stage::Writing { done: u64::from(applied), total: 100 }")
edit(run, 'install: /metadata mounted again; OTA result:', 'install: /metadata available; OTA result:')
