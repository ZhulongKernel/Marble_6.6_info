package org.zeroarch.marble.drmprobe;

import android.app.Activity;
import android.app.Instrumentation;
import android.os.ParcelFileDescriptor;
import java.nio.charset.StandardCharsets;
import android.content.res.AssetFileDescriptor;
import android.media.MediaCodec;
import android.media.MediaCodecInfo;
import android.media.MediaCodecList;
import android.media.MediaCrypto;
import android.media.MediaDrm;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Base64;
import android.view.Surface;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.URL;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import javax.net.ssl.HttpsURLConnection;

public final class DrmProbe extends Instrumentation {
    private static final UUID WIDEVINE = UUID.fromString("edef8ba9-79d6-4ace-a3c8-27dcd51d21ed");

    @Override public void onCreate(Bundle arguments) {
        super.onCreate(arguments);
        start();
    }

    private static void openTestLicense(MediaDrm drm, byte[] id, Bundle result) throws Exception {
        // Public PSSH and matching hardware-only license URI from the AndroidX Media3 demo.
        byte[] pssh = Base64.decode(
                "AAAARHBzc2gAAAAA7e+LqXnWSs6jyCfc1R0h7QAAACQIARIBNRoNd2lkZXZpbmVfdGVzdCIKMjAxNV90ZWFycyoCU0Q=",
                Base64.DEFAULT);
        MediaDrm.KeyRequest request = drm.getKeyRequest(
                id, pssh, "video/mp4", MediaDrm.KEY_TYPE_STREAMING, null);
        URL endpoint = new URL(
                "https://proxy.uat.widevine.com/proxy?video_id=GTS_HW_SECURE_ALL&provider=widevine_test");
        Proxy proxy = new Proxy(Proxy.Type.HTTP, new InetSocketAddress("127.0.0.1", 38427));
        HttpsURLConnection connection = (HttpsURLConnection) endpoint.openConnection(proxy);
        try {
            connection.setInstanceFollowRedirects(false);
            connection.setConnectTimeout(9000);
            connection.setReadTimeout(10000);
            connection.setRequestMethod("POST");
            connection.setRequestProperty("Content-Type", "application/octet-stream");
            connection.setDoOutput(true);
            connection.setFixedLengthStreamingMode(request.getData().length);
            try (OutputStream output = connection.getOutputStream()) {
                output.write(request.getData());
            }
            int status = connection.getResponseCode();
            result.putInt("license.http", status);
            if (status != 200) throw new IOException("Test license request rejected");
            try (InputStream input = connection.getInputStream()) {
                byte[] response = input.readNBytes(1024 * 1024 + 1);
                if (response.length == 0 || response.length > 1024 * 1024) {
                    throw new IOException("Invalid license response size");
                }
                drm.provideKeyResponse(id, response);
            }
            result.putBoolean("license.accepted", true);
        } finally {
            connection.disconnect();
        }
    }

