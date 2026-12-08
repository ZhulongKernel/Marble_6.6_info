package io.marble.sleeplogger;

import android.content.Context;
import android.net.Uri;
import android.os.BatteryManager;
import android.os.Build;
import android.os.SystemClock;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.Date;
import java.util.concurrent.TimeUnit;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

final class Report {
    private static final int SNAPSHOT_LIMIT = 12 * 1024 * 1024;
    private static final String SNAPSHOT = ""
            + "if [ \"$(id -u)\" != 0 ]; then echo 'Root authorization unavailable'; exit 1; fi\n"
            + "echo '=== Previous boot (pstore) ==='\n"
            + "found=no\n"
            + "for f in /sys/fs/pstore/console-ramoops* /sys/fs/pstore/dmesg-ramoops* /proc/last_kmsg; do\n"
            + "  [ -e \"$f\" ] || continue\n"
            + "  found=yes; printf '\\n--- %s ---\\n' \"$f\"; tail -c 2097152 \"$f\"; echo\n"
            + "done\n"
            + "[ \"$found\" = yes ] || echo 'No previous-boot kernel record visible to root.'\n"
            + "echo '=== Current boot ==='; uname -r; cat /proc/sys/kernel/random/boot_id /proc/uptime\n"
            + "for k in ro.boot.slot_suffix ro.boot.bootreason sys.boot.reason; do "
            + "printf '%s=%s\\n' \"$k\" \"$(getprop \"$k\")\"; done\n"
            + "dumpsys -t 5 battery\n"
            + "dumpsys -t 5 suspend_control_internal --kernel_suspends --wakeups --wakelocks --suspend_controls\n"
            + "for f in /sys/power/suspend_stats/* /sys/power/wakeup_count "
            + "/sys/kernel/wakeup_reasons/last_resume_reason /sys/kernel/wakeup_reasons/last_suspend_time; do\n"
            + "  [ -r \"$f\" ] || continue; printf '\\n--- %s ---\\n' \"$f\"; cat \"$f\"\n"
            + "done\n"
            + "dmesg | grep -iE 'ramoops|pstore|PM: suspend|PM: resume|wakeup reason|watchdog|kernel panic|lockup' | tail -n 180\n";

    private Report() {}

    static boolean save(Context context, Uri destination) throws IOException {
        OutputStream output = context.getContentResolver().openOutputStream(destination, "w");
        if (output == null) throw new IOException("系统文件选择器无法打开目标文件");
        try (ZipOutputStream zip = new ZipOutputStream(output)) {
            BatteryManager battery = context.getSystemService(BatteryManager.class);
            String info = "Export date: " + new Date() + "\nDevice: " + Build.DEVICE
                    + "\nAndroid: " + Build.VERSION.RELEASE + "\nBuild: " + Build.VERSION.INCREMENTAL
                    + "\nKernel: " + System.getProperty("os.version")
                    + "\nUptime (ms): " + SystemClock.elapsedRealtime()
                    + "\nBattery (%): " + battery.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY) + "\n";
            zip.putNextEntry(new ZipEntry("device.txt"));
            writeText(zip, info);
            zip.closeEntry();
            zip.putNextEntry(new ZipEntry("pstore-and-suspend.txt"));
            boolean root = snapshot(zip);
            zip.closeEntry();
            for (File file : LogStore.files(context)) {
                zip.putNextEntry(new ZipEntry("recordings/" + file.getName()));
                try (FileInputStream in = new FileInputStream(file)) {
                    copy(in, zip, Integer.MAX_VALUE);
                }
                zip.closeEntry();
            }
            return root;
        }
    }

    private static boolean snapshot(ZipOutputStream zip) throws IOException {
        Process child;
        try {
            child = RecorderService.startRoot(SNAPSHOT);
        } catch (IOException error) {
            writeText(zip, "Root shell unavailable: " + error.getMessage() + "\n");
            return false;
        }
        Thread watchdog = new Thread(() -> {
            try {
                if (!child.waitFor(25, TimeUnit.SECONDS)) child.destroyForcibly();
            } catch (InterruptedException interrupted) {
                Thread.currentThread().interrupt();
            }
        }, "snapshot-timeout");
        watchdog.start();
        try (InputStream in = child.getInputStream()) {
            if (copy(in, zip, SNAPSHOT_LIMIT) == SNAPSHOT_LIMIT) {
                writeText(zip, "\n[Output truncated at 12 MiB]\n");
                return false;
            }
            if (child.waitFor(1, TimeUnit.SECONDS)) {
                int status = child.exitValue();
                writeText(zip, "\n[root process exit " + status + "]\n");
                return status == 0;
            }
            writeText(zip, "\n[Root command did not finish]\n");
        } catch (InterruptedException interrupted) {
            Thread.currentThread().interrupt();
            writeText(zip, "\n[Root command interrupted]\n");
        } finally {
            watchdog.interrupt();
            if (child.isAlive()) child.destroyForcibly();
        }
        return false;
    }

    private static int copy(InputStream in, OutputStream out, int limit) throws IOException {
        byte[] data = new byte[32768];
        int total = 0;
        while (total < limit) {
            int count = in.read(data, 0, Math.min(data.length, limit - total));
            if (count < 0) break;
            out.write(data, 0, count);
            total += count;
        }
        return total;
    }

    private static void writeText(OutputStream out, String text) throws IOException {
        out.write(text.getBytes(StandardCharsets.UTF_8));
    }
}
