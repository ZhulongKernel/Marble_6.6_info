package org.skyward.webview;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.DownloadManager;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.os.Environment;
import android.text.InputType;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.webkit.URLUtil;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import java.net.URI;

/** An ordinary Android application that uses the active system WebView provider. */
public final class BrowserActivity extends Activity {
    private static final int SELECT_FILE = 1;
    private static final String LOG_TAG = "SkywardWebView";
    private FrameLayout frame;
    private LinearLayout page;
    private EditText address;
    private ProgressBar progress;
    private WebView web;
    private View fullscreen;
    private WebChromeClient.CustomViewCallback fullscreenCallback;
    private ValueCallback<Uri[]> upload;

    @Override
    public void onCreate(Bundle state) {
        super.onCreate(state);
        frame = new FrameLayout(this);
        page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        frame.addView(page, new FrameLayout.LayoutParams(-1, -1));
        // The system bars remain usable on platforms applying edge-to-edge.
        frame.setOnApplyWindowInsetsListener((view, insets) -> {
            if (fullscreen == null) {
                if (android.os.Build.VERSION.SDK_INT >= 30) {
                    android.graphics.Insets bars = insets.getInsets(
                        WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                    view.setPadding(bars.left, bars.top, bars.right, bars.bottom);
                } else {
                    view.setPadding(0, insets.getSystemWindowInsetTop(), 0, insets.getSystemWindowInsetBottom());
                }
            }
            return insets;
        });
        setContentView(frame);

        LinearLayout addressBar = new LinearLayout(this);
        page.addView(addressBar, new LinearLayout.LayoutParams(-1, -2));
        address = new EditText(this);
        address.setSingleLine();
        address.setHint("网址或搜索词");
        address.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        address.setImeOptions(EditorInfo.IME_ACTION_GO);
        addressBar.addView(address, new LinearLayout.LayoutParams(0, -2, 1));
        button(addressBar, "打开", this::openAddress);
        address.setOnEditorActionListener((view, id, event) -> {
            if (id != EditorInfo.IME_ACTION_GO) return false;
            openAddress();
            return true;
        });

        LinearLayout navigation = new LinearLayout(this);
        page.addView(navigation, new LinearLayout.LayoutParams(-1, -2));
        button(navigation, "后退", () -> { if (web != null && web.canGoBack()) web.goBack(); });
        button(navigation, "前进", () -> { if (web != null && web.canGoForward()) web.goForward(); });
        button(navigation, "刷新", () -> { if (web != null) web.reload(); });
        button(navigation, "下载", this::showDownloads);
        button(navigation, "关闭", this::finish);

        progress = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        progress.setVisibility(View.GONE);
        page.addView(progress, new LinearLayout.LayoutParams(-1, -2));

        try {
            web = new WebView(this);
            PackageInfo provider = WebView.getCurrentWebViewPackage();
            if (provider != null) {
                Log.i(LOG_TAG, "provider=" + provider.packageName + " version=" + provider.versionName);
            }
        } catch (RuntimeException e) {
            Log.e(LOG_TAG, "System WebView could not start", e);
            TextView message = new TextView(this);
            message.setText("当前 Android 环境无法启动系统 WebView。");
            page.addView(message);
            return;
        }
        WebSettings settings = web.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setAllowFileAccess(false);
        settings.setAllowContentAccess(false);
        settings.setJavaScriptCanOpenWindowsAutomatically(false);
        settings.setSupportMultipleWindows(false);
        settings.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
        settings.setSafeBrowsingEnabled(true);
        settings.setMediaPlaybackRequiresUserGesture(true);
        settings.setSupportZoom(true);
        settings.setBuiltInZoomControls(true);
        settings.setDisplayZoomControls(false);
        web.setWebViewClient(new WebViewClient() {
            @Override
            public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                return !isWebUrl(request.getUrl().toString());
            }

            @Override
            public void onPageFinished(WebView view, String url) {
                if (!address.hasFocus() && isWebUrl(url)) address.setText(url);
            }

            @Override
            public void onReceivedError(WebView view, WebResourceRequest request, WebResourceError error) {
                if (request.isForMainFrame()) tip("网页加载失败：" + error.getDescription());
            }
        });
        web.setWebChromeClient(new WebChromeClient() {
            @Override
            public void onProgressChanged(WebView view, int finished) {
                progress.setProgress(finished);
                progress.setVisibility(finished == 100 ? View.GONE : View.VISIBLE);
            }

            @Override
            public void onShowCustomView(View view, CustomViewCallback callback) {
                enterFullscreen(view, callback);
            }

            @Override
            public void onHideCustomView() {
                leaveFullscreen();
            }

            @Override
            public boolean onShowFileChooser(WebView view, ValueCallback<Uri[]> callback, FileChooserParams params) {
                if (upload != null) upload.onReceiveValue(null);
                upload = callback;
                try {
                    startActivityForResult(params.createIntent(), SELECT_FILE);
                } catch (ActivityNotFoundException e) {
                    upload.onReceiveValue(null);
                    upload = null;
                    tip("此 Android 环境没有文件选择器");
                }
                return true;
            }
        });
        web.setDownloadListener((url, agent, disposition, mime, size) -> offerDownload(url, agent, disposition, mime));
        page.addView(web, new LinearLayout.LayoutParams(-1, 0, 1));
        if (state != null && web.restoreState(state) != null) return;
        String initial = getIntent().getDataString();
        if (isWebUrl(initial)) web.loadUrl(initial);
    }

