# r20 Recovery 离线装配交接：已验证基线，未生成新镜像

**状态：** [准备脚本](prepare-recovery.py)可在 WSL 运行；[真实原包预检](packing-baseline.json)和[两条拒绝路径测试](packing-gates.json)已通过。尚未提供 71 个经验证的新模块，因此完整组装、用测试钥签名、签后新镜像验证均**未执行**，也没有使用旧模块生成候选镜像。脚本无设备端操作，不改现有 ZIP、vbmeta、原签名或分区。

## 真实输入与信任边界

- 完整旧 r20 `recovery` 为 104857600 字节，SHA-256 `ff80e20a70eb8f44dc01c7963338156f19a13b2acd0461fde83f296fa5ab96d0`。实测原 ZIP 的 `recovery/skyward-v4` 是完整镜像的前段，不是整镜像；`recovery/skyward-avb-footer` 是末尾 64 字节，中间省略的全是零。
- [历史验证入口](../../marble-66-analysis-20261115/skyward-marble-20261117/build/marble-ota-r20/verify-r20.py)使用 r18 的离线 `vbmeta_a.img`（SHA-256 `c67f1b0f32b4f814030b3c6746ea6a9789f57e48b27483f7bdb80a3bcb6743ca`）中的 `recovery` chain descriptor。父描述符 `rollback_index_location=1`；叶 `rollback_index=1`、叶 `rollback_index_location=0`、算法 SHA256_RSA4096，flags=0。保持这组参数、原 salt、原 release string；不写父链、不签别的分区。
- 已验证 [AOSP 原仓库的测试夹具目录](https://android.googlesource.com/platform/external/avb/+/refs/heads/main/test/data/)：仅下载了 **公开公钥** [test fixture 公钥](aosp-fixture-public.pem)，Git blob `efd7144661125d024d1153ee75766724acb5485b`。编码出的 AVB 公钥与**旧叶嵌入公钥及存档父链公钥逐字节一致**（SHA-256 `7728e30f50bfa5cea165f473175a08803f6a8346642b5aa10913e9d9e6defef6`）；已用这个公钥验过旧叶签名和旧载荷哈希。
- 若日后已获批准签项目测试镜像，可**在本地显式传入**同一 AOSP `test/data/testkey_rsa4096.pem` 测试夹具；入口只接受官方已公布 blob ID `26db5c3c06ee75de106e07ca47d7b26d7a1d7c6a` 且 AVB 公钥完全相同的本地文件。不自动找钥、下载签名文件、创建新钥或导出私钥。此次不声称本机已有此签名文件。AOSP 测试键公开，不代表 OEM 身份或生产环境安全性。载荷有变就必须生成新签名，能保持的是**同一测试键和既有信任关系**，不是原签名字节。
- 上层 [stage.py](../../marble-66-analysis-20261115/marble-dynamic-cardzip/stage.py#L212-L217) 原本可以用目标 Recovery 的公钥更新待建子链，并在其后生成临时根；此处不调用也不改变这个行为，不以它作为接受任意新公钥的理由。没有保证真实设备的当前信任状态与历史捕获相同。

## 装配前，需要内核构建方提供

1. 70 个非显示 Recovery Fastbootd 模块，一个成员一个同名普通文件。另提供 **独立重建的 Recovery 专属 `msm_drm.ko`**（按本次提供的 11/16 冻结来源，不得用 vendor ALS 版代替）。二者参数分开；同一文件别名拒绝。模块名和每个原件的 SHA 来自实际镜像，见[清单模板](recovery-modules.TEMPLATE.json)。脚本不从旧镜像回填任一新模块。
2. 基于隔离的源码、构建树、签名证书和两版内核符号表，对所有新件的模块签名、信任、依赖和导入 CRC 做独立审验。生成 **实际审验报告**（应列输入/输出 SHA、构建来源、证书、验证命令和结果），以模板另存新的 manifest。逐章填入 71 个 `source_revision` / `rebuilt_sha256`、真实已审报告的相对路径和 SHA；只有审验确实通过，三项 acceptance 才可填 true。打包器校核报告摘要与声明、成员 ELF 和 vermagic 等，不替代内核审验。模板原样使用会失败。此严格版也拒绝与旧件字节一致的模块；如果可重现编译确实产生了相同字节，须单独审核构建日志，不能静默降级。
3. 使用本轮通过离线验证的 [recovery](components/recovery) 和 [system-init](components/system-init)。源码版本、release、881 项测试和 ABI 证据见 [README](README.md)。

## WSL 用法

从本目录运行；`REBUILT_MODULES`、`RECOVERY_MSM_DRM` 和 `ACCEPTED_MANIFEST` 分别指上面的三个**已核验**输入。当前可运行第一条，第二条必须等新模块。默认不签名、不落地候选。

```bash
export TMPDIR=<WSL_HOME>/marble-release-clean/recovery
python3 -B prepare-recovery.py --baseline-only

args=(--modules "$REBUILT_MODULES" --recovery-msm-drm "$RECOVERY_MSM_DRM"
      --recovery components/recovery --system-init components/system-init
      --manifest "$ACCEPTED_MANIFEST")
python3 -B prepare-recovery.py "${args[@]}"  # 在内存回解，先验 969 项
```

仅当内核和模块专项报告、功能回归要求、工作盘余量及项目本地测试签名条件全部确认，且确需**电脑端候选**时，才加 `--test-key "$LOCAL_AOSP_TEST_FIXTURE" --write-candidate`。此分支保留 5 GiB 预算检查，只在 WSL 指定隔离目录中产生 `recovery-r20-clean-OFFLINE.img`，无覆盖发布；先校验签名/内容、最后才发布。不提供刷写指令。

**保留与未验：**原 ramdisk 为 969 项；允许替换两份已钉住的 ELF 和 71 份模块，另外 896 项必须字节一致。所有条目的顺序、mode、uid、gid 等均保留，只允许变化文件的长度字段随内容更新。原厂六个 5.10 音频模块、copylib 路径清单、Fastbootd/OTA 程序及模块清单、脚本和字体都在受保护范围。原 6.6 的 `msm_drm` 和 vendor 分支不能混用。此处没有单独定位到一个名为 Codex 的 Recovery 二进制或测试目标，不能从保留文件推断其功能实测通过；原包功能、真机启动、Fastbootd、OTA 最后槽激活及 Codex 的运行时回归都不能由离线脚本替代。
