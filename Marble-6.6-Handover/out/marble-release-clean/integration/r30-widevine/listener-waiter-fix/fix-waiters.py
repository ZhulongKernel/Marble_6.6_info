"""Update the Session128 driver and save the source patch."""
from difflib import unified_diff
from pathlib import Path
import sys


source, output = map(Path, sys.argv[1:])
original = source.read_text()
start = original.index("static int __qseecom_process_reentrancy_blocked_on_listener(")
end = original.index("static int __qseecom_reentrancy_process_incomplete_cmd(", start)
handler = original[start:end]

for before, after in (
    ("\tbool trace = false;\n", "\tbool trace = false;\n\tbool released_block = false;\n"),
    ("\t\tptr_app->blocked_on_listener_id = 0;\n",
     "\t\tptr_app->blocked_on_listener_id = 0;\n\t\treleased_block = true;\n"),
    ("exit:\n\tif (trace)\n", r"""exit:
	/* Errors skip the incomplete-handler path that normally wakes waiters. */
	if (ret && released_block) {
		wake_up_interruptible_all(&qseecom.app_block_wq);
		pr_notice_ratelimited("QSEE128 phase=app-waiters-woken app=%u ret=%d refs=%u\n",
				      data->client.app_id, ret, qseecom.app_block_ref_cnt);
	}
	if (trace)
"""),
):
    if handler.count(before) != 1:
        raise ValueError(f"Unexpected listener source: {before!r}")
    handler = handler.replace(before, after)

patched = original[:start] + handler + original[end:]
source.write_text(patched)
output.write_text("".join(unified_diff(original.splitlines(keepends=True),
                                      patched.splitlines(keepends=True),
                                      "a/qseecom.c", "b/qseecom.c")))
