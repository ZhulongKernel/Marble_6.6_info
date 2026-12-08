# marble 内核移植「睡死」问题排查报告

- 设备：Redmi `marble` / 23049RAD8C
- 系统：Android 17，`CP2A.260605.016` / `OS4.0.4.0.XPCCNXM`，user/release-keys
- 内核：`Linux 6.6.144-4k-marble-r1 #3 SMP PREEMPT Thu Nov 19 12:00:00 UTC 2026 aarch64`
- Root：KernelSU（`adbd is already running as root`，`context=u:r:ksu:s0`）
- 采集时间：2026-11-21 13:26 ~ 13:50 CST

---

## 一、一句话结论

**不是显示子系统睡死，是 UFS 在 s2idle 恢复阶段 link startup 超时（`-110`），整条 UFS 链路被判定 down 后再也没恢复。
userdata（`dm-51` → `sda33`）和 super（`sda32`）上的所有真实读写全部 EIO，system_server 撑不住自杀，
zygote 进入 SIGABRT 死循环；屏幕本身是好的（DSI 能正常 set mode），只是没人画画面。**

根因在 **UFS 的 suspend/resume 路径（`ufshcd-qcom` + `1d80000.ufsphy_mem`）**，
典型诱因是移植内核里 **clock / regulator / PHY 的 suspend-resume 时序或 `rpm-level`/`spm-level` 配置不对**，
再叠加 **极高频的 suspend/resume 抖动（56 轮/3 分钟，单轮低至 0.15 s）** 把 UFS 打崩。

---

## 二、直接证据链（内核侧，dmesg 时间轴）

### 1. 崩溃瞬间：t = 158.49 s ~ 160.30 s

```
[  155.088780] PM: suspend entry (s2idle)
[  157.684695] PM: suspend entry (s2idle)
[  157.759790] Freezing user space processes completed (elapsed 0.054 seconds)
[  157.837814] cnss: WoW Entry. pcie_time_sync_offset = 18272330

[  158.492435] ufshcd-qcom 1d84000.ufshc: uic cmd 0x16 with arg3 0x0 completion timeout
[  158.494613] ufshcd-qcom 1d84000.ufshc: ufshcd_intr: Unhandled interrupt 0x00000000 (0x00000404, 0x00000400)
[  159.068499] ufshcd-qcom 1d84000.ufshc: uic cmd 0x16 with arg3 0x0 completion timeout
[  159.676514] ufshcd-qcom 1d84000.ufshc: uic cmd 0x16 with arg3 0x0 completion timeout

[  160.284693] ufshcd-qcom 1d84000.ufshc: uic cmd 0x16 with arg3 0x0 completion timeout
[  160.284709] ufshcd-qcom 1d84000.ufshc: link startup failed -110
[  160.284715] ufshcd-qcom 1d84000.ufshc: UFS Host state=0
[  160.284727] ufshcd-qcom 1d84000.ufshc: saved_err=0x0, saved_uic_err=0x0
[  160.284732] ufshcd-qcom 1d84000.ufshc: Device power mode=1, UIC link state=0
[  160.284737] ufshcd-qcom 1d84000.ufshc: PM in progress=1, sys. suspended=1
[  160.284742] ufshcd-qcom 1d84000.ufshc: Auto BKOPS=0, Host self-block=0
[  160.284747] ufshcd-qcom 1d84000.ufshc: Clk gate=1
[  160.284750] ufshcd-qcom 1d84000.ufshc: last_hibern8_exit_tstamp at 0 us, hibern8_exit_cnt=689
[  160.284756] ufshcd-qcom 1d84000.ufshc: last intr at 159759577 us, last intr status=0x400
[  160.284773] ufshcd-qcom 1d84000.ufshc: quirks=0x0, dev. quirks=0x140
[  160.284778] ufshcd-qcom 1d84000.ufshc: UFS dev info: SKhynix  HN8T15DEHKX075   rev A003
[  160.284784] ufshcd-qcom 1d84000.ufshc: clk: core_clk, rate: 300000000
[  160.284791] ufshcd-qcom 1d84000.ufshc: clk: core_clk_unipro, rate: 300000000
[  160.284795] ufshcd-qcom 1d84000.ufshc: clk: core_clk_ice, rate: 300000000
[  160.284997] ufshcd-qcom 1d84000.ufshc: link_startup_fail[0] = 0xffffff92 at 160284708 us
[  160.285004] ufshcd-qcom 1d84000.ufshc: link_startup_fail: total cnt=1
[  160.285009] ufshcd-qcom 1d84000.ufshc: No record of resume_fail
[  160.285013] ufshcd-qcom 1d84000.ufshc: No record of suspend_fail
[  160.285026] ufshcd-qcom 1d84000.ufshc: dev_reset[0] = 0x0 at 879687 us
[  160.285032] ufshcd-qcom 1d84000.ufshc: dev_reset[1] = 0x0 at 157889298 us
[  160.285037] ufshcd-qcom 1d84000.ufshc: dev_reset: total cnt=2
[  160.285041] ufshcd-qcom 1d84000.ufshc: No record of host_reset
[  160.285054] ufshcd-qcom 1d84000.ufshc: HW_H8_ENTER_CNT=0
[  160.285061] ufshcd-qcom 1d84000.ufshc: HW_H8_EXIT_CNT=0
[  160.285068] ufshcd-qcom 1d84000.ufshc: SW_H8_ENTER_CNT=0
[  160.285073] ufshcd-qcom 1d84000.ufshc: SW_H8_EXIT_CNT=0
[  160.299297] ufshcd-qcom 1d84000.ufshc: ufshcd_host_reset_and_restore: Host init failed -110
```

