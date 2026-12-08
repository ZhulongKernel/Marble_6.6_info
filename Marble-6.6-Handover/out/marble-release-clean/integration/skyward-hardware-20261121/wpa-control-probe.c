#include <errno.h>
#include <stddef.h>
#include <stdio.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/time.h>
#include <sys/un.h>
#include <unistd.h>

int main(int argc, char **argv)
{
    if (argc != 3 || strlen(argv[1]) >= sizeof(((struct sockaddr_un *)0)->sun_path))
        return 2;
    int fd = socket(AF_UNIX, SOCK_DGRAM | SOCK_CLOEXEC, 0);
    if (fd < 0) {
        perror("socket");
        return 1;
    }
    struct sockaddr_un local = {.sun_family = AF_UNIX};
    int local_len = snprintf(local.sun_path + 1, sizeof(local.sun_path) - 1,
                             "skyward-wpa-probe-%d", getpid());
    struct sockaddr_un remote = {.sun_family = AF_UNIX};
    memcpy(remote.sun_path, argv[1], strlen(argv[1]) + 1);
    struct timeval wait = {.tv_sec = 3};
    if (setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &wait, sizeof(wait)) < 0 ||
        bind(fd, (struct sockaddr *)&local,
             offsetof(struct sockaddr_un, sun_path) + 1 + local_len) < 0 ||
        connect(fd, (struct sockaddr *)&remote, sizeof(remote)) < 0 ||
        send(fd, argv[2], strlen(argv[2]), 0) < 0) {
        perror("supplicant socket");
        close(fd);
        return 1;
    }
    char reply[32768];
    ssize_t received = recv(fd, reply, sizeof(reply) - 1, 0);
    close(fd);
    if (received < 0) {
        perror("supplicant reply");
        return 1;
    }
    reply[received] = '\0';
    if (!strcmp(argv[2], "SCAN_RESULTS")) {
        int lines = 0;
        for (ssize_t i = 0; i < received; i++) {
            if (reply[i] == '\n')
                lines++;
        }
        printf("%d\n", lines > 0 ? lines - 1 : 0);
    } else if (!strcmp(argv[2], "ATTACH") || !strcmp(argv[2], "PING") ||
               !strcmp(argv[2], "SCAN")) {
        fputs(reply, stdout);
    } else {
        return 2;
    }
    return 0;
}
