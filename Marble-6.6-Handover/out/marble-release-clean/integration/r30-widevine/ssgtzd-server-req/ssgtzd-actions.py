def widevine_actions(base, manifest):
    """Keep the existing Widevine recipe and optionally adapt only ssgtzd."""
    actions = widevine_base_actions(base, manifest)
    if manifest is None or "ssgtzd" not in manifest:
        return actions
    compatibility = manifest["ssgtzd"]
    relative = "bin/ssgtzd"
    service = base / relative
    native = base / "lib64/libmink_marble_66.so"
    if service.is_symlink() or not service.is_file() or service.stat().st_nlink != 1:
        raise ValueError("Unsupported ssgtzd file layout")
    if "lib64/liboemcrypto.so" not in actions or native.exists() or native.is_symlink():
        if native.is_symlink() or not native.is_file() or recipes.file_hash(native) != compatibility["provider"]:
            raise ValueError("ssgtzd native Mink provider differs from the verified library")
    version = recipes.file_hash(service)
    if version == compatibility["new"]:
        return actions
    if version != compatibility["old"]:
        raise ValueError("ssgtzd source does not match the verified binary")
    actions[relative] = {"old": version, "payload": "files/" + compatibility["new"]}
    return actions
