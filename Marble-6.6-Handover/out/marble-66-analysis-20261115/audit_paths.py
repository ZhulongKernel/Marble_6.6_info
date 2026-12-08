from pathlib import Path
import re, subprocess
SRC = Path("<WSL_HOME>/skyward-src/crates")
paths = set()
for f in SRC.rglob("*.rs"):
    try: t = f.read_text(encoding="utf-8", errors="replace")
    except: continue
    # only absolute path string literals under likely system roots
    for m in re.finditer(r'"(/(?:vendor|odm|system|system_ext|product|metadata|data|dev|proc|sys|tmp|config|first_stage_ramdisk)[^"\n]*)"', t):
        paths.add(m.group(1))
# filter to files (with an extension-ish tail) and directory constants
out = sorted(paths)
print(f"total distinct absolute paths: {len(out)}")
for p in out: print(p)