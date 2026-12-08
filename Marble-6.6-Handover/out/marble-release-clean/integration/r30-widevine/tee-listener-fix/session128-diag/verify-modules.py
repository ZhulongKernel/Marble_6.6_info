"""Verify imported CRCs, export names, KMI and the existing kernel certificate."""
from pathlib import Path
import re
import struct
import subprocess
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = Path("<WSL_HOME>/marble-release-clean/kernel")
MARKER = b"~Module signature appended~\n"
NAMES = ("qseecom_dlkm.ko", "qcom_wdt_core.ko")
BUILDS = (ROOT / "rootless-cold01/out", ROOT / "nova-cold01/out")


def run(*command):
    return subprocess.check_output(command, text=True, stderr=subprocess.STDOUT).strip()


def symbol_crcs(option, path):
    if option == "--show-exports" and not re.search(
            r"\s__ksymtab(?:_gpl)?\s", run("readelf", "-SW", path)):
        return {}
    return {name: int(crc, 16) for crc, name in
            map(str.split, run("modprobe", option, path).splitlines())}


with TemporaryDirectory(prefix="marble-qsee128-signature-", dir="/var/tmp") as temporary:
    work = Path(temporary)
    cert = work / "kernel.pem"
    trusted = BUILDS[0] / "certs/signing_key.x509"
    assert trusted.read_bytes() == (BUILDS[1] / "certs/signing_key.x509").read_bytes()
    run("openssl", "x509", "-inform", "DER", "-in", trusted, "-out", cert)
    provider_tables = []
    for build in BUILDS:
        provider_tables.append({row[1]: int(row[0], 16) for row in
                                map(str.split, (build / "Module.symvers").read_text().splitlines())})
    for name in NAMES:
        old = HERE / ("original-" + name)
        new = HERE / name
        actual = symbol_crcs("--dump-modversions", new)
        assert actual == symbol_crcs("--dump-modversions", old)
        for table in provider_tables:
            assert all(table.get(symbol) == crc for symbol, crc in actual.items())
        exports = symbol_crcs("--show-exports", new)
        assert exports == symbol_crcs("--show-exports", old)
        assert run("modinfo", "-F", "vermagic", new) == run("modinfo", "-F", "vermagic", old)
        assert set(run("modinfo", "-F", "depends", new).split(",")) == \
               set(run("modinfo", "-F", "depends", old).split(","))
        raw = new.read_bytes()
        assert raw.endswith(MARKER)
        end = len(raw) - len(MARKER)
        fields = struct.unpack(">8BI", raw[end - 12:end])
        assert fields[2] == 2 and not any(fields[3:8])
        start = end - 12 - fields[-1]
        assert 0 < start < end - 12
        module, signature = work / "module", work / "signature"
        module.write_bytes(raw[:start])
        signature.write_bytes(raw[start:end - 12])
        assert "Verification successful" in run(
            "openssl", "cms", "-verify", "-binary", "-inform", "DER", "-in", signature,
            "-content", module, "-certfile", cert, "-nointern", "-noverify", "-out", "/dev/null")
        assert not re.search(rb"(?:<WSL_HOME>|<WIN_HOME>|<WIN_HOME>|marble-wdt-diag\.|qsee128-diag\.)", raw)
        print(f"PASS {name} PKCS#7, existing dual-kernel cert, import CRCs={len(actual)}, export CRCs={len(exports)}")
