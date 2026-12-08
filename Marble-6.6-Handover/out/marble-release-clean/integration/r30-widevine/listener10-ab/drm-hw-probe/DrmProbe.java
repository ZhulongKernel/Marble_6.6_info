package org.zeroarch.marble.drmprobe;

import android.app.Activity;
import android.app.Instrumentation;
import android.media.MediaDrm;
import android.media.NotProvisionedException;
import android.os.Bundle;
import java.io.InputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.URL;
import java.net.Proxy;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import java.util.UUID;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONObject;

public final class DrmProbe extends Instrumentation {
    @Override public void onCreate(Bundle arguments) {
        super.onCreate(arguments);
        start();
    }

    private static int openHardwareSession(MediaDrm drm) throws Exception {
        byte[] session = drm.openSession(MediaDrm.SECURITY_LEVEL_HW_SECURE_ALL);
        try {
            return drm.getSecurityLevel(session);
        } finally {
            drm.closeSession(session);
        }
    }

    private static void provision(MediaDrm drm, Bundle result) throws Exception {
        MediaDrm.ProvisionRequest request = drm.getProvisionRequest();
        URL endpoint = new URL(request.getDefaultUrl());
        String host = endpoint.getHost().toLowerCase(Locale.ROOT);
        result.putString("provision.host", host);
        if (!endpoint.getProtocol().equals("https") ||
                !(host.endsWith(".google.com") || host.endsWith(".googleapis.com") || host.endsWith(".widevine.com"))) {
            throw new IOException("Unsupported Widevine provision endpoint");
        }
        byte[] body = new JSONObject()
                .put("signedRequest", new String(request.getData(), StandardCharsets.UTF_8))
                .toString().getBytes(StandardCharsets.UTF_8);
        Proxy proxy = new Proxy(Proxy.Type.HTTP, new InetSocketAddress("127.0.0.1", 38427));
        HttpsURLConnection connection = (HttpsURLConnection) endpoint.openConnection(proxy);
        try {
            connection.setInstanceFollowRedirects(false);
            connection.setConnectTimeout(12000);
            connection.setReadTimeout(12000);
            connection.setRequestMethod("POST");
            connection.setDoOutput(true);
            connection.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
            connection.setFixedLengthStreamingMode(body.length);
            try (OutputStream output = connection.getOutputStream()) {
                output.write(body);
                result.putBoolean("provision.sent", true);
            }
            int status = connection.getResponseCode();
            result.putInt("provision.http", status);
            if (status != 200) throw new IOException("Provision request rejected");
            try (InputStream input = connection.getInputStream()) {
                byte[] response = input.readNBytes(1024 * 1024 + 1);
                if (response.length == 0 || response.length > 1024 * 1024) {
                    throw new IOException("Invalid provision response size");
                }
                drm.provideProvisionResponse(response);
            }
            result.putBoolean("provision.accepted", true);
        } finally {
            connection.disconnect();
        }
    }

    @Override public void onStart() {
        Bundle result = new Bundle();
        int status = Activity.RESULT_CANCELED;
        UUID widevine = UUID.fromString("edef8ba9-79d6-4ace-a3c8-27dcd51d21ed");
        try (MediaDrm drm = new MediaDrm(widevine)) {
            result.putString("cdm.level", drm.getPropertyString("securityLevel"));
            int level;
            try {
                level = openHardwareSession(drm);
            } catch (NotProvisionedException needsProvision) {
                result.putString("stage", "provision");
                provision(drm, result);
                result.putString("stage", "session-after-provision");
                level = openHardwareSession(drm);
            }
            result.putInt("session.level", level);
            boolean hardware = level == MediaDrm.SECURITY_LEVEL_HW_SECURE_ALL;
            result.putBoolean("session.hw_secure_all", hardware);
            if (hardware) status = Activity.RESULT_OK;
        } catch (Exception failure) {
            result.putString("session.error", failure.getClass().getSimpleName());
        }
        finish(status, result);
    }
}