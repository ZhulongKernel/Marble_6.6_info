import pathlib,json,shutil
R=pathlib.Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115');O=R/'integration/camera-fastrpc-audit';T=pathlib.Path('/var/tmp/marble-rpc-loader');F=T/'rootfs';F.mkdir(exist_ok=True)
j=json.loads((O/'namespace-closure.json').read_text())
for key,e in j['entries'].items():
 dst=F/e['logical'].lstrip('/');dst.parent.mkdir(parents=True,exist_ok=True)
 src=T/'namespaces'/e['namespace']/pathlib.Path(e['logical']).name
 if key in ['default/libadsprpc.so','default/libcdsprpc.so','default/libsdsprpc.so']:src=O/'prepared-rpc'/src.name
 shutil.copyfile(src,dst)
for logical,source in [('apex/com.android.runtime/bin/linker64',T/'linker64'),('vendor/lib64/libmrpc_heap.so',O/'libmrpc_heap.so'),('qemu',pathlib.Path('/usr/bin/qemu-aarch64')),('linkerconfig/ld.config.txt',R/'device-test/attempt-4/confirmed-resume-failure-143951Z/ld.config.txt')]:
 p=F/logical;p.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(source,p)
shutil.copyfile(O/'stock-vndk32-common-V2.so',F/'vendor/lib64/android.hardware.common-V2-ndk.so')
for p in [F/'qemu',F/'apex/com.android.runtime/bin/linker64']:p.chmod(0o755)
(F/'vendor/bin').mkdir(parents=True,exist_ok=True)
(F/'dev').mkdir(exist_ok=True);(F/'proc').mkdir(exist_ok=True)