关键判读：

| 字段 | 值 | 含义 |
|---|---|---|
| `uic cmd 0x16` | `DME_LINKSTARTUP` | UIC 层发起 link 建立 |
| `completion timeout` | 连续 4 次 ×1.5 s | 控制器根本收不到 UIC 命令完成中断 |
| `link startup failed` | `-110` (ETIMEDOUT) | **链路没起来** |
| `Device power mode=1` | `UFS_PWR_SLEEP` | 器件一直停在 SLEEP，没被唤醒 |
| `UIC link state=0` | `UIC_LINK_OFF_STATE` | 链路处于 OFF |
| `PM in progress=1, sys. suspended=1` | — | 崩溃发生在系统尚未完全 resume 的时刻（suspend 上下文里） |
| `Clk gate=1` | — | **UFS 参考时钟/门控仍是关的**，这就是 link 起不来的最直接原因 |
| `hibern8_exit_cnt=689` | 689 次 | 短时间内反复 H8 进出，非常异常 |
| `saved_err=0x0, saved_uic_err=0x0` | 全 0 | 没有 PHY 层电气错误 → **不是硬件坏了，是时序/电源没就绪** |
| `quirks=0x0, dev. quirks=0x140` | — | dev quirk 有值，host quirk 空 → 移植时 quirk 表可能没配全 |
| `Host init failed -110` | — | 连 reset+restore 都救不回来 |
| `PHY TX1/RX1 Registers` 全量 dump | 无异常值 | PHY 寄存器读得出来（说明 APB 时钟在），但 link 训练不成功 |
| `HCI Shared ICE Registers` 全 0 | — | ICE（内联加密）也一起躺了 |

`HCI Vendor Specific Registers` 里 `002beb42`、`9c00052c` 等有值，说明 host 寄存器访问正常 —— **问题精确定位在 UIC/PHY 链路训练，不在 APB/AHB 总线**。

### 2. resume 彻底失败：t = 170.03 s

```
[  170.014086] ufshcd-qcom 1d84000.ufshc: SW_H8_EXIT_CNT=0
[  170.015408] UFS_TEST_BUS 00000000
[  170.028338] ufshcd-qcom 1d84000.ufshc: ufshcd_host_reset_and_restore: Host init failed -110
[  170.028369] ufs_device_wlun 0:0:0:49488: ufshcd_wl_resume failed: -110
[  170.028376] ufs_device_wlun 0:0:0:49488: PM: dpm_run_callback(): scsi_bus_resume+0x0/0xc4 returns -110
[  170.028480] ufs_device_wlun 0:0:0:49488: PM: failed to resume async: error -110
[  170.045551] OOM killer enabled.
[  170.045557] Restarting tasks ...
[  170.083789] done.
```

**PM 框架记了 `failed to resume async: error -110` 但系统继续往上跑** —— 这是最致命的一点：
`scsi_bus_resume` 失败没有触发 panic / reboot，系统带着一条死掉的 UFS 链路进入用户态。

### 3. 之后每一次 I/O 都是 EIO

