from pathlib import Path
p = Path(r"<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\skyward-sparse-20261117\devices\marble.toml")
s = p.read_text(encoding="utf-8")
old = '''    "msm_drm",
    # The touchscreen hangs off SPI4, but its driver does not list the SPI
    # controller as a module it needs: a bus is not a symbol dependency, so
    # modules.dep never names spi-msm-geni for goodix_ts. Without the
    # controller the driver loads and probes nothing, and the recovery has no
    # touchscreen at all — which is what happened before this line was added.
    "spi-msm-geni",
    "qts",
    "xiaomi_touch",
    "goodix_ts",
]'''
new = '''    "msm_drm",
    # The touchscreen hangs off SPI4, but its driver does not list the SPI
    # controller as a module it needs: a bus is not a symbol dependency, so
    # modules.dep never names spi-msm-geni for goodix_ts. Without the
    # controller the driver loads and probes nothing, and the recovery has no
    # touchscreen at all — which is what happened before this line was added.
    #
    # The rest follow the order the installed system loads them in
    # (vendor_dlkm's modules.load): spi-msm-geni, then xiaomi_touch, then qts,
    # then goodix_ts and goodix_tee.
    "spi-msm-geni",
    "xiaomi_touch",
    "qts",
    "goodix_ts",
    "goodix_tee",
]'''
assert s.count(old) == 1
s = s.replace(old, new)
p.write_text(s, encoding="utf-8")
print("order aligned with the installed system, goodix_tee added")
