#define _GNU_SOURCE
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

enum { MAX_INPUTS = 128, MENU_TIMEOUT_MS = 90000 };

static int64_t now_ms(void) {
    struct timespec now;
    if (clock_gettime(CLOCK_MONOTONIC, &now) < 0)
        return -1;
    return (int64_t)now.tv_sec * 1000 + now.tv_nsec / 1000000;
}

static int open_inputs(const char *directory, struct pollfd inputs[MAX_INPUTS]) {
    DIR *devices = opendir(directory);
    if (!devices)
        return 0;

    int count = 0;
    struct dirent *entry;
    while (count < MAX_INPUTS && (entry = readdir(devices))) {
        if (strncmp(entry->d_name, "event", 5))
            continue;
        int fd = openat(dirfd(devices), entry->d_name, O_RDONLY | O_NONBLOCK | O_CLOEXEC);
        if (fd >= 0)
            inputs[count++] = (struct pollfd){.fd = fd, .events = POLLIN};
    }
    closedir(devices);
    return count;
}

static int show_menu(int ui, const char *title, const char *up, const char *down) {
    return dprintf(ui, "ui_print %s\nui_print\n"
                      "ui_print 音量上 / Volume Up: %s\nui_print\n"
                      "ui_print 音量下 / Volume Down: %s\nui_print\n"
                      "ui_print 单按选择，90 秒无操作则停止 / Press once to choose; timeout after 90 seconds.\n"
                      "ui_print\n",
                   title, up, down);
}

static int volume(int ui, const char *directory, const char *title, const char *up, const char *down) {
    struct pollfd inputs[MAX_INPUTS];
    unsigned held[MAX_INPUTS] = {0};
    int count = open_inputs(directory, inputs);
    if (!count || show_menu(ui, title, up, down) < 0)
        return 1;

    int64_t start = now_ms();
    if (start < 0)
        return 1;
    int alive = count;
    while (alive > 0) {
        int64_t now = now_ms();
        if (now < 0 || now - start >= MENU_TIMEOUT_MS)
            break;
        int ready = poll(inputs, (nfds_t)count, MENU_TIMEOUT_MS - (int)(now - start));
        if (ready < 0 && errno == EINTR)
            continue;
        if (ready <= 0)
            break;

        for (int i = 0; i < count; ++i) {
            if (inputs[i].revents & POLLIN) {
                struct input_event events[16];
                ssize_t bytes = read(inputs[i].fd, events, sizeof(events));
                for (ssize_t j = 0; j < bytes / (ssize_t)sizeof(events[0]); ++j) {
                    const struct input_event *event = &events[j];
                    if (event->type == EV_SYN && event->code == SYN_DROPPED)
                        held[i] = 0;
                    if (event->type != EV_KEY ||
                        (event->code != KEY_VOLUMEUP && event->code != KEY_VOLUMEDOWN))
                        continue;

                    unsigned flag = event->code == KEY_VOLUMEUP ? 1U : 2U;
                    if (event->value == 1) {
                        held[i] |= flag;
                    } else if (event->value == 0 && (held[i] & flag)) {
                        // A completed press cannot be reused by the next prompt.
                        if (dprintf(ui, "ui_print 已选择 / Selected: %s\nui_print\n", flag == 1 ? up : down) < 0)
                            return 1;
                        return puts(flag == 1 ? "up" : "down") < 0 ? 1 : 0;
                    }
                }
            }
            if (inputs[i].revents & (POLLHUP | POLLERR | POLLNVAL)) {
                close(inputs[i].fd);
                inputs[i].fd = -1;
                --alive;
            }
        }
    }
    return 1;
}

int main(int argc, char **argv) {
    if (argc != 7 || strcmp(argv[1], "volume"))
        return 2;
    int ui = atoi(argv[2]);
    if (ui < 3)
        return 2;
    return volume(ui, argv[3], argv[4], argv[5], argv[6]);
}

