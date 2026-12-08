"""Read only the OTA metadata and dynamic group sizes needed for the r25 check."""
import io
import json
from pathlib import Path
import re
import struct
import subprocess
import sys
from zipfile import ZipFile


class RemoteZip(io.RawIOBase):
    def __init__(self, url):
        self.url = url
        self.curl = ["curl.exe" if sys.platform == "win32" else "curl",
                     "--fail", "--silent", "--show-error", "--retry", "2", "--max-time", "60"]
        response = subprocess.check_output([*self.curl, "--head", url])
        self.length = int(re.findall(rb"^Content-Length:\s*(\d+)\s*$", response, re.I | re.M)[-1])
        self.position = 0

    def seekable(self):
        return True

    def seek(self, offset, whence=0):
        self.position = (0, self.position, self.length)[whence] + offset
        if self.position < 0:
            raise ValueError("Negative ZIP offset")
        return self.position

    def tell(self):
        return self.position

    def read(self, count=-1):
        available = self.length - self.position
        count = available if count < 0 else min(count, available)
        if count <= 0:
            return b""
        if count > 2**21:
            raise ValueError("Unexpected large request for OTA metadata")
        end = self.position + count - 1
        span = f"{self.position}-{end}"
        response = subprocess.check_output([*self.curl, "--dump-header", "-", "--range", span,
                                            "--max-filesize", str(count), self.url])
        start = response.index(b"HTTP/1.1 206")
        header, data = response[start:].split(b"\r\n\r\n", 1)
        assert f"content-range: bytes {span}/{self.length}".encode() in header.lower()
        assert len(data) == count
        self.position += count
        return data


def varint(source):
    result = 0
    for shift in range(0, 70, 7):
        byte, = source.read(1)
        result |= (byte & 127) << shift
        if byte < 128:
            return result
    raise ValueError("Invalid protobuf varint")


def fields(message):
    data = io.BytesIO(message)
    while data.tell() < len(message):
        tag = varint(data)
        wire = tag & 7
        if wire == 0:
            yield tag >> 3, varint(data)
        elif wire in (1, 2, 5):
            length = varint(data) if wire == 2 else {1: 8, 5: 4}[wire]
            body = data.read(length)
            assert len(body) == length
            yield tag >> 3, body
        else:
            raise ValueError(f"Unexpected protobuf wire type {wire}")


def main():
    url = sys.stdin.readline().strip()
    with ZipFile(RemoteZip(url)) as archive, archive.open("payload.bin") as payload:
        ota = archive.read("META-INF/com/android/metadata").decode("utf-8")
        assert "OS2.0.215.0.VMRCNXM" in ota and "pre-device=marble" in ota
        magic, version, length, _ = struct.unpack(">4sQQI", payload.read(24))
        assert magic == b"CrAU" and version == 2 and 0 < length < 2**20
        data = payload.read(length)
    dynamic, = [value for field, value in fields(data) if field == 15]
    groups = []
    for field, value in fields(dynamic):
        if field == 1:
            rows = list(fields(value))
            groups.append({"name": next(v.decode() for k, v in rows if k == 1),
                           "max_bytes": next(v for k, v in rows if k == 2),
                           "partitions": [v.decode() for k, v in rows if k == 3]})
    assert groups
    output = json.dumps({"groups": groups}, indent=2)
    Path(sys.argv[1]).write_text(output + "\n")
    print(output)


if __name__ == "__main__":
    main()
