"""Change the continuation stopping condition and record watchdog checkpoints."""
from difflib import unified_diff
from pathlib import Path
import sys


HERE = Path(__file__).resolve().parent


def replace_once(source, before, after):
    if source.count(before) != 1:
        raise ValueError(f"Unexpected kernel source at {before!r}")
    return source.replace(before, after)


def continuation(source):
    source = replace_once(source, "#define QSEECOM_LISTENER_CONTINUE_LIMIT",
                          "#define QSEECOM_LISTENER_TRACE_CHECKPOINT")
    start = source.index("static int __qseecom_process_reentrancy_blocked_on_listener(")
    end = source.index("static int __qseecom_reentrancy_process_incomplete_cmd(", start)
    body = source[start:end].replace("retry=%u", "retry=%llu")
    body = replace_once(body, "unsigned int continuations = 0;",
                        "unsigned long long continuations = 0;")
    body = replace_once(body, r"""		trace = !continuations ||
			continuations >= QSEECOM_LISTENER_CONTINUE_LIMIT - 4;""", r"""		trace = !continuations ||
			(continuations >= QSEECOM_LISTENER_TRACE_CHECKPOINT - 4 &&
			 continuations <= QSEECOM_LISTENER_TRACE_CHECKPOINT + 3) ||
			(continuations + 1) % QSEECOM_LISTENER_TRACE_CHECKPOINT == 0;""")
    body = replace_once(body, r"""		if (resp->result == QSEOS_RESULT_BLOCKED_ON_LISTENER &&
		    ++continuations >= QSEECOM_LISTENER_CONTINUE_LIMIT) {
			pr_err_ratelimited("app %u remains blocked on listener %u\n",
					   data->client.app_id, resp->data);
			pr_notice("QSEE128 retry=%llu phase=timeout pid=%d app=%u session=%u next_session=%u listener=%u\n",
				  continuations, current->pid, data->client.app_id,
				  session_id, resp->resp_type, resp->data);
			ret = -ETIMEDOUT;
			goto exit;
		}""", r"""		if (resp->result == QSEOS_RESULT_BLOCKED_ON_LISTENER &&
		    ++continuations == QSEECOM_LISTENER_TRACE_CHECKPOINT)
			pr_notice("QSEE128 retry=%llu phase=continue-past-128 pid=%d app=%u session=%u next_session=%u listener=%u\n",
				  continuations, current->pid, data->client.app_id,
				  session_id, resp->resp_type, resp->data);""")
    return source[:start] + body + source[end:]


def watchdog(source):
    source = replace_once(source, r"""	wdog_dd->timer_fired = sched_clock();
	wake_up(&wdog_dd->pet_complete);""", r"""	wdog_dd->timer_fired = sched_clock();
	if (wdog_dd->timer_fired < WDT_DIAG_BOOT_NS)
		pr_notice("WDT128 phase=timer-fired cpu=%u now=%llu last_pet=%llu expires=%lu\n",
			  raw_smp_processor_id(), wdog_dd->timer_fired,
			  READ_ONCE(wdog_dd->last_pet), t->expires);
	wake_up(&wdog_dd->pet_complete);""")
    start = source.index("static __ref int qcom_wdt_kthread(")
    end = source.index("static int qcom_wdt_cpu_pm_notify(", start)
    body = source[start:end]
    for before, after in (
        ("\twhile (!kthread_should_stop()) {\n", r"""	while (!kthread_should_stop()) {
		bool trace;
		bool rearmed = false;

"""),
        ("\t\twdog_dd->thread_start = sched_clock();\n", r"""		wdog_dd->thread_start = sched_clock();
		trace = wdog_dd->thread_start < WDT_DIAG_BOOT_NS;
		if (trace)
			pr_notice("WDT128 phase=worker-start cpu=%u now=%llu fired=%llu ipi=%u\n",
				  raw_smp_processor_id(), wdog_dd->thread_start,
				  READ_ONCE(wdog_dd->timer_fired), wdog_dd->do_ipi_ping);
"""),
        (r"""		do {
			ret = wait_event_interruptible(wdog_dd->pet_complete,
						wdog_dd->user_pet_complete);
		} while (ret != 0);""", r"""		if (trace)
			pr_notice("WDT128 phase=user-wait now=%llu required=%u ready=%u\n",
				  sched_clock(), READ_ONCE(wdog_dd->user_pet_enabled),
				  READ_ONCE(wdog_dd->user_pet_complete));
		do {
			ret = wait_event_interruptible(wdog_dd->pet_complete,
						wdog_dd->user_pet_complete);
		} while (ret != 0);
		if (trace)
			pr_notice("WDT128 phase=user-ready now=%llu enabled=%u\n",
				  sched_clock(), READ_ONCE(wdog_dd->enabled));"""),
        ("\t\t\tbool trace = wdog_dd->thread_start < WDT_DIAG_BOOT_NS;\n", ""),
        (r"""			if (!wdog_dd->freeze_in_progress)
				mod_timer(&wdog_dd->pet_timer,
					jiffies + delay_time);""", r"""			if (!wdog_dd->freeze_in_progress) {
				mod_timer(&wdog_dd->pet_timer,
					jiffies + delay_time);
				rearmed = true;
			}"""),
        ("\t\trecord_irq_count();\n", r"""		if (trace)
			pr_notice("WDT128 phase=timer-rearm now=%llu armed=%u delay_jiffies=%lu expires=%lu\n",
				  sched_clock(), rearmed, delay_time,
				  READ_ONCE(wdog_dd->pet_timer.expires));
		if (trace)
			pr_notice("WDT128 phase=irq-count-enter now=%llu\n", sched_clock());
		record_irq_count();
		if (trace)
			pr_notice("WDT128 phase=irq-count-exit now=%llu\n", sched_clock());
"""),
    ):
        body = replace_once(body, before, after)
    return source[:start] + body + source[end:]


for arg, edit, name in zip(sys.argv[1:], (continuation, watchdog),
                           ("continuation-control", "watchdog-timer-trace"), strict=True):
    source = Path(arg)
    original = source.read_text()
    updated = edit(original)
    source.write_text(updated)
    patch = unified_diff(original.splitlines(keepends=True), updated.splitlines(keepends=True),
                         "a/" + source.name, "b/" + source.name)
    (HERE / (name + ".patch")).write_text("".join(patch))
