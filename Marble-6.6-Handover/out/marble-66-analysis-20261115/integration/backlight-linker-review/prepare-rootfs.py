from pathlib import Path
import json,hashlib,shutil
O=Path(__file__).resolve().parent
R=O.parent.parent
T=Path('/var/tmp/marble-backlight-loader');F=T/'rootfs';F.mkdir(exist_ok=True)
expected={'libmb_blfix.so':'418b94e82414929f5529059df278f018244b965ab8ee17655b8c01ae7ca3fd4f',
          'libsdmcore.nodelete.so':'4d22ad51207b668088821c1ce1aa012d775b9a1cf8d98de6e8130aac2ba56b4b'}
for name,sha in expected.items():
 assert hashlib.sha256((R/'integration/backlight-hal-audit'/name).read_bytes()).hexdigest()==sha
j=json.loads((O/'namespace-closure.json').read_text());assert not j['missing_libraries'],j['missing_libraries']
for e in j['entries'].values():
 p=F/e['logical'].lstrip('/');p.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(e['source'],p)
for logical,source in [('apex/com.android.runtime/bin/linker64',T/'linker64'),('qemu',Path('/usr/bin/qemu-aarch64')),
                       ('linkerconfig/ld.config.txt',R/'device-test/attempt-4/confirmed-resume-failure-143951Z/ld.config.txt')]:
 p=F/logical;p.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(source,p)
for p in [F/'qemu',F/'apex/com.android.runtime/bin/linker64']:p.chmod(0o755)
for d in ['proc','dev','vendor/bin','sys/class/mi_display/disp-DSI-0','sys/class/backlight/panel0-backlight']:(F/d).mkdir(parents=True,exist_ok=True)
for n,v in [('brightness','0'),('max_brightness','4095')]:
 p=F/'sys/class/backlight/panel0-backlight'/n;p.write_text(v);p.chmod(0o666)
print('isolated backlight rootfs prepared, pinned artifact hashes verified')
