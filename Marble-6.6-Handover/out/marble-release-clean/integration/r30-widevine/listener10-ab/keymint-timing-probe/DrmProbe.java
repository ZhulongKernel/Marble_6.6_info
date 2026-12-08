package org.zeroarch.marble.drmprobe;

import android.app.Activity;
import android.app.Instrumentation;
import android.os.Bundle;
import android.security.keystore.KeyGenParameterSpec;
import android.security.keystore.KeyInfo;
import android.security.keystore.KeyProperties;
import java.security.KeyStore;
import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.SecretKeyFactory;

public final class DrmProbe extends Instrumentation {
    @Override public void onCreate(Bundle arguments) {
        super.onCreate(arguments);
        start();
    }

    @Override public void onStart() {
        Bundle result = new Bundle();
        int status = Activity.RESULT_CANCELED;
        String alias = "marble-e-scm-test-" + System.nanoTime();
        try {
            KeyStore store = KeyStore.getInstance("AndroidKeyStore");
            store.load(null);
            try {
                KeyGenerator generator = KeyGenerator.getInstance(
                        KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore");
                generator.init(new KeyGenParameterSpec.Builder(alias, KeyProperties.PURPOSE_ENCRYPT)
                        .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                        .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                        .setKeySize(256).build());
                SecretKey key = generator.generateKey();
                KeyInfo info = (KeyInfo) SecretKeyFactory.getInstance(
                        key.getAlgorithm(), "AndroidKeyStore").getKeySpec(key, KeyInfo.class);
                result.putInt("key.security", info.getSecurityLevel());
                Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
                cipher.init(Cipher.ENCRYPT_MODE, key);
                boolean finished = cipher.doFinal(new byte[32]).length == 48;
                result.putBoolean("key.operation", finished);
                if (info.getSecurityLevel() == KeyProperties.SECURITY_LEVEL_TRUSTED_ENVIRONMENT &&
                        finished) status = Activity.RESULT_OK;
            } finally {
                store.deleteEntry(alias);
                result.putBoolean("key.deleted", !store.containsAlias(alias));
            }
        } catch (Exception failure) {
            result.putString("error", failure.getClass().getSimpleName());
        }
        finish(status, result);
    }
}