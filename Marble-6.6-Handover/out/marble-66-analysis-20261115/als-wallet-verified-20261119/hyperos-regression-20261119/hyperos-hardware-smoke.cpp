// Hardware regressions via Android NDK. No recordings, user data or network traffic.
#include <EGL/egl.h>
#include <GLES2/gl2.h>
#include <aaudio/AAudio.h>
#include <android/looper.h>
#include <android/sensor.h>

#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstring>
#include <vector>
#include <time.h>

struct SensorTest {
    const char* name;
    int type;
    const ASensor* sensor = nullptr;
    int enabled = 0;
    unsigned samples = 0;
    bool ordered = true;
    bool varied = false;
    float low = 0;
    float high = 0;
    std::array<float, 3> first{};
    int64_t last = 0;
};

static int test_sensors() {
    auto* manager = ASensorManager_getInstanceForPackage("com.android.shell");
    auto* looper = ALooper_prepare(ALOOPER_PREPARE_ALLOW_NON_CALLBACKS);
    if (!manager || !looper) return 2;
    auto* queue = ASensorManager_createEventQueue(manager, looper, 7, nullptr, nullptr);
    if (!queue) return 3;

    SensorTest tests[] = {
        {"accelerometer", 1}, {"magnetometer", 2}, {"gyroscope", 4},
        {"light", 5}, {"pressure", 6}, {"proximity", 8}, {"gravity", 9},
        {"linear_acceleration", 10}, {"rotation_vector", 11},
        {"game_rotation_vector", 15}, {"step_detector", 18}, {"step_counter", 19},
    };
    for (auto& test : tests) {
        test.sensor = ASensorManager_getDefaultSensor(manager, test.type);
        if (!test.sensor) continue;
        test.enabled = ASensorEventQueue_enableSensor(queue, test.sensor);
        int min_delay = ASensor_getMinDelay(test.sensor);
        if (test.enabled == 0 && min_delay > 0) {
            ASensorEventQueue_setEventRate(queue, test.sensor, std::max(20000, min_delay));
        }
    }

    const auto deadline = std::chrono::steady_clock::now() + std::chrono::seconds(12);
    while (std::chrono::steady_clock::now() < deadline) {
        if (ALooper_pollOnce(250, nullptr, nullptr, nullptr) != 7) continue;
        ASensorEvent records[64];
        ssize_t count;
        while ((count = ASensorEventQueue_getEvents(queue, records, 64)) > 0) {
            for (ssize_t i = 0; i < count; ++i) {
                const auto& value = records[i];
                for (auto& test : tests) {
                    if (test.type != value.type || !test.sensor) continue;
                    if (test.samples == 0) {
                        std::copy_n(value.data, 3, test.first.begin());
                        test.low = test.high = value.data[0];
                    } else {
                        test.ordered = test.ordered && value.timestamp >= test.last;
                        test.low = std::min(test.low, value.data[0]);
                        test.high = std::max(test.high, value.data[0]);
                        for (int axis = 0; axis < 3; ++axis) {
                            test.varied = test.varied || std::fabs(value.data[axis] - test.first[axis]) > 0.00001f;
                        }
                    }
                    test.last = value.timestamp;
                    ++test.samples;
                }
            }
        }
    }

    for (const auto& test : tests) {
        printf("sensor=%s available=%d enable_status=%d samples=%u ordered=%d varied=%d",
               test.name, test.sensor != nullptr, test.enabled, test.samples, test.ordered, test.varied);
        if (test.type == 5 && test.samples > 0) printf(" lux_min=%.3f lux_max=%.3f", test.low, test.high);
        if (test.type == 8 && test.samples > 0) printf(" distance_min=%.3f distance_max=%.3f", test.low, test.high);
        putchar('\n');
        if (test.sensor && test.enabled == 0) ASensorEventQueue_disableSensor(queue, test.sensor);
    }
    ASensorManager_destroyEventQueue(manager, queue);
    return 0;
}

