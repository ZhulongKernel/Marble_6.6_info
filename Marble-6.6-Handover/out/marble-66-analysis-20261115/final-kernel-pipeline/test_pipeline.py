"""Focused checks for preserving encryption ramdisk metadata and fail-closed graphs."""
import struct,unittest
from pathlib import Path
from collections import OrderedDict
from image_layout import parse_cpio,make_cpio,vendor_parts,raw_cpio,rebuild_vendor
from module_metadata import closure,dependency_graph,soft_dependencies
class PipelineTests(unittest.TestCase):
 def test_valid_default_and_diagnostic_base_paths(self):
  from assemble import select_base
  self.assertEqual(select_base('candidate-v7-combined-hal').name,'candidate-v7-combined-hal')
  self.assertEqual(select_base('candidate-v7-combined-dt-diagnostic',True).name,'candidate-v7-combined-dt-diagnostic')
  with self.assertRaisesRegex(AssertionError,'explicit final'):select_base('candidate-v7-combined-dt-diagnostic')
 def test_diagnostic_manifest_branch_keeps_selected_base_identity(self):
  from verify_final import diagnostic_metadata
  normal=diagnostic_metadata('candidate-v7-combined-hal','normal-sha')
  experimental=diagnostic_metadata('candidate-v7-combined-dt-diagnostic','diagnostic-sha')
  self.assertFalse(normal['selected']);self.assertEqual(normal['risks'],[])
  self.assertTrue(experimental['selected']);self.assertTrue(experimental['experimental']);self.assertTrue(experimental['risks'])
  self.assertEqual(experimental['sha256'],'diagnostic-sha')
 def test_final_gate_distinguishes_selected_and_default_dtbo(self):
  from assemble import final_gate
  default=final_gate('candidate-v7-combined-hal');diagnostic=final_gate('candidate-v7-combined-dt-diagnostic')
  self.assertTrue(default['default_combined_hal_DTBO_unchanged']);self.assertFalse(default['diagnostic_DTBO_selected'])
  self.assertTrue(diagnostic['selected_base_DTBO_preserved']);self.assertFalse(diagnostic['default_combined_hal_DTBO_unchanged']);self.assertTrue(diagnostic['diagnostic_DTBO_experimental']);self.assertTrue(diagnostic['pstore_risks'])
 def test_early_softdep_cannot_be_satisfied_only_by_late_module(self):
  edges,missing,outside=soft_dependencies('softdep early pre: late\n',{'early','late'},set(),[],{'early'})
  self.assertEqual(missing,[]);self.assertEqual(edges['early'],['late']);self.assertEqual(outside[0]['late_only_providers'],['late'])
  edges,missing,outside=soft_dependencies('softdep early pre: builtin\n',{'early'},{'builtin'},[],{'early'})
  self.assertEqual((missing,outside),([],[]))
 def test_cpio_preserves_wrappedkey_bytes_and_all_non_size_fields(self):
  h=[17,0o100640,0,1000,1,1794750000,0,0,0,0,0,0,0]
  data=b'/data fileencryption=aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized+wrappedkey_v0\n'
  source=OrderedDict([('first_stage_ramdisk/fstab.qcom',(h,data)),('lib/modules/new.ko',(h,b'ELF fixture'))])
  decoded=parse_cpio(make_cpio(source))
  self.assertEqual(decoded['first_stage_ramdisk/fstab.qcom'][1],data)
  for name,(fields,body) in source.items():
   self.assertEqual([v for i,v in enumerate(decoded[name][0]) if i not in (6,11)],[v for i,v in enumerate(fields) if i not in (6,11)])
 def test_graph_rejects_missing_provider_and_blocklisted_dependency(self):
  graph=dependency_graph('/vendor_dlkm/lib/modules/a.ko: /vendor_dlkm/lib/modules/b.ko\nb.ko:\n')
  self.assertEqual(closure(graph,['a']),{'a','b'})
  with self.assertRaisesRegex(AssertionError,'blocklisted'):closure(graph,['a'],['b'])
  with self.assertRaisesRegex(AssertionError,'missing'):closure({'a':['missing']},['a'])
 def test_graph_rejects_cycle(self):
  with self.assertRaisesRegex(AssertionError,'cycle'):closure({'a':['b'],'b':['a']},['a'])
 def test_truncated_cpio_is_rejected(self):
  with self.assertRaises(AssertionError):parse_cpio(b'070701'+b'0'*104)
 def test_real_signed_vendorboot_roundtrip_preserves_all_cpio_entries(self):
  source=(Path(__file__).resolve().parent.parent/'candidate-v7-combined-hal/vendor_boot.img').read_bytes()
  h,ram,dtb,table,bc=vendor_parts(source);entries=parse_cpio(raw_cpio(ram));rebuilt=rebuild_vendor(source,entries)
  nh,nram,ndtb,ntable,nbc=vendor_parts(rebuilt)
  self.assertEqual(parse_cpio(raw_cpio(nram)),entries)
  self.assertEqual((ndtb,ntable[4:],nbc),(dtb,table[4:],bc))
  self.assertEqual(nh[:24]+nh[28:],h[:24]+h[28:])
if __name__=='__main__':unittest.main()
