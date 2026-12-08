#!/usr/bin/env python3
"""Extract whole boot-v4 kernel payload; do not trust magiskboot split kernel_dtb."""
import hashlib
import json
from pathlib import Path
import struct

HERE=Path(__file__).resolve().parent
boot=HERE.parent.parent/'pixel/boot.img'
out=HERE/'kpm-gcc15-artifacts/donor-complete-Image'
with boot.open('rb') as f:
    header=f.read(4096)
    assert header[:8]==b'ANDROID!'
    size=struct.unpack_from('<I',header,8)[0]
    version=struct.unpack_from('<I',header,40)[0]
    assert version in (3,4), f'Unexpected header version {version}'
    assert size==37263872, f'Donor size drift: {size}'
    f.seek(4096);data=f.read(size)
assert len(data)==size and data[56:60]==b'ARM\x64'
out.write_bytes(data)
out.with_suffix('.extraction.json').write_text(json.dumps({
    'input':'pixel/boot.img','boot_header_version':version,'kernel_offset':4096,
    'kernel_size':size,'sha256':hashlib.sha256(data).hexdigest(),
    'tail64k_sha256':hashlib.sha256(data[-65536:]).hexdigest(),
    'warning':'pixel/kernel is a truncated 34934624-byte magiskboot fixture; never use it for packing or full-Image acceptance'
},indent=2)+'\n')
print(f'Extracted complete donor payload: {size} bytes')