    private static void render(MediaExtractor samples, MediaFormat format, MediaCrypto crypto,
                               Surface surface, Bundle result) throws Exception {
        String mime = format.getString(MediaFormat.KEY_MIME);
        format.setFeatureEnabled(MediaCodecInfo.CodecCapabilities.FEATURE_SecurePlayback, true);
        String name = new MediaCodecList(MediaCodecList.ALL_CODECS).findDecoderForFormat(format);
        if (name == null) throw new IOException("Secure decoder unavailable");
        result.putString("decoder", name);
        MediaCodec codec = MediaCodec.createByCodecName(name);
        AtomicInteger rendered = new AtomicInteger();
        Set<Long> protectedTimes = ConcurrentHashMap.newKeySet();
        int secureInputs = 0;
        try {
            codec.configure(format, surface, crypto, 0);
            codec.setOnFrameRenderedListener((decoder, pts, time) -> {
                if (protectedTimes.remove(pts)) rendered.incrementAndGet();
            }, new Handler(Looper.getMainLooper()));
            codec.start();
            long deadline = System.nanoTime() + 15_000_000_000L;
            long clockNs = 0;
            boolean eos = false;
            MediaCodec.BufferInfo info = new MediaCodec.BufferInfo();
            MediaCodec.CryptoInfo encryption = new MediaCodec.CryptoInfo();
            while (System.nanoTime() < deadline && rendered.get() < 12) {
                int in = eos ? -1 : codec.dequeueInputBuffer(15_000);
                if (in >= 0) {
                    int length = samples.readSampleData(codec.getInputBuffer(in), 0);
                    if (length < 0) {
                        eos = true;
                        codec.queueInputBuffer(in, 0, 0, 0, MediaCodec.BUFFER_FLAG_END_OF_STREAM);
                    } else {
                        long pts = samples.getSampleTime();
                        if (samples.getSampleCryptoInfo(encryption)) {
                            protectedTimes.add(pts);
                            codec.queueSecureInputBuffer(in, 0, encryption, pts, 0);
                            secureInputs++;
                        } else {
                            codec.queueInputBuffer(in, 0, length, pts, 0);
                        }
                        samples.advance();
                    }
                }
                int out = codec.dequeueOutputBuffer(info, 15_000);
                if (out >= 0) {
                    if (info.size == 0) {
                        codec.releaseOutputBuffer(out, false);
                    } else {
                        long now = System.nanoTime();
                        clockNs = Math.max(now, Math.min(clockNs + 41_000_000L, now + 110_000_000L));
                        codec.releaseOutputBuffer(out, clockNs);
                    }
                    if ((info.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) break;
                }
            }
        } finally {
            codec.release();
            result.putInt("protected.inputs", secureInputs);
            result.putInt("protected.rendered", rendered.get());
        }
    }

    @Override public void onStart() {
        Bundle result = new Bundle();
        int status = Activity.RESULT_CANCELED;
        PlaybackScreen screen = null;
        MediaExtractor samples = new MediaExtractor();
        try (MediaDrm drm = new MediaDrm(WIDEVINE);
             AssetFileDescriptor asset = getTargetContext().getAssets().openFd("tears.mp4")) {
            result.putString("cdm.level", drm.getPropertyString("securityLevel"));
            byte[] session = drm.openSession(MediaDrm.SECURITY_LEVEL_HW_SECURE_ALL);
            MediaCrypto crypto = null;
            try {
                int security = drm.getSecurityLevel(session);
                result.putInt("session.level", security);
                if (security != MediaDrm.SECURITY_LEVEL_HW_SECURE_ALL) throw new IOException("No L1 session");
                result.putString("stage", "license");
                openTestLicense(drm, session, result);
                result.putString("stage", "extractor");
                samples.setDataSource(asset.getFileDescriptor(), asset.getStartOffset(), asset.getLength());
                MediaFormat format = samples.getTrackFormat(0);
                samples.selectTrack(0);
                samples.seekTo(12_000_000L, MediaExtractor.SEEK_TO_NEXT_SYNC);
                crypto = new MediaCrypto(WIDEVINE, session);
                boolean secure = crypto.requiresSecureDecoderComponent(format.getString(MediaFormat.KEY_MIME));
                result.putBoolean("decoder.required_secure", secure);
                if (!secure) throw new IOException("Protected playback did not require a secure decoder");
                result.putString("stage", "surface");
                String component = getTargetContext().getPackageName() + "/.PlaybackScreen";
                try (InputStream response = new ParcelFileDescriptor.AutoCloseInputStream(
                        getUiAutomation().executeShellCommand("am start -W -n " + component))) {
                    String outcome = new String(response.readNBytes(4096), StandardCharsets.UTF_8);
                    result.putBoolean("surface.launch", outcome.contains("Status: ok"));
                }
                screen = PlaybackScreen.awaitActivity();
                if (screen == null) throw new IOException("Playback activity did not start");
                Surface surface = screen.awaitSurface();
                if (surface == null || !surface.isValid()) throw new IOException("Secure surface unavailable");
                result.putString("stage", "decode");
                render(samples, format, crypto, surface, result);
                if (result.getInt("protected.rendered") >= 12) status = Activity.RESULT_OK;
            } finally {
                if (crypto != null) crypto.release();
                drm.closeSession(session);
            }
        } catch (Exception failure) {
            result.putString("playback.error", failure.getClass().getSimpleName());
            if (failure instanceof MediaCodec.CodecException) {
                result.putInt("codec.error", ((MediaCodec.CodecException) failure).getErrorCode());
            }
        } finally {
            samples.release();
            if (screen != null) {
                PlaybackScreen activity = screen;
                runOnMainSync(activity::finish);
            }
        }
        finish(status, result);
    }
}