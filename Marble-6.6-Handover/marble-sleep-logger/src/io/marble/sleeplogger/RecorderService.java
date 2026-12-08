package io.marble.sleeplogger;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.os.IBinder;

import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class RecorderService extends Service {
    static final String STOP = "io.marble.sleeplogger.STOP";
    static final String STATE = "io.marble.sleeplogger.STATE";
    private static final String CHANNEL = "kernel_capture";
    private static final int NOTIFICATION = 1;
    static volatile boolean active;
    static volatile String status = "待命";
    private volatile boolean stopping;
    private volatile Process process;
    private volatile String pid;
    private volatile String startTime;
    private static final Pattern IDENTITY = Pattern.compile("MARBLE_RECORDER ([1-9][0-9]*) ([0-9]+)");
    private static final String FOLLOW = "test \"$(id -u)\" = 0 || exit 1; "
            + "set -- $(cat /proc/$$/stat); test -n \"${22}\" || exit 1; "
            + "printf 'MARBLE_RECORDER %s %s\\n' \"$$\" \"${22}\"; "
            + "exec /system/bin/dmesg -w";

    @Override public IBinder onBind(Intent intent) { return null; }

    @Override public int onStartCommand(Intent intent, int flags, int startId) {
        if (intent != null && STOP.equals(intent.getAction())) {
            requestStop();
            return START_NOT_STICKY;
        }
        if (active) return START_NOT_STICKY;
        stopping = false;
        active = true;
        publish("等待 root 授权和首条内核消息…");
        NotificationManager manager = getSystemService(NotificationManager.class);
        manager.createNotificationChannel(new NotificationChannel(CHANNEL, "内核日志录制",
                NotificationManager.IMPORTANCE_LOW));
        PendingIntent open = PendingIntent.getActivity(this, 0, new Intent(this, MainActivity.class),
                PendingIntent.FLAG_IMMUTABLE);
        PendingIntent stop = PendingIntent.getService(this, 1, new Intent(this, RecorderService.class).setAction(STOP),
                PendingIntent.FLAG_IMMUTABLE);
        Notification notification = new Notification.Builder(this, CHANNEL)
                .setSmallIcon(R.drawable.ic_status)
                .setContentTitle("Marble 内核日志录制")
                .setContentText("可熄屏复现，点停止结束录制")
                .setContentIntent(open)
                .setOngoing(true)
                .addAction(new Notification.Action.Builder(null, "停止", stop).build())
                .build();
        startForeground(NOTIFICATION, notification);
        new Thread(this::capture, "kernel-recorder").start();
        return START_NOT_STICKY;
    }

    static Process startRoot(String command) throws IOException {
        return new ProcessBuilder("su", "-c", command).redirectErrorStream(true).start();
    }

    private void capture() {
        String outcome = "录制已停止";
        try (LogStore log = new LogStore(this)) {
            Process child = startRoot(FOLLOW);
            process = child;
            try (BufferedInputStream stream = new BufferedInputStream(child.getInputStream())) {
                Matcher identity = IDENTITY.matcher(readHeader(stream));
                if (!identity.matches()) throw new IOException("root 握手失败");
                startTime = identity.group(2);
                pid = identity.group(1);
                if (stopping) {
                    terminate();
                } else {
                    byte[] data = new byte[16384];
                    boolean received = false;
                    int count;
                    while ((count = stream.read(data)) != -1) {
                        log.write(data, count);
                        if (!received) {
                            received = true;
                            if (!stopping) publish("内核日志录制中");
                        }
                    }
                    if (!stopping) {
                        outcome = "录制已结束，请导出检查。若无日志，请核对 root 和 /dev/kmsg 权限。";
                    }
                }
            }
        } catch (IOException failure) {
            if (!stopping) outcome = "录制失败 · " + failure.getMessage();
        } finally {
            if (stopping || pid == null) {
                Process child = process;
                if (child != null) child.destroy();
            } else {
                // An I/O failure may leave the privileged dmesg process alive.
                terminate();
            }
            process = null;
            pid = null;
            startTime = null;
            String message = outcome;
            getMainExecutor().execute(() -> {
                active = false;
                publish(message);
                stopForeground(STOP_FOREGROUND_REMOVE);
                stopSelf();
            });
        }
    }

    private static String readHeader(BufferedInputStream stream) throws IOException {
        ByteArrayOutputStream line = new ByteArrayOutputStream();
        int value;
        while (line.size() < 256 && (value = stream.read()) != -1 && value != '\n') line.write(value);
        return new String(line.toByteArray(), StandardCharsets.UTF_8).trim();
    }

    private void requestStop() {
        if (!active || stopping) return;
        stopping = true;
        publish("正在停止并保存…");
        new Thread(this::terminate, "kernel-recorder-stop").start();
    }

    private void terminate() {
        Process child = process;
        if (child == null) return;
        String processId = pid;
        String processStart = startTime;
        if (processId != null && child.isAlive()) {
            String command = "set -- $(cat /proc/" + processId + "/stat 2>/dev/null); "
                    + "if [ \"${22}\" = '" + processStart + "' ]; then "
                    + "case \"$2\" in '(sh)'|'(dmesg)') kill -TERM " + processId + ";; esac; fi";
            try {
                Process signal = startRoot(command);
                if (!signal.waitFor(3, TimeUnit.SECONDS)) signal.destroyForcibly();
                child.waitFor(3, TimeUnit.SECONDS);
            } catch (IOException ignored) {
                // Close the local stream even if the root provider disappeared.
            } catch (InterruptedException ignored) {
                Thread.currentThread().interrupt();
            }
        }
        if (child.isAlive()) child.destroyForcibly();
    }

    @Override public void onDestroy() {
        if (active) requestStop();
        super.onDestroy();
    }

    private void publish(String message) {
        status = message;
        sendBroadcast(new Intent(STATE).setPackage(getPackageName()));
    }
}
