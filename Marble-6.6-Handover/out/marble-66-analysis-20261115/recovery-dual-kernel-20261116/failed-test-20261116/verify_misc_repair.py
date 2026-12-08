from pathlib import Path
import hashlib,json,subprocess
O=Path(__file__).resolve().parent;adb=r'C:\adb\platform-tools\adb.exe';original=(O/'misc-before-bcb-repair.img').read_bytes();assert len(original)==4194304 and original[:32].split(b'\0')[0]==b'boot-recovery'
p=subprocess.run([adb,'-s','<DEVICE_SERIAL_1>','exec-out',"su -c 'cat /dev/block/by-name/misc'"],stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=60,check=True);actual=p.stdout
assert len(actual)==len(original) and actual[:32]==bytes(32) and actual[32:]==original[32:]
(O/'misc-after-bcb-repair.img').write_bytes(actual)
result={'status':'PASS_ONLY_BOOT_COMMAND_CLEARED','original_sha256':hashlib.sha256(original).hexdigest(),'new_sha256':hashlib.sha256(actual).hexdigest(),'unchanged_bytes':len(original)-32,'bytes_written':32,'device_data_or_metadata_partitions_written':False}
(O/'misc-repair-verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
