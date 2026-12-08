# Marble r20 Recovery / r14 system-init — 离线组件重建

这是 **两个独立 ELF、不是可刷 Recovery、不是完整 ZIP**。本轮没有连接手机、调用设备工具、修改镜像、生成 AVB 签名、更新原包或改动上游代码；没有更改软件检测逻辑。只有 `components` 中两份 ELF 是交付给后续装配的候选件。本目录其余内容是本机审计记录，部分刻意记录旧产物命中的个人路径，不要一起进入分发镜像。

| 原 ramdisk 路径 | 本次产物 | 字节 | SHA-256 |
| --- | --- | ---: | --- |
| `system/bin/recovery` | [recovery](components/recovery) | 8,855,936 | `b33413c4d294c285d18560423f0764425e50b724b0782cff627f340631694b01` |
| `skyward/system-init` | [system-init](components/system-init) | 1,041,432 | `4b66f9a1615264e88cab58daadae9afea723e65023c0f71309b939cd100acb29` |

**源码和入口。** 两者均是 [kirklin/skyward](https://github.com/kirklin/skyward) 的 `c5e09f6eb644e75e051b309f98d6745ccbc97d81` 加本地 Marble 修改，不是直接编译上游 HEAD。

- r20：[历史原入口](../../marble-66-analysis-20261115/skyward-marble-20261117/build/marble-keys-r17/build-recovery.sh)，`r20` 分支。用原 job 记录定位最终打好补丁的 workspace，不重新猜补丁顺序。其 14,102 项文件验明与原目录一致。
- r14：[历史原入口](../../marble-66-analysis-20261115/skyward-marble-20261117/build-apex-candidate.sh)，原 `skyward-src` 工作树中的 `skyward-system-init` 包。r14 原镜像、旧目标目录及原 r16 复用文件中的 ELF 哈希一致，也与发布 r20 ZIP 成员一致。原依赖记录指向这个工作树中的 48 个文件；复跑原脚本选定文件的 Git diff，与 r14 归档补丁字节相同。隔离副本 14,100 项验明与原目录一致。详见[证据](source-evidence.json)。
- [构建脚本](build-components.sh)保留项目 `release` profile、锁文件、NDK r29 / API 30 与静态/动态编译区别；只使用本机已有工具链和离线依赖。WSL 在新的 ext4 目录构建并使用私有 Cargo 缓存、target 和临时目录。身份路径在编译阶段使用 Rust remap 替换；没有二进制字符串补丁。[两份源码快照的记录](source-evidence.json)列出来源与 WSL 保留处。[启动/占用保护](run-limited.sh)与构建脚本均拒绝覆盖已存在的一次运行。

**新验证。** [测试与空间汇总](verification-summary.json)：重新运行完整 r20 `cargo test --workspace --release --locked --offline`，48 组，881 passed、0 failed、0 ignored。用已发布的 r20 中原 ELF 作阳性对照，对新旧 ELF 本体扫描主机路径、用户名、主机名、项目名和编译目录（UTF-8、UTF-16LE/BE）；两个新 ELF 的受检项均无命中。Recovery 仍为 AArch64 ELF64 PIE，由 `/system/bin/linker64` 加载，三项 NEEDED 和 213 个导入名均与原件相同；system-init 仍为静态 AArch64 ELF64 EXEC，无解释器、无动态依赖。[详细 ABI 与路径审计](component-audit.json)；[SHA-256 清单](components.sha256)。本次两处任务目录占用采样峰值 2,207,318,016 B，约 2.06 GiB。该值按目录实分配块统计，不是其他并行任务也在用的整块 WSL 虚拟磁盘增量。

**镜像与归属。** 原 r20 的标准 v4 kernel 字段长度为 0（ramdisk-only）；没有可从这个字段识别或重编译的内核。六个以 `/home/work/mnt/miui_codes1/` 为源路径的音频驱动与 `system/etc/copylib.txt` 均和原厂 recovery 中同名内容逐字节一致；未更改这些原厂内容或销除厂商来源。[原包与原厂比对](original-image-audit.json)。71 个 6.6 Fastbootd 模块不是这两个 Rust 组件的输出。本次没有验证将这些 ELF 装入新 ramdisk 后的签名、启动、解密或 OTA；不能据此宣称完整发行物验收或可以刷机。
