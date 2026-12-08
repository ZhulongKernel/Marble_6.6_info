# Marble Group E 技术复盘

## 缺陷与修复

Marble 的 5.10 原厂用户态仍使用旧版 `0x98` ioctl。6.6 移植的兼容驱动还把 QSEE 状态 1 的 Listener 10 请求送给一个返回 `-EOPNOTSUPP` 的占位函数。D 组冷启动在 6.489 秒复现该调用，随后 `gfmar` 在约 10.396 秒进入状态 2 续跑。

| 接口 | 5.10 载荷 | 6.6 载荷 | E 处理 |
| --- | --- | --- | --- |
| SERVER_REQ | 4 B | 16 B | 旧缓冲区尺寸零扩展 |
| INVOKE | 24 B | 32 B | 前缀字段兼容，参数按类型转换 |
| ACCEPT | 48 B | 56 B | 双向字段映射，事务 ID 4→24、对象 12→32、缓冲指针 40→48 |
| 参数槽 | 16 B | 24 B | 区分地址／长度与对象 FD，保留有符号句柄 |
| ACK_LOCAL_OBJ | 4 B | 8 B | 旧命令进入既有 ACK 路径 |

E 保持原生 ioctl 行为，通过现有 QSEECom 监听器处理器执行锁、入队和续跑。`smcinvoke_dlkm` 对 `qseecom_dlkm` 增加硬依赖，导出 CRC 为 `0x3eb297e8`。发版不纳入 D 的高频诊断代码。

## 可复用源码

- 仓库 `<WSL_HOME>/marble-release-clean/kernel/vendor-modules-git`，本地分支 `marble/r30-widevine-e`，上游基线 `65014260f19ab34922f2a3a2069a90fc0191bf95`。
- ABI 提交 `f597cef62c294221ebd14b9b9f5e20f53c8c822b`，QSEECom 连接提交 `71f08c82082b97a3ee4e16081fc083cac557fe5a`。[Git format-patch](marble-r30-widevine-e.mbox)
- 只在匹配的 Waipio Marble 模块构建传入 `MARBLE_NATIVE_QSEECOM_LISTENER=y`。共同重编并签名两个模块，检查原生提供者导出、消费者导入、模块签名及两版内核的 CRC。Git 重建模块只在构建 ID 和相应签名上与已刷模块不同。[重建脚本](build-group-e-from-git.sh) · [重建验证](git-rebuild/verification.txt)
- 更新 `6.6.x` 后，重跑 4／16、24／32、48／56 字节覆盖和混合参数槽往返测试，重生成 `modules.dep`，确认 QSEECom 在 SMCInvoke 之前加载；用匹配内核的密钥和 Module.symvers 重验。打包前核对全量文件清单和 AVB 哈希树。[离线镜像记录](e-image-verification.json)

## 实机验收

- E 冷启动中，Listener 10 在 4.193 秒注册，`gfmar` 在 9.525 秒成功加载。用户 0 独立确认可解锁，内部存储可读。短片验证中 `MediaDrm` 为 L1、会话级别为 `HW_SECURE_ALL`，实机呈现 13 帧加密画面。[冷启动及短片](对照与验收.md#e-组-widevine-l1-验收)
- 同一运行中的有线补采，GateKeeper 手输 PIN 6 笔（2.115–23.757 ms），独立 KeyMint TEE AES 操作 7 笔（0.688–10.727 ms），返回全为 0。首次冷启动 PIN 中各 SCM 的逐笔耗时缺失。[SCM 计时](device-E-followup/scm-timing.csv)
- A 槽读回 `e4c54978987a180f504fba97bd7e4de105fb2de5048b09e5378f9f9d3ae86fcf`。B 槽是不同启动基线，且 `vendor_dlkm_b` 没有 extents。需先构建并验证整套匹配的 B 槽镜像后才能同步。后续 OTA 应在目标槽产物生成时应用 E。[槽位预检](device-E-followup/slot-and-debug-check.txt)

- 有线 Media3 官方硬件级流媒体累计播放 211.061 秒，1920×856 SDR，3 次跳转、2 次受控前后台切换，播放器错误 0，安全解码器只初始化一次。用户确认画面正常。退出后 3 个临时安全像素缓冲在第二次 L1 短播结束后的采样归零，未见持续累积。[完播日志](device-E-followup/soak-player-tail-live.log) · [缓冲采样](device-E-followup/soak-dmabuf.txt) · [归零记录](device-E-followup/soak-secure-buffers-after-recheck.txt)
- 当前运行时已关闭四个旧 QSEECom 启动诊断打印点，保留实机验证用的 `vendor_boot`。调试启动参数仍在该镜像内，生产出包时应使用无开机诊断参数的配套镜像并另行验收。[最终状态](device-E-followup/quiet-runtime-and-state.txt)
