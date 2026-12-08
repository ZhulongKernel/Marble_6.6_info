"""Read hard dependencies from target arm64 kernel modules during Recovery staging."""
from pathlib import PurePosixPath
import hashlib
import io
import zipfile
import re
import struct


def modname(value):
    if not re.fullmatch(r"[A-Za-z0-9_-]+", value):
        raise ValueError(f"Invalid module name: {value!r}")
    return value.replace("-", "_")


def module_info(image):
    if image[:6] != b"\x7fELF\x02\x01" or struct.unpack_from("<HH", image, 16) != (1, 183):
        raise ValueError("Expected an arm64 relocatable ELF kernel module")
    offset, = struct.unpack_from("<Q", image, 40)
    stride, count, strings_index = struct.unpack_from("<HHH", image, 58)
    if stride != 64 or not 0 < strings_index < count or offset + count * stride > len(image):
        raise ValueError("Invalid module ELF section table")
    def section(index):
        start, size = struct.unpack_from("<QQ", image, offset + index * stride + 24)
        if start + size > len(image):
            raise ValueError("Truncated module ELF section")
        return image[start:start + size]
    strings = section(strings_index)
    for index in range(count):
        name_offset, = struct.unpack_from("<I", image, offset + index * stride)
        if strings[name_offset:name_offset + 9] == b".modinfo\0":
            items = section(index).split(b"\0")
            break
    else:
        raise ValueError("Kernel module has no .modinfo section")
    def one(key):
        values = [value[len(key):].decode("ascii") for value in items if value.startswith(key)]
        if len(values) != 1:
            raise ValueError(f"Expected exactly one {key!r} field")
        return values[0]
    name = modname(one(b"name="))
    hard = tuple(modname(item) for item in one(b"depends=").split(",") if item)
    aliases = [item[6:].decode("ascii") for item in items if item.startswith(b"alias=")]
    softdeps = [item[8:].decode("ascii") for item in items if item.startswith(b"softdep=")]
    return name, hard, aliases, softdeps

def dependency_table(files, edges, prefix, reference=b""):
    """Android modprobe consumes each row in reverse dependency order."""
    paths = {k: prefix + v for k, v in files.items()}
    memo = {}
    active = set()

    def closure(name):
        if name in memo:
            return memo[name]
        if name in active:
            raise ValueError(f"Cyclic module dependency at {name}")
        active.add(name)
        order = {}
        for child in edges[name]:
            if child not in edges:
                raise ValueError(f"Missing provider: {name} requires {child}")
            order.update(dict.fromkeys(closure(child)))
        order[name] = None
        active.remove(name)
        memo[name] = tuple(order)
        return memo[name]

    rows = {paths[name]: [paths[dep] for dep in reversed(closure(name)[:-1])] for name in files}
    # Preserve a previous byte layout only when the ELF-derived closure and order agree.
    canonical = {p: set(deps) for p, deps in rows.items()}
    seen = set()
    valid = True
    for line in reference.decode("ascii").splitlines():
        path, sep, tail = line.partition(":")
        deps = tail.split()
        if (not sep or path in seen or canonical.get(path) != set(deps)
                or len(set(deps)) != len(deps)):
            valid = False
            break
        earlier = set()
        for dep in deps:
            if canonical[dep] & earlier:
                valid = False
                break
            earlier.add(dep)
        seen.add(path)
    if valid and seen == set(rows):
        return reference
    return "".join(f"{path}: {' '.join(deps)}".rstrip() + "\n"
                   for path, deps in sorted(rows.items())).encode("ascii")


class ResolvedComponents:
    def __init__(self, archive):
        self.archive = archive
        self.extra = {}

    def store(self, blob):
        key = "files/" + hashlib.sha256(blob).hexdigest()
        self.extra[key] = blob
        return key

    def read(self, name):
        return self.extra[name] if name in self.extra else self.archive.read(name)

    def getinfo(self, name):
        if name not in self.extra:
            return self.archive.getinfo(name)
        info = zipfile.ZipInfo(name)
        info.file_size = len(self.extra[name])
        return info

    def open(self, entry):
        name = entry if isinstance(entry, str) else entry.filename
        return io.BytesIO(self.extra[name]) if name in self.extra else self.archive.open(entry)


