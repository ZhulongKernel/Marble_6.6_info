from pathlib import Path
O=Path(__file__).resolve().parent;R=O.parent
s=(R/'audio-camera-marble-v2-20261116/verify_avb.py').read_text()
old="[('existing-recovery',R/'stable-20261116-brightness-camera/original/recovery_a_REFERENCE_ONLY.img'),('recovery-v2',R/'recovery-dual-kernel-20261116/recovery-6.6-touch-usb-v2-NOT-TESTED.img')]"
new="[('existing-recovery',R/'stable-20261116-brightness-camera/original/recovery_a_REFERENCE_ONLY.img')]"
assert s.count(old)==1
(O/'verify_avb.py').write_text(s.replace(old,new))
print('Prepared independent AVB verifier')
