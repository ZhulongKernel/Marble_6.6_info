from pathlib import Path
B = Path(r"<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\skyward-sparse-20261117")

p = B/"crates"/"skyward-install"/"src"/"lib.rs"
s = p.read_text(encoding="utf-8")
s = s.replace('"/tmp/skyward/run/update_engine.log"', '"/metadata/ota/skyward/run/update_engine.log"')
s = s.replace('"/tmp/skyward/run/install-script.log"', '"/metadata/ota/skyward/run/install-script.log"')
p.write_text(s, encoding="utf-8")
print("install logs -> metadata/ota")

q = B/"crates"/"skyward-ui"/"src"/"pages.rs"
t = q.read_text(encoding="utf-8")
t = t.replace("/tmp/skyward/run/logs", "/metadata/ota/skyward/run/logs")
q.write_text(t, encoding="utf-8")
print("pages.rs -> metadata/ota")
