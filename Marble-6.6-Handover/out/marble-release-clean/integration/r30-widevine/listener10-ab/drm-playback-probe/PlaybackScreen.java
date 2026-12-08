package org.zeroarch.marble.drmprobe;

import android.app.Activity;
import android.os.Bundle;
import android.view.Surface;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

public final class PlaybackScreen extends Activity {
    private static final CountDownLatch launched = new CountDownLatch(1);
    private static volatile PlaybackScreen active;
    private final CountDownLatch ready = new CountDownLatch(1);
    private volatile Surface surface;

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().addFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        setTurnScreenOn(true);
        setShowWhenLocked(true);
        SurfaceView view = new SurfaceView(this);
        view.setSecure(true);
        view.getHolder().addCallback(new SurfaceHolder.Callback() {
            @Override public void surfaceCreated(SurfaceHolder holder) {
                surface = holder.getSurface();
                ready.countDown();
            }
            @Override public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {}
            @Override public void surfaceDestroyed(SurfaceHolder holder) { surface = null; }
        });
        setContentView(view);
        active = this;
        launched.countDown();
    }

    static PlaybackScreen awaitActivity() throws InterruptedException {
        return launched.await(8, TimeUnit.SECONDS) ? active : null;
    }

    Surface awaitSurface() throws InterruptedException {
        return ready.await(8, TimeUnit.SECONDS) ? surface : null;
    }
}