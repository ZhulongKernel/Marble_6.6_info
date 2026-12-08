"""Derive the existing audited offline builder with one extra signed module."""
from pathlib import Path
O=Path(__file__).resolve().parent;R=O.parent
text=(R/'audio-camera-marble-v2-20261116/assemble.py').read_text()
def change(old,new):
 global text
 assert text.count(old)==1,(old,text.count(old))
 text=text.replace(old,new)
change("audio=R/'audio-marble-machine-20261116/machine_dlkm.ko';camera=R/'camera-synx-20261116/camera.ko'", "audio=R/'audio-marble-machine-20261116/machine_dlkm.ko';camera=R/'camera-synx-20261116/camera.ko';goodix=R/'goodix-firmware-guard-20261117/goodix_ts.guard.ko'")
change("(camera,camera.parent/'verification.json')]", "(camera,camera.parent/'verification.json'),(goodix,goodix.parent/'verification.json')]")
change("or k.endswith('/machine_dlkm.ko')", "or k.endswith('/machine_dlkm.ko') or k.endswith('/goodix_ts.ko')")
change("shutil.copyfile(camera,modules/'camera.ko')", "shutil.copyfile(camera,modules/'camera.ko');shutil.copyfile(goodix,modules/'goodix_ts.ko')")
change("[('machine_dlkm.ko',audio),('camera.ko',camera)]", "[('machine_dlkm.ko',audio),('camera.ko',camera),('goodix_ts.ko',goodix)]")
change("[('existing-recovery',R/'kpm-comparison-20261116/control-no-kpm-v2/vbmeta.img'),('recovery-v2',R/'recovery-dual-kernel-20261116/vbmeta-6.6-touch-usb-v2-NOT-TESTED.img')]", "[('existing-recovery',R/'kpm-comparison-20261116/control-no-kpm-v2/vbmeta.img')]")
change("'camera_module_sha256':sha(camera)", "'camera_module_sha256':sha(camera),'goodix_module_sha256':sha(goodix)")
change('replace two late modules', 'replace three late modules')
(O/'assemble.py').write_text(text)
print('Prepared isolated builder; no image written to device')