static int test_audio() {
    AAudioStreamBuilder* builder = nullptr;
    aaudio_result_t result = AAudio_createStreamBuilder(&builder);
    if (result != AAUDIO_OK) { printf("audio_builder=%d\n", result); return 2; }
    AAudioStreamBuilder_setDirection(builder, AAUDIO_DIRECTION_OUTPUT);
    AAudioStreamBuilder_setSharingMode(builder, AAUDIO_SHARING_MODE_SHARED);
    AAudioStreamBuilder_setPerformanceMode(builder, AAUDIO_PERFORMANCE_MODE_NONE);
    AAudioStreamBuilder_setUsage(builder, AAUDIO_USAGE_MEDIA);
    AAudioStreamBuilder_setFormat(builder, AAUDIO_FORMAT_PCM_I16);
    AAudioStreamBuilder_setChannelCount(builder, 2);
    AAudioStream* stream = nullptr;
    result = AAudioStreamBuilder_openStream(builder, &stream);
    AAudioStreamBuilder_delete(builder);
    if (result != AAUDIO_OK || !stream) { printf("audio_open=%d\n", result); return 3; }

    const int rate = AAudioStream_getSampleRate(stream);
    const int ch = AAudioStream_getChannelCount(stream);
    if (rate <= 0 || ch <= 0 || AAudioStream_getFormat(stream) != AAUDIO_FORMAT_PCM_I16) {
        AAudioStream_close(stream);
        return 4;
    }
    result = AAudioStream_requestStart(stream);
    if (result != AAUDIO_OK) { printf("audio_start=%d\n", result); AAudioStream_close(stream); return 5; }
    const int frames = rate / 10;
    std::vector<int16_t> silence(static_cast<size_t>(frames) * ch, 0);
    int written = 0;
    for (int burst = 0; burst < 20; ++burst) {
        const auto pushed = AAudioStream_write(stream, silence.data(), frames, 250000000);
        if (pushed <= 0) { printf("audio_write=%d\n", pushed); break; }
        written += pushed;
    }
    int64_t presented = 0, time = 0;
    const auto stamp = AAudioStream_getTimestamp(stream, CLOCK_MONOTONIC, &presented, &time);
    const auto consumed = AAudioStream_getFramesRead(stream);
    printf("audio rate=%d channels=%d device=%d written=%d consumed=%lld timestamp_status=%d presented=%lld xruns=%d\n",
           rate, ch, AAudioStream_getDeviceId(stream), written, static_cast<long long>(consumed), stamp,
           static_cast<long long>(presented), AAudioStream_getXRunCount(stream));
    AAudioStream_requestStop(stream);
    AAudioStream_close(stream);
    return (written >= rate && consumed > 0) ? 0 : 6;
}

static int test_gpu() {
    auto display = eglGetDisplay(EGL_DEFAULT_DISPLAY);
    if (!eglInitialize(display, nullptr, nullptr)) { printf("egl_initialize=%#x\n", eglGetError()); return 2; }
    EGLint attrs[] = {EGL_SURFACE_TYPE, EGL_PBUFFER_BIT, EGL_RENDERABLE_TYPE, EGL_OPENGL_ES2_BIT,
                      EGL_RED_SIZE, 8, EGL_GREEN_SIZE, 8, EGL_BLUE_SIZE, 8, EGL_ALPHA_SIZE, 8, EGL_NONE};
    EGLConfig config;
    EGLint num = 0;
    if (!eglBindAPI(EGL_OPENGL_ES_API) || !eglChooseConfig(display, attrs, &config, 1, &num) || num != 1) {
        eglTerminate(display); return 3;
    }
    EGLint surf_attrs[] = {EGL_WIDTH, 16, EGL_HEIGHT, 16, EGL_NONE};
    EGLint ctx_attrs[] = {EGL_CONTEXT_CLIENT_VERSION, 2, EGL_NONE};
    auto surface = eglCreatePbufferSurface(display, config, surf_attrs);
    auto context = eglCreateContext(display, config, EGL_NO_CONTEXT, ctx_attrs);
    if (!eglMakeCurrent(display, surface, surface, context)) {
        printf("egl_make_current=%#x\n", eglGetError());
        eglTerminate(display); return 4;
    }
    glClearColor(0.25f, 0.5f, 0.75f, 1.0f);
    glClear(GL_COLOR_BUFFER_BIT);
    std::array<GLubyte, 4> pixel{};
    glReadPixels(8, 8, 1, 1, GL_RGBA, GL_UNSIGNED_BYTE, pixel.data());
    GLenum error = glGetError();
    const auto* renderer = glGetString(GL_RENDERER);
    printf("gpu renderer=%s pixel=%u,%u,%u,%u gl_error=%#x\n",
           renderer ? reinterpret_cast<const char*>(renderer) : "unknown",
           pixel[0], pixel[1], pixel[2], pixel[3], error);
    eglMakeCurrent(display, EGL_NO_SURFACE, EGL_NO_SURFACE, EGL_NO_CONTEXT);
    eglDestroySurface(display, surface);
    eglDestroyContext(display, context);
    eglTerminate(display);
    return error == GL_NO_ERROR && pixel[0] >= 62 && pixel[0] <= 65 &&
           pixel[1] >= 126 && pixel[1] <= 129 && pixel[2] >= 189 &&
           pixel[2] <= 193 && pixel[3] == 255 ? 0 : 5;
}

int main(int argc, char** argv) {
    if (argc != 2) return 1;
    if (strcmp(argv[1], "sensors") == 0) return test_sensors();
    if (strcmp(argv[1], "audio") == 0) return test_audio();
    if (strcmp(argv[1], "gpu") == 0) return test_gpu();
    return 1;
}