    static boolean isWebUrl(String raw) {
        if (raw == null) return false;
        try {
            URI uri = new URI(raw);
            return ("https".equalsIgnoreCase(uri.getScheme()) || "http".equalsIgnoreCase(uri.getScheme()))
                && uri.getHost() != null && uri.getUserInfo() == null;
        } catch (java.net.URISyntaxException e) {
            return false;
        }
    }

    private void openAddress() {
        if (web == null) return;
        String text = address.getText().toString().trim();
        if (text.isEmpty()) return;
        String url = text;
        if (!text.contains("://") && !isWebUrl(text)) {
            String host = text.split("/", 2)[0];
            String candidate = "https://" + text;
            if (host.contains(".") && isWebUrl(candidate)) {
                url = candidate;
            } else {
                url = Uri.parse("https://www.google.com/search").buildUpon()
                    .appendQueryParameter("q", text).build().toString();
            }
        }
        if (!isWebUrl(url)) {
            tip("请输入 HTTP 或 HTTPS 网址");
            return;
        }
        InputMethodManager input = getSystemService(InputMethodManager.class);
        if (input != null) input.hideSoftInputFromWindow(address.getWindowToken(), 0);
        address.clearFocus();
        web.requestFocus();
        web.loadUrl(url);
    }

    private void offerDownload(String url, String agent, String disposition, String mime) {
        if (!isWebUrl(url)) {
            tip("此下载链接无法交给系统下载服务");
            return;
        }
        String file = URLUtil.guessFileName(url, disposition, mime)
            .replaceAll("[\\p{Cntrl}/\\\\]", "_").replaceFirst("^\\.+", "");
        final String name = file.isEmpty() ? "download" : file.substring(0, Math.min(file.length(), 120));
        new AlertDialog.Builder(this).setTitle("下载文件").setMessage(name)
            .setNegativeButton("取消", null)
            .setPositiveButton("下载", (dialog, which) -> {
                try {
                    DownloadManager queue = getSystemService(DownloadManager.class);
                    if (queue == null) throw new IllegalStateException();
                    DownloadManager.Request request = new DownloadManager.Request(Uri.parse(url));
                    request.setTitle(name);
                    if (mime != null) request.setMimeType(mime);
                    if (agent != null) request.addRequestHeader("User-Agent", agent);
                    request.setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
                    request.setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS, name);
                    queue.enqueue(request);
                    tip("已加入下载");
                } catch (RuntimeException e) {
                    tip("系统下载服务无法保存此文件");
                }
            }).show();
    }

    private void showDownloads() {
        try {
            startActivity(new Intent(DownloadManager.ACTION_VIEW_DOWNLOADS));
        } catch (ActivityNotFoundException e) {
            tip("此 Android 环境没有下载列表");
        }
    }

    private void enterFullscreen(View view, WebChromeClient.CustomViewCallback callback) {
        if (fullscreen != null) {
            callback.onCustomViewHidden();
            return;
        }
        fullscreen = view;
        fullscreenCallback = callback;
        page.setVisibility(View.INVISIBLE);
        frame.setPadding(0, 0, 0, 0);
        frame.setBackgroundColor(Color.BLACK);
        frame.addView(view, new FrameLayout.LayoutParams(-1, -1));
        if (android.os.Build.VERSION.SDK_INT >= 30) {
            WindowInsetsController controls = getWindow().getInsetsController();
            if (controls != null) controls.hide(WindowInsets.Type.systemBars());
        }
    }

    private void leaveFullscreen() {
        if (fullscreen == null) return;
        frame.removeView(fullscreen);
        fullscreen = null;
        WebChromeClient.CustomViewCallback callback = fullscreenCallback;
        fullscreenCallback = null;
        page.setVisibility(View.VISIBLE);
        if (android.os.Build.VERSION.SDK_INT >= 30) {
            WindowInsetsController controls = getWindow().getInsetsController();
            if (controls != null) controls.show(WindowInsets.Type.systemBars());
        }
        frame.requestApplyInsets();
        callback.onCustomViewHidden();
    }

    @Override
    public void onBackPressed() {
        if (fullscreen != null) leaveFullscreen();
        else if (web != null && web.canGoBack()) web.goBack();
        else super.onBackPressed();
    }

    @Override
    protected void onActivityResult(int code, int result, Intent data) {
        super.onActivityResult(code, result, data);
        if (code == SELECT_FILE && upload != null) {
            upload.onReceiveValue(WebChromeClient.FileChooserParams.parseResult(result, data));
            upload = null;
        }
    }

    @Override
    protected void onSaveInstanceState(Bundle state) {
        super.onSaveInstanceState(state);
        if (web != null) web.saveState(state);
    }

    @Override
    protected void onDestroy() {
        leaveFullscreen();
        if (upload != null) upload.onReceiveValue(null);
        if (web != null) {
            ((ViewGroup) web.getParent()).removeView(web);
            web.destroy();
        }
        super.onDestroy();
    }

    private void button(LinearLayout row, String text, Runnable action) {
        Button button = new Button(this);
        button.setText(text);
        button.setMinWidth(0);
        button.setMinimumWidth(0);
        button.setOnClickListener(view -> action.run());
        row.addView(button);
    }

    private void tip(String message) {
        Toast.makeText(this, message, Toast.LENGTH_LONG).show();
    }
}
