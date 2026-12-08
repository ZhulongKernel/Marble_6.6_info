"""Exercise the service-local upgrade guard without mounting or running Android."""
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace

HERE = Path(__file__).resolve().parent


def digest(data):
    return sha256(data).hexdigest()


def base_actions(base, manifest):
    return dict(manifest.get("base_actions", {})) if manifest else {}


namespace = {
    "widevine_base_actions": base_actions,
    "recipes": SimpleNamespace(file_hash=lambda path: digest(path.read_bytes())),
}
exec(compile((HERE / "ssgtzd-actions.py").read_text(), "ssgtzd-actions.py", "exec"), namespace)
actions = namespace["widevine_actions"]

with TemporaryDirectory(prefix="marble-ssgtzd-guard-") as folder:
    root = Path(folder)
    service = root / "bin/ssgtzd"
    native = root / "lib64/libmink_marble_66.so"
    for path in (service, native):
        path.parent.mkdir()
    row = {"old": digest(b"old"), "new": digest(b"new"), "provider": digest(b"provider")}
    manifest = {"ssgtzd": row}
    service.write_bytes(b"old")

    def reject(text):
        try:
            actions(root, manifest)
        except ValueError as exc:
            assert text in str(exc)
        else:
            raise AssertionError(text)

    assert actions(root, None) == {}
    reject("native Mink provider")
    fresh = {"ssgtzd": row, "base_actions": {"lib64/liboemcrypto.so": {"old": "baseline"}}}
    assert set(actions(root, fresh)) == {"lib64/liboemcrypto.so", "bin/ssgtzd"}

    native.write_bytes(b"provider")
    assert actions(root, manifest) == {
        "bin/ssgtzd": {"old": row["old"], "payload": "files/" + row["new"]},
    }
    service.write_bytes(b"new")
    assert actions(root, manifest) == {}
    service.write_bytes(b"unknown")
    reject("source does not match")
    service.unlink()
    service.symlink_to(native)
    reject("file layout")
print("PASS known upgrade, repeat installation, missing provider, unknown binary and symlink")
