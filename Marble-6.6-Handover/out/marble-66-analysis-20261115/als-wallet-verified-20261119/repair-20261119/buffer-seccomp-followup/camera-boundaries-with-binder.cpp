// Continuous, silent camera preview. Consume buffers without reading or saving pixels.
#include <android/hardware_buffer.h>
#include <android/native_window.h>
#include <camera/NdkCameraManager.h>
#include <media/NdkImageReader.h>

#include <algorithm>
#include <atomic>
#include <chrono>
#include <cstdio>
#include <cstdint>
#include <dlfcn.h>
#include <stdexcept>
#include <string>
#include <thread>

struct DeviceEvents {
    std::atomic<int> error{0};
    std::atomic<bool> disconnected{false};
    std::atomic<bool> closed{false};
    std::atomic<int> ready{0};
    std::atomic<int> active{0};
    std::atomic<int> shutter{0};
    std::atomic<int> partial{0};
    std::atomic<int> completed{0};
    std::atomic<int> failed{0};
    std::atomic<int> lost{0};
    std::atomic<int> image_events{0};
    std::atomic<int> failure_reason{-1};
    std::atomic<int> failure_image_captured{-1};
    std::atomic<int64_t> failure_frame{-1};

};

struct Preview {
    ACameraDevice* camera = nullptr;
    AImageReader* reader = nullptr;
    ACaptureSessionOutputContainer* outputs = nullptr;
    ACaptureSessionOutput* output = nullptr;
    ACameraOutputTarget* target = nullptr;
    ACaptureRequest* request = nullptr;
    ACameraCaptureSession* session = nullptr;

    ~Preview() {
        if (session) {
            ACameraCaptureSession_stopRepeating(session);
            ACameraCaptureSession_close(session);
        }
        if (camera) ACameraDevice_close(camera);
        if (request && target) ACaptureRequest_removeTarget(request, target);
        if (request) ACaptureRequest_free(request);
        if (target) ACameraOutputTarget_free(target);
        if (outputs && output) ACaptureSessionOutputContainer_remove(outputs, output);
        if (output) ACaptureSessionOutput_free(output);
        if (outputs) ACaptureSessionOutputContainer_free(outputs);
        if (reader) AImageReader_delete(reader);
    }
};

static void require(int status, const char* stage) {
    if (status != 0) throw std::runtime_error(std::string(stage) + " status=" + std::to_string(status));
}

static bool choose_stream(ACameraMetadata* info, int& width, int& height, int format) {
    ACameraMetadata_const_entry entry{};
    if (ACameraMetadata_getConstEntry(info, ACAMERA_SCALER_AVAILABLE_STREAM_CONFIGURATIONS, &entry) != ACAMERA_OK) {
        return false;
    }
    int best = 0;
    for (uint32_t i = 0; i + 3 < entry.count; i += 4) {
        const auto* c = entry.data.i32 + i;
        if (c[0] != format || c[3] != 0 || c[1] < 320 || c[2] < 240 ||
            c[1] > 1280 || c[2] > 720) continue;
        if (c[1] == 640 && c[2] == 480) {
            width = c[1]; height = c[2]; return true;
        }
        if (int area = c[1] * c[2]; !best || area < best) {
            width = c[1]; height = c[2]; best = area;
        }
    }
    return best > 0;
}

