from pathlib import Path
B = Path(r"<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\skyward-sparse-20261117")
edits = {
 r"crates\skyward-sys\src\clock.rs": [
   ('pub const MOUNT: &str = "/skyward/persist";', 'pub const MOUNT: &str = "/metadata/ota/skyward/persist";'),
 ],
 r"crates\skyward-block\src\mount.rs": [
   ('pub const PARK: &str = "/skyward/park";', 'pub const PARK: &str = "/metadata/ota/skyward/park";'),
 ],
 r"crates\skyward\src\ui.rs": [
   ('"/skyward/run/logs"', '"/metadata/ota/skyward/run/logs"'),
   ('"/skyward/run/screenshots"', '"/metadata/ota/skyward/run/screenshots"'),
 ],
 r"crates\skyward\src\wlan.rs": [
   ('"/skyward/wlan"', '"/metadata/ota/skyward/wlan"'),
   ('"/skyward/run/supplicant"', '"/metadata/ota/skyward/run/supplicant"'),
 ],
 r"crates\skyward\src\settings.rs": [
   ('pub const FOLDER: &str = "/metadata/skyward";', 'pub const FOLDER: &str = "/metadata/ota/skyward";'),
   ('pub const FILE: &str = "/metadata/skyward/settings.json";', 'pub const FILE: &str = "/metadata/ota/skyward/settings.json";'),
   ('pub const WRITING: &str = "/metadata/skyward/settings.json.new";', 'pub const WRITING: &str = "/metadata/ota/skyward/settings.json.new";'),
 ],
 r"crates\skyward-systems\src\state.rs": [
   ('pub const PATH: &str = "/metadata/skyward/systems.toml";', 'pub const PATH: &str = "/metadata/ota/skyward/systems.toml";'),
 ],
}
for rel, pairs in edits.items():
    p = B/rel
    s = p.read_text(encoding="utf-8")
    for old, new in pairs:
        n = s.count(old)
        if n != 1:
            print(f"  !! {rel}: {old!r} found {n} times, skipped")
            continue
        s = s.replace(old, new)
    p.write_text(s, encoding="utf-8")
    print(f"ok {rel}")