def resolve_components(archive, recipe, metadata, manifest, read_payload):
    """Resolve both load phases once, before writing or signing any target partition."""
    view = ResolvedComponents(archive)
    dlkm = recipe["filesystem"]["vendor_dlkm"]
    boot = recipe["vendor_boot"]["paths"]
    cache = {}

    def identify(action):
        key = action["payload"]
        if key not in cache:
            cache[key] = module_info(read_payload(archive, action))
        return cache[key]

    def inventory(actions):
        files, edges = {}, {}
        for path, action in actions.items():
            if not path.endswith(".ko") or "payload" not in action:
                continue
            name, hard, _, _ = identify(action)
            if name in files or path != f"lib/modules/{PurePosixPath(path).name}":
                raise ValueError(f"Invalid or ambiguous module provider: {path}")
            files[name], edges[name] = PurePosixPath(path).name, hard
        return files, edges

    later_files, later_edges = inventory(dlkm)
    early_files, early_edges = inventory(boot)
    queue = list(early_edges)
    promoted = []
    for name in queue:
        _, _, _, soft = identify(boot["lib/modules/" + early_files[name]])
        optional = [modname(x) for row in soft for x in row.split() if x not in ("pre:", "post:")]
        for dep in (*early_edges[name], *(d for d in optional if d in later_files)):
            if dep in early_edges:
                continue
            if dep not in later_files:
                raise ValueError(f"Early module {name} requires unavailable provider {dep}")
            filename = later_files[dep]
            path = "lib/modules/" + filename
            if path in boot and "payload" in boot[path]:
                raise ValueError(f"Conflicting early module filename: {path}")
            early_files[dep], early_edges[dep] = filename, later_edges[dep]
            boot[path] = dict(dlkm[path])
            # make_cpio assigns the file length, name length and new inode at repack time.
            metadata["vendor_boot"][path] = [0, 0o100644, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0]
            if manifest is not None:
                manifest["vendor_boot"][path] = boot[path]["payload"].split("/")[1]
            queue.append(dep)
            promoted.append(dep)
    if promoted:
        additions = {"modules.alias": [], "modules.softdep": []}
        for name in promoted:
            _, _, aliases, soft = identify(boot["lib/modules/" + early_files[name]])
            additions["modules.alias"].extend(f"alias {a} {name}" for a in aliases)
            additions["modules.softdep"].extend(f"softdep {name} {s}" for s in soft)
        for filename, lines in additions.items():
            path = "lib/modules/" + filename
            prior = read_payload(archive, boot[path])
            existing = set(prior.decode("ascii").splitlines())
            missing = list(dict.fromkeys(line for line in lines if line not in existing))
            if missing:
                key = view.store(prior.rstrip(b"\n") + b"\n" + ("\n".join(missing) + "\n").encode("ascii"))
                boot[path] = {"payload": key, "old": None}
                if manifest is not None:
                    old_key = manifest["vendor_boot"][path]
                    history = manifest["prior"]["vendor_boot"].get(path, [])
                    manifest["prior"]["vendor_boot"][path] = [*history, old_key]
                    manifest["vendor_boot"][path] = key.split("/")[1]
    for label, actions, files, edges, prefix in (
            ("vendor_boot", boot, early_files, early_edges, "/lib/modules/"),
            ("vendor_dlkm", dlkm, later_files, later_edges, "/vendor_dlkm/lib/modules/")):
        path = "lib/modules/modules.dep"
        reference_key = actions.get(path, {}).get("payload")
        reference = b""
        if reference_key and reference_key in archive.namelist():
            reference = read_payload(archive, actions[path])
        table = dependency_table(files, edges, prefix, reference)
        key = view.store(table)
        actions[path] = {"old": None, "payload": key}
        if manifest is not None:
            manifest[label][path] = key.split("/")[1]
    return view


