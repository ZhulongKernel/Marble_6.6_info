#define _POSIX_C_SOURCE 200809L
#include <stdlib.h>
#include <unistd.h>

#include "bootstrap-script.h"

int main(int argc, char **argv) {
    if (argc < 4)
        return 2;
    char *const shells[] = {"/system/bin/sh", "/sbin/sh", "/bin/sh"};
    for (size_t i = 0; i < sizeof(shells) / sizeof(shells[0]); ++i) {
        if (access(shells[i], X_OK) != 0)
            continue;
        if (setenv("MARBLE_SHELL", shells[i], 1) != 0)
            return 1;
        char *const args[] = {
            shells[i], "-c", (char *)script, "marble-recovery", argv[1], argv[2], argv[3], NULL,
        };
        execv(shells[i], args);
    }
    return 127;
}

