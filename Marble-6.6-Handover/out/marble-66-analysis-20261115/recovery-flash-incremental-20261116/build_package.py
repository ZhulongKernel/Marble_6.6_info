"""Assemble an offline-tested device-specific Recovery ZIP; never flashes a device."""
from pathlib import Path
import hashlib,json,os,zipfile
R=Path(__file__).resolve().parent;W=R.parent;M=json.loads((W/'stable-20261116-brightness-camera/manifest.json').read_text());partial=R/'payload.partial.zip'
final=R/'Marble_OS3.0.5.0_6.6_Stable_A_Recovery_Candidate_v2.zip';assert partial.exists() and not final.exists()
for path,status in [('installer-fixture-results.json','PASS_SHELL_CONTROL_FLOW_FIXTURES_ONLY'),('installer-recovery-shell-fixture-results.json','PASS_SHELL_CONTROL_FLOW_FIXTURES_ONLY'),('recovery-ziptool-readback.json','PASS_EXACT_RECOVERY_ZIPTOOL_QEMU'),('lptools-map-fixture-result.json','PASS_REAL_LPTOOLS_MAP_UNMAP_SYNTHETIC')]:
 assert json.loads((R/path).read_text())['status']==status,path
parts=['boot_a','vendor_boot_a','dtbo_a','vendor_a','vendor_dlkm_a','vbmeta_system_a','vbmeta_a']
installer=(R/'update-binary').read_bytes();assert installer.startswith(b'#!/system/bin/sh\n')
readme='''Marble OS3.0.5.0 Android 15 / previous 6.6 stable candidate

Only the device with serial <DEVICE_SERIAL_1>, slot A, the exact original OS3.0.5.0 source images, and the audited Recovery are supported. This is a seven-partition incremental package, not a full ROM or a userdata backup.

The seven partition contents are from the previously booted and user-tested build: brightness was reported working; basic camera preview/photo/front worked only with persist.vendor.camera.facesdk.fddisable=1 and persist.vendor.camera.aiscene.disable.function=1. This package does not set those persistent properties. Sleep/wake, NFC card copy, IR and all sensors were not accepted as fully working. This is the prior donor kernel, not the later SukiSU Ultra/SuSFS/KPM rebuild.

Offline-only installer validation: exact Recovery shell and zip reader were run under QEMU; synthetic partition resize/map/unmap and injected-failure tests passed. The Recovery ZIP installation itself has not been run on a phone, its snapshot-state query and automatic recovery post-processing are not validated on the device, and interruption can leave the system unbootable. Keep the independent computer-side original/stable backups. Do not erase or format data. Do not automatically reflash recovery or reboot after installing. If a check or write fails, stay in Recovery/Fastboot and restore the full matching backup before attempting Android boot.

The installer refuses unexpected device, slot, source hashes, Recovery, snapshot state, archive contents, missing tools, mounted vendor or invalid block sizes. It writes only boot_a, vendor_boot_a, dtbo_a, vendor_a, vendor_dlkm_a, vbmeta_system_a, vbmeta_a. It neither writes userdata/metadata/recovery/boot firmware nor switches slots.
'''
entries={'META-INF/com/google/android/update-binary':installer,'META-INF/com/google/android/updater-script':b'ui_print("Marble stable Recovery candidate");\n','README.txt':readme.encode('utf8')}
with zipfile.ZipFile(partial,'a',compression=zipfile.ZIP_STORED,allowZip64=False) as z:
 assert not set(entries)&set(z.namelist())
 for name,data in entries.items():
  i=zipfile.ZipInfo(name);i.compress_type=zipfile.ZIP_STORED;i.external_attr=((0o100755 if name.endswith('update-binary') else 0o100644)<<16);z.writestr(i,data)
assert partial.stat().st_size<2**31-1
with zipfile.ZipFile(partial,'r') as z:
 assert len(z.namelist())==len(set(z.namelist()))==10
 assert z.read('META-INF/com/google/android/update-binary')==installer
 for n in parts:
  digest=hashlib.sha256();size=0
  with z.open('images/'+n+'.img') as f:
   for b in iter(lambda:f.read(1024*1024),b''):digest.update(b);size+=len(b)
  expected=M['images']['stable/'+n+'.img'];assert size==expected['bytes'] and digest.hexdigest()==expected['sha256'],n
  print('ARCHIVE_READBACK_PASS',n,flush=True)
os.rename(partial,final)
h=hashlib.sha256()
with final.open('rb') as f:
 for b in iter(lambda:f.read(1024*1024),b''):h.update(b)
summary={'status':'OFFLINE_TESTED_RECOVERY_ZIP_DEVICE_INSTALL_NOT_TESTED','file':final.name,'bytes':final.stat().st_size,'sha256':h.hexdigest(),'archive_image_count':7,'device_install_tested':False,'GUI_upload_completed':False,'camera_persistent_settings_included':False,'only_slot':'a','only_serial':'<DEVICE_SERIAL_1>','known_limitations':['No actual Recovery ZIP install','Real snapshot-state query and Recovery postprocessing unverified','Previous kernel, not new SukiSU Ultra/SuSFS/KPM build','Camera optional-AI properties must already be set','Sleep/NFC/IR/sensor acceptance incomplete']}
(R/'package-verification.json').write_text(json.dumps(summary,indent=2)+'\n');print(json.dumps(summary,indent=2),flush=True)
