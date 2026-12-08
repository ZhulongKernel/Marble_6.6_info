# Marble 历史验证归档

- `earlier-gki-nova-builds.tar.zst` 保存两次早期内核构建的配置、符号表、内核、调试 ELF 和模块。归档成员路径从 WSL 的 `<WSL_HOME>` 开始。
- `earlier-device-tests-evidence.tar.zst` 保存早期安装尝试的日志、现场记录和读回样本。归档成员路径从 `device-test` 开始。
- `legacy-incremental-v1-difference.zip` 保存早期卡刷包的安装入口和 SHA-256 对照。v2 中保留的其余 9 个成员内容与 v1 逐项一致。

两个 tar.zst 都通过了压缩流检测和逐项原件比较。SHA-256 文件可用于后续复核。用 `tar --zstd -tf 归档文件` 可查看成员。源码、原厂镜像、回滚备份、现用修复和当前候选 ZIP 继续存放在原目录。
