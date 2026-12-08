import hashlib,json,subprocess
from pathlib import Path
P=Path(__file__).resolve().parent
cmd=['/usr/bin/cc','-std=c11','-O1','-g','-Wall','-Wextra','-fsanitize=address,undefined','-fno-omit-frame-pointer',str(P/'test_protocol.c'),'-o',str(P/'test_protocol')]
c=subprocess.run(cmd,text=True,capture_output=True)
r=subprocess.run([str(P/'test_protocol')],text=True,capture_output=True) if c.returncode==0 else None
data={'scope':'HOST_ONLY_THROWAWAY_NO_KERNEL_MODULE_NO_NETWORK','compiler':subprocess.run(['/usr/bin/cc','--version'],text=True,capture_output=True).stdout.splitlines()[0], 'command':cmd,'compile_exit':c.returncode,'compile_stdout':c.stdout,'compile_stderr':c.stderr,'run_exit':r.returncode if r else None,'stdout':r.stdout if r else '', 'stderr':r.stderr if r else '', 'inputs':{x.name:hashlib.sha256(x.read_bytes()).hexdigest() for x in [P/'test_protocol.c',P/'protocol.c']}}
name='pass' if r and r.returncode==0 else 'red'
(P/(name+'-test-result.json')).write_text(json.dumps(data,indent=2)+'\n')
print(json.dumps(data,indent=2));raise SystemExit(0 if r and r.returncode==0 else 1)
