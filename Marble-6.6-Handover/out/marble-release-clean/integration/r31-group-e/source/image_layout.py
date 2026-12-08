"""Pure parsers/repackers for the exact inherited Android v4 + newc formats."""
import struct,subprocess
from collections import OrderedDict
u32=lambda b,o:struct.unpack_from('<I',b,o)[0]
align=lambda n:(n+4095)//4096*4096
pad=lambda b:b+b'\0'*(align(len(b))-len(b))
def vendor_parts(data):
 h=data[:4096];assert h[:8]==b'VNDRBOOT' and u32(h,8)==4 and u32(h,12)==4096
 rs,ds,ts,tn,te,bs=[u32(h,x) for x in [24,2100,2112,2116,2120,2124]]
 assert tn==1 and ts==te==108
 ro=4096;do=ro+align(rs);to=do+align(ds);bo=to+align(ts)
 ram,dtb,table,bc=data[ro:ro+rs],data[do:do+ds],data[to:to+ts],data[bo:bo+bs]
 assert u32(table,0)==rs and u32(table,4)==0
 assert ram[:4]==bytes.fromhex('02214c18')
 return h,ram,dtb,table,bc
def raw_cpio(ram):return subprocess.check_output(['lz4','-dc'],input=ram)
def parse_cpio(data):
 entries=OrderedDict();offset=0
 while offset+110<=len(data):
  assert data[offset:offset+6]==b'070701'
  hdr=data[offset:offset+110];fields=[int(hdr[6+i*8:14+i*8],16) for i in range(13)]
  name=data[offset+110:offset+110+fields[11]-1].decode();start=(offset+110+fields[11]+3)&~3
  body=data[start:start+fields[6]];assert len(body)==fields[6];offset=(start+fields[6]+3)&~3
  if name=='TRAILER!!!':assert not any(data[offset:]);return entries
  assert name not in entries;entries[name]=(fields,body)
 raise AssertionError('newc trailer missing')
def make_cpio(entries):
 out=bytearray()
 for name,(old,body) in list(entries.items())+[('TRAILER!!!',([0]*13,b''))]:
  fields=list(old);fields[6]=len(body);fields[11]=len(name.encode())+1
  out+=b'070701'+''.join(f'{v:08x}' for v in fields).encode()+name.encode()+b'\0';out+=b'\0'*((-len(out))%4);out+=body;out+=b'\0'*((-len(out))%4)
 return bytes(out)
def rebuild_vendor(data,entries):
 h,ram,dtb,table,bc=vendor_parts(data);raw=make_cpio(entries)
 expected=OrderedDict()
 for name,(fields,body) in entries.items():
  fields=list(fields);fields[6]=len(body);fields[11]=len(name.encode())+1;expected[name]=(fields,body)
 assert parse_cpio(raw)==expected
 ram=subprocess.check_output(['lz4','-l','-9','-c'],input=raw);assert raw_cpio(ram)==raw
 h=bytearray(h);table=bytearray(table);struct.pack_into('<I',h,24,len(ram));struct.pack_into('<I',table,0,len(ram))
 return bytes(h)+pad(ram)+pad(dtb)+pad(bytes(table))+pad(bc)
def boot_parts(data):
 h=data[:4096];assert h[:8]==b'ANDROID!' and u32(h,40)==4 and u32(h,20)==1584 and u32(h,1580)==0
 ks,rs=u32(h,8),u32(h,12);kernel=data[4096:4096+ks];ro=4096+align(ks);ram=data[ro:ro+rs]
 return h,kernel,ram
def rebuild_boot(data,kernel):
 h,old,ram=boot_parts(data);assert kernel[56:60]==b'ARM\x64' and kernel!=old
 h=bytearray(h);struct.pack_into('<I',h,8,len(kernel));return bytes(h)+pad(kernel)+pad(ram)
