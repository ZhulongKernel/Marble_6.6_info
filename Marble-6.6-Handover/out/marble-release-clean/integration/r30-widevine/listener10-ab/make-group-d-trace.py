"""Add bounded boot-time metadata to Group C without changing its protocol."""
from difflib import unified_diff
from pathlib import Path
import sys

source, patch = map(Path, sys.argv[1:])
before = source.read_text()
after = before


def insert(anchor, addition, *, following=False):
    global after
    if after.count(anchor) != 1:
        raise SystemExit(f"unexpected source context: {anchor!r}")
    after = after.replace(anchor, (anchor + addition) if following else (addition + anchor))


insert("\ttrace_process_tzcb_req_wait(cb_req->hdr.tzhandle,",
       r"""	pr_info_ratelimited("MarbleD queue pid=%d tgid=%d server=%u txn=%u op=%u counts=%#x\n",
			    current->pid, current->tgid, server_id,
			    cb_txn->txn_id, cb_req->hdr.op, cb_req->hdr.counts);
""")
insert("""\t\t\t\t\t&response_type, &data, in_shm, out_shm);\n""",
       r"""
			if ((!retry_count && ret == -EBUSY) ||
			    (!ret && is_inbound_req(response_type)))
				pr_info_ratelimited("MarbleD scm pid=%d tgid=%d cmd=%#x rc=%d type=%#llx\n",
						    current->pid, current->tgid, cmd, ret,
						    ret ? 0 : response_type);
""", following=True)
insert("""\t\t\tret = qseecom_process_listener_from_smcinvoke(
\t\t\t\t\t&req->result, &response_type, &data);
""",
       r"""			pr_info_ratelimited("MarbleD qsee-handoff pid=%d tgid=%d type=%#llx listener=%u\n",
					    current->pid, current->tgid, response_type, data);
""")
insert("""\t\t\ttrace_prepare_send_scm_msg(response_type, req->result);""",
       r"""			pr_info_ratelimited("MarbleD qsee-return pid=%d tgid=%d rc=%d type=%#llx data=%u\n",
					    current->pid, current->tgid, ret, response_type, data);
""")
insert("""\t\t\t\tSMCINVOKE_REQ_PROCESSING);
\t\tmutex_unlock(&g_smcinvoke_lock);
""",
       r"""		pr_info_ratelimited("MarbleD reply pid=%d tgid=%d legacy=%u server=%u txn=%llu matched=%u\n",
				    current->pid, current->tgid, legacy, server_obj->server_id,
				    user_args.txn_id, !!cb_txn);
""", following=True)
insert("""\t\t\t\tcb_txn->filp_to_release, legacy);
""",
       r"""		pr_info_ratelimited("MarbleD reply-marshal pid=%d tgid=%d txn=%llu rc=%d\n",
				    current->pid, current->tgid, user_args.txn_id, ret);
""", following=True)
insert("\t\t\ttrace_process_accept_req_placed(current->pid, current->tgid);",
       r"""			if (legacy)
				pr_info_ratelimited("MarbleD delivery pid=%d tgid=%d server=%u txn=%llu op=%u counts=%#x\n",
						    current->pid, current->tgid, server_obj->server_id,
						    user_args.txn_id, user_args.op, user_args.counts);
""")
insert("\tswitch (cmd) {\n\tcase SMCINVOKE_IOCTL_LEGACY_INVOKE_REQ:",
       r"""	if (cmd == SMCINVOKE_IOCTL_LEGACY_INVOKE_REQ &&
	    !memcmp(current->group_leader->comm, "ssgtzd", sizeof("ssgtzd")))
		pr_info_ratelimited("MarbleD legacy-invoke pid=%d tgid=%d cmd=%#x\n",
				    current->pid, current->tgid, cmd);

""")
insert("""\t\tret = process_ack_local_obj(filp, cmd, arg);
""",
       r"""		pr_info_ratelimited("MarbleD ack pid=%d tgid=%d cmd=%#x rc=%ld\n",
				    current->pid, current->tgid, cmd, ret);
""", following=True)

path = "smcinvoke/compat/smcinvoke.c"
delta = list(unified_diff(before.splitlines(True), after.splitlines(True),
                          "a/" + path, "b/" + path))
assert delta and not any(line.startswith("-") for line in delta[2:])
assert all(name in after for name in ("MarbleD queue", "MarbleD reply", "MarbleD delivery",
                                      "MarbleD legacy-invoke", "MarbleD ack"))
source.write_text(after)
patch.write_text("".join(delta))


