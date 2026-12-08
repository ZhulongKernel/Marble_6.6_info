"""Read-only ELF/firmware verification; never edits image or device data."""
import hashlib, json, struct
from pathlib import Path
P=Path(__file__).resolve().parent
def sha(b): return hashlib.sha256(b).hexdigest()
measured=json.loads((P/'measured-test-results.json').read_text())
for name,digest in measured['inputs'].items():
    assert sha((P/name).read_bytes())==digest, 'test input changed: '+name
assert all(t['passed'] and t['exit_code']==t['expected'] for t in measured['tests'].values())
def elf(name):
    b=(P/name).read_bytes()
    assert b[:6]==b'\x7fELF\x02\x01'
    h=struct.unpack_from('<16sHHIQQQIHHHHHH',b)
    assert h[2]==183
    ph=[struct.unpack_from('<IIQQQQQQ',b,h[5]+i*h[9]) for i in range(h[10])]
    sh=[struct.unpack_from('<IIQQQQIIQQ',b,h[6]+i*h[11]) for i in range(h[12])]
    st=sh[h[13]]; strings=b[st[4]:st[4]+st[5]]
    sections={strings[s[0]:].split(b'\0',1)[0].decode():s for s in sh}
    def contents(n):
        s=sections[n]; return b[s[4]:s[4]+s[5]]
    for x in ph:
        if x[0]==1:
            assert x[5]<=x[6] and x[2]+x[5]<=len(b)
            assert x[2]%x[7]==x[3]%x[7]
            assert x[1]&3 !=3, 'writable executable segment'
    dyn=contents('.dynamic'); ds=contents('.dynstr')
    tags=list(struct.iter_unpack('<qQ',dyn))
    needed=[ds[v:].split(b'\0',1)[0].decode() for t,v in tags if t==1]
    relro=[(x[3],x[3]+x[6]) for x in ph if x[0]==0x6474e552]
    def protected(n):
        s=sections[n]; return any(a<=s[3] and s[3]+s[5]<=z for a,z in relro)
    return b,contents,needed,protected,ph
original, oc, on, op, oph=elf('touchfeature-hal')
patched, pc, pn, pp, pph=elf('touchfeature-hal.compat-relro')
assert pn==['libmarble_touch_compat.so']+on
unchanged=['.text','.plt','.rela.dyn','.relr.dyn','.rela.plt','.gnu.version','.gnu.version_r','.gnu.hash','.data.rel.ro','.got','.got.plt','.preinit_array','.init_array','.fini_array']
for n in unchanged: assert oc(n)==pc(n),n
assert pp('.got') and pp('.got.plt') and pp('.data.rel.ro')
assert op('.dynamic') and pp('.dynamic')
assert len([p for p in pph if p[0]==0x6474e552])==2
firmware={}
for name in ['goodix_firmware_TM.bin','goodix_firmware_TM_Second.bin','goodix_cfg_group_TM.bin','goodix_cfg_group_TM_Second.bin']:
    a=(P/('stock-'+name)).read_bytes(); b=(P/('pixel-'+name)).read_bytes()
    assert a==b
    firmware[name]={'bytes':len(a),'sha256':sha(a),'identical':True}
    if 'firmware' in name:
        assert a[17:25]==b'9916R\0\0\0'
        firmware[name].update(pid=a[17:25].rstrip(b'\0').decode(),version=a[25:29].hex())
report={'status':'experimental binary adaptation; not full HAL or runtime validation',
 'service_original_sha256':sha(original),'service_patched_sha256':sha(patched),
 'shim_sha256':sha((P/'libmarble_touch_compat.so').read_bytes()),
 'dependency_order':pn,'unchanged_sections':unchanged,
 'load_alignment_and_no_wx':'PASS','got_relro':'preserved',
 'dynamic_relro':'PASS: dedicated second RELRO protects new metadata segment0x10000..0x12000; original RELRO unchanged',
 'loader':{'live_AT_SECURE':1,'LD_PRELOAD':'ignored; rejected design',
           'measured_tests':measured,
           'namespace':'live vendor namespace permits /vendor/lib64',
           'on_device_SELinux_map_readlink':'not tested'},
 'firmware':firmware,
 'fingerprint':{'core_ioctl_numbers':'official libgf_hal disassembly matches new gf_spi.h',
 'gap':'official gf_hal_send_key_event uses0x40086709; stock driver implements it; Pixel driver omits SUPPORT_NAV_EVENT path',
 'unproven':'TEE transport, netlink notifications, power sequencing and actual authentication not runtime validated'},
 'scope':'shim supports only primary-id0 doubletap14 and singletap21; all other unsized T ioctls reject on verified touch fd'}
(P/'binary-adaptation-evidence.json').write_text(json.dumps(report,indent=2)+'\n')
# Exact reconstructable delta with original hash precondition.
ranges=[]; i=0
while i<len(patched):
    if i<len(original) and original[i]==patched[i]: i+=1; continue
    start=i; i+=1
    while i<len(patched) and (i>=len(original) or original[i]!=patched[i]): i+=1
    ranges.append({'offset':start,'hex':patched[start:i].hex()})
replay=bytearray(original); replay.extend(b'\0'*(len(patched)-len(replay)))
for x in ranges: replay[x['offset']:x['offset']+len(bytes.fromhex(x['hex']))]=bytes.fromhex(x['hex'])
assert bytes(replay)==patched
(P/'touchservice-exact-delta.json').write_text(json.dumps({'base_sha256':sha(original),'output_sha256':sha(patched),'output_length':len(patched),'ranges':ranges},indent=2)+'\n')
print('PASS: exact replayable ELF delta, dependency order, unchanged code/relocations/version tables, alignment, dual RELRO, 4 matching firmware files')
