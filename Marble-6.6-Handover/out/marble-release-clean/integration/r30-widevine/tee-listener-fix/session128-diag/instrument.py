"""Add observation points to the failed candidate without changing its decisions."""
from difflib import unified_diff
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent


def change(body, old, new):
    if body.count(old) != 1:
        raise ValueError(f"Unexpected source context: {old[:120]!r}")
    return body.replace(old, new)


def within(body, start, end, edit):
    prefix, marker, suffix = body.partition(start)
    if not marker:
        raise ValueError(start)
    limit = suffix.index(end)
    return prefix + edit(marker + suffix[:limit]) + suffix[limit:]


def qsee_listener(body):
    body = change(body, "\tunsigned int continuations = 0;\n",
                  "\tunsigned int continuations = 0;\n\tbool trace = false;\n")
    body = change(body, "\t\tsession_id = resp->resp_type;\n", r"""		session_id = resp->resp_type;
		trace = !continuations ||
			continuations >= QSEECOM_LISTENER_CONTINUE_LIMIT - 4;
		if (trace)
			pr_notice("QSEE128 retry=%u phase=wait-enter pid=%d app=%u listener=%u session=%u\n",
				  continuations + 1, current->pid, data->client.app_id,
				  resp->data, session_id);
""")
    body = change(body, "\t\t\tmsleep(QSEECOM_LISTENER_CONTINUE_DELAY_MS);\n", r"""				msleep(QSEECOM_LISTENER_CONTINUE_DELAY_MS);
			if (trace)
				pr_notice("QSEE128 retry=%u phase=wait-condition pid=%d session=%u\n",
					  continuations + 1, current->pid, session_id);
""")
    body = change(body, "\t\tptr_app->blocked_on_listener_id = 0;\n", r"""		ptr_app->blocked_on_listener_id = 0;
		if (trace)
			pr_notice("QSEE128 retry=%u phase=wait-cleanup pid=%d session=%u blocked=%u refs=%d\n",
				  continuations + 1, current->pid, session_id,
				  ptr_app->app_blocked, qseecom.app_block_ref_cnt);
""")
    body = change(body, r"""		ret = qseecom_scm_call(SCM_SVC_TZSCHEDULER, 1,
					&ireq, sizeof(ireq),
					&continue_resp, sizeof(continue_resp));""", r"""		if (trace)
			pr_notice("QSEE128 retry=%u phase=scm-enter pid=%d session=%u wire_id=%u modern=%u\n",
				  continuations + 1, current->pid, session_id,
				  ireq.app_or_session_id, qseecom.smcinvoke_support);
		ret = qseecom_scm_continue(&ireq, &continue_resp, trace);
		if (trace && !ret)
			pr_notice("QSEE128 retry=%u phase=scm-exit pid=%d session=%u ret=%d tz_result=%u reply_session=%u reply_data=%u\n",
				  continuations + 1, current->pid, session_id, ret,
				  continue_resp.result, continue_resp.resp_type, continue_resp.data);
		else if (trace)
			pr_notice("QSEE128 retry=%u phase=scm-error pid=%d session=%u ret=%d\n",
				  continuations + 1, current->pid, session_id, ret);""")
    body = change(body, r"""			ret = qseecom_scm_call(SCM_SVC_TZSCHEDULER, 1,
				&ireq, sizeof(ireq),
				&continue_resp, sizeof(continue_resp));""", r"""			if (trace)
				pr_notice("QSEE128 retry=%u phase=legacy-enter pid=%d session=%u wire_id=%u\n",
					  continuations + 1, current->pid, session_id,
					  ireq.app_or_session_id);
			ret = qseecom_scm_continue(&ireq, &continue_resp, trace);
			if (trace && !ret)
				pr_notice("QSEE128 retry=%u phase=legacy-exit pid=%d session=%u ret=%d tz_result=%u reply_session=%u reply_data=%u\n",
					  continuations + 1, current->pid, session_id, ret,
					  continue_resp.result, continue_resp.resp_type, continue_resp.data);
			else if (trace)
				pr_notice("QSEE128 retry=%u phase=legacy-error pid=%d session=%u ret=%d\n",
					  continuations + 1, current->pid, session_id, ret);""")
    body = change(body, "\t\t\tret = -ETIMEDOUT;\n", r"""			pr_notice("QSEE128 retry=%u phase=timeout pid=%d app=%u session=%u next_session=%u listener=%u\n",
				  continuations, current->pid, data->client.app_id,
				  session_id, resp->resp_type, resp->data);
			ret = -ETIMEDOUT;
""")
    return change(body, "exit:\n\treturn ret;\n", r"""exit:
	if (trace)
		pr_notice("QSEE128 phase=helper-exit pid=%d app=%u session=%u ret=%d blocked=%u blocked_listener=%u refs=%d\n",
			  current->pid, data->client.app_id, session_id, ret,
			  ptr_app->app_blocked, ptr_app->blocked_on_listener_id,
			  qseecom.app_block_ref_cnt);
	return ret;
""")


