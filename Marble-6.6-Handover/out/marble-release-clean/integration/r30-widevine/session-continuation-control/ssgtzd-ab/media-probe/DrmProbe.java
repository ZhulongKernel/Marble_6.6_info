package org.zeroarch.marble.drmprobe;

import android.app.Activity;
import android.app.Instrumentation;
import android.media.MediaDrm;
import android.os.Bundle;

import java.util.UUID;

public final class DrmProbe extends Instrumentation {
    @Override public void onCreate(Bundle arguments) {
        super.onCreate(arguments);
        start();
    }

    @Override public void onStart() {
        Bundle result = new Bundle();
        int status = Activity.RESULT_CANCELED;
        UUID widevine = UUID.fromString("edef8ba9-79d6-4ace-a3c8-27dcd51d21ed");
        try (MediaDrm drm = new MediaDrm(widevine)) {
            result.putString("cdm.level", drm.getPropertyString("securityLevel"));
            byte[] session = drm.openSession(MediaDrm.SECURITY_LEVEL_HW_SECURE_ALL);
            try {
                int level = drm.getSecurityLevel(session);
                result.putInt("session.level", level);
                result.putBoolean("session.hw_secure_all", level == MediaDrm.SECURITY_LEVEL_HW_SECURE_ALL);
                status = Activity.RESULT_OK;
            } finally {
                drm.closeSession(session);
            }
        } catch (Exception failure) {
            result.putString("session.error", failure.getClass().getSimpleName());
        }
        finish(status, result);
    }
}
