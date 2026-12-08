package io.marble.sleeplogger;

import android.content.Context;
import android.os.SystemClock;

import java.io.Closeable;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Date;
import java.util.Locale;

final class LogStore implements Closeable {
    private static final int LIMIT = 8 * 1024 * 1024;
    private static final int FILES = 4;
    private final File directory;
    private final String session = timestamp();
    private FileOutputStream output;
    private int size;
    private int sequence;
    private long lastSync;

    LogStore(Context context) throws IOException {
        directory = new File(context.getFilesDir(), "recordings");
        if (!directory.isDirectory() && !directory.mkdirs()) {
            throw new IOException("无法创建本地日志目录");
        }
    }

    static String timestamp() {
        return new SimpleDateFormat("yyyyMMdd-HHmmss-SSS", Locale.ROOT).format(new Date());
    }

    static File[] files(Context context) {
        return files(new File(context.getFilesDir(), "recordings"));
    }

    private static File[] files(File directory) {
        File[] entries = directory.listFiles((dir, name) -> name.startsWith("dmesg-") && name.endsWith(".txt"));
        if (entries == null) return new File[0];
        Arrays.sort(entries, Comparator.comparing(File::getName));
        return entries;
    }

    void write(byte[] data, int count) throws IOException {
        int offset = 0;
        while (offset < count) {
            if (output == null || size == LIMIT) openNext();
            int length = Math.min(count - offset, LIMIT - size);
            output.write(data, offset, length);
            size += length;
            offset += length;
        }
        long now = SystemClock.elapsedRealtime();
        if (output != null && now - lastSync >= 30_000) {
            output.getFD().sync();
            lastSync = now;
        }
    }

    private void openNext() throws IOException {
        close();
        File[] existing = files(directory);
        for (int index = 0; index <= existing.length - FILES; index++) {
            if (!existing[index].delete()) throw new IOException("无法轮换旧日志");
        }
        String name = String.format(Locale.ROOT, "dmesg-%s-%06d.txt", session, ++sequence);
        File path = new File(directory, name);
        if (!path.createNewFile()) throw new IOException("日志文件已经存在");
        output = new FileOutputStream(path);
        size = 0;
        lastSync = 0;
    }

    @Override public void close() throws IOException {
        if (output != null) {
            try (FileOutputStream stream = output) {
                output = null;
                stream.getFD().sync();
            }
        }
    }
}
