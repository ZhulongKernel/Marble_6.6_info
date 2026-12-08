/* SPDX-License-Identifier: Apache-2.0
 * Minimal LP64 ABI declarations from AOSP hardware.h and consumerir.h,
 * android-13.0.0_r1. Full downloaded references are aosp-*.h alongside this.
 */
#ifndef MARBLE_IR_HAL_ABI_H
#define MARBLE_IR_HAL_ABI_H
typedef __SIZE_TYPE__ ir_size_t;
typedef unsigned int ir_u32;
struct hw_module;
struct hw_device {
    ir_u32 tag, version;
    struct hw_module *module;
    unsigned long reserved[12];
    int (*close)(struct hw_device *);
};
struct hw_methods {
    int (*open)(const struct hw_module *, const char *, struct hw_device **);
};
struct hw_module {
    ir_u32 tag;
    unsigned short module_api_version, hal_api_version;
    const char *id, *name, *author;
    struct hw_methods *methods;
    void *dso;
    unsigned long reserved[25];
};
struct ir_range { int min, max; };
struct ir_device {
    struct hw_device common;
    int (*transmit)(struct ir_device *, int, const int *, int);
    int (*get_num_carrier_freqs)(struct ir_device *);
    int (*get_carrier_freqs)(struct ir_device *, ir_size_t, struct ir_range *);
    void *reserved[5];
};
struct ir_timespec { long tv_sec, tv_nsec; };
_Static_assert(sizeof(struct hw_module) == 248, "LP64 module ABI");
_Static_assert(sizeof(struct hw_device) == 120, "LP64 device ABI");
_Static_assert(sizeof(struct ir_device) == 184, "LP64 consumerir ABI");
_Static_assert(__builtin_offsetof(struct ir_device, transmit) == 120, "transmit ABI");
#endif
