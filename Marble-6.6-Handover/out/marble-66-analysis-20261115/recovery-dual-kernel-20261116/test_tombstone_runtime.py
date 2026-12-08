"""Run inside bwrap with an isolated /tmp and /dev; no phone access."""
from pathlib import Path
import os,socket,subprocess,time,sys,json,struct,array
O=Path(__file__).resolve().parent
sys.path.insert(0,str(O));from recovery_tombstone_diagnostic import patch_tombstoned
tmp=Path('/tmp');(tmp/'tombstones').mkdir();(tmp/'anr').mkdir()
exe=tmp/'tombstoned';exe.write_bytes(patch_tombstoned((O/'diagnostics-offline/stock-system').read_bytes()));exe.chmod(0o755)
names=['tombstoned_crash','tombstoned_intercept','tombstoned_java_trace'];sockets=[];env=os.environ.copy()
Path('/dev/socket').mkdir(exist_ok=True)
log=socket.socket(socket.AF_UNIX,socket.SOCK_DGRAM);log.bind('/dev/socket/logdw');log.setblocking(False)
for name in names:
 s=socket.socket(socket.AF_UNIX,socket.SOCK_SEQPACKET);s.bind('/dev/socket/'+name);s.listen(4);sockets.append(s);env['ANDROID_SOCKET_'+name]=str(s.fileno())
runtime=O/'diagnostics-offline/runtime/system'
cmd=['qemu-aarch64','-E','LD_LIBRARY_PATH='+str(runtime/'lib64'),str(runtime/'bin/linker64'),str(exe)]
proc=subprocess.Popen(cmd,env=env,pass_fds=tuple(s.fileno() for s in sockets),stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
time.sleep(1);alive=proc.poll() is None
protocol=False; detail='not run'
if alive:
 try:
  client=socket.socket(socket.AF_UNIX,socket.SOCK_SEQPACKET);client.settimeout(3);client.connect('/dev/socket/tombstoned_crash')
  client.send(struct.pack('<B3xii',0,1,os.getpid()))
  response,anc,flags,addr=client.recvmsg(12,socket.CMSG_SPACE(8))
  fds=array.array('i')
  for level,kind,data in anc:
   if level==socket.SOL_SOCKET and kind==socket.SCM_RIGHTS:fds.frombytes(data[:len(data)//fds.itemsize*fds.itemsize])
  assert response[0]==128 and len(fds)==1,(response.hex(),list(fds))
  os.write(fds[0],b'OFFLINE-TOMBSTONE-PROTOCOL-TEST\n');os.close(fds[0])
  client.send(struct.pack('<B3xii',1,0,0));client.close()
  for _ in range(20):
   files=list((tmp/'tombstones').glob('tombstone_[0-9][0-9]'))
   if files:break
   time.sleep(.1)
  assert len(files)==1 and files[0].read_bytes()==b'OFFLINE-TOMBSTONE-PROTOCOL-TEST\n'
  protocol=True;detail='SCM_RIGHTS and completed text tombstone verified in isolated tmpfs'
 except Exception as exc:detail=repr(exc)
if alive:proc.terminate()
try:out,err=proc.communicate(timeout=3)
except subprocess.TimeoutExpired:proc.kill();out,err=proc.communicate()
msgs=[]
while True:
 try:msgs.append(log.recv(8192).decode('utf-8',errors='replace'))
 except BlockingIOError:break
result={'sandbox':'bwrap isolated tmp/dev, QEMU user mode','service_stayed_alive':alive,'synthetic_tombstone_protocol':protocol,'protocol_detail':detail,'stdout':out[-3000:],'stderr':err[-3000:],'logd_messages':msgs[-15:],'warning':'Synthetic request only; Android init, crash_dump64 integration and ARM64 device kernel behavior not verified'}
print(json.dumps(result,indent=2));sys.exit(0 if alive and protocol else 1)
