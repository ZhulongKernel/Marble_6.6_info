"""Record immutable inputs and the limits of this offline IR candidate."""
from pathlib import Path
import hashlib
import json
import subprocess

O=Path(__file__).resolve().parent
R=O.parent.parent
def fingerprint(path):
    path=Path(path)
    return {'path':str(path),'bytes':path.stat().st_size,'sha256':hashlib.sha256(path.read_bytes()).hexdigest()}

service=Path('/mnt/marble-vendor-original/bin/hw/android.hardware.ir@1.0-service')
service_elf=subprocess.run(['llvm-readelf-21','-h','-d',str(service)],text=True,stdout=subprocess.PIPE,check=True).stdout
assert 'ELF64' in service_elf and 'AArch64' in service_elf
(O/'ir-owning-service-elf.txt').write_text(service_elf)
positive=(O/'ir-candidate-positive.log').read_text()
negative=(O/'ir-stock-negative.log').read_text()
assert 'IR_ANDROID_EXACT_CANDIDATE_BOUNDARY_TESTS_PASS' in positive
assert 'valid signal must reach LIRC' in negative
metadata={
 'status':'OFFLINE_CANDIDATE_NOT_DEVICE_ACCEPTED',
 'target':{'path':'/vendor/lib64/hw/consumerir.qcom.so','architecture':'ELF64 AArch64',
     'owner':'root:root','mode':'0644','selinux_context':'u:object_r:vendor_file:s0'},
 'original':fingerprint(O/'stock/lib64/hw/consumerir.qcom.so'),
 'candidate':fingerprint(O/'consumerir.qcom.lirc-candidate.so'),
 'source':fingerprint(O/'consumerir_lirc.c'),
 'abi_header':fingerprint(O/'ir_hal_abi.h'),
 'owning_service':fingerprint(service),
 'owning_service_elf':fingerprint(O/'ir-owning-service-elf.txt'),
 'owning_service_live_maps_evidence':fingerprint(R/'device-test/current-observation-20261116/ir-service-bitness.txt'),
 'runtime_test_inputs':[fingerprint(p) for p in [
     '/var/tmp/marble-ir-lirc-offline/rootfs/apex/com.android.runtime/bin/linker64',
     '/var/tmp/marble-ir-lirc-offline/rootfs/system/lib64/libc.so',
     '/var/tmp/marble-ir-lirc-offline/rootfs/qemu',O/'ir_android_harness']],
 'tests':{
     'original_negative':fingerprint(O/'ir-stock-negative.log'),
     'exact_candidate_android_loader_mock_boundary':fingerprint(O/'ir-candidate-positive.log'),
     'exact_saved_kernel_tx_source':fingerprint(O/'ir-saved-driver-test.json'),
     'candidate_elf':fingerprint(O/'ir-candidate-elf.txt'),
 },
 'required_access_control':{
     'ueventd_line':'/dev/lirc0 0660 system system',
     'file_contexts_line':'/dev/lirc0 u:object_r:ir_spi_device:s0',
     'fragments':[fingerprint(O/'candidate-ueventd.fragment.rc'),fingerprint(O/'candidate-file_contexts.fragment')],
     'no_additional_allow_rules_added':True,
     'live_policy_and_lirc_ioctls_verified':False,
 },
 'scope':{
     'phone_modified':False,'existing_images_modified':False,
     'replaces_only_current_64_bit_owner':True,'32_bit_legacy_module_kept':True,
     'single_service_owner_required':True,
     'cross_process_carrier_write_serialization_provided':False,
     'same_process_transaction_lock':True,
 },
 'remaining_acceptance_gates':[
     'Confirm one sole IR owner with no simultaneous root/direct LIRC senders; lock serializes only same-process calls.',
     'Integrate only into a new reviewed candidate, preserving existing images and rollback.',
     'Verify actual service selection, full loader/CFI and enforcing access to native LIRC ioctls.',
     'Measure waveform/carrier/duty cycle or verify with actual receiver, including odd/even patterns.',
     'Validate regulator/SPI and normal suspend/resume behavior on hardware.',
 ],
}
(O/'ir-candidate-metadata.json').write_text(json.dumps(metadata,indent=2)+'\n')
print(json.dumps({'candidate_sha256':metadata['candidate']['sha256'],'owner_elf64_aarch64':True,'status':metadata['status']},indent=2))
