"""Read compressed ELF64 sections without rewriting signed bytes."""
import struct
import zlib


def unpack_sections(data):
    if len(data) < 64 or data[:6] != b'\x7fELF\x02\x01':
        raise ValueError('expected ELF64 little-endian object')
    shoff = struct.unpack_from('<Q', data, 40)[0]
    entry, count, ix = struct.unpack_from('<HHH', data, 58)
    if entry != 64 or not 0 < ix < count or shoff + entry * count > len(data):
        raise ValueError('invalid ELF section table')
    st, sz = struct.unpack_from('<QQ', data, shoff + entry * ix + 24)
    names = data[st:st + sz]
    for i in range(count):
        off = shoff + entry * i
        name, _, flags, _, pos, n = struct.unpack_from('<IIQQQQ', data, off)
        name = names[name:].split(b'\0', 1)[0].decode('ascii')
        if name.startswith('.zdebug_') and not flags & 0x800:
            if n < 12 or pos + n > len(data) or data[pos:pos + 4] != b'ZLIB':
                raise ValueError(f'{name}: invalid GNU compressed section')
            expanded = int.from_bytes(data[pos + 4:pos + 12], 'big')
            if not 0 < expanded < (256 << 20):
                raise ValueError(f'{name}: unreasonable GNU uncompressed size')
            real = zlib.decompress(data[pos + 12:pos + n])
            if len(real) != expanded:
                raise ValueError(f'{name}: unexpected decoded size')
            yield name, real
            continue
        if not flags & 0x800:
            continue
        if n < 24 or pos + n > len(data):
            raise ValueError('invalid compressed ELF section')
        kind, reserved, expanded, _ = struct.unpack_from('<IIQQ', data, pos)
        if reserved or not 0 < expanded < (256 << 20):
            raise ValueError(f'{name}: unreasonable ELF uncompressed size')
        payload = data[pos + 24:pos + n]
        if kind == 1:
            real = zlib.decompress(payload)
        elif kind == 2:
            from compression import zstd
            real = zstd.decompress(payload)
        else:
            raise ValueError(f'{name}: unsupported ELF compression method {kind}')
        if len(real) != expanded:
            raise ValueError(f'{name}: unexpected decoded size')
        yield name, real
