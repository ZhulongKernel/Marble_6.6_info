from pathlib import Path
B = Path(r"<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\skyward-sparse-20261117")
edits = {
 r"crates\skyward-block\src\mount.rs": [
   ('const PARK: &str = "/skyward/park";', 'const PARK: &str = "/metadata/ota/skyward/park";'),
 ],
 r"crates\skyward\src\settings.rs": [
   ('const FOLDER: &str = "/metadata/skyward";', 'const FOLDER: &str = "/metadata/ota/skyward";'),
   ('const FILE: &str = "/metadata/skyward/settings.json";', 'const FILE: &str = "/metadata/ota/skyward/settings.json";'),
   ('const WRITING: &str = "/metadata/skyward/settings.json.new";', 'const WRITING: &str = "/metadata/ota/skyward/settings.json.new";'),
 ],
}
for rel, pairs in edits.items():
    p = B/rel
    s = p.read_text(encoding="utf-8")
    for old, new in pairs:
        n = s.count(old)
        assert n == 1, f"{rel}: {old!r} -> {n}"
        s = s.replace(old, new)
    p.write_text(s, encoding="utf-8")
    print(f"ok {rel}")
