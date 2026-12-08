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
#include <stdexcept>
#include <string>
#include <thread>

struct DeviceEvents {
    std::atomic<int> error{0};
    std::atomic<bool> disconnected{false};
    std::atomic<bool> closed{false};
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

static bool choose_stream(ACameraMetadata* info, int& width, int& height) {
    ACameraMetadata_const_entry entry{};
    if (ACameraMetadata_getConstEntry(info, ACAMERA_SCALER_AVAILABLE_STREAM_CONFIGURATIONS, &entry) != ACAMERA_OK) {
        return false;
    }
    int best = 0;
    for (uint32_t i = 0; i + 3 < entry.count; i += 4) {
        const auto* c = entry.data.i32 + i;
        if (c[0] != AIMAGE_FORMAT_PRIVATE || c[3] != 0 || c[1] < 320 || c[2] < 240 ||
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

static bool run_preview(ACameraManager* manager, const char* id, const char* facing, int width, int height) {
    DeviceEvents events;
    Preview resources;
    try {
        ACameraDevice_StateCallbacks callbacks{
            &events,
            [](void* ctx, ACameraDevice*) { static_cast<DeviceEvents*>(ctx)->disconnected = true; },
            [](void* ctx, ACameraDevice*, int error) { static_cast<DeviceEvents*>(ctx)->error = error; },
        };
        require(ACameraManager_openCamera(manager, id, &callbacks, &resources.camera), "open");
        require(AImageReader_newWithUsage(width, height, AIMAGE_FORMAT_PRIVATE, AHARDWAREBUFFER_USAGE_GPU_SAMPLED_IMAGE, 4, &resources.reader), "reader");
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
            [](void*, ACameraCaptureSession*) {},
            [](void*, ACameraCaptureSession*) {},
        };
        require(ACameraDevice_createCaptureSession(resources.camera, resources.outputs,
                                                   &session_callbacks, &resources.session), "session");
        require(ACameraCaptureSession_setRepeatingRequest(resources.session, nullptr, 1,
                                                         &resources.request, nullptr), "preview");
        const auto deadline = std::chrono::steady_clock::now() + std::chrono::seconds(12);
        int count = 0;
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
        fflush(stdout);
        return count >= 60 && span >= 9 && max_gap < 1000000000LL && ordered &&
               !events.error && !events.disconnected && !events.closed;
    } catch (const std::exception& error) {
        printf("camera=%s facing=%s %s\n", id, facing, error.what());
        return false;
    }
}

int main(int argc, char** argv) {
    if (argc != 2 || (std::string(argv[1]) != "front" && std::string(argv[1]) != "back")) return 3;
    int selected = std::string(argv[1]) == "front" ? 1 : 0;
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
        bool usable = side == selected && choose_stream(metadata, width, height);
        printf("enumerated camera=%s facing=%d requested_usable=%d\n", id, side, usable);
        ACameraMetadata_free(metadata);
        if (!usable) continue;
        found[side] = true;
        passed[side] = run_preview(manager, id, side == 0 ? "back" : "front", width, height);
    }
    ACameraManager_deleteCameraIdList(ids);
    ACameraManager_delete(manager);
    return found[selected] && passed[selected] ? 0 : 1;
}

