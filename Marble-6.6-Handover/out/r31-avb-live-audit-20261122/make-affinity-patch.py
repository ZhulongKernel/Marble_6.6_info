"""Prepare a diagnostic-only patch from a checked-out Marble kernel source."""
from difflib import unified_diff
from pathlib import Path
import sys


def once(text, before, after):
    if text.count(before) != 1:
        raise ValueError("Scheduler source did not match the diagnosis baseline")
    return text.replace(before, after)


path = Path(sys.argv[1]) / "kernel/sched/core.c"
original = path.read_text()
changed = once(original,
    "__sched_setaffinity(struct task_struct *p, struct affinity_context *ctx);",
    "__sched_setaffinity(struct task_struct *p, struct affinity_context *ctx,\n\t\t     bool diagnose_relax);")
changed = once(changed, "ret = __sched_setaffinity(p, &ac);\n\tWARN_ON_ONCE(ret);",
    "ret = __sched_setaffinity(p, &ac, true);\n\tWARN_ON_ONCE(ret);")
changed = once(changed, "retval = __sched_setaffinity(p, &ac);",
    "retval = __sched_setaffinity(p, &ac, false);")
start = changed.index("static int\n__sched_setaffinity(struct task_struct *p, struct affinity_context *ctx)\n{")
end = changed.index("\nlong sched_setaffinity", start)
body = changed[start:end]
body = once(body, """__sched_setaffinity(struct task_struct *p, struct affinity_context *ctx)
{
	int retval;
	cpumask_var_t cpus_allowed, new_mask;""", """__sched_setaffinity(struct task_struct *p, struct affinity_context *ctx,
		     bool diagnose_relax)
{
	const char *phase = "deadline_check";
	cpumask_var_t cpus_allowed, new_mask, requested;
	bool have_request = false;
	int retval;""")
body = once(body, "\tcpuset_cpus_allowed(p, cpus_allowed);\n\tcpumask_and(new_mask, ctx->new_mask, cpus_allowed);",
    """	/* Snapshot the saved user mask with its publisher's lock for diagnostics. */
	if (diagnose_relax && alloc_cpumask_var(&requested, GFP_KERNEL)) {
		unsigned long irqflags;

		raw_spin_lock_irqsave(&p->pi_lock, irqflags);
		cpumask_copy(requested, task_user_cpus(p));
		raw_spin_unlock_irqrestore(&p->pi_lock, irqflags);
		have_request = true;
	}

	cpuset_cpus_allowed(p, cpus_allowed);
	cpumask_and(new_mask, ctx->new_mask, cpus_allowed);""")
body = once(body, "\tretval = __set_cpus_allowed_ptr(p, ctx);", "\tphase = \"submit_mask\";\n\tretval = __set_cpus_allowed_ptr(p, ctx);")
body = once(body, "\t\t__set_cpus_allowed_ptr(p, ctx);\n\t\tretval = -EINVAL;",
    "\t\tphase = \"cpuset_race\";\n\t\t__set_cpus_allowed_ptr(p, ctx);\n\t\tretval = -EINVAL;")
body = once(body, "out_free_new_mask:\n\tfree_cpumask_var(new_mask);", """out_free_new_mask:
	if (have_request && retval == -EINVAL) {
		char comm[TASK_COMM_LEN];

		get_task_comm(comm, p);
		pr_info_ratelimited("marble-affinity: pid=%d comm=%s phase=%s ret=%d requested=%*pbl cpuset=%*pbl target=%*pbl active=%*pbl online=%*pbl\\n",
				    task_pid_nr(p), comm, phase, retval,
				    cpumask_pr_args(requested),
				    cpumask_pr_args(cpus_allowed),
				    cpumask_pr_args(new_mask),
				    cpumask_pr_args(cpu_active_mask),
				    cpumask_pr_args(cpu_online_mask));
	}
	if (have_request)
		free_cpumask_var(requested);
	free_cpumask_var(new_mask);""")
changed = changed[:start] + body + changed[end:]
Path(sys.argv[2]).write_text("".join(unified_diff(original.splitlines(keepends=True),
    changed.splitlines(keepends=True), "a/kernel/sched/core.c", "b/kernel/sched/core.c")),
    encoding="utf-8", newline="\n")
