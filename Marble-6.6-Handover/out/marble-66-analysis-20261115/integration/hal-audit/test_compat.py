from pathlib import Path
import unittest
p=Path(__file__).parent
class PatchTest(unittest.TestCase):
 def test_patch_exists(self): self.assertTrue((p/'xiaomi_touch.compat.c').exists())
if __name__=='__main__':unittest.main()
