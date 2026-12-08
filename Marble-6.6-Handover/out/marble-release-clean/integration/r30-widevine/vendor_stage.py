def widevine_actions(base, manifest):
    """Validate the known Widevine pair and preserve the installed TAL metadata."""
    if manifest is None:
        return {}
    path = "lib64/liboemcrypto.so"
    tal = "lib64/libtrustedapploader.so"
    private = "lib64/libwidevine_ta_port.so"
    source = base / tal
    original = base / path
    target = base / private
    for file, expected in ((source, manifest["tal"]), (base / "lib64/libminkdescriptor.so", manifest["mink"])):
        if file.is_symlink() or not file.is_file() or recipes.file_hash(file) != expected:
            raise ValueError(f"Widevine dependency is outside the verified profile: {file.name}")
    if original.is_symlink() or not original.is_file() or original.stat().st_nlink != 1:
        raise ValueError("Widevine OEMCrypto is not a regular single-link file")
    info = source.stat()
    if info.st_nlink != 1:
        raise ValueError("Widevine TAL metadata template has unexpected links")
    xattrs = {key: os.getxattr(source, key, follow_symlinks=False).hex()
              for key in os.listxattr(source, follow_symlinks=False)}
    if xattrs.get("security.selinux", "").rstrip("0") != b"u:object_r:vendor_file:s0".hex().rstrip("0"):
        raise ValueError("Unexpected SELinux label for Widevine TAL")
    metadata = {"mode": info.st_mode, "uid": info.st_uid, "gid": info.st_gid, "nlink": info.st_nlink,
                "rdev": info.st_rdev, "mtime_ns": info.st_mtime_ns, "xattrs": xattrs}
    crypto_sha = recipes.file_hash(original)
    if crypto_sha == manifest["crypto_new"]:
        if target.is_symlink() or not target.is_file() or target.stat().st_nlink != 1:
            raise ValueError("Widevine private TAL is missing")
        actual = target.stat()
        if (actual.st_mode, actual.st_uid, actual.st_gid, actual.st_mtime_ns) != (
                info.st_mode, info.st_uid, info.st_gid, info.st_mtime_ns):
            raise ValueError("Widevine private TAL metadata differs")
        if {key: os.getxattr(target, key, follow_symlinks=False).hex()
                for key in os.listxattr(target, follow_symlinks=False)} != xattrs:
            raise ValueError("Widevine private TAL labels differ")
        if recipes.file_hash(target) != manifest["tal_new"]:
            raise ValueError("Widevine private TAL hash differs")
        return {}
    if crypto_sha != manifest["crypto_old"] or target.exists() or target.is_symlink():
        raise ValueError("Unsupported or incomplete Widevine vendor layout")
    return {
        path: {"old": manifest["crypto_old"], "payload": "files/" + manifest["crypto_new"]},
        private: {"old": None, "payload": "files/" + manifest["tal_new"], "created_metadata": metadata},
    }


def widevine_manifest(archive):
    name = "widevine-vendor.json"
    return json.loads(archive.read(name)) if name in archive.NameToInfo else None
