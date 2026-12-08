from pathlib import Path
import hashlib,os,json,stat
b=Path('/mnt/marble-dlkm-candidate');n=Path('/mnt/marble-v7-dlkm-audit');norm=lambda s:Path(s.strip()).name.removesuffix('.ko').replace('-','_');block={norm(x.split()[1]) for x in (b/'lib/modules/modules.blocklist').read_text().splitlines() if x.startswith('blocklist ')}
a=(b/'lib/modules/modules.load.gki').read_bytes();z=(n/'lib/modules/modules.load.gki').read_bytes();expected=b''.join(l for l in a.splitlines(keepends=True) if norm(l.decode()) not in block);assert z==expected;old=[norm(x) for x in a.decode().splitlines() if x.strip()];new=[norm(x) for x in z.decode().splitlines() if x.strip()];removed=[x for x in old if x not in new];assert len(old)==79 and len(new)==73 and len(removed)==6

def inventory(root):
 result={}
 for p in [root]+sorted(root.rglob('*')):
  s=p.lstat();v={'mode':s.st_mode,'uid':s.st_uid,'gid':s.st_gid,'mtime_ns':s.st_mtime_ns,'nlink':s.st_nlink,'rdev':s.st_rdev,'xattrs':{k:os.getxattr(p,k,follow_symlinks=False).hex() for k in os.listxattr(p,follow_symlinks=False)}}
  if p.is_symlink():v['link']=os.readlink(p)
  elif p.is_file():v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest()
  result[str(p.relative_to(root))]=v
 return result
x,y=inventory(b),inventory(n);assert x.keys()==y.keys();changed=[k for k in x if x[k]!=y[k]];assert changed==['lib/modules/modules.load.gki'],changed
meta_before=dict(x[changed[0]]);meta_after=dict(y[changed[0]]);meta_before.pop('sha256');meta_after.pop('sha256');assert meta_before==meta_after
ko=[k for k in x if k.endswith('.ko')];assert len(ko)==441 and all(x[k]==y[k] for k in ko)
p=Path('<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/module-loader-v7-audit/actual-filesystem.json');p.write_text(json.dumps({'status':'PASS','mount':'read-only EROFS actual v7 vendor_dlkm image','before_count':79,'after_count':73,'removed_blocklisted_gki':removed,'exact_original_byte_filter_and_order_match':True,'only_changed_entry':changed,'changed_entry_metadata_unchanged':True,'all_441_signed_ko_bytes_and_metadata_unchanged':True,'all_other_paths_content_mode_owner_mtime_link_xattr_unchanged':True,'modules_blocklist_alias_dep_softdep_and_vendor_modules_load_unchanged':True,'file_entries_compared':len(x)},indent=2)+'\n');print(p);print('PASS actual filesystem entries',len(x),'441ko','only list delta',removed)
