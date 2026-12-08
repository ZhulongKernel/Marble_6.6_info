# 独立红外候选审查

已审查候选 SHA256：`21fbb7191c571f110ae919d39cd3a5d77b8fc0495c265d4ae00ec5c38566f596`。本轮没有修改实现、手机或现有镜像；未发现阻止后续独立候选集成的实现缺陷。结论仍是**离线边界通过，真实红外未验收**。

## 逐项结论

- **ABI/实际服务：** AOSP完整头文件与LP64声明一致，module/device/IR对象大小分别248/120/184，close/transmit/num/ranges偏移112/120/128/136；原厂ARM64代码分配184字节并以相同偏移存回调。独立harness通过真实HMI回调。已读主任务提供的当前只读记录 `device-test/current-observation-20261116/ir-service-bitness.txt`：实际服务映射 `/vendor/lib64/hw/consumerir.qcom.so`，init为system:system，原HAL标签vendor_file；另外独立读取原厂服务ELF确为ELF64 AArch64。只替换这一64位路径与当前实际owner相符，不意味着32位HAL已适配。
- **LIRC/内核：** 三个请求`0x80046900/0x40046911/0x40046913`及能力mask0x102、pulse mode2与固定UAPI一致。固定lirc_dev要求奇数个微秒段、至多1024项和500ms；偶数Android数组尾space单独等待合理。固定ir-spi会u32乘法后加500000取整，候选在同一阈值前拒绝溢出/零period，累计period小于32768；没有将旧raw SPI位流错误送入新协议。实际载波/占空比/稳压器/SPI波形仍未测量。
- **错误：** 参数与时长上限在I/O前拒绝；设备、ioctl、write真实失败向上传递；短写返回EIO且不重发已可能发出的前缀。close和nanosleep异常分支已审阅，并已向实现者要求分阶段ioctl、close、长尾gap/EINTR等补充测试。
- **并发：** 新增真实Bionic `pthread_create/join`的独立测试，实际调用未修改候选HMI。第一笔38000Hz偶数信号在100ms尾gap暂停，第二笔56000Hz发送已进入且锁等待至少100次；此时仍只有1open/1write/0close、载波38000。释放后两笔都完成，2open/write/close，事务无交错。另编译仅供测试的去锁派生变体，测试在第二次open捕获重叠并退出90；正式候选再跑退出0。代码/证据为`concurrency.c/.py/.json/.log`和`concurrency-negative-no-lock.json`。
- **并发边界：** 原子锁只在一个进程内生效。内核carrier属于全局device，而ioctl/write各自持内核锁，所以两个独立进程仍可互相改carrier。当前独立服务是正确owner，后续必须保持单owner；如果扩展为多进程发送，需要跨进程事务序列化并另核相应权限。
- **DAC/标签：** 精确`/dev/lirc0`设system:system0660与当前服务匹配；复用已有ir_spi_device类型符合既有IR授权。原节点root:root0600/generic device类型不能直接工作，未来候选必须实际合并规则并核最终节点。原HAL文件应保留其既有vendor_file标签。
- **ioctl xperm：** 独立枚举原platform/system_ext/product/vendor/publicversioned完整生成CIL的27条字符设备allowx，目标16种具体device类型，均无ir_spi_device或包含它的属性。已有vendor12435行hal_ir_default以及12491/12492行system_server的read/write/open/ioctl授权。独立读精确内核avc.c1059–1061：该元组无xperm定义时仅检查一般AV；hooks.c3695–3696将命令投影为0x6900/0x6911/0x6913。故静态原策略无需凭空增加LIRC allowx。不是live编译策略/AVC验证，也不能替代最终enforcing实测。完整规则、源文件哈希与分支位置在`review.json`。

原有harness在独立rootfs、真实Android linker且正确挂载/proc后再次通过，实际加载字节哈希已绑定在`replay.json`；没有将缺失设备边界模拟称为硬件成功。

## 尚需验收

最终64位hw路径选择、完整HIDL caller/CFI、最终镜像规则与enforcing访问、真实LIRC发送及接收端响应；同时保留OEM Fastboot恢复路径。所有发现与测试建议已直接发给实现者。`record_review.py`可重新生成结构化报告，`replay.py`和`concurrency.py`可用现有WSL环境重跑。
