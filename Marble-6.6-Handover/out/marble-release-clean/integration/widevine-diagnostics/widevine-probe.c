#include <media/NdkMediaDrm.h>
#include <stdint.h>
#include <stdio.h>

int main(void) {
    static const uint8_t widevine[16] = {
        0xed, 0xef, 0x8b, 0xa9, 0x79, 0xd6, 0x4a, 0xce,
        0xa3, 0xc8, 0x27, 0xdc, 0xd5, 0x1d, 0x21, 0xed,
    };
    printf("supports.video.mp4=%d\n", AMediaDrm_isCryptoSchemeSupported(widevine, "video/mp4"));
    AMediaDrm *drm = AMediaDrm_createByUUID(widevine);
    if (drm == NULL)
        return 1;

    const char *properties[] = {"vendor", "version", "securityLevel"};
    for (size_t i = 0; i < sizeof(properties) / sizeof(properties[0]); ++i) {
        const char *value = NULL;
        const media_status_t result = AMediaDrm_getPropertyString(drm, properties[i], &value);
        if (result == AMEDIA_OK && value != NULL)
            printf("property.%s=%s\n", properties[i], value);
        else
            printf("property.%s.error=%d\n", properties[i], result);
    }

    AMediaDrmSessionId session;
    const media_status_t result = AMediaDrm_openSession(drm, &session);
    printf("openSession.status=%d\n", result);
    if (result == AMEDIA_OK)
        printf("closeSession.status=%d\n", AMediaDrm_closeSession(drm, &session));
    AMediaDrm_release(drm);
    return 0;
}
