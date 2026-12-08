"""Verify the signed A/B modules against the exact pre-Widevine payload."""
from hashlib import sha256
from pathlib import Path
import runpy
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
helpers = runpy.run_path(str(HERE.parent / "listener-waiter-fix/stage-offline.py"))
BASE = HERE.parents[1] / "r30-cwb-combined/Marble-HyperOS-r30-UFS-Sixzone-CWB.zip"
ORIGINAL = "b496332bf909b72fb8c9fd96c90fdb775fd51a630272806d6f7b1dd2460477ac"
with ZipFile(BASE) as outer, ZipFile(outer.open("components.zip")) as components, \
        TemporaryDirectory(prefix="marble-smci-verify-", dir="/var/tmp") as temporary:
    work = Path(temporary)
    old = work / "original.ko"
    payload = components.read("files/" + ORIGINAL)
    assert sha256(payload).hexdigest() == ORIGINAL
    old.write_bytes(payload)
    names = ("smcinvoke-server-A.ko", "smcinvoke-server-B-native-ack.ko")
    for name in names:
        new = HERE / name
        count = helpers["verify_module"](old, new, work)
        raw = new.read_bytes()
        assert b"smci-server-ab." not in raw
        assert count > 0
        print(f"PASS {name} {count} import CRCs, matching exports and valid signature: {sha256(raw).hexdigest()}")
    assert (HERE/names[0]).read_bytes() != (HERE/names[1]).read_bytes()

