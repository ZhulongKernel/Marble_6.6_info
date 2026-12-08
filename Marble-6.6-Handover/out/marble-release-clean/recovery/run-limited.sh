#!/usr/bin/env bash
set -u
cd "$(dirname "$0")"
run=<WSL_HOME>/marble-release-clean/recovery
out=$(pwd -P)
[[ -n $out && ! -e $out/usage.tsv ]] || exit 2
printf 'epoch\twsl_allocated_bytes\twindows_allocated_estimate\n' > "$out/usage.tsv"
setsid bash "$out/build-components.sh" & pid=$!
trap 'kill -TERM -- "-$pid" 2>/dev/null || true' HUP INT TERM
while kill -0 "$pid" 2>/dev/null; do
 w=$(du -sx --block-size=1 "$run" 2>/dev/null | cut -f1); h=$(du -sx --block-size=1 "$out" | cut -f1); w=${w:-0}; h=${h:-0}
 printf '%s\t%s\t%s\n' "$(date +%s)" "$w" "$h" >> "$out/usage.tsv"
 if ((w+h>4000000000)); then echo 'Stopped below 5 GiB; permission required for larger build'; kill -TERM -- "-$pid"; wait "$pid"; exit 3; fi
 sleep 2
done
wait "$pid"
