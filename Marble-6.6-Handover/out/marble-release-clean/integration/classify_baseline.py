import io, re, sys, zipfile, pathlib, subprocess, gzip
base = pathlib.Path(sys.argv[1])
sys.path.insert(0, str(base / 'final-kernel-pipeline'))
from image_layout import boot_parts, parse_cpio, raw_cpio
z = zipfile.ZipFile(sys.argv[2]); _, kernel, ram = boot_parts(z.read('recovery/skyward-v4'))
print('kernel length and magic:', len(kernel), kernel[:16].hex(), 'arm magic', kernel[56:60].hex())
if kernel.startswith(b'\x1f\x8b'):
    kernel = gzip.decompress(kernel)
elif kernel[:4] in (bytes.fromhex('02214c18'), bytes.fromhex('04224d18')):
    kernel = subprocess.check_output(['lz4', '-dc'], input=kernel)
print(*(x.decode('ascii') for x in re.findall(rb'Linux version [ -~]{10,350}', kernel)), sep='\n')
pattern = re.compile(rb'(?:/home/|/mnt/[a-z]/users/|[a-z]:[/\\]users[/\\])[a-z0-9_.-]+(?:[/\\][a-z0-9_.+-]+){0,7}', re.I)
for name, (_, data) in parse_cpio(raw_cpio(ram)).items():
    matches = sorted(set(pattern.findall(data)))
    if matches:
        print(name, 'sample', matches[:2])
for name in z.namelist():
    if name.endswith('Activate.ps1'):
        print(name, pattern.findall(z.read(name))[:4])
