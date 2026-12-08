# Marble r29 UFS 休眠恢复测试包

r29 以 r28 为基线，将通过模块签名、KCFI 及裸 GKI／Nova 两套符号版本检查的 UFS 主控和 Qualcomm ICE 驱动同步放入 vendor_boot 与 vendor_dlkm。两版内核、Skyward、无线反充入口修复和其它驱动沿用 r28。

当前恢复路径会检查 UFS 供电、lane clocks、参考时钟和 ICE 恢复的错误。ICE BIST 失败时释放本次新增的时钟引用，保留内联加密能力。在设备树确认为 Marble 后，将 UFS 系统休眠等级设为 2，保留 UniPro 链路，运行时等级沿用当前配置。这个策略用于验证休眠唤醒 EIO，待机耗电需实际测量。

## 覆盖升级

- 建议选择当前正在用的内核版本。如果现在用 Nova，仍在第一个菜单按音量下选择 Nova。
- 第二个菜单的音量上为备份，音量下为跳过。当前 Skyward 的只读 Data 模式只能在跳过备份时继续。此时可事先保存配套回退 ZIP。
- 最后一个菜单的音量上为确认。已迁移设备的覆盖路径会更新 vendor_dlkm、vendor_boot、boot 和 recovery，保留现有关闭验证的 vbmeta 和分区大小。Recovery Data 只读时，覆盖的暂存预检阈值为 1.75 GiB。当前槽由 Recovery 识别。
- 回退 ZIP 只接受可识别的已迁移 6.6 Marble 槽位，选与当前相同的内核版本可恢复 r28 的两份 UFS／ICE 模块。完整用户数据备份仍由用户单独保存。

## 实测判定

启动 Android 后，内核日志应出现 `Marble UFS diagnostic: system PM level 2`，UFS 节点的 `spm_lvl` 应为 2。确认熄屏前后 `suspend_stats/success` 增长，再检查 `ufshcd_wl_resume`、`DME_LINKSTARTUP` 和首条块层 EIO。若屏幕黑而 ADB 仍在线，先持续保存内核日志。功耗单独做相同网络和亮屏设置下的隔夜对照。

[故障分析与补丁](sleep-diag/ufs-resume-candidate-20261121/README.zh.md) · [覆盖验证](r29-hypert-mixed/verified.json) · [回退验证](r29-rollback/verified.json)