def qsee(body):
    body = change(body,
        "static int __qseecom_scm_call2_locked(uint32_t smc_id, struct qseecom_scm_desc *desc)",
        "static int __qseecom_scm_call2_locked_trace(uint32_t smc_id,\n"
        "\t\t\t\t\t struct qseecom_scm_desc *desc, bool trace)")
    body = change(body, "\t\tret = qcom_scm_qseecom_call(smc_id, desc, false);\n", r"""		if (trace)
			pr_notice("QSEE128 phase=raw-enter pid=%d smc=%#x wire_id=%llu\n",
				  current->pid, smc_id, (unsigned long long)desc->args[0]);
		ret = qcom_scm_qseecom_call(smc_id, desc, false);
		if (trace && !ret)
			pr_notice("QSEE128 phase=raw-exit pid=%d smc=%#x wire_id=%llu ret=%d tz_result=%u reply_session=%u reply_data=%u\n",
				  current->pid, smc_id, (unsigned long long)desc->args[0],
				  ret, (u32)desc->ret[0], (u32)desc->ret[1], (u32)desc->ret[2]);
		else if (trace)
			pr_notice("QSEE128 phase=raw-error pid=%d smc=%#x wire_id=%llu ret=%d\n",
				  current->pid, smc_id, (unsigned long long)desc->args[0], ret);
""")
    body = change(body, "static char *__qseecom_alloc_tzbuf(uint32_t size,", r"""static int __qseecom_scm_call2_locked(uint32_t smc_id, struct qseecom_scm_desc *desc)
{
	return __qseecom_scm_call2_locked_trace(smc_id, desc, false);
}

static char *__qseecom_alloc_tzbuf(uint32_t size,""")
    body = change(body, "\t\t\tconst void *req_buf, void *resp_buf)\n",
                  "\t\t\tconst void *req_buf, void *resp_buf, bool trace_continue)\n")
    body = change(body, r"""			desc.args[0] = req->app_or_session_id;
			ret = __qseecom_scm_call2_locked(smc_id, &desc);""", r"""			desc.args[0] = req->app_or_session_id;
			ret = __qseecom_scm_call2_locked_trace(smc_id, &desc, trace_continue);""")
    body = change(body, "\treturn qseecom_scm_call2(svc_id, tz_cmd_id, cmd_buf, resp_buf);\n}",
        r"""	return qseecom_scm_call2(svc_id, tz_cmd_id, cmd_buf, resp_buf, false);
}

static int qseecom_scm_continue(const struct qseecom_continue_blocked_request_ireq *req,
			       struct qseecom_command_scm_resp *resp, bool trace)
{
	return qseecom_scm_call2(SCM_SVC_TZSCHEDULER, 1, req, resp, trace);
}""")
    body = within(body, "static int __qseecom_process_reentrancy_blocked_on_listener(",
                  "static int __qseecom_reentrancy_process_incomplete_cmd(", qsee_listener)
    body = within(body, "static int __qseecom_send_cmd(", "static int qseecom_send_cmd(",
                  lambda part: change(part, "exit:\n\treturn ret;", r"""exit:
	if (ret == -ETIMEDOUT)
		pr_notice("QSEE128 phase=send-exit pid=%d app=%u ret=%d refs=%d\n",
			  current->pid, data->client.app_id, ret, qseecom.app_block_ref_cnt);
	return ret;"""))
    body = within(body, "case QSEECOM_IOCTL_SEND_CMD_REQ: {", "case QSEECOM_IOCTL_RECEIVE_REQ:",
                  lambda part: change(part, r"""		atomic_dec(&data->ioctl_count);
		wake_up_all(&data->abort_wq);
		mutex_unlock(&app_access_lock);
		if (ret)
			pr_err("failed qseecom_send_cmd: %d\n", ret);
		__qseecom_clean_data_sglistinfo(data);""", r"""		if (ret == -ETIMEDOUT)
			pr_notice("QSEE128 phase=ioctl-unlock-enter pid=%d app=%u active=%d\n",
				  current->pid, data->client.app_id, atomic_read(&data->ioctl_count));
		atomic_dec(&data->ioctl_count);
		wake_up_all(&data->abort_wq);
		mutex_unlock(&app_access_lock);
		if (ret == -ETIMEDOUT)
			pr_notice("QSEE128 phase=ioctl-unlock-exit pid=%d app=%u active=%d\n",
				  current->pid, data->client.app_id, atomic_read(&data->ioctl_count));
		if (ret)
			pr_err("failed qseecom_send_cmd: %d\n", ret);
		__qseecom_clean_data_sglistinfo(data);
		if (ret == -ETIMEDOUT)
			pr_notice("QSEE128 phase=ioctl-cleanup-exit pid=%d app=%u ret=%d\n",
				  current->pid, data->client.app_id, ret);"""))
    return body


