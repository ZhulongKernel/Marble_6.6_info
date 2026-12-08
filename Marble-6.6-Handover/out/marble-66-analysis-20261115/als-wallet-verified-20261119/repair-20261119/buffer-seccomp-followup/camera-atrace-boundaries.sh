#!/system/bin/sh
set -eu
cd "$1"
case "$(getprop debug.atrace.tags.enableflags)" in ''|0|0x0|0x0000000000000000) ;; *) echo 'Trace already active; not started'; exit 4;; esac
atrace --async_start -b 8192 camera gfx hal > trace-control.txt 2>&1
trap 'atrace --async_stop >/dev/null 2>&1 || true' EXIT
sleep 24
atrace --async_stop > trace-raw.txt 2>>trace-control.txt
trap - EXIT
grep -Ei 'requestStreamBuffers|RequestThread|processCaptureRequest|processCaptureResult|returnStreamBuffers|getBufferLocked|dequeueBuffer|queueBuffer|importBuffer|submitRequest|bufReq|handleCaptureResult' trace-raw.txt | awk '
    { low=tolower($0) }
    low ~ /requeststreambuffers|returnstreambuffers|processcaptureresult|processcapturerequest|getbufferlocked|bufreq|importbuffer/ { if (++key < 180) print }
    low ~ /dequeuebuffer|queuebuffer/ && low ~ /camera|vendor\.qti/ { if (++queue < 100) print }
    END{printf "matching_api_events=%d matching_camera_queue_events=%d\n",key,queue}
' > trace-boundaries.txt
rm -f trace-raw.txt
echo trace_complete=true >> trace-control.txt