static bool run_preview(ACameraManager* manager, const char* id, const char* facing, int width, int height, int format) {
    static DeviceEvents events;
    Preview resources;
    try {
        ACameraDevice_StateCallbacks callbacks{
            &events,
            [](void* ctx, ACameraDevice*) { static_cast<DeviceEvents*>(ctx)->disconnected = true; },
            [](void* ctx, ACameraDevice*, int error) { static_cast<DeviceEvents*>(ctx)->error = error; },
        };
        require(ACameraManager_openCamera(manager, id, &callbacks, &resources.camera), "open");
        const uint64_t usage = format == AIMAGE_FORMAT_PRIVATE
            ? AHARDWAREBUFFER_USAGE_GPU_SAMPLED_IMAGE : AHARDWAREBUFFER_USAGE_CPU_READ_OFTEN;
        require(AImageReader_newWithUsage(width, height, format, usage, 4, &resources.reader), "reader");
        AImageReader_ImageListener listener{
            &events,
            [](void* ctx, AImageReader*) { ++static_cast<DeviceEvents*>(ctx)->image_events; }
        };
        require(AImageReader_setImageListener(resources.reader, &listener), "image_listener");
        ANativeWindow* window = nullptr;
        require(AImageReader_getWindow(resources.reader, &window), "surface");
        require(ACaptureSessionOutputContainer_create(&resources.outputs), "outputs");
        require(ACaptureSessionOutput_create(window, &resources.output), "output");
        require(ACaptureSessionOutputContainer_add(resources.outputs, resources.output), "add_output");
        require(ACameraOutputTarget_create(window, &resources.target), "target");
        require(ACameraDevice_createCaptureRequest(resources.camera, TEMPLATE_PREVIEW, &resources.request), "request");
        require(ACaptureRequest_addTarget(resources.request, resources.target), "add_target");
        const uint8_t flash = ACAMERA_FLASH_MODE_OFF;
        const uint8_t ae = ACAMERA_CONTROL_AE_MODE_ON;
        require(ACaptureRequest_setEntry_u8(resources.request, ACAMERA_FLASH_MODE, 1, &flash), "flash_off");
        require(ACaptureRequest_setEntry_u8(resources.request, ACAMERA_CONTROL_AE_MODE, 1, &ae), "auto_exposure");
        ACameraCaptureSession_stateCallbacks session_callbacks{
            &events,
            [](void* ctx, ACameraCaptureSession*) { static_cast<DeviceEvents*>(ctx)->closed = true; },
            [](void* ctx, ACameraCaptureSession*) { ++static_cast<DeviceEvents*>(ctx)->ready; },
            [](void* ctx, ACameraCaptureSession*) { ++static_cast<DeviceEvents*>(ctx)->active; },
        };
        require(ACameraDevice_createCaptureSession(resources.camera, resources.outputs,
                                                   &session_callbacks, &resources.session), "session");
        ACameraCaptureSession_captureCallbacks capture{};
        capture.context = &events;
        capture.onCaptureStarted = [](void* ctx, ACameraCaptureSession*, const ACaptureRequest*, int64_t) {
            ++static_cast<DeviceEvents*>(ctx)->shutter;
        };
        capture.onCaptureProgressed = [](void* ctx, ACameraCaptureSession*, ACaptureRequest*, const ACameraMetadata*) {
            ++static_cast<DeviceEvents*>(ctx)->partial;
        };
        capture.onCaptureCompleted = [](void* ctx, ACameraCaptureSession*, ACaptureRequest*, const ACameraMetadata*) {
            ++static_cast<DeviceEvents*>(ctx)->completed;
        };
        capture.onCaptureFailed = [](void* ctx, ACameraCaptureSession*, ACaptureRequest*, ACameraCaptureFailure* failure) {
            auto* e = static_cast<DeviceEvents*>(ctx);
            if (e->failed++ == 0) {
                e->failure_reason = failure->reason;
                e->failure_image_captured = failure->wasImageCaptured;
                e->failure_frame = failure->frameNumber;
            }
        };
        capture.onCaptureBufferLost = [](void* ctx, ACameraCaptureSession*, ACaptureRequest*, ANativeWindow*, int64_t) {
            ++static_cast<DeviceEvents*>(ctx)->lost;
        };
        int seq = -1;
        require(ACameraCaptureSession_setRepeatingRequest(resources.session, &capture, 1,
                                                         &resources.request, &seq), "preview");
        printf("submitted camera=%s dimensions=%dx%d format=%d usage=%llu sequence=%d\n",
               id, width, height, format, static_cast<unsigned long long>(usage), seq);
        fflush(stdout);
        const auto deadline = std::chrono::steady_clock::now() + std::chrono::seconds(12);
        int count = 0;
        int valid_buffers = 0;
        int64_t first = 0, last = 0, max_gap = 0;
        bool ordered = true;
        while (std::chrono::steady_clock::now() < deadline &&
               !events.error && !events.disconnected && !events.closed) {
            AImage* image = nullptr;
            auto acquire = AImageReader_acquireLatestImage(resources.reader, &image);
            if (acquire == AMEDIA_IMGREADER_NO_BUFFER_AVAILABLE) {
                std::this_thread::sleep_for(std::chrono::milliseconds(5));
                continue;
            }
            require(acquire, "frame_release");
            int64_t timestamp = 0;
            auto status = AImage_getTimestamp(image, &timestamp);
            AHardwareBuffer* handle = nullptr;
            if (AImage_getHardwareBuffer(image, &handle) == AMEDIA_OK && handle) ++valid_buffers;
            AImage_delete(image);
            require(status, "timestamp");
            if (!count) first = timestamp;
            if (count) {
                ordered = ordered && timestamp > last;
                max_gap = std::max(max_gap, timestamp - last);
            }
            last = timestamp;
            ++count;
        }

        const double span = count > 1 ? (last - first) / 1e9 : 0.0;
        printf("camera=%s facing=%s %dx%d frames=%d span_seconds=%.3f max_gap_ms=%.1f ordered=%d device_error=%d disconnected=%d early_close=%d\n",
               id, facing, width, height, count, span, max_gap / 1e6, ordered,
               events.error.load(), events.disconnected.load(), events.closed.load());
        printf("stages active=%d ready=%d shutter=%d partial=%d complete=%d failed=%d lost=%d consumer_events=%d acquired=%d hardware_buffers=%d first_failure_frame=%lld first_failure_reason=%d image_captured=%d\n",
               events.active.load(), events.ready.load(), events.shutter.load(),
               events.partial.load(), events.completed.load(), events.failed.load(),
               events.lost.load(), events.image_events.load(), count, valid_buffers,
               static_cast<long long>(events.failure_frame.load()), events.failure_reason.load(),
               events.failure_image_captured.load());
        fflush(stdout);
        return count >= 60 && span >= 9 && max_gap < 1000000000LL && ordered &&
               !events.error && !events.disconnected && !events.closed;
    } catch (const std::exception& error) {
        printf("camera=%s facing=%s %s\n", id, facing, error.what());
        return false;
    }
}