def watchdog(body):
    # External Kbuild skips the in-tree export trimming used for the release.
    body = change(body, "EXPORT_SYMBOL(qcom_wdt_trigger_bite);\n", "")
    body = change(body, "#define MASK_SIZE", r"""/* Limit ordinary pet tracing to the boot window. Emergency paths always log. */
#define WDT_DIAG_BOOT_NS (60ULL * NSEC_PER_SEC)

#define MASK_SIZE""")
    body = change(body, "\twdog_dd->in_panic = true;\n", r"""	pr_emerg("WDT128 phase=panic event=%lu now=%llu last_pet=%llu\n",
		  event, sched_clock(), READ_ONCE(wdog_dd->last_pet));
	wdog_dd->in_panic = true;
""")
    body = change(body, "\tif (WDOG_BITE_ON_PANIC && wdog_dd->in_panic) {", r"""	pr_emerg("WDT128 phase=restart event=%lu now=%llu last_pet=%llu in_panic=%u\n",
		  event, sched_clock(), READ_ONCE(wdog_dd->last_pet), wdog_dd->in_panic);
	if (WDOG_BITE_ON_PANIC && wdog_dd->in_panic) {""")
    body = within(body, "static void qcom_wdt_ping_other_cpus(", "static void qcom_wdt_pet_task_wakeup(",
                  lambda part: change(part, r"""			wdog_dd->ping_start[cpu] = sched_clock();
			smp_call_function_single(cpu,
						 qcom_wdt_keep_alive_response,
						 wdog_dd, 1);""", r"""			int ipi_ret;
			bool trace = wdog_dd->thread_start < WDT_DIAG_BOOT_NS;

			wdog_dd->ping_start[cpu] = sched_clock();
			if (trace)
				pr_notice("WDT128 phase=ipi-enter target_cpu=%d now=%llu\n",
					   cpu, wdog_dd->ping_start[cpu]);
			ipi_ret = smp_call_function_single(cpu, qcom_wdt_keep_alive_response,
							   wdog_dd, 1);
			if (trace)
				pr_notice("WDT128 phase=ipi-exit target_cpu=%d ret=%d now=%llu\n",
					   cpu, ipi_ret, sched_clock());"""))
    body = within(body, "static __ref int qcom_wdt_kthread(", "static int qcom_wdt_cpu_pm_notify(",
                  lambda part: change(part, r"""			delay_time = msecs_to_jiffies(wdog_dd->pet_time);
			wdog_dd->ops->reset_wdt(wdog_dd);
			wdog_dd->last_pet = sched_clock();""", r"""			bool trace = wdog_dd->thread_start < WDT_DIAG_BOOT_NS;
			int pet_ret;

			delay_time = msecs_to_jiffies(wdog_dd->pet_time);
			if (trace)
				pr_notice("WDT128 phase=pet-enter now=%llu last_pet=%llu\n",
					   sched_clock(), wdog_dd->last_pet);
			pet_ret = wdog_dd->ops->reset_wdt(wdog_dd);
			wdog_dd->last_pet = sched_clock();
			if (trace || pet_ret)
				pr_notice("WDT128 phase=pet-exit ret=%d now=%llu\n",
					   pet_ret, wdog_dd->last_pet);"""))
    body = change(body, "\tcompute_irq_count();\n\tdev_err(wdog_data->dev,", r"""	pr_emerg("WDT128 phase=bite-enter now=%llu last_pet=%llu\n",
		  sched_clock(), READ_ONCE(wdog_data->last_pet));
	compute_irq_count();
	dev_err(wdog_data->dev,""")
    body = change(body, "\tnanosec_rem = do_div(t, 1000000000);\n", r"""	pr_emerg("WDT128 phase=bark irq=%d now=%llu last_pet=%llu\n",
		  irq, t, tp);
	nanosec_rem = do_div(t, 1000000000);
""")
    return within(body, "static int qcom_wdt_init(struct", "static void qcom_wdt_dump_pdata(",
                  lambda part: change(part, "\twdog_dd->enabled = true;\n", r"""	wdog_dd->enabled = true;
	pr_notice("WDT128 phase=armed now=%llu pet_ms=%u bark_ms=%u bite_ms=%u\n",
		   wdog_dd->last_pet, wdog_dd->pet_time, wdog_dd->bark_time,
		   wdog_dd->bark_time + 3000);
"""))


for arg, edit, name in zip(sys.argv[1:], (qsee, watchdog), ("qseecom", "watchdog"), strict=True):
    file = Path(arg)
    old = file.read_text()
    new = edit(old)
    file.write_text(new)
    patch = unified_diff(old.splitlines(keepends=True), new.splitlines(keepends=True),
                         f"a/{file.name}", f"b/{file.name}")
    (HERE / f"{name}-diagnostics.patch").write_text("".join(patch))
