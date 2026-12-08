# Marble r31 Group E 动态卡刷包

从已验证的 r30 UFS／Sixzone／CWB 包升级。菜单仍提供裸 GKI 和 Nova。两份内核、Skyward 载荷及其他修复沿用 r30。

## Group E

`vendor_dlkm` 的现场重建只更新两份已实测签名模块与 `modules.dep`。依赖表与实测 E 一致，QSEECom 先于 SMCInvoke 加载。沿用 5.10 原厂的 OEMCrypto、Mink、TA 加载库及 ssgtzd。

`vendor_boot` 按设备读回内容现场重建。在 bootconfig 中撤销先前添加的 `kernel.log_buf_len = "16M"` 和 Group D/E 早期采集使用的 `kernel.qseecom_dlkm.dyndbg`，保留原厂 cmdline、其余 bootconfig、设备树选择和 ramdisk 重建规则。迁移和覆盖两条安装路径均使用同一逻辑。包内继续用组件重建 `vendor`、`vendor_boot` 和 `vendor_dlkm`。

已有 AVB 策略沿用 r30。原厂输入在生成写入清单前验证完整链，已关闭验证的兼容输入按原规则验证重建内容与 Recovery，并保留现有 `vbmeta`。相应查验报告会注明范围。

## 产物

- [卡刷包](Marble-HyperOS-r31-Group-E.zip)
- [SHA-256](package.sha256)
- [双版模块签名、CRC 与依赖](module-verification.json)
- [Group E 实机记录](../r30-widevine/listener10-ab/对照与验收.md)


## 离线验收

| 底包 | 裸 GKI | Nova | AVB／覆盖回归 |
| --- | --- | --- | --- |
| 官方 OS3.0.5.0 | 通过 | 通过 | 两版完整链校验，38 项安装器检查 |
| 官方 OS2.0.215.0 | 通过 | 通过 | 两版完整链校验，38 项安装器检查 |
| 存档的 HyperT | 通过 | 通过 | 保留已有关闭验证的 vbmeta，校验重建分区与 Recovery，四条跨版本／换内核覆盖路径通过，38 项安装器检查 |
| 实测 Group E 的存档镜像 | 通过 | 通过 | 两条覆盖路径均去除诊断项，清理后 vendor_boot 的 SHA-256 与无诊断基线一致 |

模块核对包含两版实际封包内核的嵌入签名证书、模块签名、105／109 个导入 CRC 和 QSEECom 依赖次序。ZIP 对比只更改组件中的两份模块及其依赖表、bootconfig 处理、版本与覆盖清单。裸 GKI、Nova、现有 Skyward、安装器主脚本、DTBO 与其他修复载荷保持原样。

[OS3](os3/verified.json) · [OS2](os2/verified.json) · [HyperT](hypert/verified.json) · [实测 E 存档回放](installed-e/verified.json) · [封包差分](release-delta.json) · [完整 ZIP 审计](portable-audit.json)

所有验收使用 WSL 中的普通文件与只读挂载。未访问手机、刷机或切换槽位。