```
[  170.094889] sd 0:0:0:0: [sda] tag#1 UNKNOWN(0x2003) Result: hostbyte=0x07 driverbyte=DRIVER_OK cmd_age=0s
[  170.094908] sd 0:0:0:0: [sda] tag#1 CDB: opcode=0x42 42 00 00 00 00 00 00 00 18 00
[  170.094913] I/O error, dev sda, sector 37332392 op 0x3:(DISCARD) flags 0x0 phys_seg 1 prio class 2
[  170.094998] F2FS-fs (dm-51): Issue discard(1559221, 1559221, 505) failed, ret: -5
```

- `hostbyte=0x07`（`DID_ERROR`）+ CDB `opcode=0x42`（UNMAP/DISCARD）
- `F2FS-fs (dm-51): Issue discard ... failed, ret: -5`（EIO）
- 之后所有 READ/WRITE/DISCARD 都是 `I/O error, dev sda, sector ...`

`dmesg` 里 `I/O error` 共 **378 条**，覆盖 READ / WRITE / DISCARD 三种 op。

### 4. 后续查询也全废：t = 311 s / 632 s 起

```
[  311.871448] ufshcd-qcom 1d84000.ufshc: ufshcd_clkscale_enable_store: failed to scale clocks up -16
[  632.028591] ufshcd-qcom 1d84000.ufshc: __ufshcd_query_descriptor: opcode 0x01 for idn 9 failed, index 0, err = -11
[  633.531431] ... err = -11
[  635.035104] ufshcd-qcom 1d84000.ufshc: ufshcd_read_desc_param: Failed reading descriptor. desc_id 9, desc_index 0, param_offset 2, ret -11
[  645.723030] ufshcd-qcom 1d84000.ufshc: ufshcd_query_attr: opcode 0x03 for idn 3 failed, index 0, err = -11
...（对 22 个 attribute idn 逐个超时）
```

`-16` = EBUSY（时钟树被占住，scaling 无法上频）；`-11` = EAGAIN（UIC 命令队列塞死）。
这就是为什么现在 `cat /sys/devices/.../health_descriptor/*` 全是 `Invalid argument`、`ufs_health` 拿不到真实健康数据。

### 5. 高频 suspend 抖动是重要诱因

`PM: suspend entry/exit` 共 **56 轮**，典型间隔：

```
[  152.055] entry → [  152.374] exit   (0.32 s)
[  152.477] entry → [  152.823] exit   (0.35 s)
[  152.926] entry → [  153.256] exit   (0.33 s)
[  153.358] entry → [  153.711] exit   (0.35 s)
[  153.812] entry → [  153.964] exit   (0.15 s)
[  154.167] entry → [  154.519] exit   (0.35 s)
[  154.698] entry → [  154.986] exit   (0.29 s)
[  155.088] entry → [  155.480] exit   (被 Abort)
[  157.347] entry → [  157.482] exit   (被 Abort)
[  157.684] entry → [  170.106] exit   ← 这一轮 12.4 s，UFS 就是这轮死的
```

大量轮次被强行 Abort：

```
[  155.322097] PM: PM: Pending Wakeup Sources: [timerfd]
[  155.480403] Abort: Pending Wakeup Sources: [timerfd]
[  157.417733] PM: PM: Pending Wakeup Sources: qcom_rx_wakelock
[  157.417750] Freezing user space processes aborted after 0.057 seconds
[  157.482014] Abort: Pending Wakeup Sources: qcom_rx_wakelock
[  157.362132] smcinvoke: process_accept_req: Server id :17 interrupted probaby due to suspend, pid:5074
```

`suspend ns / suspend cycles / resume cycles` 直接暴露 **suspend 与 resume 时间戳几乎相同**：

```
[  155.320643] suspend ns:     155320643169      suspend cycles:       5474968293
[  155.320662] resume cycles:       5723927864
```

**进入 suspend 后 20 µs 就 resume** —— s2idle 根本没生效，只是在疯狂进出 suspend 上下文。
每一轮都走一遍 UFS 的 H8/clock-gate 流程（`hibern8_exit_cnt=689`），最终在某一轮把 link 训练搞崩。

`cnss: WoW Entry`（Wi-Fi 进入 Wake-on-WLAN）出现在每次 suspend 里，`qcom_rx_wakelock` 反复把系统拽回来 —— 这条无线唤醒链是高频抖动的主要来源之一。

---

## 三、用户空间侧的连锁崩塌（证明不是"屏幕问题"）

### 1. 显示子系统正常

