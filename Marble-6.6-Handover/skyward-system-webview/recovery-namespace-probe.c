#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/android/binder.h>
#include <linux/android/binderfs.h>
#include <limits.h>
#include <sched.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <unistd.h>

static const char *const guest_devices[] = {"binder", "hwbinder", "vndbinder"};

static bool has_binderfs(void)
{
    FILE *filesystems = fopen("/proc/filesystems", "re");
    if (!filesystems) return false;
    char line[96];
    bool supported = false;
    while (fgets(line, sizeof(line), filesystems)) {
        if (strstr(line, "\tbinder\n")) {
            supported = true;
            break;
        }
    }
    fclose(filesystems);
    return supported;
}

static int add_device(int control, const char *directory, const char *name)
{
    struct binderfs_device device = {0};
    snprintf(device.name, sizeof(device.name), "skyward-webview-%s", name);
    if (ioctl(control, BINDER_CTL_ADD, &device) != 0) {
        perror("BINDER_CTL_ADD");
        return -1;
    }
    char guest[PATH_MAX];
    char host[PATH_MAX];
    snprintf(guest, sizeof(guest), "%s/%s", directory, device.name);
    snprintf(host, sizeof(host), "/dev/%s", name);
    struct stat actual, original;
    if (stat(guest, &actual) != 0 || !S_ISCHR(actual.st_mode)) {
        fprintf(stderr, "Missing guest character device: %s\n", name);
        return -1;
    }
    if (stat(host, &original) == 0 && actual.st_rdev == original.st_rdev) {
        fprintf(stderr, "Guest shares the host Binder device: %s\n", name);
        return -1;
    }
    int fd = open(guest, O_RDWR | O_CLOEXEC);
    if (fd < 0) {
        perror("open guest Binder");
        return -1;
    }
    struct binder_version version = {0};
    int result = ioctl(fd, BINDER_VERSION, &version);
    if (result != 0) perror("BINDER_VERSION");
    else printf("Guest %s: %u:%u, Binder protocol %d\n",
                name, device.major, device.minor, version.protocol_version);
    close(fd);
    return result;
}

static int exercise(void)
{
    char root[] = "/dev/skyward-webview-probe.XXXXXX";
    if (unshare(CLONE_NEWNS) != 0 || mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL) != 0) {
        perror("make the mount namespace private");
        return 1;
    }
    if (!mkdtemp(root)) {
        perror("create probe directory");
        return 1;
    }

    char binder_dir[PATH_MAX], data_dir[PATH_MAX], control_path[PATH_MAX];
    snprintf(binder_dir, sizeof(binder_dir), "%s/binderfs", root);
    snprintf(control_path, sizeof(control_path), "%s/binderfs/binder-control", root);
    snprintf(data_dir, sizeof(data_dir), "%s/data", root);
    bool scratch = false;
    bool binder_mounted = false;
    int result = 1;
    if (mount("tmpfs", root, "tmpfs", MS_NOSUID | MS_NODEV | MS_NOEXEC,
              "mode=0700,size=4m") != 0) {
        perror("mount the probe's private tmpfs");
        goto finish;
    }
    scratch = true;
    if (mkdir(data_dir, 0700) != 0 || mkdir(binder_dir, 0700) != 0) {
        perror("make scratch data and binderfs directories");
        goto finish;
    }
    if (mount("binder", binder_dir, "binder", MS_NOSUID | MS_NOEXEC, NULL) != 0) {
        perror("mount independent binderfs");
        goto finish;
    }
    binder_mounted = true;
    int control = open(control_path, O_RDWR | O_CLOEXEC);
    if (control < 0) {
        perror("open guest binder-control");
        goto finish;
    }
    result = 0;
    for (size_t i = 0; i < sizeof(guest_devices) / sizeof(guest_devices[0]); i++) {
        if (add_device(control, binder_dir, guest_devices[i]) != 0) {
            result = 1;
            break;
        }
    }
    close(control);
    if (result == 0) {
        struct stat guest_data, host_data;
        if (stat(data_dir, &guest_data) != 0 ||
            (stat("/data", &host_data) == 0 && guest_data.st_dev == host_data.st_dev)) {
            fprintf(stderr, "Scratch data is not separate from Android Data\n");
            result = 1;
        } else {
            puts("Scratch data is on private tmpfs; no Android services started");
        }
    }
finish:
    if (binder_mounted && umount2(binder_dir, MNT_DETACH) != 0) result = 1;
    if (scratch && umount2(root, MNT_DETACH) != 0) result = 1;
    if (rmdir(root) != 0) result = 1;
    if (result == 0) {
        if (unshare(CLONE_NEWPID) != 0) {
            int failure = errno;
            printf("Private PID namespace unavailable: %s (errno=%d)\n", strerror(failure), failure);
        } else {
            pid_t child = fork();
            if (child == 0) _exit(getpid() == 1 ? 0 : 1);
            int status;
            if (child > 0 && waitpid(child, &status, 0) == child && WIFEXITED(status) && WEXITSTATUS(status) == 0) {
                puts("Private PID namespace: a test child became PID 1");
            } else {
                fprintf(stderr, "PID namespace did not yield a private PID 1\n");
                result = 1;
            }
        }
    }
    return result;
}

int main(int argc, char **argv)
{
    setvbuf(stdout, NULL, _IOLBF, 0);
    bool run = argc == 2 && strcmp(argv[1], "--exercise") == 0;
    if (!run && !(argc == 1 || (argc == 2 && strcmp(argv[1], "--check") == 0))) {
        fprintf(stderr, "Usage: %s [--check|--exercise]\n", argv[0]);
        return 2;
    }
    bool binderfs = has_binderfs();
    printf("BinderFS filesystem: %s\n", binderfs ? "present" : "absent");
    printf("PID namespace limit interface: %s\n",
           access("/proc/sys/user/max_pid_namespaces", R_OK) == 0 ? "present" : "absent");
    printf("Skyward ramdisk marker: %s\n",
           access("/skyward/device.toml", R_OK) == 0 ? "present" : "absent");
    if (!run) return 0;
    if (!binderfs) return 3;
    if (getuid() != 0 || access("/skyward/device.toml", R_OK) != 0) {
        fprintf(stderr, "Exercise requires Skyward Recovery root\n");
        return 4;
    }
    return exercise();
}
