// Android OMAPI eSE1 smoke test. No channel, AID, or APDU operations.
#include <android/binder_ibinder.h>
#include <android/binder_parcel.h>
#include <android/binder_status.h>

#include <cstdio>
#include <cstdlib>
#include <dlfcn.h>
#include <memory>
#include <stdexcept>
#include <string>
#include <unistd.h>

using Binder = std::unique_ptr<AIBinder, decltype(&AIBinder_decStrong)>;
using Parcel = std::unique_ptr<AParcel, decltype(&AParcel_delete)>;
constexpr transaction_code_t first = FIRST_CALL_TRANSACTION;
constexpr auto present = first;
constexpr auto open_session = first + 1;
constexpr auto close_session = first + 1;
constexpr auto is_closed = first + 3;
constexpr auto get_reader = first + 1;

static void check(binder_status_t code, const char* stage) {
    if (code != STATUS_OK) {
        throw std::runtime_error(std::string(stage) + " binder_status=" + std::to_string(code));
    }
}

static AIBinder_Class* interface_class(const char* descriptor) {
    auto create = [](void* args) -> void* { return args; };
    auto destroy = [](void*) {};
    auto receive = [](AIBinder*, transaction_code_t, const AParcel*, AParcel*) -> binder_status_t {
        return STATUS_UNKNOWN_TRANSACTION;
    };
    return AIBinder_Class_define(descriptor, create, destroy, receive);
}

static Parcel call(AIBinder* binder, transaction_code_t code, const char* stage, const char* reader = nullptr) {
    AParcel* input = nullptr;
    AParcel* output = nullptr;
    check(AIBinder_prepareTransaction(binder, &input), stage);
    if (reader != nullptr) {
        const auto written = AParcel_writeString(input, reader, 4);
        if (written != STATUS_OK) {
            AParcel_delete(input);
            check(written, stage);
        }
    }
    const auto transport = AIBinder_transact(binder, code, &input, &output, 0);
    Parcel reply(output, AParcel_delete);
    check(transport, stage);
    AStatus* raw_status = nullptr;
    const auto header_status = AParcel_readStatusHeader(reply.get(), &raw_status);
    std::unique_ptr<AStatus, decltype(&AStatus_delete)> status(raw_status, AStatus_delete);
    check(header_status, stage);
    if (!AStatus_isOk(status.get())) {
        throw std::runtime_error(std::string(stage)
            + " exception=" + std::to_string(AStatus_getExceptionCode(status.get()))
            + " service_status=" + std::to_string(AStatus_getServiceSpecificError(status.get())));
    }
    return reply;
}

static Binder take_binder(const Parcel& reply, AIBinder_Class* kind, const char* stage) {
    AIBinder* raw = nullptr;
    check(AParcel_readStrongBinder(reply.get(), &raw), stage);
    Binder binder(raw, AIBinder_decStrong);
    if (!binder || !AIBinder_associateClass(binder.get(), kind)) {
        throw std::runtime_error(std::string(stage) + " missing_or_incompatible_binder");
    }
    return binder;
}

static bool read_bool(const Parcel& reply, const char* stage) {
    bool out = false;
    check(AParcel_readBool(reply.get(), &out), stage);
    return out;
}

int main(int argc, char** argv) {
    constexpr int maximum_iterations = 24;
    int loops = 1;
    if (argc == 2) {
        char* end = nullptr;
        long requested = std::strtol(argv[1], &end, 10);
        if (*end != '\0' || requested < 1 || requested > maximum_iterations) return 2;
        loops = static_cast<int>(requested);
    } else if (argc != 1) {
        return 2;
    }

    try {
        // Platform symbols are resolved at runtime. The probe keeps the adb shell UID.
        void* library = dlopen("libbinder_ndk.so", RTLD_NOW);
        if (!library) throw std::runtime_error("binder_runtime_unavailable");
        using CheckService = AIBinder* (*)(const char*);
        auto check_service = reinterpret_cast<CheckService>(dlsym(library, "AServiceManager_checkService"));
        if (!check_service) throw std::runtime_error("service_lookup_unavailable");

        auto* service_kind = interface_class("android.se.omapi.ISecureElementService");
        auto* reader_kind = interface_class("android.se.omapi.ISecureElementReader");
        auto* session_kind = interface_class("android.se.omapi.ISecureElementSession");
        Binder service(check_service("secure_element"), AIBinder_decStrong);
        if (!service || !AIBinder_associateClass(service.get(), service_kind)) {
            throw std::runtime_error("secure_element_service_unavailable");
        }
        auto reader = take_binder(call(service.get(), get_reader, "get_reader", "eSE1"),
                                  reader_kind, "get_reader");
        for (int iteration = 1; iteration <= loops; ++iteration) {
            if (!read_bool(call(reader.get(), present, "is_present"), "is_present")) {
                throw std::runtime_error("embedded_secure_element_not_present");
            }
            auto session = take_binder(call(reader.get(), open_session, "open_session"),
                                       session_kind, "open_session");
            bool closed_before = false;
            try {
                closed_before = read_bool(call(session.get(), is_closed, "refresh_state"), "refresh_state");
            } catch (...) {
                call(session.get(), close_session, "close_session_after_failure");
                throw;
            }
            call(session.get(), close_session, "close_session");
            bool closed_after = read_bool(call(session.get(), is_closed, "closed_state"), "closed_state");
            if (closed_before || !closed_after) throw std::runtime_error("unexpected_session_state");
            std::printf("iteration=%d reader=eSE1 present=1 open=1 close=1\n", iteration);
            std::fflush(stdout);
            if (iteration < loops) usleep(500000);
        }
        return 0;
    } catch (const std::exception& error) {
        std::fprintf(stderr, "%s\n", error.what());
        return 1;
    }
}

