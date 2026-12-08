# ⛔ 禁止刷入（DO NOT FLASH）

本目录的 `build/recovery-skyward-marble-6.6.img` 是**离线构建产物**，
从未在手机上运行过。

## 为什么现在不能刷

1. **未上机验证**：显示、触摸、USB、解密、震动、WLAN 全部未验证。
2. **`stock.package` 留空**：推断的 OTA 地址实测 404，配置里已留空。
   本次构建用本地 `stock/recovery.img` 备份，不影响镜像本身。
3. **前车之鉴**：`recovery-dual-kernel-20261116/` 的候选在真机上出现过两次
   SIGSEGV 且 USB 不稳，根因未定位。本候选是否绕开那个根因，未知。

## 如果将来要刷（必须先满足全部前置条件）

- [ ] 重跑 `verify_skyward_avb.py`，镜像 SHA-256 =
      `08786976947d425a644198ed530c364ec3d90e37ae9d7f01901c5eb511dc76cb`
- [ ] 完整备份 `recovery_a`、`vbmeta_a`、`boot_a`、`vendor_boot_a`
- [ ] `fastboot devices` 有响应，确认 Fastboot 可用
- [ ] 明确记录回滚命令

## 最小写入集

**只写 `recovery_a`**：

```
fastboot flash recovery_a recovery-skyward-marble-6.6.img
```

## 明确不写

`boot_a` / `vbmeta_a` / `vendor_boot_a` / `system` / `userdata` / `metadata` /
`ABL` / `XBL` / GPT

## 回滚

```
fastboot flash recovery_a <原始 recovery_a 备份>
```

原始备份位置：`device-readonly/boot-backups/20261115T114714Z/recovery_a.img`

## 失败时

不要覆盖 `misc`。用只读采集脚本抓崩溃证据：

```
python tools/collect_recovery_crash_readonly.py --serial <serial> --output <新目录>
```

采集 `/tmp/tombstones`、`/tmp/recovery66-crash-logcat.txt`、kernel log。

## 绝不以 EDL 作为兜底

见工作区根目录 `AGENTS.md`。任何会导致 ABL/XBL 损坏、或让 Fastboot 无法进入的
操作都不允许。