int main(int argc, char** argv) {
    if (argc != 3 || (std::string(argv[1]) != "front" && std::string(argv[1]) != "back")) return 3;
    const std::string type(argv[2]);
    if (type != "private" && type != "yuv") return 3;
    const int format = type == "private" ? AIMAGE_FORMAT_PRIVATE : AIMAGE_FORMAT_YUV_420_888;
    int selected = std::string(argv[1]) == "front" ? 1 : 0;
    // Standalone shell diagnostics need a dispatcher for remote BufferQueue requests.
    // Android 15 exports this platform Binder entry point from libbinder_ndk.
    void* binder = dlopen("libbinder_ndk.so", RTLD_NOW | RTLD_LOCAL);
    if (!binder) {
        std::fprintf(stderr, "Binder library unavailable: %s\n", dlerror());
        return 4;
    }
    auto start_binder = reinterpret_cast<void (*)()>(dlsym(binder, "ABinderProcess_startThreadPool"));
    if (!start_binder) {
        std::fprintf(stderr, "Binder dispatcher unavailable: %s\n", dlerror());
        return 4;
    }
    start_binder();
    std::puts("binder_dispatcher_started=true");
    std::fflush(stdout);
    auto* manager = ACameraManager_create();
    ACameraIdList* ids = nullptr;
    if (!manager || ACameraManager_getCameraIdList(manager, &ids) != ACAMERA_OK || !ids) return 2;
    bool found[2]{}, passed[2]{};
    for (int i = 0; i < ids->numCameras && !found[selected]; ++i) {
        ACameraMetadata* metadata = nullptr;
        const char* id = ids->cameraIds[i];
        if (ACameraManager_getCameraCharacteristics(manager, id, &metadata) != ACAMERA_OK) continue;
        ACameraMetadata_const_entry entry{};
        int side = -1, width = 0, height = 0;
        if (ACameraMetadata_getConstEntry(metadata, ACAMERA_LENS_FACING, &entry) == ACAMERA_OK && entry.count) {
            if (entry.data.u8[0] == ACAMERA_LENS_FACING_BACK) side = 0;
            if (entry.data.u8[0] == ACAMERA_LENS_FACING_FRONT) side = 1;
        }
        bool usable = side == selected && choose_stream(metadata, width, height, format);
        printf("enumerated camera=%s facing=%d requested_usable=%d\n", id, side, usable);
        ACameraMetadata_free(metadata);
        if (!usable) continue;
        found[side] = true;
        passed[side] = run_preview(manager, id, side == 0 ? "back" : "front", width, height, format);
    }
    ACameraManager_deleteCameraIdList(ids);
    ACameraManager_delete(manager);
    return found[selected] && passed[selected] ? 0 : 1;
}

