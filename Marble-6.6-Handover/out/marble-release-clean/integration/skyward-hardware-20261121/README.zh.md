# Marble Skyward 硬件修复候选

| 现象 | 实机证据 | 候选修改 |
| --- | --- | --- |
| 亮度滑块不可用 | 背光节点可读，当前面板缺少界面预期的专用属性 | Marble 使用现有面板的设备树亮度上限，并按 sysfs 上限取界 |
| 震动不可用 | Android 有 `qcom-hv-haptics`，Skyward 没有加载该模块 | 恢复加载和驱动依赖，使用标准短时 force-feedback 震动 |
| 打开 Wi-Fi 卡住 | QCA6490 固件已加载，MHI 的 IPCR 通道无驱动绑定，`wlan0` 未创建 | 在 `cnss2` 前加载匹配 `mhi:IPCR` 的 `qrtr-mhi`，保留 supplicant 错误输出 |

ARM64 构建和 892 项源码回归测试通过。Recovery 镜像以测试密钥重新签名，并经过 AVB 回读校验。镜像未刷入，具体硬件修复效果待实机验证。

- [Recovery 镜像](recovery-skyward-marble-6.6-HARDWARE-OFFLINE.img)
- [镜像及源码校验信息](hardware-verified.json)
- [源码补丁](hardware-source.patch)
- [实机 Wi-Fi 日志](skyward-wifi-stall.txt)
- [浏览器离线原型](browser-prototype/README.zh.md)

## Wi‑Fi 与震动实机诊断

1. 临时加载 `qrtr-mhi` 后，QCA6490 连接 WLFW 并完成约 6.2 秒的校准。之后 host driver 仍返回 `-1`。[驱动日志](live-wifi-after-qrtr.txt)
2. Recovery 将 modem 固件绑定到 `/vendor/firmware`，遮住了 WLAN 驱动请求的 `wlan/qca_cld/qca6490/WCNSS_qcom_cfg.ini`。把已安装 vendor 的原厂 INI 放进 Recovery 内存固件目录，只重载 WLAN 客户端模块，`wlan0` 随即出现。[INI 对照](live-wifi-with-ini.txt)
3. 原 `wpa_supplicant` 运行目录的祖先权限是 `0700 root:root`，进程降权为 Wi‑Fi UID 后无法打开配置和套接字。在内存复现同样权限会退出。改用 `/dev/skyward-wlan` 后，PING、事件订阅和扫描命令通过，发现 12 个网络。该轮没有连接网络。[扫描日志](live-wpa-ram-scan.txt)
4. 临时加载 `qcom-hv-haptics` 后注册了 force-feedback 输入设备。18 毫秒短震的上传、播放和清理均返回成功。[震动日志](live-haptics-pulse.txt)

新版 [Wi‑Fi 与震动 Recovery](recovery-skyward-marble-6.6-WIFI-HAPTICS.img) 将上述配置合入 ramdisk，启动时从设备当前 vendor 读取对应板型的 INI。实机上的旧 Recovery 被用作模块和服务的临时验证环境。新版的签名、整镜像 SHA-256 和原 Recovery 的回滚哈希已核对。[校验清单](wifi-haptics-verified.json)

2026-11-21 经用户授权通过 Bootloader Fastboot 写入 `recovery_a` 并启动新版。实机回读的分区 SHA-256 与候选一致，`qcom-hv-haptics` 在启动时自动加载，Recovery 进程成功打开震动输入节点。[刷写日志](wifi-haptics-flash.txt) · [启动回读](wifi-haptics-booted.txt)

实机验收中，新版界面扫描到 23 个 Wi‑Fi 网络。用户在界面成功连接，ADB 核对到链路关联和 IPv4 地址。用户首次未感觉到震动，随后在设置中确认开启触摸震动并将强度设到最高，在界面上感到短震。低强度触感未验证。[实机控制接口日志](wifi-haptics-live-test.txt)
