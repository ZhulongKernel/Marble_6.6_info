# SukiSU Ultra / SuSFS / KPM 离线源码集成

当前优先目标是 **6.6 内核下原版 ROM 正常启动并保留、解锁原有 Data**。
本目录只负责独立的后续 root 候选准备，不修改 v3/v4/v4-debug，也不操作手机。
主内核及配套模块尚未完成实际编译，当前不能称为可上机的新增 root 内核。

## 已实际完成

- 官方 SukiSU `builtin` 固定 `f9aa2fec23c3f4a06a935f69dc04cb85b261e7f3`。
  官方主分支指南明确 `builtin` 带 SuSFS；`main` 当前不带其 Kconfig。
- 其 Makefile 引用的官方 SuSFS `gki-android15-6.6` 固定
  `f98f08223bbf469cc0a1542166383d253557fc32`，版本 v2.4.0。
- 官方 KPM 固定 `1c5b608916357ac86a94cc736e235db1fac4a29d`，与 SukiSU
  bridge 的 ABI2 常量一致。三个来源的 commit/tree/日期及已审阅脚本哈希见
  `sources-lock.json`。
- 42 个精确 donor 内核文件（1,938,162 字节）均按 Git blob 核验。
  该子集 **不能用于编译内核**。SuSFS 官方补丁涉及 27 个文件，真实检查并
  实际应用成功；`security/selinux/hooks.c` 四处只是行号偏移，无 reject。
- 主机 `kptools` 已从固定源码实际编译。独立 `kpimg` 先用现有 Clang21
  试编失败，证据保留；改用既有离线 GCC15.2 + AArch64 binutils 实际编译
  成功，未修改源码及官方 map<4KiB/GOT/PLT 等链接断言。
- 已对 **完整 donor boot 头指定的 37,263,872 字节 Image** 做 KPM 静态后处理：
  得到 37,559,920 字节，kptools 能识别元数据，原 Image 最后 64KiB 原位保留。
  `donor-complete-KPM-Image.kpm.json` 是证据；**这不是新编译 SukiSU 内核，
  没有打包进任何候选，也没有手机验收**。

原先用 `pixel/kernel` 的 34,934,624 字节测试输入被确认截断，其结果不作为
完整 Image 证据，纠正记录见 `kpm-gcc15-artifacts/INVALID-TRUNCATED-SMOKE.md`。

## 实际安装与后续检查

1. 完整内核源码、模块与正确 Android Clang18 到齐后，按父目录归档验证器核对，
   提取到 Linux 文件系统的隔离副本。主内核仍必须使用 Android Clang r510928，
   不能用这里的 payload GCC15 或 Clang21 替代。
2. 在 Linux 执行 `python3 integrate_root.py --kernel /absolute/isolated/kernel`
   做预检；追加 `--apply` 才应用。此脚本没有联网行为，不运行 upstream setup。
   donor 实际有 `drivers/kernelsu`（92 个文件），不是顶层 `KernelSU`；脚本
   核对其未修改后移动到不参与编译的 `.root-integration-backup/donor-kernelsu`，
   替换唯一 `drivers/kernelsu` 入口，复用原有一条 Kconfig/Makefile 接线。
   `builtin` 已有 SuSFS KSU hooks，不能再重复套针对原版 KernelSU 的 10 号补丁。
3. 合并 `root-support.config` 与独立 `debug.config` 到 donor config，执行
   `olddefconfig`；检查有效 `.config`、生成头及相对 donor 的安全/ABI 变化。
4. 完整编译主内核、所需模块，保存 build log、vmlinux、Module.symvers。
   `build_main_kernel.sh` 提供预检、配置合并、先 headers_install 再 Image/modules
   的可执行流程；headers_install 必须先完成，否则 SukiSU preinit runner 可能
   被本地 Makefile 禁用，但 fs/exec 的相应 hook 仍在。
   不删除保护导出列表、不关闭 CFI/SCS/SELinux/MODULE_SIG_PROTECT 来规避错误。
5. 独立 KPM payload 推荐按官方 CI 用 Arm GNU12.2.rel1；`build_kpm.sh` 支持
   完全本地 prefix。已成功的 GCC15 路径有 `build_kpimg_gcc15.sh` 可复核。
   `postprocess_kpm.py` 直接调用真实 kptools，检查退出码、Image 大小、元数据、
   原尾部保留，并保留原 Image。upstream wrapper 不传递子进程失败，CMake 还
   能接受一字节 placeholder，因此不能仅凭它退出 0 宣称成功。
6. 对真实新构建运行 `verify_root_build.py --kernel ... --build ...
   --baseline ../pixel/kernel-config.txt --log ... --postprocessed ... --report ...`。
   它同时查有效 config、autoconf、vmlinux feature symbols、日志、symvers 与
   KPM 输出哈希；即使通过，也明确保留 ABI/签名信任及上机验收未完成状态。

## 启动、数据和安全边界

`config-and-data-audit.json` 比较了 stock 与 donor：所查 pstore/printk/IKCONFIG/
kallsyms、fscrypt/inline crypto/fallback、dm-default-key、UFS crypto、F2FS
压缩、EXT4 的配置相同且关键数据项均启用。stock fstab 仍要求
`v2+inlinecrypt_optimized+wrappedkey_v0`，metadata 加密也使用 wrappedkey_v0。
精确源码有 blk-crypto wrapped key、dm-default-key、QTI UFS、ICE 派生软件
secret、SCM 接口链；**接口与 config 存在不等于原数据已成功解密**。
必须再核对实际编译模块、签名信任/CRC、匹配 DT 的 UFS/ICE 依赖和加载顺序，
保留原 vendor keymaster/gatekeeper/TEE 及 metadata/data，最终用真实启动验收。

donor 打开 MODULE_SIG 与 MODULE_SIG_PROTECT，stock 此两项未打开。
新内核自动生成的新 key 不能推出旧签名 generic 模块仍受信任。优先配套重编译
并以同一候选 key 签名所有所需模块；复用 donor 保护模块时需证明原证书信任
链保留。vermagic 相同、CRC 相同均不足以替代该检查。

`debug.config` 保留已有 pstore RAM/console/pmsg 与 printk 时间/调用者；
不全局打开动态调试、不打开 KSU debug，不填写任意 ramoops 物理地址。
父任务需要另行检查匹配 DT 的 reserved-memory；不能仅凭 CONFIG_PSTORE_RAM
声称重启后一定能读到日志。

保留 donor CFI 配置，但 KPM 上游实现会为 KP/KPM 内存安装特定 CFI 例外；
这不是 CFI 安全语义完全不变的承诺，兼容性仍需实际目标启动测试。

来源：[SukiSU 官方集成指南](https://github.com/SukiSU-Ultra/SukiSU-Ultra/blob/main/docs/guide/how-to-integrate.md)、
[所选固定 SukiSU 源码](https://github.com/SukiSU-Ultra/SukiSU-Ultra/tree/f9aa2fec23c3f4a06a935f69dc04cb85b261e7f3)、
[固定 SuSFS Android15-6.6](https://gitlab.com/simonpunk/susfs4ksu/-/tree/f98f08223bbf469cc0a1542166383d253557fc32)、
[固定 KPM](https://github.com/SukiSU-Ultra/SukiSU_KernelPatch_patch/tree/1c5b608916357ac86a94cc736e235db1fac4a29d)。
