import copy
import io
import json
from pathlib import Path
import tempfile
import unittest
from zipfile import ZipFile

from rebuild_components import payloads, sha, update

class ComponentRecipeTest(unittest.TestCase):
    def setup_archive(self, blob, modules, altered):
        with ZipFile(blob, 'w') as z:
            fixed = 'files/' + sha(b'unchanged-vendor-hal')
            dtb = 'dtb/' + sha(b'unchanged-dtb')
            z.writestr(fixed, b'unchanged-vendor-hal')
            z.writestr(dtb, b'unchanged-dtb')
            vendor, boot = {}, {}
            for n in range(441):
                name = f'module-{n}.ko'
                old = f'old-module-{n}'.encode()
                dig = 'files/' + sha(old)
                z.writestr(dig, old)
                if not altered or n != 440:
                    (modules / name).write_bytes(f'new-module-{n}'.encode())
                vendor['lib/modules/'+ name] = {'old': None, 'payload': dig,
                                                  'created_metadata': {'sha256': sha(old), 'mode': 33188}}
                if n < 86:
                    boot['lib/modules/' + name] = {'old': None, 'payload': dig, 'fields': [0]*13}
            recipe = {'format': 1, 'filesystem': {'vendor': {'lib64/fix.so': {'old': 'known', 'payload': fixed}},
                                                  'vendor_dlkm': vendor},
                      'vendor_boot': {'paths': boot, 'dtb': dtb, 'dtb_sha256': 'old-dtb'}}
            z.writestr('recipe.json', json.dumps(recipe))
        return recipe

    def test_preserves_nonmodule_payloads_and_updates_shared_paths(self):
        with tempfile.TemporaryDirectory() as d:
            modules = Path(d)
            blob, out = io.BytesIO(), io.BytesIO()
            original = self.setup_archive(blob, modules, False)
            with ZipFile(blob) as old, ZipFile(out, 'w') as new:
                stats = update(old, new, modules)
                self.assertEqual(stats[:2], ({'vendor_dlkm': 441, 'vendor_boot': 86}, 441))
            with ZipFile(out) as new:
                recipe = json.loads(new.read('recipe.json'))
                self.assertIsNone(new.testzip())
                self.assertEqual(recipe['filesystem']['vendor'], original['filesystem']['vendor'])
                self.assertEqual(recipe['vendor_boot']['dtb'], original['vendor_boot']['dtb'])
                self.assertEqual(set(new.namelist()), payloads(recipe) | {'recipe.json'})
                for name, row in recipe['filesystem']['vendor_dlkm'].items():
                    data = (modules/Path(name).name).read_bytes()
                    self.assertEqual(new.read(row['payload']), data)
                    self.assertEqual(row['created_metadata'], {'sha256': sha(data), 'mode': 33188})
                    if name in recipe['vendor_boot']['paths']:
                        self.assertEqual(recipe['vendor_boot']['paths'][name]['fields'][6], len(data))
                        self.assertEqual(recipe['vendor_boot']['paths'][name]['payload'], row['payload'])

    def test_refuses_an_incomplete_or_original_module_set(self):
        with tempfile.TemporaryDirectory() as d:
            modules = Path(d)
            blob, out = io.BytesIO(), io.BytesIO()
            self.setup_archive(blob, modules, True)
            with ZipFile(blob) as old, ZipFile(out, 'w') as new:
                with self.assertRaisesRegex(ValueError, 'expected exactly 441'):
                    update(old, new, modules)
                (modules/'module-440.ko').write_bytes(b'old-module-440')
                with self.assertRaisesRegex(ValueError, 'unchanged original binary'):
                    update(old, new, modules)

if __name__ == '__main__':
    unittest.main()
