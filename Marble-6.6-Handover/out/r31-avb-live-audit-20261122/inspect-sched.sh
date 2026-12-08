#!/usr/bin/env bash
set -euo pipefail
k=<WSL_HOME>/marble-release-clean/kernel/rootless-cold01
grep -n '__sched_setaffinity(' "$k/src/kernel/sched/core.c"
sed -n '8506,8615p' "$k/src/kernel/sched/core.c"
ls -d "$k/src/.git" "$k/out/include/generated" "$k/out/include/config"
