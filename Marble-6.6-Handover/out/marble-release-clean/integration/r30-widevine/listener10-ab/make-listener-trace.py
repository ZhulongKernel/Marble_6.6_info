"""Instrument QSEECom's actual receive/reply boundary, without touching payloads."""
from difflib import unified_diff
from pathlib import Path
import re
import sys

source, patch = map(Path, sys.argv[1:])
before = source.read_text()
after = before
start = after.index("static int __qseecom_reentrancy_process_incomplete_cmd(")
end = after.index("\nstatic ", start + 10)
region = after[start:end]

def insert_before(anchor, log):
    global region
    if region.count(anchor) != 1:
        raise ValueError(f"Unexpected listener source {anchor!r}")
    region = region.replace(anchor, log + anchor)

insert_before("\t\t\t\twake_up_interruptible(&ptr_svc->rcv_req_wq);", r"""				if (lstnr == 10)
					pr_info_ratelimited("QSEE10 phase=queue app=%u resp_type=%u cache_wrapper_rc=%d\n",
							    data->client.app_id, resp->resp_type, ret);
""")
reply = re.compile(r"(?m)^(\t{3}ret = qseecom_dmabuf_cache_operations\(ptr_svc->dmabuf,\s*QSEECOM_CACHE_CLEAN\);\n)")
matches = list(reply.finditer(region))
if len(matches) != 1:
    raise ValueError("Unexpected DMA reply check")
anchor = matches[0].group(0)

region = region.replace(anchor, anchor + r"""			if (lstnr == 10)
				pr_info_ratelimited("QSEE10 phase=reply-cache app=%u status=%d cache_wrapper_rc=%d\n",
						    data->client.app_id, status, ret);
""")
insert_before("\t\t\tptr_svc->listener_in_use = false;", r"""			if (lstnr == 10)
				pr_info_ratelimited("QSEE10 phase=reply-scm app=%u ret=%d state=%u resp_type=%u listener=%u\n",
						    data->client.app_id, ret,
						    ret ? 0 : resp->result,
						    ret ? 0 : resp->resp_type,
						    ret ? 0 : resp->data);
""")

after = after[:start] + region + after[end:]
delta = list(unified_diff(before.splitlines(keepends=True), after.splitlines(keepends=True),
                          "a/qseecom/qseecom.c", "b/qseecom/qseecom.c"))
assert not any(line.startswith("-") for line in delta[2:])
source.write_text(after)
patch.write_text("".join(delta))

