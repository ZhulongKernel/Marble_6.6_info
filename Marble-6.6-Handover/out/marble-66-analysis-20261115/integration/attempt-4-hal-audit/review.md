# Attempt4 v7：传感器崩溃与数据边界离线审查

本轮已越过上一轮模块加载阻塞，进入 Android 用户空间并完成启动。保存的第一次启动日志明确 User0=RUNNING_LOCKED，LockSettings 在等锁屏密码，没有证据证明 CE 密钥解包失败。用户随后报告第二次启动能以原密码解锁、个人资料可用；新取得的独立status快照也确认同6.6内核、boot_completed=1、CE=true、encrypted/file。该成功boot仍有51次相同HAL崩溃，详见 `second-boot-comparison.md/.json`。不能把两次启动日志混为一份。

## 确认的传感器故障

`screen-off-141919Z/logcat.txt` 有 **11次 citsensor SIGSEGV**，均在 `mFrameBuffer` 线程、相同 PC 0xad18c、fault=-0x60。较早独立 crashbuffer 保存8次同类崩溃，另1次 qcrosvm SIGABRT。它们均为用户态服务故障；这些文件未证明整机 panic 或 system_server 被杀。

精确原 vendor 库 SHA256 `186d5f610b9eb996242151b28f21c64d14b5452bd513fe57df019ae184a66577`，BuildId `f8761d6684c20373a168a3cd5fd1d68c` 与 tombstone 一致。反汇编证明：

- `0xad184 ldr x8,[x19,#0xb0]`，继而 `0xad18c ldur w1,[x8,#-0x60]`；tombstone 的 x8=0，得到 fault `0xffffffffffffffa0`。
- `algo::displayInfoCallback` 对 `std::vector<displayInfo>` push，begin/end/capacity 位于对象+a8/b0/b8，元素96字节。画面回调直接读取最后元素 `end-96`，没有先检查向量是否为空。这96字节是库内 C++ 结构，**不能当作 kernel ioctl 参数尺寸**。
- `displayInfoManager` 构造函数打开 `/dev/mi_display/disp_feature`；失败只打印错误并返回，未注册事件。正常路径使用 OEM ioctl `0x400c4407`（write/type D/nr7/参数12字节），线程随后 poll/read 事件。这与基本 DRM 显示不是同一接口。
- 同一PID11006的日志先在112801行记录该设备打开失败，112823行 flatmode_check errno2，112826行 panel_info 打开失败，113005行发起画面请求，113219行发生上述崩溃。下一实例PID11292在137621→137842行重复同一顺序；137638行虽完成HAL注册，仍会随后崩溃。

因此，**缺失/不可用的 OEM 显示信息事件接口，导致没有 displayInfo 历史而先收到 framebuffer，触发 HAL 空向量读取**，是证据支持的具体兼容性链。空读已由指令与寄存器证实；事件丢失的完整时序仍需成功启动对照。日志没有给 disp_feature open 的 errno，不能把该字符设备打开失败单独断言为 ENOENT；其他 sysfs 路径的 errno2 则有直接记录。相邻属性读取 AVC 也不等于已证致因。

**尚不能证明该 HAL 崩溃直接造成灭屏、Dozing 或后来USB断连。** 电源/显示调查应继续独立核对时间线。用户第二次成功进入系统，也提示不能把这一故障直接描述成每次启动必死。

## Data、其他故障与边界

- 首次日志376行：metadata-encrypted `/data` 挂载路径，encrypt=0、format=0；早期日志463/465/467/469行四类 DE 目录策略 verified。
- screen-off日志34071行 User0 BOOTING→RUNNING_LOCKED；34073行 keystore2 等待boot_completed结束；34077行明确 `Not unlocking CE storage for user 0 yet because user is secured`。因此首次 CE 空不构成解密失败证据，不应改加密参数。
- qcrosvm 单独因 `/sys/kernel/load_guestvm_cpusys_vm/boot_guestvm` 不存在而 abort；这是另一项 vendor guest-VM 接口不匹配，未证其导致屏幕状态。
- sda30 的 EXT4 bitmap/空闲块不一致和ENOSPC是实际错误，但挂载上下文在初始dmesg11721–11723行指向 `/mnt/rescue`、cache_file，不是 userdata FBE 损坏证据。本审查没有执行修复。
- 早期 sscrpcd domain2 设备节点ENOENT、传感器HAL等待说明 `vendor.all.modules.ready=1` 仅证明加载脚本完成，不能证明所有HAL运行兼容。

## 后续仅对照取证

1. 成功启动保留 uname/build/cmdline、boot_completed、User0/CE状态；不采个人文件内容。
2. 对比 citsensor 崩溃频率、库BuildId、disp_feature设备节点及mi_display sysfs是否存在、HAL注册/事件情况。
3. 若OEM接口缺失，修复方向是核对匹配的小米显示功能驱动、UAPI事件、DT和模块配置后提供真实实现；不能建假节点或返回伪事件。HAL源码层面对空向量丢帧/等待初始化的保护只能防本次崩溃，不能代替缺失功能；当前无源码级实现/验证，不建议临时二进制补丁。
4. 保持SELinux enforcing、AVB和FBE设置。现阶段不改镜像，不因CE空改加密配置，不通过全局放宽策略或忽略失败掩盖问题。

输入完整哈希、每次fatal、精确指令和限制见同目录 `review.json`；保留局部与完整反汇编。REA成功识别ELF，但Windows本机反编译provider不支持此ELF；本报告使用已有WSL llvm-objdump/readelf，未声称恢复了原始源码。


后续成功启动反例和电源状态对照已保存于 `second-boot-comparison.md/.json`；以该补充更新本报告早期未取到第二boot机器日志的状态。
