package org.zeroarch.marble.soak;

import android.app.Activity;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.SurfaceView;
import android.view.WindowManager;
import androidx.media3.common.C;
import androidx.media3.common.Format;
import androidx.media3.common.MediaItem;
import androidx.media3.common.MimeTypes;
import androidx.media3.common.PlaybackException;
import androidx.media3.common.Player;
import androidx.media3.common.VideoSize;
import androidx.media3.common.util.UnstableApi;
import androidx.media3.datasource.okhttp.OkHttpDataSource;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.exoplayer.analytics.AnalyticsListener;
import androidx.media3.exoplayer.drm.DefaultDrmSessionManagerProvider;
import androidx.media3.exoplayer.source.DefaultMediaSourceFactory;
import androidx.media3.ui.PlayerView;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.util.concurrent.TimeUnit;
import okhttp3.OkHttpClient;

@UnstableApi
public final class PlaybackActivity extends Activity {
    private static final String TAG = "MarbleL1Soak";
    private static final String SAMPLE =
            "https://storage.googleapis.com/wvmedia/cenc/h264/tears/tears.mpd";
    private static final String LICENSE =
            "https://proxy.uat.widevine.com/proxy?video_id=GTS_HW_SECURE_ALL&provider=widevine_test";
    private static final long TARGET_MS = 210_000;
    private static final long[] SEEK_AT = {45_000, 90_000, 135_000};

    private final Handler handler = new Handler(Looper.getMainLooper());
    private ExoPlayer player;
    private long isPlayingSince;
    private long playedMs;
    private int seekCount;
    private int decoderStarts;
    private int errors;
    private int keyLoads;
    private boolean finished;
    private boolean secureDecoder;
    private boolean highDefinition;

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        PlayerView view = new PlayerView(this);
        if (view.getVideoSurfaceView() instanceof SurfaceView) {
            ((SurfaceView) view.getVideoSurfaceView()).setSecure(true);
        }
        setContentView(view);
        Proxy local = new Proxy(Proxy.Type.HTTP, new InetSocketAddress("127.0.0.1", 38427));
        OkHttpClient http = new OkHttpClient.Builder().proxy(local)
                .connectTimeout(12, TimeUnit.SECONDS).readTimeout(45, TimeUnit.SECONDS).build();
        OkHttpDataSource.Factory data = new OkHttpDataSource.Factory(http);
        DefaultDrmSessionManagerProvider drm = new DefaultDrmSessionManagerProvider();
        drm.setDrmHttpDataSourceFactory(data);
        DefaultMediaSourceFactory sources = new DefaultMediaSourceFactory(data)
                .setDrmSessionManagerProvider(drm);
        player = new ExoPlayer.Builder(this).setMediaSourceFactory(sources).build();
        player.setTrackSelectionParameters(player.getTrackSelectionParameters().buildUpon()
                .setMinVideoSize(1920, 856).setMaxVideoSize(1920, 856)
                .setForceHighestSupportedBitrate(true).setTrackTypeDisabled(C.TRACK_TYPE_AUDIO, true)
                .build());
        view.setPlayer(player);
        player.addListener(new Player.Listener() {
            @Override public void onIsPlayingChanged(boolean active) {
                long now = SystemClock.elapsedRealtime();
                if (active) {
                    isPlayingSince = now;
                } else if (isPlayingSince != 0) {
                    playedMs += now - isPlayingSince;
                    isPlayingSince = 0;
                }
                Log.i(TAG, "isPlaying=" + active + " play_ms=" + playedMs);
            }

            @Override public void onVideoSizeChanged(VideoSize size) {
                highDefinition |= size.width == 1920 && size.height >= 856;
                Log.i(TAG, "dimensions=" + size.width + "x" + size.height);
            }

            @Override public void onPlayerError(PlaybackException failure) {
                errors++;
                Log.e(TAG, "player_error=" + failure.getErrorCodeName());
            }
        });
        player.addAnalyticsListener(new AnalyticsListener() {
            @Override public void onDrmKeysLoaded(EventTime time) {
                Log.i(TAG, "hardware_only_policy_keys_loaded=" + ++keyLoads);
            }

            @Override public void onVideoDecoderInitialized(EventTime time, String name,
                    long initTime, long duration) {
                decoderStarts++;
                secureDecoder = name.endsWith(".secure");
                Log.i(TAG, "decoder=" + name + " starts=" + decoderStarts);
            }

            @Override public void onRenderedFirstFrame(EventTime time, Object output, long renderTime) {
                Log.i(TAG, "first_frame_ms=" + player.getCurrentPosition());
            }
        });
        MediaItem media = new MediaItem.Builder().setUri(SAMPLE).setMimeType(MimeTypes.APPLICATION_MPD)
                .setDrmConfiguration(new MediaItem.DrmConfiguration.Builder(C.WIDEVINE_UUID)
                        .setLicenseUri(LICENSE).build()).build();
        player.setMediaItem(media, 12_000);
        player.prepare();
        handler.postDelayed(this::tick, 1000);
    }

    private void tick() {
        long running = playedMs + (isPlayingSince == 0 ? 0
                : SystemClock.elapsedRealtime() - isPlayingSince);
        if (seekCount < SEEK_AT.length && running >= SEEK_AT[seekCount]) {
            long next = player.getCurrentPosition() + 18_000;
            Log.i(TAG, "seek=" + (++seekCount) + " target_ms=" + next);
            player.seekTo(next);
        }
        if (running >= TARGET_MS || errors > 0) {
            finished = true;
            player.pause();
            Log.i(TAG, "done play_ms=" + running + " seeks=" + seekCount
                    + " secure=" + secureDecoder + " hd=" + highDefinition
                    + " key_loads=" + keyLoads + " decoder_starts=" + decoderStarts
                    + " errors=" + errors);
        } else {
            Format format = player.getVideoFormat();
            Log.d(TAG, "progress play_ms=" + running + " pos_ms=" + player.getCurrentPosition()
                    + " width=" + (format == null ? 0 : format.width));
            handler.postDelayed(this::tick, 5000);
        }
    }

    @Override protected void onResume() {
        super.onResume();
        Log.i(TAG, "foreground");
        if (player != null && !finished) player.play();
    }

    @Override protected void onPause() {
        if (player != null) player.pause();
        Log.i(TAG, "background");
        super.onPause();
    }

    @Override protected void onDestroy() {
        handler.removeCallbacksAndMessages(null);
        if (player != null) player.release();
        super.onDestroy();
    }
}