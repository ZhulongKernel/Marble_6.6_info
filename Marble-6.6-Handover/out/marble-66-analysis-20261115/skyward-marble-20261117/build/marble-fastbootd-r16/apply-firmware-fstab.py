from pathlib import Path
import sys

path = Path("crates/skyward-pack/src/main.rs")
source = path.read_text()
before = '    rd.link("system/bin/bootstrap/linker64", "/apex/com.android.runtime/bin/linker64")?;'
assert source.count(before) == 1
after = r'''
    // Fastbootd starts before vendor is mounted. Keep the stock read-only
    // firmware entry with the recovery so this path can resolve the active slot.
    const FSTAB: &str = "system/etc/recovery.fstab";
    let mut fstab = rd.find(FSTAB).context("stock Marble Recovery has no fstab")?.data.clone();
    fstab.extend_from_slice(b"\nFIRMWARE_ENTRY\n");
    rd.replace(FSTAB, fstab)?;
'''.strip("\n").replace("FIRMWARE_ENTRY", sys.argv[1])
path.write_text(source.replace(before, before + "\n" + after, 1))

