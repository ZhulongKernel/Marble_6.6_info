package io.marble.sleeplogger;

import android.Manifest;
import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.graphics.Insets;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.WindowInsets;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.IOException;

public final class MainActivity extends Activity {
    private static final int NOTIFY = 1;
    private static final int SAVE_ZIP = 2;
    private static final int INK = 0xff182b29;
    private static final int MUTED = 0xff455d58;
    private static final int ACCENT = 0xff22635b;
    private static volatile boolean exporting;
    private static volatile String notice = "";
    private TextView status;
    private TextView fileInfo;
    private TextView exportState;
    private Button start;
    private Button stop;
    private Button export;
    private final BroadcastReceiver observer = new BroadcastReceiver() {
        @Override public void onReceive(Context context, Intent intent) { refresh(); }
    };

    @Override public void onCreate(Bundle saved) {
        super.onCreate(saved);
        int background = 0xffedf4f0;
        getWindow().setStatusBarColor(background);
        getWindow().setNavigationBarColor(background);
        getWindow().getDecorView().setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR | View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR);
        ScrollView screen = new ScrollView(this);
        screen.setFillViewport(true);
        screen.setBackgroundColor(background);
        screen.setOnApplyWindowInsetsListener((view, insets) -> {
            if (Build.VERSION.SDK_INT >= 30) {
                Insets bars = insets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                view.setPadding(bars.left, bars.top, bars.right, bars.bottom);
            } else {
                view.setPadding(insets.getSystemWindowInsetLeft(), insets.getSystemWindowInsetTop(),
                        insets.getSystemWindowInsetRight(), insets.getSystemWindowInsetBottom());
            }
            return insets;
        });

        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        page.setPadding(dp(24), dp(30), dp(24), dp(24));
        screen.addView(page);
        page.addView(text("Marble 休眠日志", 30, INK, true));
        add(page, text("熄屏前开始录制。能唤醒时先停止，睡死后重启再导出。", 16, MUTED, false), 10);

        LinearLayout panel = new LinearLayout(this);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setPadding(dp(18), dp(16), dp(18), dp(17));
        GradientDrawable card = new GradientDrawable();
        card.setCornerRadius(dp(18));
        card.setColor(0xffffffff);
        panel.setBackground(card);
        status = text("", 18, ACCENT, true);
        fileInfo = text("", 14, MUTED, false);
        panel.addView(status);
        add(panel, fileInfo, 7);
        add(page, panel, 22);

        start = button("开始录制内核日志", true);
        stop = button("停止录制", false);
        export = button("导出日志 ZIP", false);
        add(page, start, 20);
        add(page, stop, 8);
        add(page, export, 8);
        exportState = text("", 14, INK, false);
        add(page, exportState, 12);
        add(page, text("录制和读取 pstore 需 root。最多保留 32 MiB 录制日志，文件留在本机，由你选择导出位置。", 14, MUTED, false), 14);
        setContentView(screen);
        start.setOnClickListener(view -> {
            if (Build.VERSION.SDK_INT >= 33
                    && checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
                    && !getPreferences(MODE_PRIVATE).getBoolean("askedNotification", false)) {
                getPreferences(MODE_PRIVATE).edit().putBoolean("askedNotification", true).apply();
                requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS}, NOTIFY);
            } else {
                beginCapture();
            }
        });
        stop.setOnClickListener(view -> startService(new Intent(this, RecorderService.class).setAction(RecorderService.STOP)));
        export.setOnClickListener(view -> startActivityForResult(new Intent(Intent.ACTION_CREATE_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE)
                .setType("application/zip")
                .putExtra(Intent.EXTRA_TITLE, "Marble-sleep-" + LogStore.timestamp() + ".zip"), SAVE_ZIP));
        refresh();
    }

    @Override protected void onStart() {
        super.onStart();
        IntentFilter filter = new IntentFilter(RecorderService.STATE);
        if (Build.VERSION.SDK_INT >= 33) registerReceiver(observer, filter, RECEIVER_NOT_EXPORTED);
        else registerReceiver(observer, filter);
        refresh();
    }

    @Override protected void onStop() {
        unregisterReceiver(observer);
        super.onStop();
    }

    @Override public void onRequestPermissionsResult(int request, String[] permissions, int[] results) {
        super.onRequestPermissionsResult(request, permissions, results);
        if (request == NOTIFY) beginCapture();
    }

    private void beginCapture() {
        start.setEnabled(false);
        startForegroundService(new Intent(this, RecorderService.class));
    }

    @Override protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request != SAVE_ZIP || result != RESULT_OK || data == null || data.getData() == null) return;
        if (RecorderService.active || exporting) return;
        exporting = true;
        notice = "正在读取 pstore 和打包…";
        refresh();
        Context application = getApplicationContext();
        new Thread(() -> {
            try {
                boolean root = Report.save(application, data.getData());
                notice = root ? "日志 ZIP 已保存，可从所选目录发送。" : "ZIP 已保存，root 部分未完成。";
            } catch (IOException | SecurityException failure) {
                notice = "导出未完成 · " + failure.getMessage();
            } finally {
                exporting = false;
                application.sendBroadcast(new Intent(RecorderService.STATE).setPackage(getPackageName()));
            }
        }, "zip-export").start();
    }

    private void refresh() {
        status.setText(RecorderService.status);
        fileInfo.setText("本地日志分段 " + LogStore.files(this).length + " / 4");
        exportState.setText(notice);
        exportState.setVisibility(notice.isEmpty() ? View.GONE : View.VISIBLE);
        start.setEnabled(!RecorderService.active && !exporting);
        stop.setEnabled(RecorderService.active);
        export.setEnabled(!RecorderService.active && !exporting);
    }

    private TextView text(String value, int size, int color, boolean bold) {
        TextView text = new TextView(this);
        text.setText(value);
        text.setTextSize(size);
        text.setTextColor(color);
        if (bold) text.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        text.setLineSpacing(dp(3), 1f);
        return text;
    }

    private Button button(String title, boolean primary) {
        Button button = new Button(this);
        button.setText(title);
        button.setAllCaps(false);
        button.setTextSize(16);
        button.setMinHeight(dp(52));
        button.setTextColor(primary ? 0xffffffff : INK);
        int[][] states = {{-android.R.attr.state_enabled}, {}};
        int[] colors = {0xffcbd7d0, primary ? ACCENT : 0xffd9e8e0};
        button.setBackgroundTintList(new ColorStateList(states, colors));
        return button;
    }

    private void add(LinearLayout parent, View child, int margin) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, -2);
        params.topMargin = dp(margin);
        parent.addView(child, params);
    }

    private int dp(int value) { return Math.round(value * getResources().getDisplayMetrics().density); }
}
