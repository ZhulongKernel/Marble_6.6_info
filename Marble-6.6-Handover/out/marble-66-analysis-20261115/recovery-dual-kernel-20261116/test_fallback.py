from pathlib import Path
import json,os,subprocess,tempfile
R=Path(__file__).resolve().parent;f=R.parent/'recovery-flash-incremental-20261116/recovery-fixture'
shell=['qemu-aarch64','-E',f'LD_LIBRARY_PATH={f}/system/lib64',str(f/'system/bin/linker64'),str(f/'system/bin/sh')]
mock='''#!/usr/bin/python3
import os,sys,pathlib
n=pathlib.Path(sys.argv[0]).name
if n=='uname':print(os.environ['RELEASE'])
elif n=='getprop':print(os.environ['SKU'])
elif n=='insmod':
 p=pathlib.Path(sys.argv[1]);
 with open(os.environ['TRACE'],'a') as f:f.write(p.name+'\\n')
 if os.environ.get('FAIL') and os.environ['FAIL'] in p.name:sys.exit(1)
'''
def case(name,release='6.6.144-4k-g225ffe72c6f3-dirty',sku='marble',loaded='',failure='',expected=()):
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);(t/'bin').mkdir();(t/'modules').write_text(loaded);(t/'log').write_text('');(t/'trace').write_text('')
  for n in ['uname','getprop','insmod']:
   p=t/'bin'/n;p.write_text(mock);p.chmod(0o755)
  text=(R/'touch-fallback.sh').read_text().replace('/proc/modules',str(t/'modules')).replace('/recovery_66_',str(t/'recovery_66_'))
  p=t/'script';p.write_text('#!/system/bin/sh\nLOGF='+str(t/'log')+'\n'+text+'\nexit 0\n')
  env={**os.environ,'TMPDIR':str(t),'PATH':str(t/'bin')+':/usr/bin:/bin','RELEASE':release,'SKU':sku,'FAIL':failure,'TRACE':str(t/'trace')}
  q=subprocess.run([*shell,str(p)],env=env,capture_output=True,timeout=15)
  actions=(t/'trace').read_text().splitlines();assert q.returncode==0 and actions==list(expected),(name,q.stderr,actions)
  return {'case':name,'actions':actions,'log':(t/'log').read_text()}
allmods=['recovery_66_'+n+'.ko' for n in ['hwid','panel_event_notifier','xiaomi_touch','fts_touch_spi']]
cases=[case('exact_66',expected=allmods),case('510',release='5.10.236'),case('other_66',release='6.6.1'),case('other_device',sku='other'),case('already_loaded',loaded='hwid 1 0 - Live 0\nxiaomi_touch 1 0 - Live 0\n',expected=[allmods[1],allmods[3]]),case('load_failure_nonfatal',failure='hwid',expected=allmods)]
(R/'fallback-test.json').write_text(json.dumps({'status':'PASS_RECOVERY_SHELL_MOCK_ONLY','cases':cases,'real_device_tested':False},indent=2)+'\n');print('PASS',len(cases),'recovery-shell mocked cases')
