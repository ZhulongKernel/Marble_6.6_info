#!/system/bin/sh
set -u
cd "$1" || exit 1
case "$2" in private|yuv) format="$2";; *) exit 2;; esac
mode=$(sha256sum /vendor/etc/camera/camxoverridesettings.txt | cut -d ' ' -f1)
printf 'configuration_sha256=%s\n' "$mode"
if [ "$mode" != 9452f87a668546c071d87630e76ccd95eda45de23d85541e881b765187844877 ]; then exit 3; fi
if [ "$format" = private ]; then set -- back front; else set -- front back; fi
for lens in "$@"; do
    printf '\n== %s ==\n' "$lens"
    start=$(date '+%m-%d %H:%M:%S.000')
    printf 'since=%s\n' "$start"
    pidof cameraserver
    pidof vendor.qti.camera.provider@2.7-service_64 || true
    timeout 28 ./probe "$lens" "$format" &
    job=$!
    sleep 3
    dumpsys -t 4 media.camera 2>/dev/null | grep -Ei 'Device [0-9]+.*open|Status:|Stream [0-9]+:|Format:|DataSpace|Usage:|Buffers (queued|dequeued|produced|delivered)|Outstanding buffers|In-flight|Frame number|Consumer name|Max buffers|Wait duration' || true
    wait "$job"
    printf 'probe_exit=%s\n' "$?"
    logcat -d -T "$start" -b main -b system -b crash | grep -Ei 'Camera3-|CameraDevice|CameraProvider|CameraService|CamX.*(ERROR|WARN|flush|CSL|sensor)|CHIUSECASE.*ERROR|cam_.*(ERROR|WARN)|gralloc|fatal signal|cameraserver.*SIG|camera.*device error' | grep -v 'adbd.*logcat -d' | awk 'NR<=140 { print } END {print "matched_camera_lines=" NR}'
    loop=0
    while [ "$loop" -lt 16 ]; do
      if pidof vendor.qti.camera.provider@2.7-service_64 >/dev/null; then
         sleep 2
         break
      fi
      loop=$((loop + 1))
      sleep 1
    done
    pidof cameraserver
    pidof vendor.qti.camera.provider@2.7-service_64 || true
done
echo measurement_complete=true

