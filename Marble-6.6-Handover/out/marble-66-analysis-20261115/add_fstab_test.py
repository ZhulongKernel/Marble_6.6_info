from pathlib import Path
p = Path(r"<WORKSPACE_ROOT>\out\marble-66-analysis-20261115\skyward-sparse-20261117\crates\skyward-block\src\fstab.rs")
s = p.read_text(encoding="utf-8")
# find the tests module start
marker = "#[cfg(test)]\nmod tests {"
assert s.count(marker) == 1
idx = s.index(marker)
# insert a new test right after "mod tests {\n    use super::*;\n"
head = s[:idx]
tail = s[idx:]
insert_after = "mod tests {\n    use super::*;\n"
assert insert_after in tail, tail[:200]
new_test = """
    /// A recovery carries its own table in the ramdisk. marble's has
    /// `/system/etc/recovery.fstab` and neither of the two a running system
    /// keeps, so without that path the recovery would have no table at all
    /// and could mount nothing, the metadata partition among them.
    #[test]
    fn a_recoverys_own_table_is_read_as_well() {
        assert!(FILES.contains(&"/vendor/etc/fstab.qcom"));
        assert!(FILES.contains(&"/system/etc/recovery.fstab"));
        let table = "/dev/block/bootdevice/by-name/metadata /metadata ext4 noatime,nosuid,nodev wait,check,formattable\\n";
        let read = entries(table);
        assert_eq!(read.len(), 1);
        assert_eq!(read[0].mount_point, "/metadata");
        assert_eq!(read[0].filesystem, "ext4");
    }
"""
tail = tail.replace(insert_after, insert_after + new_test, 1)
p.write_text(head + tail, encoding="utf-8")
print("test added")
