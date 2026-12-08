# Marble 当前可用组合的恢复点

此目录保存独立镜像副本：`stable/` 是 2026-11-16 用户验收过亮度、相机预览、拍照和前置的 6.6 组合；`original/` 是修改前的原系统组合。15 个文件逐个计算 SHA-256，记录在 `manifest.json`，不依赖原候选目录的硬链接。原 Recovery 只保存为校验副本，禁止把它当作本恢复点需要刷写的镜像。

当前可用相机除了 `stable/` 镜像，还依赖已设置的两项原厂持久属性：`persist.vendor.camera.facesdk.fddisable=1` 和 `persist.vendor.camera.aiscene.disable.function=1`。人脸检测及 AI 场景识别因此暂停；镜像本身并未彻底修复这两个功能。原始属性值为空，备份在 `evidence/camera-optional-ai-properties-original.json`。恢复原值可能重现相机崩溃，应等后续修复及验证后再操作。持久属性通常跨重启保留，固化后尚未为这一点单独重启验收。

这个恢复点不包含用户数据备份，也不对 userdata、metadata、Recovery 或底层引导固件进行刷写。保留原用户数据仍需设备原有的 Data、密钥和相关固件完好。

## 只读检查

在本目录运行 `python state.py verify-local` 可检查 15 个文件哈希；`python state.py check-device` 另外检查设备、槽位、当前七个分区、Recovery、数据解锁和两项设置。后者需要连接原设备、ADB root 和系统已解锁，不会修改手机。

`python restore.py --target stable` 或 `python restore.py --target original` 默认只检查文件并显示计划，不写入手机。实际执行需在确认设备、备份和数据保护后，先进入正常 Fastboot，再显式添加 `--execute`。脚本按之前实测可达的路径先恢复原启动组合，进入原 Recovery fastbootd，恢复所选逻辑分区及完整组合，最后停在 fastbootd，不自动启动 Android。这个新脚本只做过本地计划检查，尚未作为整体在手机上执行；实际使用前应再次复核设备及日志，尤其不能从混合组合启动 Android。

恢复 stable 后，若两项属性不再为 1，可在系统启动并解锁、设备确认为这份 stable 后运行 `python state.py apply-camera-workaround`；工具会核验镜像并记录旧值，再改属性和重启相机服务。`python state.py restore-original-camera-settings` 会恢复备份的空值并重启相机服务；两种操作都是显式命令，不由镜像恢复脚本自动执行。

## 后续修复入口

相机真实问题与 CDSP 会话冲突返回码有关；两项原厂开关只是暂时恢复基础拍摄。传感器列表已恢复，但功能实测、红外、NFC、睡眠唤醒及新内核的 SukiSU Ultra、SuSFS、KPM 仍需单独完成。后续候选应基于独立目录构建，保留这个恢复点，切勿覆盖本目录镜像。
