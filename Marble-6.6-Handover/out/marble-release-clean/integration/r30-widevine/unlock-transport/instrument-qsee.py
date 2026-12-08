"""Add low-rate registration, receive and raw busy trace points without changing transport."""
from difflib import unified_diff
from pathlib import Path
import sys


def replace_once(text, old, new):
    if text.count(old) != 1:
        raise ValueError(f"Expected one occurrence of {old!r}")
    return text.replace(old, new)


def insert_before(body, anchor, extra):
    return replace_once(body, anchor, extra + anchor)


def edit_region(source, start, end, edit):
    lo = source.index(start)
    hi = source.index(end, lo + len(start))
    return source[:lo] + edit(source[lo:hi]) + source[hi:]


def busy(body):
    body = insert_before(body, "\tunsigned long tz_busy_timeout =", "\tbool busy_reported = false;\n")
    anchor = "\t\tif(qseecom.app_block_ref_cnt == 0){"
    body = insert_before(body, anchor, r'''		if (!busy_reported) {
			pr_notice_ratelimited("QSEEUNLOCK phase=busy pid=%d comm=%s smc=%#x transport=%d tz=%lld refs=%d\n",
					current->pid, current->comm, smc_id, ret,
					(long long)desc->ret[0], qseecom.app_block_ref_cnt);
			busy_reported = true;
		}
''')
    return insert_before(body, '\t\t\tpr_err("Secure World has been busy for 30 seconds!");', r'''			pr_notice_ratelimited("QSEEUNLOCK phase=busy-timeout pid=%d comm=%s smc=%#x refs=%d\n",
					current->pid, current->comm, smc_id,
					qseecom.app_block_ref_cnt);
''')


def register(body):
    return insert_before(body, '\tpr_debug("Service %d is registered', r'''	if (data->listener.id == 10)
		pr_notice("QSEEUNLOCK phase=register listener=10 pid=%d comm=%s smcinvoke=%u\n",
			  current->pid, current->comm, qseecom.smcinvoke_support);
''')


def receive(body):
    body = insert_before(body, "\n\twhile (1) {", r'''
	if (data->listener.id == 10)
		pr_notice_ratelimited("QSEEUNLOCK phase=receive-wait listener=10 pid=%d comm=%s\n",
				      current->pid, current->comm);
''')
    return insert_before(body, "\t\tthis_lstnr->rcv_req_flag = 0;", r'''		if (data->listener.id == 10)
			pr_notice_ratelimited("QSEEUNLOCK phase=receive listener=10 pid=%d comm=%s\n",
					      current->pid, current->comm);
''')


def respond(body):
    return insert_before(body, "\tqseecom.send_resp_flag = 1;", r'''	if (data->listener.id == 10)
		pr_notice_ratelimited("QSEEUNLOCK phase=userspace-reply listener=10 pid=%d comm=%s\n",
				      current->pid, current->comm);
''')


def main():
    source, patch = map(Path, sys.argv[1:])
    before = source.read_text()
    after = before
    for start, end, edit in (
        ("static int __qseecom_scm_call2_locked_trace(", "static int __qseecom_scm_call2_locked(", busy),
        ("static int qseecom_register_listener(", "static int __qseecom_unregister_listener(", register),
        ("static int qseecom_receive_req(", "static bool __qseecom_is_fw_image_valid(", receive),
        ("static int qseecom_reentrancy_send_resp(", "static int __validate_send_modfd_resp_inputs(", respond),
    ):
        after = edit_region(after, start, end, edit)
    delta = list(unified_diff(before.splitlines(keepends=True), after.splitlines(keepends=True),
                              "a/qseecom/qseecom.c", "b/qseecom/qseecom.c"))
    assert not any(line.startswith("-") for line in delta[2:])
    source.write_text(after)
    patch.write_text("".join(delta))


if __name__ == "__main__":
    main()

