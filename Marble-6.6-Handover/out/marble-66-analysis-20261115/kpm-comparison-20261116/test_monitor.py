import io,json,runpy,sys,tempfile,unittest
from pathlib import Path
from unittest.mock import patch
SCRIPT=Path(__file__).with_name('monitor_boot_readonly.py')
class P:
 def __init__(self,args,**kw):
  self.args=args;self.returncode=0;assert not any(x in args for x in ['reboot','flash','push','shell'])
 def poll(self):return 0
 def wait(self,timeout=None):return 0
 def terminate(self):raise AssertionError('already exited')
class T(unittest.TestCase):
 def test_online_starts_read_only_capture(self):
  calls=[]
  def run(args,**kw):
   calls.append(args);assert not any(x in args for x in ['reboot','flash','push','shell'])
   data=b'device\n' if args[-1]=='get-state' else b'uid=0(root)\n'
   return type('Result',(),{'returncode':0,'stdout':data,'stderr':b''})()
  with tempfile.TemporaryDirectory() as tmp:
   output=Path(tmp)/'capture'
   with patch.object(sys,'argv',[str(SCRIPT),'--output',str(output),'--seconds','3']),patch('subprocess.run',side_effect=run),patch('subprocess.Popen',P):
    runpy.run_path(str(SCRIPT),run_name='__main__')
   rows=[json.loads(x) for x in (output/'events.jsonl').read_text().splitlines()]
   self.assertIn('streams_started',[x['kind'] for x in rows]);self.assertTrue((output/'pstore-list.txt').exists());self.assertGreaterEqual(len(calls),5)
if __name__=='__main__':unittest.main()
