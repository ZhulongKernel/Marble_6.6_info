from pathlib import Path


config = Path('crates/skyward-pack/src/marble-linker.conf')
data = config.read_text()
entry = 'namespace.default.search.paths += /apex/com.android.runtime/${LIB}\n'
assert data.count(entry) == 1
data = data.replace(entry, '# The APEX top level links libbase/libc++ to the old Recovery system tree.\n')
config.write_text(data)

launcher = Path('crates/skyward-pack/src/marble-launch-service.sh')
data = launcher.read_text()
old = '''export LD_LIBRARY_PATH=/apex/com.android.runtime/lib64/bionic:/apex/com.android.runtime/lib64:/mnt/system/system/lib64:/mnt/system_ext/lib64
printf '<6>skyward-service: using the installed runtime linker for %s\\n' "$1" >&2'''
new = '''echo "<6>skyward-service: using installed libraries for $1" >&2
export LD_LIBRARY_PATH=/apex/com.android.runtime/lib64/bionic:/mnt/system/system/lib64:/mnt/system_ext/lib64'''
assert data.count(old) == 1
launcher.write_text(data.replace(old, new))
