#include <errno.h>
#include <fcntl.h>
#include <linux/input.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <unistd.h>

int main(int argc, char **argv)
{
    if (argc != 2 || strncmp(argv[1], "/dev/input/event", 16) != 0) {
        fprintf(stderr, "Usage: haptics-probe /dev/input/eventN\n");
        return 2;
    }

    int fd = open(argv[1], O_RDWR | O_CLOEXEC);
    if (fd < 0) {
        perror("open input device");
        return 1;
    }
    char name[64] = {};
    if (ioctl(fd, EVIOCGNAME(sizeof(name)), name) < 0 ||
        strcmp(name, "qcom-hv-haptics") != 0) {
        fprintf(stderr, "Unexpected input device: %s\n", name);
        close(fd);
        return 1;
    }

    struct ff_effect effect = {
        .type = FF_CONSTANT,
        .id = -1,
        .replay = {.length = 18},
        .u.constant = {.level = 16384},
    };
    if (ioctl(fd, EVIOCSFF, &effect) < 0) {
        perror("EVIOCSFF");
        close(fd);
        return 1;
    }
    struct input_event play = {
        .type = EV_FF,
        .code = effect.id,
        .value = 1,
    };
    int status = 0;
    if (write(fd, &play, sizeof(play)) != sizeof(play)) {
        perror("EV_FF");
        status = 1;
    }
    usleep(25000);
    if (ioctl(fd, EVIOCRMFF, effect.id) < 0) {
        perror("EVIOCRMFF");
        status = 1;
    }
    close(fd);
    if (!status)
        puts("qcom-hv-haptics accepted upload, playback and removal of one 18 ms pulse");
    return status;
}
