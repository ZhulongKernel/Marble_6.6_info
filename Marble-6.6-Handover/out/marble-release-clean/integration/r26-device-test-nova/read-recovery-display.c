// Read the Recovery scanout without changing modes, planes or buffers.
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <unistd.h>
#include "drm.h"
#include "drm_fourcc.h"

static int render(int fd, uint32_t fb_id) {
    struct drm_mode_fb_cmd2 fb = { .fb_id = fb_id };
    if (ioctl(fd, DRM_IOCTL_MODE_GETFB2, &fb) < 0) return -1;
    if (!fb.handles[0] || fb.width != 1080 || fb.height != 2400 || fb.modifier[0] ||
        fb.pitches[0] < fb.width * 4 || fb.pitches[0] > 8192 || fb.offsets[0] > 4096) return -1;
    int swap = fb.pixel_format == DRM_FORMAT_ABGR8888 || fb.pixel_format == DRM_FORMAT_XBGR8888;
    if (!swap && fb.pixel_format != DRM_FORMAT_ARGB8888 && fb.pixel_format != DRM_FORMAT_XRGB8888) return -1;
    size_t length = fb.offsets[0] + (size_t)fb.pitches[0] * fb.height;
    struct drm_mode_map_dumb map = { .handle = fb.handles[0] };
    void *mem = MAP_FAILED;
    if (ioctl(fd, DRM_IOCTL_MODE_MAP_DUMB, &map) == 0) {
        mem = mmap(NULL, length, PROT_READ, MAP_SHARED, fd, map.offset);
    }
    if (mem == MAP_FAILED) {
        struct drm_prime_handle prime = { .handle = fb.handles[0], .flags = DRM_CLOEXEC, .fd = -1 };
        if (ioctl(fd, DRM_IOCTL_PRIME_HANDLE_TO_FD, &prime) < 0) return -1;
        mem = mmap(NULL, length, PROT_READ, MAP_SHARED, prime.fd, 0);
        close(prime.fd);
    }
    if (mem == MAP_FAILED) return -1;
    printf("P6\n%u %u\n255\n", fb.width, fb.height);
    unsigned char line[1080 * 3];
    for (uint32_t y = 0; y < fb.height; y++) {
        const unsigned char *row = (const unsigned char *)mem + fb.offsets[0] + (size_t)y * fb.pitches[0];
        for (uint32_t x = 0; x < fb.width; x++) {
            line[3*x] = row[4*x + (swap ? 0 : 2)];
            line[3*x + 1] = row[4*x + 1];
            line[3*x + 2] = row[4*x + (swap ? 2 : 0)];
        }
        if (fwrite(line, sizeof line, 1, stdout) != 1) return -1;
    }
    munmap(mem, length);
    return 0;
}

int main(void) {
    int fd = open("/dev/dri/card0", O_RDWR | O_CLOEXEC);
    if (fd < 0) { perror("open DRM"); return 1; }
    struct drm_set_client_cap cap = { .capability = DRM_CLIENT_CAP_UNIVERSAL_PLANES, .value = 1 };
    ioctl(fd, DRM_IOCTL_SET_CLIENT_CAP, &cap);
    uint32_t ids[128];
    struct drm_mode_get_plane_res list = { .plane_id_ptr = (uintptr_t)ids, .count_planes = 128 };
    if (ioctl(fd, DRM_IOCTL_MODE_GETPLANERESOURCES, &list) < 0 || list.count_planes > 128) {
        perror("list DRM planes"); return 1;
    }
    for (uint32_t i = 0; i < list.count_planes; i++) {
        struct drm_mode_get_plane plane = { .plane_id = ids[i] };
        if (ioctl(fd, DRM_IOCTL_MODE_GETPLANE, &plane) == 0 && plane.crtc_id && plane.fb_id &&
            render(fd, plane.fb_id) == 0) return 0;
    }
    fputs("No readable full-screen scanout buffer\n", stderr);
    return 1;
}