```
[  544.753903] [drm:dsi_display_set_mode [msm_drm]] [msm-dsi-info]: mdp_transfer_time=0, hactive=1080, vactive=2400, fps=120, clk_rate=0
[  544.754694] [drm:dsi_ctrl_isr_configure [msm_drm]] [msm-dsi-info]: dsi-ctrl-0: IRQ 344 registered
[  544.947511] screen_state_for_thermal_callback: On, screen_light = 1, 28243
[  544.948709] fpc1540: fpc_screen_state_for_fingerprint_callback:DRM_PANEL_EVENT_UNBLANK
```

`dumpsys SurfaceFlinger`：

```
Display 4630946370515662722 (HWC display 0): port=130 pnpId=QCM
    activeMode={id=1, hwcId=1, resolution=1080x2400, vsyncRate=120.00 Hz, group=0, {normal}}
    orientation=ROTATION_0, isPoweredOn=1
```

DSI 能 set mode、能注册 IRQ、panel 能 UNBLANK、SF 报 `isPoweredOn=1`。
**点屏是通的，黑屏是因为 /data 死了没人能画内容。**

### 2. userdata / super 全 EIO

```
$ touch /data/local/tmp/a.txt
touch: '/data/local/tmp/a.txt': I/O error

$ dd if=/dev/zero of=/data/local/tmp/wt.bin bs=1M count=4
dd: /data/local/tmp/wt.bin: I/O error
0+0 records in
0+0 records out

$ ls -l /data/local/tmp/
-????????? ? ?    ?    ?    app_server
d????????? ? ?    ?    ?    bin.mt.plus
d????????? ? ?    ?    ?    shizuku
```

`/data/local/tmp` 目录本身 `stat` 正常（inode 103、Size 3452），但**所有目录项 inode 都读不出来**。

`/data/cache` 一样：

```
$ cat /data/system/dropbox/SYSTEM_BOOT@1795227253480.txt
cat: ...: I/O error
（11 个 dropbox 文件全 EIO，只有最近一个 1795238427735 偶然读出来了）
```

只读的 erofs 分区也受连带影响（因为 super 也在同一颗 UFS 上）：

```
[  11:05:22] LoadedApk: Suppressed: java.io.IOException: Failed to open dex files from
  /product/priv-app/MirrorOS4/MirrorOS4.apk because: Failed to extract 'classes.dex':
  Failed to extract 'classes.dex': I/O error
```

### 3. system_server 死于 EIO

```
[  11:05:11.342] E DropBoxManagerService: java.io.FileNotFoundException: /data/system/dropbox/drop163.tmp: open failed: EIO
[  11:05:13.475] E AndroidRuntime: Process: com.xiaomi.aicr:cognitionService
[  11:05:13.475] E AndroidRuntime: android.database.sqlite.SQLiteDiskIOException: disk I/O error (code 778 SQLITE_IOERR_WRITE)
[  11:05:15.404] E CriticalEventLog: java.io.FileNotFoundException: /data/misc/critical-events/critical_event_log.pb: open failed: EIO
[  11:05:15.395] W RuntimeInitImpl: dump java trace fail /data/miuilog/stability/jetrace/...tmp: open failed: EIO
[  11:05:27.142] E AppOpHistoryDbHelper: SQLiteCantOpenDatabaseException: Cannot open database
              [unable to open database file (code 14 SQLITE_CANTOPEN): I/O error]
[  11:38:35.250] E AndroidRuntime: DeadSystemException: The system died; earlier logs will point to the root cause
```

`crash_dump` 本身也起不来：

```
[  11:05:16.874] F libc: Crash due to signal: failed to exec crash_dump helper: I/O error
```

→ tombstone 写不进 `/data/tombstones`，最新还是 `2026-10-08`，**这轮崩溃一个 tombstone 都没有**。

### 4. zygote SIGABRT 死循环

`logcat -b crash` 共 4548 行，全是同一个模式，每 5 秒一轮：

```
F libc : Fatal signal 6 (SIGABRT), code -1 (SI_QUEUE) in tid 11135 (app_process64)
F libc : Fatal signal 6 (SIGABRT), code -1 (SI_QUEUE) in tid 11134 (app_process32)
F libc : Crash due to signal: failed to exec crash_dump helper: I/O error
F libc : Crash due to signal: crash_dump helper failed to exec, or was killed
（pid 从 11134 一路涨到 16881，持续 30+ 分钟）
```

