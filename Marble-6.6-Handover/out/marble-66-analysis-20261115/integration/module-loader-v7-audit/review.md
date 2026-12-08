# v7 最终签名镜像独立审查

**离线分区门禁通过，运行未验证。** 实际 EROFS只读挂载比较450个条目，唯一payload变化是 `lib/modules/modules.load.gki`：79→73，精确保序排除 kheaders、ptp_kvm、vmw_vsock_virtio_transport、can_raw、can_bcm、can_gw。它们已在原blocklist中；没有删除ko或放开黑名单。

全部441个签名ko逐文件hash、安全标签、权限、owner、mtime等元数据不变；其余模块metadata也全部相同。名单自身只有内容变，元数据不变。73项硬依赖闭包73个完整、不依赖blocked项；全部441个 ELF depends 与合并modules.dep交叉校验无遗漏。上一轮71项有modprobe Loaded，rfkill/libarc4第一阶段先Loaded，73项均有实际成功加载证据；zram仍保留。

v7的vendor及其严格加载脚本与v6同一不可变文件；kernel、vendor_boot（含v6DT修正/ramdisk/bootconfig）、fstab所在vendor、recovery等共11个分区镜像均与v6同inode。没有 `||true` 或强置ready。

独立RSA模幂/PKCS1v1.5校验确认v6/v7根及新vendor_dlkm签名有效；AVB root key、flags0、rollback和recovery/vbmeta_system链字节均不变，仅更新vendor_dlkm hashtree descriptor，且与新leaf descriptor字节一致。另用AVB官方工具对最终33MB vendor_dlkm完整hashtree校验通过。

最终hash：vendor_dlkm `8677e75c951d22874be37a2aaebef99327fd0f8813d6e2b291d123072f659ecf`；vbmeta `d091f40dab4585a216b9c98af20863c410c818f62b5ceb6af44edc44ab160e7d`。

此门禁针对签名分区镜像；完整super重建/extent读回由integration单独完成，不重复昂贵检查。实际vendor硬件加载、既有softdep历史名字、后续SELinux/cgroup/HAL、Android正常启动与Data解密仍须运行结果，不能预报成功。保留Enforcing。

可供测试前审阅：`attempt4-gate.json`。文件级差异、密码验证及完整名单依赖证据见同目录其他JSON。本代理未访问手机或改镜像。
