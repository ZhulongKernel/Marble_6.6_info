from pathlib import Path
import os,struct,subprocess,time,json
R=Path(__file__).resolve().parent
def case(code,want):
 os.makedirs('/dev/input',exist_ok=True);fifo='/dev/input/event0'
 try:os.mkfifo(fifo,0o600)
 except FileExistsError:pass
 p=subprocess.Popen(['qemu-aarch64',str(R/'keychoice')],stdout=subprocess.PIPE,stderr=subprocess.PIPE)
 try:
  time.sleep(.2)
  with open(fifo,'wb',buffering=0) as f:
   f.write(struct.pack('<qqHHi',0,0,1,code,1))
  out,err=p.communicate(timeout=5);assert p.returncode==0 and out.decode().strip()==want,(p.returncode,out,err)
 finally:
  if p.poll() is None:p.kill();p.wait()
  os.unlink(fifo)
case(115,'yes');case(114,'no')
print(json.dumps({'status':'PASS_QEMU_VOLUME_EVENTS','real_recovery_tested':False}))
