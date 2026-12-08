import collections
import datetime
import hashlib
import json
from pathlib import Path

O = Path(__file__).resolve().parent
def digest(p):
    return {"size": p.stat().st_size, "sha256": hashlib.sha256(p.read_bytes()).hexdigest()}
def read(name):
    return json.loads((O / name).read_text(encoding="utf-8"))

names = ["libadsprpc.so", "libcdsprpc.so", "libsdsprpc.so", "libmrpc_heap.so",
         "vendor.qti.hardware.dsp-V1-ndk.so", "android.hardware.common-V2-ndk.so"]
artifacts = {"/vendor/lib64/" + n: digest(O / "prepared-rpc" / n) for n in names}
assert (O / "prepared-rpc/libmrpc_heap.so").read_bytes() == (O / "libmrpc_heap.so").read_bytes()
assert (O / "prepared-rpc/android.hardware.common-V2-ndk.so").read_bytes() == (O / "stock-vndk32-common-V2.so").read_bytes()
assert (O / "prepared-rpc/vendor.qti.hardware.dsp-V1-ndk.so").read_bytes() == (O / "rpc-library-inputs/pixel/lib64/vendor.qti.hardware.dsp-V1-ndk.so").read_bytes()
for n, e in read("exports-final.json").items():
    assert e["old_export_count"] == 44 and e["new_export_count"] == 49
    assert not e["missing"] and not e["changed_binding_type_or_visibility"]
for n, e in read("rpc-dynstr-only-delta.json").items():
    assert e["changed_byte_count"] == 13 and e["all_executable_segments_unchanged"]
    assert artifacts["/vendor/lib64/" + n]["sha256"] == e["output_sha256"]
consumers = read("stock-vendor-rpc-consumers.json")
counts = collections.Counter(str(e["bits"]) for e in consumers["consumers"])
assert not consumers["errors"] and counts == {"32": 32, "64": 103}
logs = ["android-loader-test.log", "bridge-host-test.log"]
sphal = (O / 'android-sphal-secure.log').read_text()
assert 'AT_SECURE=1' in sphal and 'RPC_ACTUAL_SPHAL_NAMESPACE_PASS' in sphal
logs.append('android-sphal-secure.log')
for n in names[:3]:
    log = "android-single-" + n + ".log"
    assert n + " RTLD_NOW PASS" in (O / log).read_text()
    assert "empty-fds+3-ints roundtrip PASS" in (O / log).read_text()
    logs.append(log)
for n in ["libmrpc_heap.so", "android.hardware.common-V2-ndk.so"]:
    log = "android-sphal-missing-" + n + ".log"
    assert 'library "' + n + '" not found' in (O / log).read_text()
    assert 'namespace sphal' in (O / log).read_text()
    logs.append(log)
for n in ["libmrpc_heap.so", "android.hardware.common-V2-ndk.so"]:
    log = "negative-" + n + ".log"
    assert 'library "' + n + '" not found' in (O / log).read_text()
    logs.append(log)
manifest = {
    "status": "offline_elf_subset_verified_not_integrated_runtime_unverified",
    "created_utc": datetime.datetime.now(datetime.UTC).isoformat(),
    "image_or_device_writes": False,
    "frozen_candidate_v7_modified": False,
    "formal_release_ready": False,
    "formal_release_blockers": ["required SukiSU Ultra/SuSFS/KPM kernel and matching modules not supplied by this package",
                                "32-bit/MDSP compatibility absent", "DSP, nonempty FD/Binder and camera runtime verification absent",
                                "node mapping and exact new-library label changes not integrated or image-verified"],
    "artifact_scope": "three replaced vendor ARM64 RPC libraries plus three private/new ARM64 dependencies; no partition image",
    "artifacts": artifacts,
    "verification": {
        "observed_command": "bash verify-prepared-rpc.sh", "observed_exit_code": 0,
        "actual_stock_android_linker_and_device_vendor_namespace": "PASS",
        "all_three_together_and_each_independent_process_RTLD_NOW": "PASS",
        "old_exports_including_versions_binding_type_visibility": "PASS",
        "missing_bridge_and_common_negative_controls_expected_exit": 71,
        "private_bridge_failure_errno_truncation_EINTR_contract": "PASS",
        "NativeHandle_empty_fd_plus_three_integer_Parcel_roundtrip": "PASS",
        "NativeHandle_nonempty_fd_Parcel": "NOT_VERIFIED_offline_Binder_driver_absent",
        "actual_DSP_rpc_firmware_sessions_or_camera": "NOT_TESTED",
        "actual_exported_sphal_namespace_system_entry_AT_SECURE_1": "PASS_actual_android_dlopen_ext_RTLD_NOW_all_3_and_two_missing_dependency_negative_controls",
        "application_classloader_namespace_entrypoints": "NOT_TESTED_no_APK_or_ART_runtime",
        "bridge_GNU_RELRO_BIND_NOW_nonexec_stack": "static_ELF_PASS",
        "image_avb_chain_or_super": "NOT_APPLICABLE_no_image_created"
    },
    "direct_vendor_DT_NEEDED_consumer_count": dict(counts),
    "consumer_inventory_scope": consumers["scope"],
    "kernel_uapi_evidence": {"fixed_module_commit": "65014260f19ab34922f2a3a2069a90fc0191bf95",
                             "active_driver": "external frpc_adsprpc",
                             "legacy_getinfo_request": "0xc0045208", "new_driver_and_donor_getinfo_request": "0xc01c520d",
                             "all_ioctl_operations_runtime_compatible": "NOT_PROVEN"},
    "node_open_flags": {"value": "0x800", "meaning": "O_RDONLY|O_NONBLOCK", "not_chr_file_O_RDWR": True},
    "node_and_label_policy_review": "../fastrpc-permission-audit/review.json",
    "required_new_library_label_review": {"/vendor/lib64/"+n: "same_process_hal_file exact path, pending integration validation" for n in names[3:]},
    "evidence": {n: digest(O / n) for n in logs + ["android-loader-inputs.json", "rpc-dynstr-only-delta.json", "exports-final.json",
                "stock-vendor-rpc-consumers.json", "android-parcel-fd-test-environment-limit.log", "rpc_heap_bridge.c", "rpc_link_probe.c", "rpc_sphal_probe.c", "run-sphal.sh", "bridge-elf.txt"]},
    "intermediate_models_not_release_gates": ["recursive-closure.json", "namespace-closure.json"],
    "reproduce": ["closure.sh (source extraction only if cache absent)", "verify-prepared-rpc.sh", "record-elf-evidence.sh", "finalize-prepared.py"]
}
(O / "prepared-rpc-manifest.json").write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
review = read("camera-review.json")
review["status"] = "investigated_offline_RPC64_subset_prepared_images_frozen_runtime_unverified"
review["repair_preparation"]["still_required"] = manifest["formal_release_blockers"]
review["repair_preparation"]["artifact_manifest"] = "prepared-rpc-manifest.json"
review["repair_preparation"]["offline_RTLD_NOW_and_Parcel_integer_tests"] = "PASS_actual_stock_linker_vendor_namespace"
(O / "camera-review.json").write_text(json.dumps(review, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
print(json.dumps({"status": manifest["status"], "artifacts": len(artifacts), "formal_release_ready": False}))