`getprop init.svc.zygote` = `restarting`，`init.svc.zygote_secondary` = `restarting`。

### 5. 两种"睡死"形态的区别

| 形态 | 表现 | 本次 |
|---|---|---|
| A：完全僵死 | `dumpsys` 无响应，只剩 56 个 native 服务，`system_server` 不存在 | 13:27 前（第一次） |
| B：Java 活着但 I/O 死 | `system_server` 在跑、`dumpsys power` 能出、屏幕能被唤醒点亮但**所有应用冷启动失败** | 13:27 后（这次） |

两次都是**同一条 UFS 链路 + 同一个 resume 失败**，只是 PM 框架这次让 system_server 撑住了，所以表现为"应用点不开"而不是"整机不动"。

---

## 四、`diskstats` / `interrupts` 客观佐证

### UFS 中断计数冻结

两次采样（间隔 3 分钟）：

```
t1: 142:  50924  1633  8812  5036  3088  0 0 0   GICv3 297 Level  ufshcd
```

对比崩溃前（更早一次采集）：

```
before: 142: 122994  325  8906  4952  4092  0 0 0   GICv3 297 Level  ufshcd
```

注意 **CPU0 计数从 122994 掉到 50924**（重启后重新计数），而 CPU2/3/4 的数值 `8906/4952/4092` → `8812/5036/3088` 基本没涨。
→ 中断还在进，但都是错误中断（`Unhandled interrupt 0x00000000 (0x00000404, 0x00000400)`），**没有正常的命令完成中断**。

### 块层彻底停摆

`/proc/diskstats` 隔 3 秒两次采样，`sda33` / `dm-51` 数值**完全一致**：

```
259 17 sda33 43535 4742 3325424 85064 12257 28 907712 11902 0 41524 110291 534 0 5958168 13324 0 0
254 51 dm-51 47732    0 3325232 95936 11787  0 907712 10316 0 43272 119832 534 0 5958168 13580 0 0
```

（第二次采样一模一样，说明没有任何 I/O 完成。）

### 无 D 状态进程

```
$ ps -A -o PID,PPID,STAT,WCHAN,NAME | grep ' D'
（空）
$ cat /proc/loadavg
1.05 2.74 1.77 1/4361 18795
$ cat /proc/pressure/io
some avg10=0.00 avg60=1.59 avg300=2.10 total=13776155
full avg10=0.00 avg60=1.31 avg300=1.55 total=9470120
```

`loadavg 1min = 1.05` 不低，但 0 个 D 状态进程、`io some avg10=0.00` → **I/O 请求被立刻拒绝（EIO），不是在等**。
这排除了"慢盘/坏道/正在重试"。

### UFS host 寄存器读得出，PHY 寄存器也读得出

```
$ cat /sys/devices/platform/soc/1d84000.ufshc/qcom/...
[Rx,Tx]: Gear[1,1], Lane[2,2], PWR[FAST MODE,FAST MODE], Rate-B
pa_err_cnt_total: 0
dl_err_cnt_total: 0
dme_err_cnt: 0
req_abort_cnt: 0
hw_h8_enter: 0 / sw_h8_enter: 0 / hw_h8_exit: 0 / sw_h8_exit: 0
```

- **`pa_err/dl_err/dme_err/req_abort` 全 0** → 没有物理层电气错误、没有 DME 错误
- `Rate-B` + `Gear[1,1]` + `Lane[2,2]` → link 已降级到最低档（HS-G1 x2），这是 link 恢复失败后被迫的兜底状态
- 所有 `health_descriptor` / `attributes` 读取返回 `Invalid argument` → UIC 命令通道完全不能用

**结论：硬件（Flash 颗粒 + PHY + 电气）没坏，坏的是 host 侧的 suspend/resume 时序。**

---

## 五、时间线总览

