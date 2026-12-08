from pathlib import Path


path = Path('crates/skyward-block/src/mount.rs')
old = '''        let parents: HashSet<i32> = top.iter().map(|m| m.pid).chain(rootfs).collect();'''
new = '''        // The return move has the staging mount as its source parent.
        // Linux refuses that move too if the staging parent is shared.
        let staging = all.iter()
            .filter(|m| Path::new(PARK).starts_with(&m.mount_point))
            .max_by_key(|m| m.mount_point.components().count())
            .map(|m| m.mnt_id);
        let parents: HashSet<i32> = top.iter().map(|m| m.pid).chain(rootfs).chain(staging).collect();'''
source = path.read_text()
assert source.count(old) == 1
path.write_text(source.replace(old, new))
