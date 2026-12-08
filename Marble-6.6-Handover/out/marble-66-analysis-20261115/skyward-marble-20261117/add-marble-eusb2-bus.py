from pathlib import Path


path = Path('devices/marble.toml')
source = path.read_bytes()
eol = b'\r\n' if b'\r\n' in source else b'\n'
marker = b'    "repeater",' + eol
assert source.count(marker) == 1
comment = b'    # The eUSB2 repeater is an I2C client; its driver does not pull in the bus.'
path.write_bytes(source.replace(marker, comment + eol + b'    "i2c-msm-geni",' + eol + marker))
