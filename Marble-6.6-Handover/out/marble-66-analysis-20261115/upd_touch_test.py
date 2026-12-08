from pathlib import Path
p = Path(r"<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\skyward-sparse-20261117\crates\skyward-config\tests\marble.rs")
s = p.read_text(encoding="utf-8")
old = """    assert_eq!(
        cfg.touch.writes.first().expect("marble names a touch write").path,
        "/sys/class/touch/touch_dev/enable_touch_raw"
    );"""
new = """    // marble names no touch write: its goodix controller reports positions
    // itself, and xiaomi_touch.ko has no enable_touch_raw to write to. A
    // named write that the phone does not have would fail the touchscreen's
    // setup, which is how a recovery that had lit its screen lost touch.
    assert!(cfg.touch.writes.is_empty(), "marble writes nothing to its touchscreen");"""
assert s.count(old) == 1
s = s.replace(old, new)
p.write_text(s, encoding="utf-8")
print("test updated")
