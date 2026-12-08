from pathlib import Path
import re
SRC = Path("<WSL_HOME>/skyward-src/crates")
# Only const/pub const declarations whose value is an absolute path
found = {}
for f in SRC.rglob("*.rs"):
    try: t = f.read_text(encoding="utf-8", errors="replace")
    except: continue
    for line in t.splitlines():
        m = re.match(r'\s*(?:pub )?const ([A-Z_0-9]+):\s*&(?:\'static )?str\s*=\s*"(/[^"]*)"', line)
        if m:
            found.setdefault(f.relative_to(SRC).as_posix(), []).append((m.group(1), m.group(2)))
for f in sorted(found):
    print(f"--- {f}")
    for n, v in found[f]:
        print(f"    {n} = {v}")