# 测试 2 崩溃记录复核（完整新日志）

**真实 fatal 已定位：first-stage AVB 找不到 `/dev/block/by-name/recovery_a` → avb_slot_verify / AvbHandle 失败 → `/system` verity 设置及必要早期挂载失败 → init 退出 127 → kernel panic。**

Recovery 物理分区实际存在、测试前与备份 hash 一致，且不在写入集合；主代理确认当前物理 hash 也一致。因此这是该时刻早期用户态所需设备路径不可用，不能说 Recovery 分区丢失或损坏。没有签名拒绝、hash mismatch 或 rollback-index 错误证明密钥错误。

## 新日志与事实

Minidump slot 2 原始 `slot2-md_kmsg.bin`：404,840 bytes，SHA256 `dd82f60bbdc782e1fb56b4d1493361314a01614c4cc405e95b7c43c3af8bb4f1`。派生 `slot2-kernel-log.txt`：409,918 bytes，SHA256 `a10b97e827c7dfec308c30fe7d92416d67d8a3eda9b41c961f0798740d52b687`。以下行号对应派生文本；两个文件不可混用 hash。

| 行号 | 可证明事实 |
|---|---|
| 150 | 实际命令行有 `panic=0 printk.devkmsg=on`。 |
| 2933 | first-stage init 开始。 |
| 4613 | 86 个模块加载成功，393 ms；逐条 Loaded 记录也是 86。 |
| 4700 | 打印等待列表 metadata、super、vbmeta_a、vbmeta_system_a，没有 recovery_a。 |
| 4839–4847 | metadata 对应 sda17，EXT4 检查/卸载和正式 `/metadata` 挂载成功。 |
| 4848–4860 | 建立 odm_a、product_a、system_a、system_ext_a、vendor_a、vendor_dlkm_a、mi_ext_a 共 7 个 logical devices。 |
| 4863，1.759492 s | `Device path not found: /dev/block/by-name/recovery_a`。 |
| 4864–4865 | avb_slot_verify result 2；AvbHandle ENOENT。 |
| 4866–4868 | `/system` verity setup、`/system` 与必要早期挂载失败。 |
| 4869，1.759841 s | init exitcode 0x7f00 panic；4880 行为 exit_group。 |

Kernel identity 为 6.6.144-android15-8-g225ffe72c6f3-4k。新 raw history 第 52 条（21:20:32 / 1.759841 s）与此 console 匹配，不是上一轮第 51 条（20:35:38 / 1.801841 s）。现在应使用“具体 AVB 输入节点 fatal 已确认”，替代之前“init127 真正 fatal 未知”的中间结论。

## 机制边界与离线修正方向

独立解析实际暂存 `attempt-2/vbmeta.img`：flags=0，根链包含 recovery（rollback location 1）和 vbmeta_system（location 2）。原版 first-stage fstab 的 system 行保留 `logical,first_stage_mount,avb=vbmeta_system`。日志等待列表没有 recovery_a，而 libfs_avb 后续需要它；需要让 first-stage 设备节点准备覆盖真实 AVB 依赖。打印等待列表不是所有已初始化设备的完整清单，具体是依赖枚举、uevent/节点建立还是等待/路径机制仍须查源码。

下一步离线核对 fstab avb 列表、DT vbmeta.parts、bootconfig 如何控制节点依赖与初始化，再准备最小独立候选修正。保留 AVB 验证、rollback 保护、Recovery 原字节、原版加密策略及安全配置；不以删 recovery 链、关闭 AVB 或换密钥作为无证据修复。

## 日志采集和验收边界

init 消息不再停在前十条，诊断参数在实际命令行中，成功暴露 fatal：日志修正有效，启动未修复。新 console 没有旧日志的 gh-watchdog bite，最后为 1.762016 s 的 end Kernel panic，不能把上一轮 watchdog 后果搬到本轮。panic=0 出现不单独证明无限停留或所有 watchdog 行为。

模块加载成功不等于硬件全部可用；logical device 创建不等于所有文件系统挂载；metadata 挂载不等于 Data/CE 解密。Android 正常启动、后续 SELinux 阶段与 Data 验收仍未到达。

导出 `xiaomi-last-kmsg.txt` 仍是旧 SHA256 43dfeb8249a1c0a0bd040dd91cc367131004f09690636e1048c2d126e308601c。oops.bin 的四处 first-stage 记录属于 5.10；这不否定新 raw history 与 slot 2 新 console。旧文件扫描及槽位结果保留于同目录 JSON。

本代理只读分析本地日志，未访问手机或改镜像。主代理独占后续设备操作。

追加机制复核：正常系统真实 DT 的 vbmeta/parts 已声明 recovery，donor DT 缺该子树。原版 init 二进制及固定 AOSP15 路径确认该属性直接读入，故仅增加 parts="recovery" 可补节点依赖；无需 compatible/fstab/AVB 开关变化。详见 firststage-avb-source-audit/review.md 与 candidate-v6-dt-dependency-independent-review.json；候选运行与Data仍未验证。
