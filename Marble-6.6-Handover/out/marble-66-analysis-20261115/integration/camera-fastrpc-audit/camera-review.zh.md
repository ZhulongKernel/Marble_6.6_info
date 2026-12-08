# 相机首帧后失联：只读调查

已证实两次相机provider原生崩溃，并非已证USB断连：22:27:52.247的PID1378、22:29:42.258的PID29770均在libcamera_scene调用SNPEFactory::isRuntimeAvailable时，经过libSNPE与C++异常展开，最终跳到线程栈不可执行地址（SEGV_ACCERR）。第二次同一tid4622在fatal前紧邻记录domain3设备节点不存在（ENOENT）、remote_get_info及remote_handle_control失败。相机服务随后记录provider disconnected、全部7个相机设备消失。首轮统计实际收到frame1..6，符合短暂预览后丢连接；不能仅写成camera根本无法出帧。

内核传感器ACQUIRE/START及First SOF均成功；稍后的sync uninitialized集中在释放清理时，现有证据不足把它先定为缓冲ABI根因。ADSP/CDSP/SLPI实际remoteproc均running，启动时firmware直接加载的ENOENT不应单独当作DSP启动失败。

确定的兼容缺口：冻结vendor里的原厂libcdsprpc/libadsprpc只使用旧/dev/*rpc-smd节点，实机新frpc_adsprpc仅注册fastrpc-*节点。更关键是实际二进制ioctl不同：stock-libcdsprpc.asm@0x30068发送0xc0045208（4字节legacy GETINFO）；新模块nr8为无参数INIT_ATTACH_SNS（0x5208），GET_DSP_INFO在nr13、28字节（0xc01c520d）。Pixel配套libcdsprpc.asm@0x3a8d8实际发送0xc01c520d。故改名/symlink/放开权限不能证明兼容。

离线修复准备方向：Pixel提供64位adsprpc/cdsprpc/sdsprpc三库，其44个旧导出均保留且绑定/可见性一致，新加5个导出；增加依赖libbinder_ndk和vendor.qti.hardware.dsp-V1-ndk（后者再依赖common-V2 AIDL）。还需原ROM真实递归符号、版本、namespace和Android linker实测，才能形成候选。Pixel没有32位RPC库，也没有64位mdsprpc，必须核对实际调用者并明确排除/另行实现，不能称全RPC适配。节点权限仅复用现有qdsp/xdsp类型的窄映射；不扩大通用device授权，不改SELinux enforcing，不伪造RPC成功。

v7所有镜像保持冻结；尚未生成v8或执行手机操作。以上支持继续验证RPC兼容修复方向，尚未证明修复后相机会正常，也未充分解释异常展开为何跳到栈。
