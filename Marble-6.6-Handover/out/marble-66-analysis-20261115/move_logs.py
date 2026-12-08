from pathlib import Path
p = Path(r"<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\skyward-sparse-20261117\crates\skyward-install\src\lib.rs")
s = p.read_text(encoding="utf-8")
for old, new in [
    ('pub const ENGINE_LOG: &str = "/skyward/run/update_engine.log";',
     'pub const ENGINE_LOG: &str = "/tmp/skyward/run/update_engine.log";'),
    ('pub const SCRIPT_LOG: &str = "/skyward/run/install-script.log";',
     'pub const SCRIPT_LOG: &str = "/tmp/skyward/run/install-script.log";'),
]:
    assert s.count(old) == 1, old
    s = s.replace(old, new)
p.write_text(s, encoding="utf-8")
print("install logs moved")

q = Path(r"<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\skyward-sparse-20261117\crates\skyward-ui\src\pages.rs")
t = q.read_text(encoding="utf-8")
n = t.count("/skyward/run/logs")
t = t.replace("/skyward/run/logs", "/tmp/skyward/run/logs")
q.write_text(t, encoding="utf-8")
print(f"pages.rs: {n} references moved")
