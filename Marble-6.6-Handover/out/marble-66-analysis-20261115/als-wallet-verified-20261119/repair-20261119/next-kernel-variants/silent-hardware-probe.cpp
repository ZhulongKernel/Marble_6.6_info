#include <aaudio/AAudio.h>
#include <android/looper.h>
#include <android/sensor.h>
#include <array>
#include <chrono>
#include <cstdio>
#include <ctime>
#include <thread>

static bool silent_audio() {
    AAudioStreamBuilder* builder = nullptr;
    if (AAudio_createStreamBuilder(&builder) != AAUDIO_OK) return false;
    AAudioStreamBuilder_setDirection(builder, AAUDIO_DIRECTION_OUTPUT);
    AAudioStreamBuilder_setSharingMode(builder, AAUDIO_SHARING_MODE_SHARED);
    AAudioStreamBuilder_setPerformanceMode(builder, AAUDIO_PERFORMANCE_MODE_NONE);
    AAudioStreamBuilder_setFormat(builder, AAUDIO_FORMAT_PCM_I16);
    AAudioStreamBuilder_setChannelCount(builder, 2);
    AAudioStreamBuilder_setSampleRate(builder, 48000);
    AAudioStream* stream = nullptr;
    aaudio_result_t open = AAudioStreamBuilder_openStream(builder, &stream);
    AAudioStreamBuilder_delete(builder);
    if (open != AAUDIO_OK) {
        std::printf("audio_open=%d\n", open);
        return false;
    }
    const auto start = AAudioStream_requestStart(stream);
    std::array<int16_t, 480 * 2> zeros{};
    int frames = 0;
    int last_write = 0;
    auto deadline = std::chrono::steady_clock::now() + std::chrono::seconds(4);
    while (start == AAUDIO_OK && frames < 96000 && std::chrono::steady_clock::now() < deadline) {
        last_write = AAudioStream_write(stream, zeros.data(), 480, 100000000);
        if (last_write < 0) break;
        frames += last_write;
    }
    int64_t position = 0, time = 0;
    const auto stamp = AAudioStream_getTimestamp(stream, CLOCK_MONOTONIC, &position, &time);
    std::printf("audio_start=%d write_result=%d written=%d consumed=%lld timestamp_status=%d presented=%lld device=%d xruns=%d\n",
        start, last_write, frames, static_cast<long long>(AAudioStream_getFramesRead(stream)), stamp,
        static_cast<long long>(position), AAudioStream_getDeviceId(stream), AAudioStream_getXRunCount(stream));
    AAudioStream_requestStop(stream);
    AAudioStream_close(stream);
    return frames > 48000 && stamp == AAUDIO_OK && position > 24000 && time > 0;
}

static bool sensor_samples() {
    auto* manager = ASensorManager_getInstanceForPackage("com.android.shell");
    auto* looper = ALooper_prepare(ALOOPER_PREPARE_ALLOW_NON_CALLBACKS);
    if (!manager || !looper) return false;
    auto* queue = ASensorManager_createEventQueue(manager, looper, 7, nullptr, nullptr);
    if (!queue) return false;
    struct Entry {
        int type;
        const char* name;
        const ASensor* sensor = nullptr;
        int samples = 0;
        int64_t last_stamp = 0;
        bool ordered = true;
    };
    Entry entries[] = {{ASENSOR_TYPE_ACCELEROMETER,"accelerometer"}, {ASENSOR_TYPE_MAGNETIC_FIELD,"magnetometer"},
                       {ASENSOR_TYPE_GYROSCOPE,"gyroscope"}, {ASENSOR_TYPE_LIGHT,"light"}};
    for (auto& e : entries) {
        e.sensor = ASensorManager_getDefaultSensor(manager, e.type);
        if (e.sensor && ASensorEventQueue_enableSensor(queue,e.sensor) != 0) e.sensor = nullptr;
        if (e.sensor && e.type != ASENSOR_TYPE_LIGHT) ASensorEventQueue_setEventRate(queue,e.sensor,20000);
    }
    auto end = std::chrono::steady_clock::now() + std::chrono::seconds(5);
    while (std::chrono::steady_clock::now() < end) {
        ALooper_pollOnce(150, nullptr, nullptr, nullptr);
        ASensorEvent ev;
        while (ASensorEventQueue_getEvents(queue, &ev, 1) > 0) {
            for (auto& e : entries) {
                if (e.type != ev.type) continue;
                if (e.samples && ev.timestamp <= e.last_stamp) e.ordered = false;
                e.last_stamp = ev.timestamp;
                ++e.samples;
            }
        }
    }
    bool ok = true;
    for (const auto& e : entries) {
        std::printf("sensor=%s available=%d samples=%d ordered=%d\n",e.name,e.sensor != nullptr,e.samples,e.ordered);
        if (e.sensor) ASensorEventQueue_disableSensor(queue,e.sensor);
        ok = ok && e.samples > 0 && e.ordered;
    }
    ASensorManager_destroyEventQueue(manager,queue);
    return ok;
}

int main() {
    const bool audio = silent_audio();
    const bool sensors = sensor_samples();
    return audio && sensors ? 0 : 1;
}

