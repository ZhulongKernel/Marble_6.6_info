#!/system/bin/sh
set -u
cd "$1" || exit 1
server=$(pidof cameraserver)
printf 'cameraserver=%s\n' "$server"
timeout 30 ./probe front yuv &
job=$!
sleep 4
printf 'thread_stack_time=%s\n' "$(date '+%T.%N')"
if test -n "$server"; then
  su -c "timeout 9 debuggerd -b $server" 2>&1 | awk '
  BEGIN { RS="\n\n"; ORS="\n\n" }
  /[Dd]equeueBuffer|[Gg]etBufferLocked|[Gg]raphicBufferAlloc|requestStreamBuffers|Camera3OutputStream|[Aa]llocator|[Ii]mportBuffer/ { print }
  /failed|failed to attach|Permission denied/ { print }
  '
fi
wait "$job"
printf 'probe_exit=%s\n' "$?"
echo measurement_complete=true

