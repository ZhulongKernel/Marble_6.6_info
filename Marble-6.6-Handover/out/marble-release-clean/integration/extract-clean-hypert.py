"""Stream HyperT's raw super and retain just vendor and vendor_dlkm on disk."""
import hashlib
import importlib.util
import json
from pathlib import Path
import struct
import subprocess
import threading

here = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("source", here / "inspect-hypert-package.py")
source = importlib.util.module_from_spec(spec)
spec.loader.exec_module(source)


def exact(stream, count):
    data = stream.read(count)
    if len(data) != count:
        raise ValueError("Short decompressed super stream")
    return data


def layout(prefix):
    geometry = prefix[4096:4148]
    magic, size, checksum, metadata_max, slots, sector = struct.unpack("<II32sIII", geometry)
    assert magic == 0x616c4467 and size == 52 and slots >= 2 and sector % 512 == 0
    assert hashlib.sha256(geometry[:8] + bytes(32) + geometry[40:]).digest() == checksum
    meta = prefix[12288:12288 + metadata_max]
    magic, major, _, header_size, checksum, table_size, table_hash = struct.unpack_from("<IHHI32sI32s", meta)
    assert magic == 0x414c5030 and major == 10 and header_size in (128, 256)
    assert hashlib.sha256(meta[:12] + bytes(32) + meta[44:header_size]).digest() == checksum
    table = meta[header_size:header_size + table_size]
    assert len(table) == table_size and hashlib.sha256(table).digest() == table_hash

    def rows(at, fmt):
        offset, count, stride = struct.unpack_from("<III", meta, at)
        assert stride == struct.calcsize(fmt) and offset + count * stride <= len(table)
        return [struct.unpack_from(fmt, table, offset + i * stride) for i in range(count)]

    extents = rows(92, "<QIQI")
    selected = {}
    for name, _, first, count, _ in rows(80, "<36sIIII"):
        name = name.rstrip(b"\0").decode("ascii")
        if name not in ("vendor_a", "vendor_dlkm_a"):
            continue
        spans = []
        for length, kind, sector, device in extents[first:first + count]:
            assert kind == 0 and device == 0 and length > 0
            spans.append((sector * 512, length * 512))
        selected[name[:-2]] = spans
    assert set(selected) == {"vendor", "vendor_dlkm"}
    return selected


def main():
    destination = here / "hypert-clean"
    destination.mkdir(exist_ok=False)
    with source.ZipFile(source.AdbFile(source.PHONE)) as archive:
        for name in ("boot", "vendor_boot", "dtbo", "vbmeta", "vbmeta_system", "recovery"):
            (destination / (name + ".img")).write_bytes(archive.read(f"images/{name}.img"))
        with archive.open("super.img.zst") as compressed, subprocess.Popen(
                ["wsl", "-d", "Ubuntu-26.04", "--", "zstd", "-q", "-dc"],
                stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL) as decoder:
            failures = []
            stopped = threading.Event()

            def pump():
                try:
                    while not stopped.is_set() and (block := compressed.read(8 << 20)):
                        decoder.stdin.write(block)
                except BrokenPipeError:
                    pass
                except Exception as error:
                    failures.append(error)
                finally:
                    decoder.stdin.close()

            reader = threading.Thread(target=pump)
            reader.start()
            try:
                prefix = exact(decoder.stdout, 4 << 20)
                selected = layout(prefix)
                (destination / "super-metadata-prefix.bin").write_bytes(prefix)
                jobs = []
                for name, spans in selected.items():
                    offset = 0
                    for start, count in spans:
                        jobs.append((start, count, name, offset))
                        offset += count
                print("Clean HyperT extent layout", json.dumps(selected), flush=True)
                cursor = len(prefix)
                for start, count, name, offset in sorted(jobs):
                    path = destination / f"{name}.img.part"
                    with path.open("r+b" if path.exists() else "w+b") as handle:
                        handle.seek(offset)
                        if start < len(prefix):
                            end = min(start + count, len(prefix))
                            handle.write(prefix[start:end])
                            count -= end - start
                            start = end
                        if not count:
                            continue
                        assert start >= cursor
                        while cursor < start:
                            cursor += len(exact(decoder.stdout, min(8 << 20, start - cursor)))
                        while count:
                            data = exact(decoder.stdout, min(8 << 20, count))
                            handle.write(data)
                            count -= len(data)
                            cursor += len(data)
                    print("Copied", name, "extent through super byte", cursor, flush=True)
                if failures:
                    raise failures[0]
            finally:
                stopped.set()
                decoder.stdout.close()
                decoder.terminate()
                reader.join()
    for name, spans in selected.items():
        path = destination / f"{name}.img.part"
        assert path.stat().st_size == sum(size for _, size in spans)
        path.rename(path.with_suffix(""))
    report = {}
    for path in destination.glob("*.img"):
        with path.open("rb") as stream:
            report[path.stem] = {"bytes": path.stat().st_size, "sha256": hashlib.file_digest(stream, "sha256").hexdigest()}
    (destination / "verified-source.json").write_text(json.dumps(report, indent=2) + "\n")
    print("Extracted clean HyperT partition images", flush=True)


if __name__ == "__main__":
    main()
