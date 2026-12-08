#define _GNU_SOURCE
#define _FILE_OFFSET_BITS 64
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <linux/input.h>
#include <poll.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>

static uint64_t little(const unsigned char *bytes, unsigned length) {
    uint64_t value = 0;
    for (unsigned i = 0; i < length; i++)
        value |= (uint64_t)bytes[i] << (8 * i);
    return value;
}

static int delta(const char *source, const char *target, const char *size) {
    char *end;
    uint64_t expected = strtoull(size, &end, 10);
    unsigned char header[16];
    if (!expected || *end || expected > (UINT64_C(1) << 32) ||
        fread(header, 1, sizeof(header), stdin) != sizeof(header) ||
        memcmp(header, "MBDLT001", 8) || little(header + 8, 8) != expected)
        return 1;

    FILE *input = fopen(source, "rb");
    int fd = open(target, O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC, 0600);
    if (!input || fd < 0)
        return 1;
    FILE *output = fdopen(fd, "wb");
    if (!output)
        return 1;
    unsigned char buffer[65536], tag[5];
    uint64_t offset = 0;
    while (offset < expected) {
        if (fread(tag, 1, sizeof(tag), stdin) != sizeof(tag))
            return 1;
        uint64_t remaining = little(tag + 1, 4);
        if (!remaining || remaining > expected - offset)
            return 1;
        FILE *stream = stdin;
        if (tag[0] == 'C') {
            stream = input;
            if (fseeko(input, (off_t)offset, SEEK_SET))
                return 1;
        } else if (tag[0] == 'Z') {
            if (fseeko(output, (off_t)remaining, SEEK_CUR))
                return 1;
            offset += remaining;
            continue;
        } else if (tag[0] != 'D') {
            return 1;
        }
        while (remaining) {
            size_t count = remaining < sizeof(buffer) ? (size_t)remaining : sizeof(buffer);
            if (fread(buffer, 1, count, stream) != count || fwrite(buffer, 1, count, output) != count)
                return 1;
            offset += count;
            remaining -= count;
        }
    }
    if (fgetc(stdin) != EOF || ferror(stdin) || fflush(output) ||
        ftruncate(fd, (off_t)expected) || fsync(fd) || fclose(output))
        return 1;
    return fclose(input) != 0;
}

static int64_t now_ms(void) {
    struct timespec current;
    if (clock_gettime(CLOCK_MONOTONIC, &current))
        return -1;
    return (int64_t)current.tv_sec * 1000 + current.tv_nsec / 1000000;
}

static int keys(int ui, const char *directory, int count, char **options) {
    struct pollfd inputs[128];
    int length = 0;
    DIR *devices = opendir(directory);
    if (!devices || count < 2 || ui < 3)
        return 1;
    struct dirent *entry;
    while ((entry = readdir(devices)) && length < 128) {
        if (strncmp(entry->d_name, "event", 5))
            continue;
        int fd = openat(dirfd(devices), entry->d_name, O_RDONLY | O_NONBLOCK | O_CLOEXEC);
        if (fd >= 0)
            inputs[length++] = (struct pollfd){.fd = fd, .events = POLLIN};
    }
    closedir(devices);
    if (!length)
        return 1;
    int selected = 0;
    if (dprintf(ui, "ui_print Selected: %s\nui_print\n", options[selected]) < 0)
        return 1;
    int64_t start = now_ms();
    if (start < 0)
        return 1;
    for (;;) {
        int64_t now = now_ms();
        int64_t waiting = start + 90000 - now;
        if (now < 0 || waiting <= 0)
            return 1;
        int status = poll(inputs, (nfds_t)length, (int)waiting);
        if (status < 0 && errno == EINTR)
            continue;
        if (status <= 0)
            return 1;
        for (int i = 0; i < length; i++) {
            if (!(inputs[i].revents & POLLIN)) {
                if (inputs[i].revents & (POLLHUP | POLLERR | POLLNVAL))
                    inputs[i].fd = -1;
                continue;
            }
            struct input_event event;
            while (read(inputs[i].fd, &event, sizeof(event)) == sizeof(event)) {
                if (event.type != EV_KEY || event.value != 1)
                    continue;
                if (event.code == KEY_POWER) {
                    printf("%d\n", selected);
                    return 0;
                }
                if (event.code == KEY_VOLUMEUP)
                    selected = (selected + count - 1) % count;
                else if (event.code == KEY_VOLUMEDOWN)
                    selected = (selected + 1) % count;
                else
                    continue;
                if (dprintf(ui, "ui_print Selected: %s\nui_print\n", options[selected]) < 0)
                    return 1;
            }
        }
    }
}

int main(int argc, char **argv) {
    if (argc == 5 && !strcmp(argv[1], "delta"))
        return delta(argv[2], argv[3], argv[4]);
    if (argc >= 6 && !strcmp(argv[1], "keys"))
        return keys(atoi(argv[2]), argv[3], argc - 4, argv + 4);
    return 2;
}
