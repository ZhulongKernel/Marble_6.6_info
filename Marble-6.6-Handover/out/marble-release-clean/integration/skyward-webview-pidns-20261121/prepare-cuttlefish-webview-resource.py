"""Copy the official product provider resource into a disposable AOSP guest APK."""
from copy import copy
from pathlib import Path
import struct
import sys
from zipfile import ZIP_STORED, ZipFile

original, provider_xml, destination = (Path(arg) for arg in sys.argv[1:])
entry_name = "res/xml/config_webview_packages.xml"
providers = provider_xml.read_bytes()
provider = "com.google.android.webview"
assert provider.encode("utf-16-le") in providers or provider.encode() in providers
with ZipFile(original) as source, ZipFile(destination, "x") as target:
    assert source.namelist().count(entry_name) == 1
    for info in source.infolist():
        item = copy(info)
        if item.compress_type == ZIP_STORED:
            # Android maps uncompressed resources directly from the APK.
            start = target.fp.tell() + 30 + len(item.filename.encode("utf-8")) + len(item.extra)
            pad = -start % 4
            if pad:
                item.extra += struct.pack("<HH", 0xA11E, pad) + bytes(pad)
        content = providers if item.filename == entry_name else source.read(info)
        target.writestr(item, content)

with ZipFile(original) as source, ZipFile(destination) as patched:
    assert patched.testzip() is None and source.namelist() == patched.namelist()
    assert patched.read(entry_name) == providers
    changed = [name for name in source.namelist() if source.read(name) != patched.read(name)]
    assert changed == [entry_name], changed
