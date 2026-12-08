import pathlib,json,hashlib,struct,datetime
r=pathlib.Path(r'<WORKSPACE_ROOT>\out\marble-66-analysis-20261115');d=r/'integration/fastrpc-permission-audit';c=r/'integration/camera-fastrpc-audit'
def evidence(p):
 b=p.read_bytes();return {'path':p.relative_to(r).as_posix(),'bytes':len(b),'sha256':hashlib.sha256(b).hexdigest()}
report={
 'status':'OFFLINE_DIRECT_NODE_AND_EXISTING_DSP_SHELL_PATHS_SUPPORTED_RUNTIME_DSP_CAMERA_PENDING',
 'scope':'Read-only local binary/source/captured-log review; no phone access or image/SELinux policy modification.',
 'created_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),
 'evidence':{p.name:evidence(p) for p in [c/'pixel-libadsprpc.so',c/'pixel-libadsprpc.asm',c/'pixel-libcdsprpc.so',c/'pixel-libcdsprpc.asm',r/'device-test/attempt-4/fastrpc-live/dsp-shell-inventory.txt',c/'android-sphal-secure.log']},
 'AIDL':{
  'service_name':'vendor.qti.hardware.dsp.IDspService/default',
  'binary_string_VA':'libadsprpc 0x1e749',
  'required_on_successful_direct_node_open':False,
  'adsprpc_secure_cdsp':'open(path VA0x78f4=/dev/fastrpc-cdsp-secure,flags0x800) at0x3aa34; fd>=0 branch0x3aa38 directly reaches function return0x3b5e0..0x3b60c, before AIDL code.',
  'adsprpc_other_secure_nodes':'adsp/mdsp/sdsp secure open0x3abac and success0x3abb0 directly returns; nonsecure cdsp open0x3aaa0/success0x3aaa4 also bypasses AIDL.',
  'actual_cdsprpc_independent_confirmation':'secure cdsp open0x3a9d0/success0x3a9d4→0x3b55c return; nonsecure cdsp open0x3aa3c/success0x3aa40 same; AIDL isDeclared0x3ad38/getService0x3ae6c only later failed-open route.',
  'fallback_trigger_boundary':'AIDL is an alternative FD-acquisition path after particular direct-open failures, not a universal library-load/session prerequisite. Other errors may return immediately. Third fallback path differs by RPC library; do not generalize adsprpc/adsp fallback to cdsp.',
  'isDeclared_false_adsprpc':'0x3adbc→0x3adc0→0x3b190 clears object+a4;0x3b39c/3b3a0→3b6d0 logs;3b738 and3b7a4 return fd=-1 through3b594. No HIDL getService fallback on this audited path.',
  'declared_but_unavailable_adsprpc':'getService null0x3af40→3b1f4;fromBinder null3b00c→3b258; empty interface reaches error branch. Existing HIDL service is not a substitute for this AIDL interface.',
  'observed_existing_HIDL':'vendor.qti.hardware.dsp@1.0::IDspService/dspservice PID1399',
  'minimum_plan':'Map exactly the four present new FastRPC device paths to existing qdsp/xdsp types and original DAC, so reviewed camera/sensors/RPC daemons can use the direct O_RDONLY|O_NONBLOCK opens. Do not install a new AIDL service or broaden policy solely for this fallback.',
  'limits':'This review proves the FD acquisition control flow, not all library paths or successful DSP session operations. Camera/SLPI domains must still pass live labels/DAC/ioctl/user-PD tests.'
 },
 'shell_search':{
  'libadsprpc_prefix_selection':'0x3c868..3c888 selects string VA0x25be8 fastrpc_shell_ or VA0x3ec2 fastrpc_shell_unsigned_;0x3c8e0..3c8f8 formats domain number with %d(VA0x20460);0x3c980..3c99c concatenates basename.',
  'first_path':'0x3c9f0..3ca28 opens /usr/lib/dsp/<shell>. On failure0x3ca84..3caf0 tries /usr/lib/dsp/<domain>/<shell>.',
  'vendor_path':'0x3cb4c..3cb84 opens /vendor/dsp/<shell>; failure0x3cbe0..3cc3c explicitly appends domain, slash, shell and opens /vendor/dsp/<domain>/<shell> in mode r (VA0x21ea9).',
  'domain_table':'VA0x740f8 entries point to strings adsp(0x22316), mdsp(0x29d86), sdsp(0x2871a), cdsp(0xc92a).',
  'captured_matching_files':['/vendor/dsp/adsp/fastrpc_shell_0','/vendor/dsp/cdsp/fastrpc_shell_3','/vendor/dsp/cdsp/fastrpc_shell_unsigned_3','/vendor/dsp/sdsp/fastrpc_shell_2'],
  'missing_dsp_symlink_blocks_audited_path':False,
  'no_firmware_partition_change_needed_for_path_presence':True,
  'limits':'Captured inventory establishes names and parent directory type adsprpcd_file. Individual shell SHA/labels and their user-PD protocol/symbol compatibility were not captured. Existing shell search/path presence is not evidence of successful new RPC INIT/INVOKE/MMAP or camera frames.'
 },
 'permissions':{
  'file_contexts_fragment':'candidate-file-contexts.fragment',
  'ueventd_fragment':'candidate-ueventd.fragment',
  'review':'candidate-permission-and-dsp-gate.json',
  'secure_three':'vendor_xdsp_device,system:system0644',
  'nonsecure_cdsp':'vendor_qdsp_device,system:system0664',
  'open_flags':'0x800 O_RDONLY|O_NONBLOCK, no chr_file write access requested',
  'three_new_vendor_library_contexts':'same_process_hal_file at exact paths; retain same labels on three replaced libraries.',
  'generic_ioctl_and_xperm_review':'ioctl-xperm-review.json; original combined CIL review found reviewed qdsp/xdsp tuples not limited by xperm; preserve enforcing and all policy rules.'
 },
 'offline_loader_gate':'Actual original Android linker plus captured vendor namespace, actual exported SPHAL system entry at AT_SECURE=1, three independent RPC RTLD_NOW/export checks and missing-dependency negative controls PASS; see builder prepared-rpc-manifest.json. This is local loader evidence, not a device SELinux execution test.',
 'remaining_runtime_gates':['Actual four FastRPC device inode labels/DAC and absence of relevant AVC denial','DSP secure/nonsecure user-PD initialization and shell ABI','Nonempty-FD/Binder Parcel on actual Binder driver where fallback is used','RPC ioctl/invoke/mmap/FD/SNPE and repeated camera capture','32-bit and MDSP callers outside the three ARM64 library replacement scope'],
 'recommendation':'Proceed with isolated offline camera derivative using exact nodes/labels and these three ARM64 libraries/dependencies; preserve independent brightness candidate and rollback. Do not claim camera fixed before runtime acceptance.',
 'camera_fixed':False,
 'Data_keymint_firmware_or_security_changes':False
}
(d/'aidl-and-dsp-shell-review.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
md='''新 RPC 库成功打开现有四个新设备节点时直接返回 FD，绕过 AIDL 服务；不需要为了这条路径新增服务。原系统已有的 HIDL DSP 服务不能替代失败回退分支所需的 AIDL。详见 aidl-and-dsp-shell-review.json 的逐地址分支记录。

libadsprpc 的实际反汇编明确先尝试 /vendor/dsp/<shell>，失败后继续尝试 /vendor/dsp/<adsp|mdsp|sdsp|cdsp>/<shell>。现采集的 adsp/fastrpc_shell_0、cdsp/fastrpc_shell_3、cdsp/fastrpc_shell_unsigned_3、sdsp/fastrpc_shell_2 均命中后一路径。/dsp 不存在不阻断此路径，无需改 DSP/固件分区。文件存在不证明 user-PD shell ABI、符号或 RPC 调用已经兼容。

最小候选应保留 enforcing，三个 secure 节点精确映射既有 vendor_xdsp_device 与 system:system0644，普通 cdsp 节点映射 vendor_qdsp_device 与 system:system0664；新增三个依赖库精确使用 same_process_hal_file，不加泛化 allow。新库 open flags 为 0x800（只读加非阻塞），原 CIL 的 read/open/ioctl 允许可复用；完整 xperm 检查见 ioctl-xperm-review.json。

实际 Android linker / SPHAL namespace / AT_SECURE=1 的离线加载和缺依赖负控已通过。仍需实际新节点权限、DSP 会话/shell、ioctl/FD/mmap/SNPE、重复相机预览拍照验收。非空 FD Parcel 尚无本地 Binder 驱动实证；32 位与 MDSP 不在本次三个 ARM64 库替换范围。可以生成独立离线相机测试候选，不能称相机已修好。本审查未访问手机，未改策略、镜像、Data、keymint 或固件。
'''
(d/'aidl-and-dsp-shell-review.md').write_text(md,encoding='utf8')
p=d/'dsp-assets-review.json';q=json.loads(p.read_text(encoding='utf8'));q['captured_shell_inventory']=report['evidence']['dsp-shell-inventory.txt'];q['captured_shell_files']=report['shell_search']['captured_matching_files'];q['shell_path_binary_review']='aidl-and-dsp-shell-review.json';q['remaining']=['Individual shell hash/label and user-PD secure/unsigned shell ABI/symbol compatibility','Real new RPC invoke/mmap/FD/session and SNPE camera runtime; presence/ELF architecture alone not sufficient'];q['status']='OFFLINE_DSP_ASSETS_AND_EXACT_SHELL_PATHS_PRESENT_RUNTIME_PENDING';p.write_text(json.dumps(q,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
p=d/'candidate-permission-and-dsp-gate.json';q=json.loads(p.read_text(encoding='utf8'));q['firmware_state']='ADSP/CDSP/SDSP main firmwares up with RPMSG on6.6; shell files now captured and match actual /vendor/dsp/domain/shell fallback. Shell ABI and true DSP session remain pending.';q['aidl_and_shell_control_flow_review']='aidl-and-dsp-shell-review.json';q['must_still_verify']=[x.replace('Actual SPHAL namespace entry dependencies and nonempty FD Parcel','Nonempty FD Parcel (SPHAL AT_SECURE=1 entry now independently passed by builder)') for x in q['must_still_verify']];p.write_text(json.dumps(q,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(json.dumps({'report':str(d/'aidl-and-dsp-shell-review.json'),'status':report['status']},ensure_ascii=False))