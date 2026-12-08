from pathlib import Path
import sys
source = Path(sys.argv[1])
path = source / "crates/skyward/src/haptics.rs"
text = path.read_text()
start = text.index("        let hz = resonance")
end = text.index("        };\n        Ok(Haptics", start)
text = text[:start] + "".join("    " + line if line.strip() else line
                              for line in text[start:end].splitlines(keepends=True)) + text[end:]
path.write_text(text)
path = source / "crates/skyward/src/wlan.rs"
text = path.read_text()
old = "        .stderr(Stdio::null())\n        .spawn()"
assert text.count(old) == 1
path.write_text(text.replace(old, "        .stderr(Stdio::inherit())\n        .spawn()"))

