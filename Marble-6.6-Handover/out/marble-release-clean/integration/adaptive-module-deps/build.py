"""Assemble a separate offline candidate using the exact published r31 installer."""
from copy import copy
from hashlib import file_digest
import json
from pathlib import Path
import shutil
from tempfile import TemporaryDirectory
from zipfile import ZipFile, ZIP_DEFLATED

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / "r31-group-e/Marble-HyperOS-r31-Group-E.zip"
OUT = HERE / "Marble-r31-Group-E-AutoDeps-offline.zip"


def replace(text, before, after):
    if text.count(before) != 1:
        raise ValueError(f"r31 source drift: {before[:80]}")
    return text.replace(before, after)


def install_hooks(code):
    code = replace(code, "import compat", "import compat\nimport module_deps")
    start = code.index("def update_actions(")
    end = code.index("    with source[", code.index("def stage_overwrite(", start))
    code = code[:start] + '''def update_actions(inventory, safe_prior, actions, read_installed, metadata):
    changes = {}
    for path, target_hash in inventory.items():
        current = read_installed(path)
        if current == target_hash:
            changes[path] = {"keep": True, "old": current}
            continue
        generated = path.endswith("/modules.dep")
        missing_ko = current is None and path.endswith(".ko")
        if not (generated or missing_ko or current in safe_prior.get(path, ())):
            raise ValueError(f"Installed driver is outside the verified upgrade path: {path}")
        blob = actions[path]["payload"]
        if blob != "files/" + target_hash:
            raise ValueError(f"Wrong repair payload: {path}")
        changes[path] = {"old": current, "payload": blob}
        if current is None:
            changes[path]["fields" if isinstance(metadata[path], list) else "created_metadata"] = metadata[path]
    return changes


def stage_overwrite(components, recipe, metadata, source, output, target, manifest, limits, rules, *, patch_vendor):
''' + code[end:]
    code = replace(code, 'if set(installed_drivers) != set(manifest["vendor_boot"])', 'if not set(installed_drivers) <= set(manifest["vendor_boot"])')
    code = replace(code, 'recipe["vendor_boot"]["paths"], installed_drivers.__getitem__)', 'recipe["vendor_boot"]["paths"], installed_drivers.get, metadata["vendor_boot"])')
    code = replace(code, 'action["old"] != installed_drivers[path]', 'action["old"] != installed_drivers.get(path)')
    code = replace(code, 'if path.is_symlink() or not path.is_file():\n                raise ValueError(f"Missing installed driver: {name}")', 'if not path.is_symlink() and not path.exists():\n                return None\n            if path.is_symlink() or not path.is_file():\n                raise ValueError(f"Invalid installed driver: {name}")')
    code = replace(code, 'recipe["filesystem"]["vendor_dlkm"], installed_sha)', 'recipe["filesystem"]["vendor_dlkm"], installed_sha, metadata["vendor_dlkm"])')
    code = replace(code, '        assert recipe["format"] == 1', '''        assert recipe["format"] == 1
        components = module_deps.resolve_components(components, recipe, metadata, overwrite, recipes.payload)''')
    return replace(code, "stage_overwrite(components, source,", "stage_overwrite(components, recipe, metadata, source,")


def build():
    with BASE.open("rb") as f:
        assert file_digest(f, "sha256").hexdigest() == "bdcb97137b3219c680f2d369d9193c6ae0c9fb3e07f13ff7005652d73887985d"
    with TemporaryDirectory(dir=HERE) as scratch, ZipFile(BASE) as old:
        tmp = Path(scratch) / "candidate.zip"
        stage = install_hooks(old.read("stage/stage.py").decode())
        recipes = replace(old.read("stage/recipes.py").decode(),
                          'any(rel not in before or "payload" not in action for rel, action in actions.items())',
                          'any("payload" not in action or (rel not in before and "fields" not in action) for rel, action in actions.items())')
        profile = json.loads(old.read("profile.json"))
        profile["release_revision"] = "r31-autodeps"
        modified = {"stage/stage.py": stage.encode(), "stage/recipes.py": recipes.encode(),
                    "profile.json": (json.dumps(profile, sort_keys=True, indent=2)+"\n").encode()}
        with ZipFile(tmp, "x") as new:
            for item in old.infolist():
                if item.filename in modified:
                    new.writestr(copy(item), modified[item.filename])
                else:
                    with old.open(item) as inp, new.open(copy(item), "w") as out:
                        shutil.copyfileobj(inp, out, 1024**2)
            new.write(HERE / "module_deps.py", "stage/module_deps.py", compress_type=ZIP_DEFLATED)
        with ZipFile(tmp) as new:
            assert new.testzip() is None
            for name in ("stage/stage.py", "stage/recipes.py", "stage/module_deps.py"):
                compile(new.read(name), name, "exec")
        tmp.replace(OUT)
    with OUT.open("rb") as f:
        print(file_digest(f, "sha256").hexdigest(), OUT.name)

if __name__ == "__main__":
    build()

