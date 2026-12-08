# Attempt 4 灭屏与唤醒只读审查

当前结论：日志能解释多次灭屏是 framework 主动下发 OFF/DOZE；不能据此判定用户遇到的“唤醒后仍不亮”正常。没有修改镜像或访问手机。用户后来报告第二次启动可用原密码解锁且个人数据正常；现已有该次完整成功日志对照。

- `wake-failure-142105Z/logcat.txt:16252` 确认 PID6170 是 `com.android.systemui`、UID1000。34816/34819 行的 22:18:22 application sleep 是 SystemUI 请求，不是未知第三方应用。现有日志没有证明其精确调用分支；不能直接归因于触摸、距离传感器或电源键。
- 同日志39802行在22:19:06.966因生物识别唤醒，40462行22:19:16.967因timeout休眠，相隔10.001秒。`screen-off-141919Z/power.txt` 的用户设置600000ms被 WM override10000ms覆盖，effective timeout明确10000ms。AOSP Android15的NotificationShadeWindowControllerImpl.applyUserActivityTimeout会为锁屏窗口指定超时，这是机制参考；小米实际资源值和具体窗口调用还未独立抽取，不能声称已反编译确认ROM具体分支。
- 显示历史先收到policy OFF，随后screen OFF，再DOZE；power proximity=false，blockScreenOn=false。记录显示framework有意关闭显示，不支持把这一组状态当作内核、SystemUI或SF当场死亡。
- 后来的用户不可唤醒症状仍需调查。`wake-probe/state-0.txt:11,1330,1362-1365` 在最近唤醒约176ms时为Awake/BRIGHT/ON、framework brightness=0.09942313，screenReady=true；mWakefulnessChanging仍true。顶部sysfs值为0/0/4，它们先于dumpsys采集，非原子快照。此证据提示需要检查framework到HAL/驱动的落地状态，但不能证明亮度永远卡0。后续日志文件为空，不能证明重启、panic或具体失联原因。
- `wake-failure-142105Z/logcat.txt` 有反复citsensorservic原生崩溃，属于真实兼容缺口；没有证明它直接触发上述休眠。独立代理正在审查其OEM显示事件接口和空vector问题。

显示ABI已证实的范围：固定6.6 modules源码`65014260f19ab34922f2a3a2069a90fc0191bf95`中feature8是`SDE_CP_CRTC_DSPP_SIXZONE`，不是GAMUT。属性`SDE_DSPP_PA_SIXZONE_V{1|2}`（活跃major尚未独立确定）使用`sizeof(drm_msm_sixzone)`，当前结构4648字节，日志用户态blob3104字节被长度检查以EINVAL拒绝。新结构有sat_adjust_p0/p1和curve_p2[384]。假定旧结构截至curve则sizeof为3104，与日志吻合，但尚未取得对应旧官方header，故旧布局仍是待证假设。尤其新sat_adjust_p0位于3100，旧结构最后4字节是尾部padding，不能盲目整块拷贝3104字节再补零；源码的reg_dmav4_setup_dspp_sixzone路径消费新字段（本机实际选择分支尚待核对），默认语义需要单独证明。该ABI拒绝尚未与本次黑屏建立因果关系，不实施补丁。

详细字段、实际文件SHA256和逐行事件见review.json；源文件对照及布局在`integration/display-abi-audit/`。

AOSP机制参考：https://raw.githubusercontent.com/aosp-mirror/platform_frameworks_base/android15-release/packages/SystemUI/src/com/android/systemui/shade/NotificationShadeWindowControllerImpl.java

更新：`user-second-boot-20261115T142847Z`实际6.6/boot1/CEtrue，仍有135次SIXZONE长度拒绝及51次同型citsensor崩溃，均不是无法解锁或无法亮屏的充分原因。主代理稳定会话采集时用户能正常用屏，而brightness=307、actual_brightness=0、bl_power=0；因此此驱动的actual_brightness=0不能单独作为物理黑屏证据。原失败brightness=0/bl_power=4与DOZE/OFF策略一致。
