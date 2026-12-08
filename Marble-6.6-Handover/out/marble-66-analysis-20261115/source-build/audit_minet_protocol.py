"""Read-only stock ELF/provenance audit. Does not load a module or contact a device."""
import base64, hashlib, json, struct
from pathlib import Path
R=Path(__file__).resolve().parent; A=R.parent; S=R/'minet-research-sources'
def sha(b): return hashlib.sha256(b).hexdigest()
class ELF:
 def __init__(self,p):
  self.b=p.read_bytes(); assert self.b[:6]==b'\x7fELF\x02\x01'
  shoff=struct.unpack_from('<Q',self.b,40)[0]; size,n,ns=struct.unpack_from('<HHH',self.b,58)
  self.sections=[struct.unpack_from('<IIQQQQIIQQ',self.b,shoff+i*size) for i in range(n)]
  names=self.raw(self.sections[ns]); self.sec={self.z(names,s[0]):s for s in self.sections}
  sy=self.sec['.symtab']; st=self.raw(self.sections[sy[6]]); self.symbols={}
  for at in range(sy[4],sy[4]+sy[5],sy[9]):
   no,info,other,ndx,val,sz=struct.unpack_from('<IBBHQQ',self.b,at)
   self.symbols[self.z(st,no)]={'info':info,'section':ndx,'value':val,'size':sz}
 def raw(self,s): return self.b[s[4]:s[4]+s[5]]
 @staticmethod
 def z(b,at): return b[at:b.index(b'\0',at)].decode()
 def symbol(self,name):
  s=self.symbols[name]; sec=self.sections[s['section']]
  return self.b[sec[4]+s['value']:sec[4]+s['value']+s['size']]
files=[]
for label in ['dash','dada']:
 for f in json.loads((S/label/'connector-source-lock.json').read_text())['files']:
  b=Path(f['local_path']).read_bytes()
  assert sha(b)==f['sha256'] and len(b)==f['bytes']
  assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()==f['expected_blob']
  files.append(f)
tr=json.loads((S/'official-genetlink-transport.json').read_text()); h=base64.b64decode(tr['content'])
assert hashlib.sha1(b'blob '+str(len(h)).encode()+b'\0'+h).hexdigest()==tr['sha']
(S/'official-marble-genetlink.h').write_bytes(h)
extra_headers=[]
for key in ['netfilter','genl-uapi']:
 t=json.loads((S/('official-'+key+'-transport.json')).read_text()); b=base64.b64decode(t['content'])
 assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()==t['sha']
 (S/('official-marble-'+key+'.h')).write_bytes(b)
 extra_headers.append({'url':t['display_url'],'git_blob':t['sha'],'sha256':sha(b)})
e=ELF(A/'stock/dlkm-files/minet.ko'); fam=e.symbol('minet_nl_family'); ops=e.symbol('minet_nl_ops')
# Offsets from the exact pinned marble-s-oss include/net/genetlink.h, AArch64 LP64.
assert len(fam)==104 and len(ops)==56
family={'name':ELF.z(fam,8),'version':struct.unpack_from('<I',fam,24)[0], 'maxattr':struct.unpack_from('<I',fam,28)[0], 'netnsok_parallel_flags':fam[36], 'n_ops':fam[37], 'n_small_ops':fam[38], 'n_mcgrps':fam[39]}
op={'cmd':ops[44], 'internal_flags':ops[45], 'flags':ops[46], 'validate':ops[47]}
assert family=={'name':'minet_genl','version':1,'maxattr':1,'netnsok_parallel_flags':0,'n_ops':1,'n_small_ops':0,'n_mcgrps':1}
assert op=={'cmd':1,'internal_flags':0,'flags':1,'validate':3}
hooks=e.symbol('minet_hooks'); assert len(hooks)==160
hookfields=[{'pf':hooks[i+24], 'hooknum':struct.unpack_from('<I',hooks,i+28)[0], 'priority':struct.unpack_from('<i',hooks,i+32)[0]} for i in range(0,160,40)]
assert hookfields==[{'pf':2,'hooknum':1,'priority':1},{'pf':2,'hooknum':3,'priority':-1},{'pf':10,'hooknum':1,'priority':1},{'pf':10,'hooknum':3,'priority':-1}]
report={'status':'RESEARCH_ONLY_NOT_INTEGRATION_READY','verified_source_files':files,'official_marble_header':{'url':tr['display_url'],'git_blob':tr['sha'],'sha256':sha(h)}, 'stock_module':{'path':str(A/'stock/dlkm-files/minet.ko'),'sha256':sha(e.b),'family':family,'operation':op,'hooks':hookfields,'policy_symbol_size':e.symbols['minet_genl_policy']['size'],'policy_in_zero_BSS':e.sections[e.symbols['minet_genl_policy']['section']][1]==8}, 'userspace':{'path':str(A/'stock/selected/bin/minetd'),'sha256':sha((A/'stock/selected/bin/minetd').read_bytes()),'send_cmd_version_attr':[1,1,1],'send_VA':'0x5328..0x5358','add_single_uid_VA':'0x6164..0x61ac','delete_single_uid_VA':'0x62fc..0x6348','receive_maxattr':1,'receive_VA':'0x5428..0x5454','record_stride':56,'receive_uid_count_offsets':[4,8],'receive_consumer_VA':'0x698c,0x67c8'},'wire':{'endianness':'LE for scalar fields; IPv4/IPv6 address arrays retain network byte order','request_header':{'version_u16':0,'operation_u16':2,'count_u32':4,'uid_u32_array':8},'request_ops':{'1':'add','2':'delete','3':'clear'},'report_header':{'version_u16':0,'reserved_u16':2,'uid_u32':4,'count_u16':8,'reserved_u16_2':10,'records':12},'record_size':56,'record':{'protocol_u8':0,'reserved_u8':1,'family_u16':2,'peer_port_u16_host_order':4,'host_port_u16_host_order':6,'peer_addr_16bytes':8,'host_addr_16bytes':24,'rx_packets_u32':40,'rx_bytes_u32':44,'tx_packets_u32':48,'tx_bytes_u32':52},'notification':{'cmd':2,'attr':1,'portid':0,'multicast_group':'minet_event'}},'differences':{'dash_dada_both':['maxattr4 rather than stock1','four request operations1/3/5/6 rather than stock cmd1 only','TC limiter and IDLETIMER subsystem absent from old Marble ELF','dada ThinLTO/codegen equivalence claims target other stock binaries and are not imported'],'not_proven':['All packet filters and conntrack/socket UID corner cases compatible','miwill_genl second-family availability','Full daemon startup or feature success','Concurrency, failure recovery, actual suspend/wakeup effect']},'no_module_built_or_loaded':True,'frozen_build_stage_changed':False,'phone_access':False}
(R/'minet-protocol-source-audit.json').write_text(json.dumps(report,indent=2,ensure_ascii=False)+'\n')
report['extra_official_layout_headers']=extra_headers
(R/'minet-protocol-source-audit.json').write_text(json.dumps(report,indent=2,ensure_ascii=False)+'\n')
print(json.dumps({'verified_source_files':len(files),'stock_family':family,'stock_op':op,'hooks':hookfields},ensure_ascii=False))
