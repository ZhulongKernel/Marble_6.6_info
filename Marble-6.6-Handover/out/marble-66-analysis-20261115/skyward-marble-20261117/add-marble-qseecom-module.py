from pathlib import Path


path = Path('devices/marble.toml')
data = path.read_bytes()
eol = b'\r\n' if b'\r\n' in data else b'\n'
old = b'    "smcinvoke_dlkm",' + eol
new = old + b'    # qseecomd waits for /dev/qseecom before starting the key services.' + eol + b'    "qseecom_dlkm",' + eol
assert data.count(old) == 1
path.write_bytes(data.replace(old, new))
