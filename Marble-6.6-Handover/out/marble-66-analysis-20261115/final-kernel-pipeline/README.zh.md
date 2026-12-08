# 新主内核最终组装流水线

默认HAL基线为 `candidate-v7-combined-hal`。可选诊断基线必须显式选择并确认实验风险，默认不切换。本目录工具不连接手机，不修改任何冻结基线；新输入未通过全部门禁前，不创建输出镜像目录。

## 实际布局

`inspect.sh` 已从**实际签名镜像**只读挂载检查，结果在 `baseline-layout.json`：vendor_dlkm 内有441个KO（79个GKI + 362个vendor），`vendor/lib/modules` 链接到 `/vendor_dlkm/lib/modules`。保存的设备 lpdump **没有 system_dlkm 分区**，本流程不会虚构该分区。

vendor_boot v4/单 legacy-LZ4 cpio 片段中另有86个 early KO，均为441集合内同名同字节副本；必须同步替换这86个副本。boot v4的原 ramdisk、vendor_boot的所有非模块文件及 cpio 元数据、wrappedkey fstab、DTB/bootconfig/fragment board身份均保留。GKI严格预加载名单保留过滤后的73项；原6项blocklist不回填。

## 输入接口

已实际出包的构建根为 `<WSL_HOME>/marble66-softdep-revision-20261116`；初版新编冻结根 `<WSL_HOME>/marble66-root-build-20261116` 保持原状，但其四项未解析softdep会被最终加载门拒绝：

- `build/Image.SukiSU-SuSFS-KPM` 及同名 `.kpm.json`，必须绑定真实新编 Image、固定KPM来源及原尾部保留证明。
- `build/.config`、`vmlinux`、`System.map`、`Module.symvers`、`modules.builtin`、kernel.release、generated headers、`root-feature-gate.json`。
- **公有**证书 `build/certs/signing_key.x509`；组装不需要读取或复制私钥。
- `staged-441/lib/modules/<release>/*.ko`，必须完整441个新编模块；`staged-441/signed-module-gate.json`记录来源、新字节hash、vermagic、CRC、签名及内核信任绑定。未签名或旧KO不作备用回填。
- 所有真实生成的 Module.symvers。输入检查额外从441实际ELF的 `__ksymtab` 构造已交付provider集合，拒绝借用未打包额外模块的导出满足依赖。

## 已实现门禁

`gate_inputs.py` 独立复验真实KPM Image、source/config/vmlinux哈希、保护配置、内核内可信证书逐字匹配、每KO的CMS签名（`-nointern`仅接受指定可信证书）、完整441身份与新源SHA、vermagic、每import CRC、strong imports及全部provider闭合。86 early模块的provider还必须在内核或86 early集合内。

`module_metadata.py` 在新的临时目录以新441模块重新执行native depmod，不改signed stage。拒绝unknown symbol、缺失/黑名单/循环hard依赖、86 early闭合外溢及无法解析的generated softdep；保留现有load/blocklist名单，只重建dep/alias/softdep，并改为实际 `/lib/modules` 或 `/vendor_dlkm/lib/modules` 路径。

`assemble.py` 只接受分析工作区下**从未存在过的新目录**。全部输入及load门通过后才组装新 boot、vendor_boot、vendor_dlkm 和根vbmeta；其他镜像只建立硬链接。对实签DLKM逐inode核对450项内容/metadata/xattrs；从实签boot重提取新Image、86 early KO与非模块原始输入；保留完整 AVB 公钥/flags/rollback链，仅更新boot/vendor_boot/vendor_dlkm三项父描述符；全部payload、物理容量与动态组空间通过后才构建AOSP super并逐extent读回。只有以上全部通过才产生FINAL-GATE，仍标注独立审查和设备验收待做。

复现命令（仅本地Linux，root只用于EROFS挂载）：

```sh
P=<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/final-kernel-pipeline
python3 "$P/gate_inputs.py" --buildroot <WSL_HOME>/marble66-softdep-revision-20261116 --stage <WSL_HOME>/marble66-softdep-revision-20261116/staged-441
python3 -m unittest discover -s "$P" -p 'test_pipeline.py' -v
python3 "$P/assemble.py" --buildroot <WSL_HOME>/marble66-softdep-revision-20261116 --stage <WSL_HOME>/marble66-softdep-revision-20261116/staged-441 --output <WORKSPACE_ROOT>/out/marble-66-analysis-20261115/A_NEW_NONEXISTENT_OUTPUT_DIRECTORY
```

实际完成的成品是 `candidate-new-kernel-final`，完整输入/新加载元数据/实签450 inode与86 early/完整AVB/super读回均通过，FINAL-GATE仍明确独立成品审查与设备运行未通过。原4项未解析softdep通过隔离源码修订重新编译三模块解决，未直接删成品规则或伪造alias；全部441新签输入重新过门。

9个测试通过，覆盖有效默认/诊断基线、诊断风险元数据、早期softdep不允许仅late满足、真实已签vendor_boot内存重包、wrappedkey字节/cpio权限保存、缺失provider、blocklist、循环及截断cpio；两个实际入口负控确认缺输入/未确认实验基线时不会创建镜像目录。空间门在实际WSL写入流程调用Windows GetDiskFreeSpaceEx、Get-PSDrive、DriveInfo，并与df取较小值，预算完整raw super、四倍新模块字节、512MiB临时余量及6GiB宿主保留；super写入前再次实测。所有JSON状态均区别离线证据与设备验收。
