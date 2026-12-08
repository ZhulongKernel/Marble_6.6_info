"""Recognize known Marble hardware descriptions and preserve local vendor rules."""

import hashlib
import re
import struct


TEXT_RULES = ("etc/selinux/vendor_file_contexts", "etc/ueventd.rc")


def fdt_size(data):
    if len(data) < 40:
        raise ValueError("Truncated flattened device tree")
    magic, size = struct.unpack_from(">II", data)
    if magic != 0xD00DFEED or size < 40 or size > len(data):
        raise ValueError("Invalid flattened device tree")
    return size


def dtbo_fingerprint(path):
    with path.open("rb") as stream:
        header = stream.read(32)
        if len(header) != 32:
            raise ValueError("Truncated DTBO header")
        magic, total, header_size, entry_size, count, offset, _, version = struct.unpack(">8I", header)
        if (magic, header_size, entry_size, version) != (0xD7B7AB1E, 32, 32, 0):
            raise ValueError("Unsupported Marble DTBO table format")
        entries_end = offset + count * entry_size
        if not 0 < count <= 128 or not header_size <= offset < entries_end <= total <= 32 * 1024**2:
            raise ValueError("Invalid Marble DTBO table boundaries")
        stream.seek(0)
        table = stream.read(total)
    if len(table) != total:
        raise ValueError("Truncated Marble DTBO table")
    fingerprints = hashlib.sha256()
    ranges = []
    for index in range(count):
        size, start, *selectors = struct.unpack_from(">8I", table, offset + index * entry_size)
        if not entries_end <= start < start + size <= total:
            raise ValueError("Invalid DTBO entry boundaries")
        ranges.append((start, start + size))
        data = table[start:start + size]
        end = fdt_size(data)
        if any(data[end:]):
            raise ValueError("Unexpected data after DTBO entry")
        fingerprints.update(struct.pack(">6I", *selectors))
        fingerprints.update(hashlib.sha256(data[:end]).digest())
    ranges.sort()
    if any(left[1] > right[0] for left, right in zip(ranges, ranges[1:])):
        raise ValueError("Overlapping DTBO entries")
    return fingerprints.hexdigest()


def merge_rules(original, additions, path):
    """Merge verified additions while leaving other ROM rules byte-for-byte."""
    lines = original.splitlines()
    tokens = []
    for line in lines:
        content = line.partition(b"#")[0].split()
        if content:
            tokens.append(content)
    missing = []
    for line in additions:
        content = line.encode("ascii").split()
        matches = [rule for rule in tokens if rule[0] == content[0]]
        if matches:
            if matches != [content]:
                raise ValueError(f"Conflicting vendor rule in {path}: {content[0].decode('ascii')}")
            continue
        if path.endswith("vendor_file_contexts") and not any(
                rule[-1] == content[-1] for rule in tokens):
            raise ValueError(f"Missing existing SELinux type for {content[-1].decode('ascii')}")
        missing.append(line)
    if not missing:
        return original
    return original.rstrip(b"\r\n") + b"\n\n# Marble 6.6 compatibility\n" + (
        "\n".join(missing) + "\n").encode("ascii")


def vendor_updates(base, actions, rules):
    actions = dict(actions)
    updates = {}
    for path, additions in rules.items():
        if path not in TEXT_RULES:
            raise ValueError(f"Unexpected adaptive vendor file: {path}")
        target = base / path
        if target.resolve() != target or not target.is_file() or target.stat().st_size > 1024**2:
            raise ValueError(f"Unsupported vendor rule file: {path}")
        original = target.read_bytes()
        old = actions[path]["old"]
        if hashlib.sha256(original).hexdigest() == old:
            continue
        actions.pop(path)
        merged = merge_rules(original, additions, path)
        if merged != original:
            updates[path] = merged
    return actions, updates
