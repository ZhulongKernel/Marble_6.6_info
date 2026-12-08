from pathlib import Path
import hashlib,json,re
O=Path(__file__).resolve().parent;C=O.parent/'legacy-smci-v2-candidate';P=C/'source/smcinvoke/compat/smcinvoke.c';text=P.read_text();sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
lines=text.splitlines()
def locate(s):
 return next(i for i,l in enumerate(lines,1) if s in l)
paths={s:locate(s) for s in ['tmp_cb_req = kmemdup','cb_txn = kzalloc','srvr_info = get_cb_server_locked(server_id)','hash_add(srvr_info->reqs_table','if (srvr_info->is_server_suspended > 0)','static int marshal_in_tzcb_req','smci_owner_adopt(pending, i - OBJECT_COUNTS_INDEX_OI','ret = smci_pending_reserve_owners(&pending, 15)','static int prepare_send_scm_msg(const uint8_t *in_buf','if (file_data->remote_owner)']}
headers=['smcinvoke_legacy_abi.h','smcinvoke_legacy_resources.h','smcinvoke_legacy_publish.h','smcinvoke_legacy_owner.h']
for n in headers: assert sha(C/n)==sha(C/'source/smcinvoke/compat'/n)
assert sha(C/'smcinvoke_legacy_owner.h')=='a1bb081540f3e2c53f83060df84462f5975be0313edcc941d9436cfb4e0c72b1'
assert sha(P)=='020a40ae0156ab11e44c33b4d3ec22676385832f3ff2bcc672c75db3c4f7bb77'
build=json.loads((C/'isolated-build.json').read_text());assert sha(C/'unsigned-smcinvoke_dlkm.ko')==build['module_sha256']
helper=json.loads((O/'v2-helper-replay.json').read_text());phase=json.loads((O/'prepare-phase-replay.json').read_text());capacity=json.loads((O/'v2-capacity-callback-replay.json').read_text())
report={
 'status':'BLOCKED_CALLBACK_REFERENCE_CONTRACT_AND_PROGRESS_DO_NOT_INTEGRATE',
 'candidate_source_sha256':sha(P),'production_headers_sha256':{n:sha(C/n) for n in headers},
 'patch_sha256':sha(C/'legacy-smcinvoke.patch'),'unsigned_module_sha256':sha(C/'unsigned-smcinvoke_dlkm.ko'),
 'module_compilation_binding':'Retained module SHA matches author isolated-build source/helper hashes; independent audit did not rebuild module or execute it in kernel.',
 'independently_replayed':{'helpers':helper['status'],'prepare_state_machine':phase['status'],'callback_capacity':capacity['status']},
 'resolved_in_current_source':[
  'V1 final callback header before response-table registration race: one global lock now covers registration, final copy and fd install; failure removes table entry before rollback.',
  'V1 unclaimed successfully returned INVOKE OO/accepted callback OI slots: whole validated object table adopted before BO/user-copy/file allocation; one node per slot including duplicate handles.',
  'Acknowledgement ambiguity: exact prepare function can return EBUSY and ack=false after initial RELEASE was accepted and callback-response failed. Current worker never automatically resends after entering prepare.',
  'Pending FD publication uses reserved descriptors and retained files; copy failure does not close a published descriptor by number; deferred fput retains node until actual file release. Borrowed memory region FD is not queued.',
  'Worker removes queue item under remote lock and drops it before entering transport; publication rollback fput/CB release happens outside global lock.'
 ],
 'remaining_gates':[
  {'id':'CALLBACK_PREQUEUE_OWNERSHIP_UNPROVEN','kind':'protocol_ownership_uncertainty_blocks_integration','evidence':'process_tzcb_req kmemdup failure, cb_txn allocation failure, invalid/defunct server and timeout occur before ACCEPT marshal adoption. No new owner ledger covers these branches. Error is returned to secure side. Fixed driver/Object headers show retain/release APIs, but do not establish whether secure callback OI is borrowed, transferred at arrival, or rolled back by sender on error.','required':'Establish primary transport ownership/rollback contract and cover every prequeue/timeout/interrupted/server-defunct branch with a secure-reference ledger consistent with that contract. Do not claim a proved leak or send an extra RELEASE until ownership is established.'},
  {'id':'QUARANTINE_NO_RECOVERY','kind':'confirmed_source_behavior','evidence':'All uncertain outcomes after prepare are permanently quarantined; there is no production acknowledgement/query/reset resolution path. Nodes hold count and module reference. Finite bounded retention does not establish remote object release, service recovery, or unload completion.','required':'Define evidence-backed recovery/diagnostic/reset behavior and its effect on secure references; never force-clear or retransmit uncertain release merely to reclaim capacity.'},
  {'id':'CAPACITY_CLEANUP_CALLBACK_CYCLE','kind':'source_plus_explicit_boundary_model','evidence':'Global owner limit4096 counts file-held, queued and quarantine nodes. Every legacy ACCEPT reserves15 before dequeue even if actual callback OI is0. At4082 occupied nodes reserve15 fails. Exact owner helper with modeled RELEASE→callback→ACCEPT reservation→non-suspended timeout moves all4082 nodes to quarantine with refs/count unchanged. Real prepare can enter callback; no secure-world claim that RELEASE will do so on this phone.','required':'Separate callback emergency capacity or another proven progress mechanism; test exact worker+prepare+callback reservation paths near capacity. Suspended-server wait can reset retries indefinitely and hold the single cleanup worker before reaching quarantine.'}
 ],
 'native_scope':'Native NULL-pending success fixture independently passes. Existing native error/refcount cleanup and transport retry behavior are not repaired or fully accepted by this legacy-only candidate. No SELinux or caller validation bypass was introduced in reviewed dispatch.',
 'source_line_anchors':paths,
 'scope_limits':['Host ASan/UBSan boundary models and static source review only; no secure-world execution, signed module acceptance, full Android service or card-copy acceptance.','No candidate source was modified by independent review; no TEE patch was included in candidate-new-kernel-final; phone and frozen baselines untouched.']
}
(O/'v2-review.json').write_text(json.dumps(report,indent=2)+'\n')
(O/'README-v2.zh.md').write_text('''# NFC TEE V2 独立审查\n\n结论：**保持不整合**。当前版本修复了 V1 的输出引用接管缺口、回调发布顺序以及错误地将 ack=false 视为 RELEASE 未执行的问题。独立复跑现有原样 helper、六个实际转换函数、200 轮 pthread 与 ASan/UBSan 通过；真实 prepare 双轮反例也独立复现。\n\n仍缺少 secure callback OI 在入队前失败时的跨世界引用归属/回滚契约。当前源码在 kmemdup、事务分配、无效服务和超时路径上尚未进入 ACCEPT 的引用接管，不能据此声称已完整释放，也不能在协议不明时盲目补发 RELEASE。\n\n调用后的不确定结果会永久隔离保留 node 和模块引用，生产代码没有解析隔离状态的恢复路径。4096 上限限制数量，不代表恢复：仅 4082 个在持/待回收节点已可使固定预留 15 个 node 的 legacy ACCEPT 拒绝，零 OI 回调同样需要预留。独立边界模型复现了 RELEASE 依赖回调时全部 4082 笔隔离、后续预留仍失败；这不是手机安全世界实测。挂起服务还能使原回调等待重试无限延长，阻塞单个回收 worker。\n\n完整 SHA、路径证据、测试边界与未闭合门禁见 v2-review.json。当前 unsigned KO 只对应独立编译和作者的 CRC 验证证据；没有签名、集成或设备验收。最终镜像 candidate-new-kernel-final 不包含该补丁。\n''',encoding='utf-8')
print(report['status'])
