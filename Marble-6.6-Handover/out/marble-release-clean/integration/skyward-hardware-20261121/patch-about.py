"""Add the Marble adaptation credit without changing the upstream author."""
from pathlib import Path
import sys

pages = Path(sys.argv[1]) / "crates/skyward-ui/src/pages.rs"
original = pages.read_bytes()
newline = b"\r\n" if b"\r\n" in original else b"\n"
anchor = b"    let summary = widgets::facts(c, t, f, m.dp(490.7), &facts, &tone);"
credit = (
    '    if i.codename == "marble" {\n'
    '        facts.push(Fact { title: l.pick(["本版适配", "本版移植", "Port contributor"]), value: std::hint::black_box("ZeroArch").into(), link: false });\n'
    '    }\n'
).encode().replace(b"\n", newline)
assert original.count(anchor) == 1
assert 'const AUTHOR: &str = "© 2026 Kirk Lin";'.encode() in original
pages.write_bytes(original.replace(anchor, credit + anchor))
