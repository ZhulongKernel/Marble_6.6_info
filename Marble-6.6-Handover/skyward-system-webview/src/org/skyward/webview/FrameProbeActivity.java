package org.skyward.webview;

import android.app.Activity;
import android.content.pm.PackageInfo;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.PixelCopy;
import android.view.WindowManager;
import android.webkit.WebResourceRequest;
import android.webkit.WebView;
import android.webkit.WebViewClient;

import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;

/** Offline system WebView probe. A passing result requires pixels copied from the window. */
public final class FrameProbeActivity extends Activity {
    private static final String TAG = "SkywardFirstFrame";
    private static final String PROVIDER = "com.google.android.webview";
    private static final String BASE = "https://skyward-first-frame.invalid/";
    private static final String HTML = "<!doctype html><meta charset=utf-8>"
        + "<meta name=viewport content='width=device-width,initial-scale=1'>"
        + "<style>html,body,main{margin:0;width:100%;height:100%;overflow:hidden}"
        + "main{display:flex}main div{flex:1}#left{background:#d82030}"
        + "#middle{background:#20be58}#right{background:#285cd8}</style>"
        + "<main><div id=left></div><div id=middle></div><div id=right></div></main>"
        + "<script>window.skywardFixture=document.querySelectorAll('main div').length===3?17+25:-1;</script>";
    private static final int[] COLORS = {0xffd82030, 0xff20be58, 0xff285cd8};

    private final Handler handler = new Handler(Looper.getMainLooper());
    private WebView web;
    private boolean finished;
    private boolean evaluated;
    private long version;
    private String path;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        setShowWhenLocked(true);
        setTurnScreenOn(true);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        Log.i(TAG, "Opening official product WebView");
        try {
            long expected = Long.parseLong(getIntent().getStringExtra("version_code"));
            PackageInfo selected = requireProductProvider(expected);
            version = selected.getLongVersionCode();
            path = selected.applicationInfo.sourceDir;
            web = new WebView(this);
            Log.i(TAG, "WebView created");
            requireProductProvider(expected);
            web.getSettings().setJavaScriptEnabled(true);
            web.getSettings().setAllowFileAccess(false);
            web.getSettings().setAllowContentAccess(false);
            web.getSettings().setBlockNetworkLoads(true);
            web.setWebViewClient(new WebViewClient() {
                @Override
                public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                    return true;
                }

                @Override
                public void onPageFinished(WebView view, String url) {
                    if (!BASE.equals(url) || evaluated || finished) return;
                    evaluated = true;
                    Log.i(TAG, "Fixture page loaded");
                    checkScript(0);
                }
            });
            setContentView(web);
            handler.postDelayed(() -> finishResult("fixture render deadline elapsed"), 300000);
            web.loadDataWithBaseURL(BASE, HTML, "text/html", "UTF-8", null);
        } catch (RuntimeException error) {
            finishResult("provider unavailable or mismatched: " + error.getMessage());
        }
    }

    private PackageInfo requireProductProvider(long expected) {
        PackageInfo info = WebView.getCurrentWebViewPackage();
        if (info == null || !PROVIDER.equals(info.packageName) || info.applicationInfo == null) {
            throw new IllegalStateException("official WebView package missing");
        }
        String installed = info.applicationInfo.sourceDir;
        if (installed == null || !(installed.startsWith("/product/app/WebViewGoogle64/")
                || installed.startsWith("/system/product/app/WebViewGoogle64/"))
                || info.getLongVersionCode() != expected) {
            throw new IllegalStateException("expected official product WebView version " + expected);
        }
        return info;
    }

    private void checkScript(int tries) {
        if (finished) return;
        web.evaluateJavascript("window.skywardFixture", result -> {
            if (finished) return;
            if ("42".equals(result)) {
                Log.i(TAG, "Fixture JavaScript evaluated");
                web.postVisualStateCallback(1, new WebView.VisualStateCallback() {
                    @Override
                    public void onComplete(long requestId) {
                        web.postOnAnimation(() -> capture(0));
                    }
                });
            } else if (tries < 20) {
                handler.postDelayed(() -> checkScript(tries + 1), 75);
            } else {
                finishResult("fixture JavaScript did not run");
            }
        });
    }

    private void capture(int tries) {
        if (finished || isFinishing()) return;
        int width = web.getWidth();
        int height = web.getHeight();
        if (width < 12 || height < 12) {
            retryCapture(tries);
            return;
        }
        int[] offset = new int[2];
        web.getLocationInWindow(offset);
        Rect sample = new Rect(offset[0], offset[1], offset[0] + width, offset[1] + height);
        Bitmap frame = Bitmap.createBitmap(240, 120, Bitmap.Config.ARGB_8888);
        try {
            PixelCopy.request(getWindow(), sample, frame, result -> {
                try {
                    if (finished) return;
                    if (result != PixelCopy.SUCCESS || !matchesFixture(frame)) {
                        retryCapture(tries);
                        return;
                    }
                    try {
                        try (FileOutputStream file = openFileOutput("first-frame.png", MODE_PRIVATE)) {
                            if (!frame.compress(Bitmap.CompressFormat.PNG, 100, file)) {
                                throw new IOException("PNG compression failed");
                            }
                        }
                        finishResult(null);
                    } catch (IOException e) {
                        finishResult("save first frame: " + e.getMessage());
                    }
                } finally {
                    frame.recycle();
                }
            }, handler);
        } catch (IllegalArgumentException e) {
            frame.recycle();
            retryCapture(tries);
        }
    }

    private void retryCapture(int tries) {
        if (tries < 24) handler.postDelayed(() -> capture(tries + 1), 100);
        else finishResult("no matching WebView frame was drawn");
    }

    private boolean matchesFixture(Bitmap frame) {
        for (int i = 0; i < COLORS.length; i++) {
            int actual = frame.getPixel((i * 2 + 1) * frame.getWidth() / 6, frame.getHeight() / 2);
            for (int channel = 0; channel < 24; channel += 8) {
                if (Math.abs(((actual >> channel) & 255) - ((COLORS[i] >> channel) & 255)) > 18) return false;
            }
        }
        return true;
    }

    private void finishResult(String error) {
        if (finished) return;
        finished = true;
        handler.removeCallbacksAndMessages(null);
        if (error != null) deleteFile("first-frame.png");
        try {
            JSONObject report = new JSONObject();
            report.put("pass", error == null);
            report.put("provider", PROVIDER);
            report.put("source", path);
            report.put("version_code", version);
            report.put("error", error);
            try (FileOutputStream output = openFileOutput("result.json.tmp", MODE_PRIVATE)) {
                output.write(report.toString().getBytes(StandardCharsets.UTF_8));
                output.getFD().sync();
            }
            File pending = new File(getFilesDir(), "result.json.tmp");
            if (!pending.renameTo(new File(getFilesDir(), "result.json"))) {
                throw new IOException("publish result.json");
            }
            Log.i(TAG, error == null ? "PASS official product WebView rendered expected pixels" : error);
        } catch (Exception e) {
            Log.e(TAG, "Write probe result", e);
        }
    }
}
