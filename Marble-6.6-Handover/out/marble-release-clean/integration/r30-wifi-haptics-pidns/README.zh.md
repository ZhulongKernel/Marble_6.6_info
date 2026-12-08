# Marble 6.6 r30

卡刷 ZIP 为 `Marble-5.10-to-6.6-HyperOS-OS2-OS3-AVB-OFF-r30-WIFI-HAPTICS-PIDNS.zip`。文件大小为 420,088,292 字节，SHA-256 为 `3d10eef20595b279d0ae9c126c755a65eb143c0124ca3e663fc24d7dc8e2702c`。

菜单可选裸 GKI 和 Nova，两版都启用了 `CONFIG_PID_NS`。沿用 r29 现场修补、备份及恢复逻辑和 AVB 处理规则，保留 r29 的 UFS、相机、音频和独立亮度修复。Skyward 采用前一版已经实机验证的 Wi‑Fi 和触摸震动配置，并允许 Data 读写。关于页保留原作者声明及署名，增加适配贡献者 ZeroArch。Recovery 的 AVB 页脚已用 AOSP 测试公钥验证。

| 测试底包 | 裸 GKI | Nova | 安装器模拟 |
| --- | --- | --- | --- |
| 官方 OS2.0.215.0 | 七分区重建及回读通过 | 七分区重建及回读通过 | 36 项通过 |
| 官方 OS3.0.5.0 | 七分区重建及回读通过 | 七分区重建及回读通过 | 36 项通过 |
| 纯净 HyperT | 七分区重建及回读通过 | 七分区重建及回读通过 | 36 项通过 |
| 混合 HyperT | 七分区重建及回读通过 | 七分区重建及回读通过 | 36 项通过 |

混合 HyperT 验证了 r29 和 r30 各自从裸 GKI 换 Nova、从 Nova 换裸 GKI 的覆盖路径，并逐字节核对了覆盖时保留的原 AVB 镜像。四份离线报告的包哈希均对应上面的最终 ZIP。

验收为离线重建和模拟安装。带 Wi‑Fi 和震动的 Skyward 配置此前已经实机验证，本次组合后的完整卡刷 ZIP 尚待实机验证。浏览器仍在独立虚拟机上验证。

实机后续发现，Android 17 搭配 OS3.0.5.0 vendor 时，本包的 Skyward 无法解密 Data。A 槽回读已确认命中本包的 Recovery。取消 Data 只读标记同时关闭了 Marble 的平台加载器，导致 KeyMint 的 Binder 库链接失败。修复版仍使用 r30 版本号。[解密故障现场](decrypt-diagnosis/README.zh.md) · [r30 修复版](../r30-keymint-fix/README.zh.md)
