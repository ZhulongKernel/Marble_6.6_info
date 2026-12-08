"""Trace the exact deployed AArch64 binaries against a regular file in an isolated root."""
from contextlib import ExitStack
from hashlib import sha256
from importlib.machinery import SourceFileLoader
from importlib.util import module_from_spec, spec_from_loader
from io import BytesIO
from pathlib import Path
import re
import shutil
import socket
from fix_provider import fix_provider
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
spec = spec_from_loader(
    "control", SourceFileLoader("control", str(HERE.parent / "ssgtzd-server-req/assemble-control.py")))
control = module_from_spec(spec)
spec.loader.exec_module(control)
BASE = HERE.parent / "session-continuation-control/ssgtzd-ab"
IMAGES = {
    "before": (BASE / "vendor_a-before-ssgtzd.img", "7a28dbe141b4259047252b913b0922f3a9d5b27762f4e4d104dcb0b16a26f16a"),
    "after": (BASE / "vendor_a-ssgtzd-continuation-ab.img", "2ee326302452b74663287b92fcdf2f93339e95a8eabf7b1ae1b41897a87c59bf"),
}
FIXTURE = Path("/var/tmp/marble-mink-probe/rootfs")
ORDERED = re.compile(rb"(?im)^\d+\s+ioctl\(\s*(\d+)\s*,\s*(0x[0-9a-f]+)")
OPEN = re.compile(rb'(?im)^\d+\s+openat\(.*?"(/dev/[^"]+)"[^\r\n]*\)\s*=\s*(\d+)')
NEEDED = re.compile(r"[\w.+@-]+\.so", re.ASCII)


def run(*args):
    return subprocess.check_output(args, text=True, stderr=subprocess.STDOUT, timeout=30)


def trace(args):
    try:
        probe = subprocess.run(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                               check=False, timeout=5)
        return probe.stdout
    except subprocess.TimeoutExpired as exc:
        return exc.output or b""


with TemporaryDirectory(prefix="marble-ssgtzd-wire-", dir="/var/tmp") as temporary, ExitStack() as mounts:
    work = Path(temporary)
    root = work / "root"
    shutil.copytree(FIXTURE, root, symlinks=True)
    vendor = root / "vendor"
    (vendor / "bin").mkdir(parents=True, exist_ok=True)
    (vendor / "lib64").mkdir(exist_ok=True)
    (root / "proc").mkdir(exist_ok=True)
    (root / "dev").mkdir(exist_ok=True)
    dev = root / "dev/smcinvoke"
    if dev.exists() or dev.is_symlink():
        raise RuntimeError("Unexpected existing stub device")
    dev.touch()
    dev.chmod(0o666)
    (dev.parent / "socket").mkdir(exist_ok=True)
    logdw = mounts.enter_context(socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM))
    logdw.bind(str(dev.parent / "socket/logdw"))
    (dev.parent / "socket/logdw").chmod(0o666)
    logdw.setblocking(False)

    assert dev.is_file() and not dev.is_symlink()
    assert not any(p.is_block_device() or p.is_char_device() for p in root.rglob("*"))
    vndk = control.extract(control.ANALYSIS / "stock/system_ext.img", "apex/com.android.vndk.v32.apex")
    vndk_image = work / "vndk.img"
    with ZipFile(BytesIO(vndk)) as apex, apex.open("apex_payload.img") as source, vndk_image.open("xb") as output:
        shutil.copyfileobj(source, output)
    vndk_root = root / "apex/com.android.vndk.v32"
    vndk_root.mkdir(parents=True, exist_ok=True)
    run("mount", "-t", "ext4", "-o", "loop,ro,noload", vndk_image, vndk_root)
    mounts.callback(run, "umount", vndk_root)
    run("mount", "-o", "bind,ro", "/proc", root / "proc")
    mounts.callback(run, "umount", root / "proc")
    assert "ro" in run("findmnt", "-no", "OPTIONS", "--target", root / "proc").split(",")
    netd = root / 'system/lib64/libnetd_client.so'
    netd.write_bytes(control.extract(control.ANALYSIS / 'stock/system.img', 'system/lib64/libnetd_client.so'))
    fixture_libs = {p.name for p in root.rglob("*.so") if p.is_file()}
    daemon = vendor / "bin/ssgtzd"
    qemu = ("unshare", "-n", "chroot", "--userspec=65534:65534", root, "/qemu")
    def check_daemon(label, payload, image):
        expected = sha256(payload).hexdigest()
        daemon.write_bytes(payload)
        daemon.chmod(0o755)
        queue = [*control.needed(daemon), control.MINK]
        seen = set()
        while queue:
            name = queue.pop()
            if name in seen or name in fixture_libs:
                continue
            seen.add(name)
            assert NEEDED.fullmatch(name)
            path = vendor / "lib64" / name
            path.write_bytes(control.extract(image, "lib64/" + name))
            queue.extend(control.needed(path))
        output = trace((*qemu, "-strace", "/apex/com.android.runtime/bin/linker64", "/vendor/bin/ssgtzd"))
        while True:
            try:
                record = logdw.recv(4096)
            except BlockingIOError:
                break
            print("logd:", record[12:].replace(bytes(1), b"|").decode(errors="replace"), flush=True)

        lines = [line for line in output.splitlines() if
                 re.search(rb"(?i)smcinvoke|ioctl\(|cannot link|minkdescriptor|mink_marble", line)]
        print(f"{label} ELF SHA-256 {expected}", flush=True)
        for line in lines[:28]:
            print(line.decode(errors="replace"), flush=True)
        fds = {int(fd) for name, fd in OPEN.findall(output) if name == b"/dev/smcinvoke"}
        requests = {int(cmd, 16) for fd, cmd in ORDERED.findall(output)
                    if int(fd) in fds and int(cmd, 16) & 0xffff == 0x9803}
        assert len(requests) == 1, (label, fds, requests, output[-4500:])
        print(f"{label} emitted SERVER_REQ: 0x{requests.pop():08x}", flush=True)


    for label, (image, expected) in IMAGES.items():
        payload = control.extract(image, control.SERVICE)
        assert sha256(payload).hexdigest() == expected
        for mode, executable in ((label, payload), *(
                (("fixed", fix_provider(payload)),) if label == "after" else ())):
            check_daemon(mode, executable, image)
