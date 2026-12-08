"""Retarget ssgtzd's existing runtime provider without changing its calls."""
from hashlib import sha256

SOURCE_SHA = "2ee326302452b74663287b92fcdf2f93339e95a8eabf7b1ae1b41897a87c59bf"
OLD = b"libminkdescriptor.so\0"
NEW = b"libmink_marble_66.so\0"
DLOPEN_OFFSET = 0x6302
NEEDED_OFFSET = 0x34DD


def fix_provider(binary):
    if sha256(binary).hexdigest() != SOURCE_SHA:
        raise ValueError("Unexpected ssgtzd. Verify the existing A/B image first.")
    assert binary[DLOPEN_OFFSET:DLOPEN_OFFSET + len(OLD)] == OLD
    assert binary[NEEDED_OFFSET:NEEDED_OFFSET + len(NEW)] == NEW
    assert len(OLD) == len(NEW)
    return binary[:DLOPEN_OFFSET] + NEW + binary[DLOPEN_OFFSET + len(OLD):]

