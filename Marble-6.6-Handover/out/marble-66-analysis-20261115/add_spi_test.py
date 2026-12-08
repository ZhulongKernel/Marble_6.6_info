from pathlib import Path
p = Path(r"<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\skyward-sparse-20261117\crates\skyward-config\tests\marble.rs")
s = p.read_text(encoding="utf-8")
old = """    assert!(modules.iter().any(|m| m == "msm_drm"));
    assert!(modules.iter().any(|m| m == "goodix_ts"));"""
new = """    assert!(modules.iter().any(|m| m == "msm_drm"));
    assert!(modules.iter().any(|m| m == "goodix_ts"));
    // The touchscreen is on SPI4, and its driver does not list the SPI
    // controller: a bus is not a symbol dependency, so modules.dep never
    // names spi-msm-geni for goodix_ts. Loaded without it, the driver probes
    // nothing and the recovery has no touchscreen.
    assert!(pos("spi-msm-geni") < pos("goodix_ts"), "the SPI controller comes before the touchscreen");"""
assert s.count(old) == 1
s = s.replace(old, new)
p.write_text(s, encoding="utf-8")
print("test added")
