# Marble 6.6 experimental fallback. This runs only for the exact signed module ABI.
if [ "$(getprop ro.boot.hardware.sku)" = marble ] &&
   [ "$(uname -r)" = 6.6.144-4k-g225ffe72c6f3-dirty ]; then
    for module in hwid panel_event_notifier xiaomi_touch fts_touch_spi; do
        if grep -q "^${module} " /proc/modules; then
            echo "I:recovery_66: ${module} already loaded" >> "${LOGF}"
            continue
        fi
        if insmod "/recovery_66_${module}.ko"; then
            echo "I:recovery_66: loaded ${module}" >> "${LOGF}"
        else
            echo "E:recovery_66: could not load ${module}" >> "${LOGF}"
        fi
    done
fi