| uptime | 墙上时间 | 事件 |
|---|---|---|
| 0 | — | 冷启动，`fsck.f2fs -a` 报 `No error was reported`，checkpoint 干净 |
| 1.99 | — | `F2FS-fs (dm-51): Mounted with checkpoint version = 2fe76606` |
| 4.65 | — | `Invalid f2fs superblock on by-name/userdata` → 走 alternatives 挂载（**移植疑点 1**） |
| 87.9 | — | `dev_reset[0]` 第一次 device reset |
| 94 ~ 155 | — | **56 轮 suspend/resume 抖动**，单轮最短 0.15 s，多轮被 timerfd / qcom_rx_wakelock Abort |
| **158.49** | — | **`uic cmd 0x16 completion timeout`**（DME_LINKSTARTUP 超时开始） |
| **160.28** | — | **`link startup failed -110`，`Host init failed -110`** ← 崩溃点 |
| **170.03** | — | **`ufshcd_wl_resume failed: -110`，`PM: failed to resume async: error -110`**，但系统继续跑 |
| 170.09 | — | 第一条 `I/O error, dev sda` + `F2FS: Issue discard failed, ret: -5` |
| 311.87 | — | `ufshcd_clkscale_enable_store: failed to scale clocks up -16` |
| 544.75 | — | DSI 正常 set mode（说明显示 OK） |
| 632.03+ | — | 全部 `__ufshcd_query_descriptor` / `ufshcd_query_attr` 超时 `-11` |
| 11:05:11 | 10:58 起算 405 s | 第一条 Java 层 EIO（dropbox） |
| 11:38:35 | — | `DeadSystemException: The system died` |

**注意：`diskstats` 里 `sda33` 起始扇区 24858624、大小 470183896，失败扇区 `15168264 / 30393408 / 37388160 / 245372416` 全部落在 userdata 或 super 范围**，与具体 LBA 无关（随机分布）→ **不是某段介质坏，是整条链路不通**。

---

## 六、移植侧需要检查的点（按优先级）

### P0：UFS suspend/resume 时序
1. **`ufshcd-qcom` 的 `rpm-level` / `spm-level` 配置错误**
   `Clk gate=1` + `Device power mode=1(SLEEP)` 同时出现，说明 resume 时 host clock 没先打开就去发 UIC 命令。
   核对 `dtsi` 里 `qcom,rpm-level`、`qcom,spm-level` 是否和官方 `marble` 一致。

2. **PHY 的 `1d80000.ufsphy_mem` suspend/resume 回调**
   `saved_uic_err=0x0` 说明 PHY 没报错，但 link 训练不成功 → 大概率是 PHY 的 **PLL/参考时钟** 未在 resume 早期恢复。
   重点看 `ufs_qcom_phy_power_on/off`、`ufs_qcom_phy_enable_ref_clk` 的调用顺序。

3. **`quirks` 表缺失**
   `quirks=0x0`，`dev. quirks=0x140`。
   官方 kernel 通常会给 `UFS_DEVICE_QUIRK_*`（比如 `DELAY_BEFORE_LINK_STARTUP`、`NO_EXTENDED_HEALTH_DESC`）—— **移植时 host quirk 全空是很可疑的**。
   SKhynix `HN8T15DEHKX075` 在其它 qcom 平台上有已知 quirk 需求，务必比对。

### P1：让 resume 失败能触发重启
```c
// drivers/ufs/host/ufs-qcom.c 附近，或 scsi/ufs 层
// 现在 wl_resume 返回 -110 后系统继续跑，导致"假活"
```
建议在 `ufshcd_wl_resume()` 失败时 `panic("UFS resume failed")`，或至少 `BUG()` +
配置 `kernel.panic_on_rcu_stall=1`（这已经在 cmdline 里了，但没覆盖 PM 路径）。
否则定位成本极高 —— 每次都表现为"随机睡死"。

### P2：suspend 抖动
- `timerfd` 和 `qcom_rx_wakelock` 反复 abort suspend。
- `suspend ns` 与 `resume cycles` 相差 20 µs 说明**根本没睡下去就回来了**。
- 检查 `cnss`（Wi-Fi）的 WoW 配置、以及是否有 driver 在不该拿 wakelock 的时候反复拿。
- `kworker/*-kverityd` 在 `am_cpu` 里出现，说明 dm-verity 一直有工作 —— 检查是否 verity 树读取失败在重试。

### P3：f2fs 挂载方式
```
[  4.653157] init: [libfs_mgr] Invalid f2fs superblock on '/dev/block/bootdevice/by-name/userdata'
[  4.654318] init: [libfs_mgr] mount_with_alternatives(): skipping mount due to invalid magic,
            mountpoint=/data blk_dev=/dev/block/sda33 rec[41].fs_type=f2fs
```
第一遍按 f2fs 挂 **失败**（invalid magic），走 alternatives 才挂上。
虽然最终 `Mount succeeded`，但这本身说明 **superblock 读到的内容不对**，值得单独查（可能是 dm 映射 or 分区偏移问题）。

