"""Apply the APEX filesystem fix to a new copy of the r22 source."""
from pathlib import Path
import sys

local = Path(__file__).resolve().parent
source = Path(sys.argv[1]) / "crates/skyward/src"


def edit(name, replacements):
    target = source / name
    text = target.read_text()
    for old, new in replacements:
        if text.count(old) != 1:
            raise ValueError(f"Unexpected r22 source in {name}: {old}")
        text = text.replace(old, new)
    target.write_text(text)


edit("main.rs", [
    ('#[cfg(target_os = "android")]\nmod secure;',
     '#[cfg(any(target_os = "android", test))]\nmod apex_fs;\n#[cfg(target_os = "android")]\nmod secure;'),
])
edit("secure.rs", [
    ("use anyhow::{ensure, Context, Result};", "use crate::apex_fs::ApexFs;\nuse anyhow::{ensure, Context, Result};"),
    ("let (offset, length) = image(&file)?;", "let (offset, length, fs) = image(&file, name == RUNTIME_BUNDLE)?;"),
    ('let mounted = if name == RUNTIME_BUNDLE {\n        skyward_block::mount::mount(&device, &at, "ext4", &["ro".into(), "noload".into()])',
     'let mounted = if let Some(fs) = fs {\n        let (filesystem, options) = fs.mount_args();\n        let options = options.iter().map(|&option| option.into()).collect::<Vec<_>>();\n        skyward_block::mount::mount(&device, &at, filesystem, &options)'),
    ("fn image(file: &Path) -> Result<(u64, u64)> {",
     "fn image(file: &Path, probe: bool) -> Result<(u64, u64, Option<ApexFs>)> {"),
    ("let entry = bundle.by_name(BUNDLE_IMAGE)", "let mut entry = bundle.by_name(BUNDLE_IMAGE)"),
    ("    Ok((start, entry.size()))", """    let length = entry.size();
    let fs = if probe {
        Some(ApexFs::detect(&mut entry).with_context(|| format!("detect APEX payload in {}", file.display()))?)
    } else {
        None
    };
    Ok((start, length, fs))"""),
])
(source / "apex_fs.rs").write_bytes((local / "r26-apex-fs.rs").read_bytes().replace(b"\r\n", b"\n"))