### P4：f2fs 错误策略
```
/dev/block/dm-51 /data f2fs rw,lazytime,...,errors=continue,checkpoint_merge,fsync_mode=nobarrier
```
`errors=continue` 让 f2fs 在 EIO 后继续"假活"，把问题从"重启一次"放大成"跪几个小时"。
**建议改成 `errors=panic`**，至少 debug 版本。

---

## 七、当前状态（采集时）

```
$ adb shell getprop init.svc.zygote          → running
$ adb shell getprop init.svc.zygote_secondary → running
$ ps -A | grep system_server
  2880  1251 S<L  system_server          ← 活着
$ dumpsys power | grep mWakefulness
  mWakefulness=Awake                      ← 亮屏状态
$ dd if=/dev/zero of=/data/local/tmp/wt.bin bs=1M count=4
  dd: /data/local/tmp/wt.bin: I/O error   ← 但 I/O 全死
```

**屏幕是亮的（DSI 正常、SF `isPoweredOn=1`、panel UNBLANK），但没有任何应用能启动 —— 因为读不到 APK/dex。**

---

## 七点五、二次复现记录（13:51，本次现场）

写报告过程中设备又一次进入睡死，形态与第一次一致：

```
Sat Nov 21 13:51:06 CST 2026
uptime 1461.27 s
getprop init.svc.zygote            -> running
getprop init.svc.system_server     -> (空，已被 init 拉起过多次)
1280  1251 S<L  system_server      （活着）
dumpsys power | grep mWakefulness
  mWakefulness=Asleep              （这次是睡下去的状态）
  mWakefulnessChanging=false

$ dd if=/dev/zero of=/data/local/tmp/zz.bin bs=4096 count=1
dd: /data/local/tmp/zz.bin: I/O error
0+0 records in
0+0 records out
```

要点：
1. `mWakefulness=Asleep` + `mWakefulnessChanging=false` → **PM 认为已经睡稳了，但实际是 UFS 已死**，所以按电源键叫不醒。
2. `system_server` 仍在，`zygote` 仍是 `running` —— 和第一次的 `restarting` 不同，说明这次 system_server 靠重试撑住了，但 I/O 依旧全 EIO。
3. `/data/local/tmp` 能 `ls` 出目录项（page cache 命中），但一个 4096 字节的写就 EIO —— 与第一次完全相同的特征。
4. `qcom/pa_err_cnt_total` 等属性文件这次直接 `No such file or directory`（第一次还在），说明 UIC 命令通道进一步恶化，连属性节点都探测不到了。

结论：**不是偶发，是可稳定复现的 UFS suspend/resume 链路失效；只要进入 s2idle 再回来就有概率打死。**

---

## 八、文件清单

见同目录 `FILELIST.txt`。

- `raw/dmesg_full.txt` —— 完整内核日志（3.0 MB，含全部 UFS/PHY 寄存器 dump）
- `raw/dmesg_158_172.txt` —— **崩溃瞬间核心 14 秒（最关键）**
- `raw/dmesg_after_resume_fail.txt` —— resume 失败后 UFS 反复重试
- `raw/dmesg_ioerr_all.txt` —— 全部 I/O error（378 条）
- `raw/dmesg_pm_events.txt` —— 全部 56 轮 suspend/resume
- `raw/dmesg_ufs_all.txt` —— 全部 UFS 相关行
- `raw/dmesg_f2fs_errs.txt` —— f2fs 挂载与 discard 失败
- `raw/logcat_all.txt` —— 全缓冲 logcat（12.3 MB）
- `raw/logcat_crash.txt` —— zygote SIGABRT 死循环（4548 行）
- `raw/logcat_system.txt` / `logcat_main.txt` / `logcat_events.txt`
- `raw/f2fs_all_stats.txt` —— f2fs sysfs 全量
- `raw/ufs_flags.txt` / `ufs_attributes.txt` / `ufs_health_descriptor.txt` —— UFS 属性
- `raw/proc_diskstats.txt` / `proc_interrupts.txt` / `proc_partitions.txt` / `proc_mounts.txt`
- `raw/getprop_all.txt` / `ps_all.txt` / `blocked_tasks.txt`
- `raw/dumpsys_power.txt` / `dumpsys_activity.txt` / `dumpsys_display.txt`
- `raw/tombstone_list.txt` / `anr_list.txt` / `dropbox_list.txt`
