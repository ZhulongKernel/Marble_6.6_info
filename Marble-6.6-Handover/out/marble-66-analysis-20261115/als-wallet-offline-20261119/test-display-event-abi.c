/* SPDX-License-Identifier: GPL-2.0-only */
#include <assert.h>
#include <stddef.h>
#include <stdio.h>
#include <string.h>
#include "mi_disp.h"
#include "dsi_display_legacy_als_abi.h"

_Static_assert(sizeof(struct legacy_als_request) == sizeof(struct disp_event_req), "request size");
_Static_assert(offsetof(struct legacy_als_request, type) == offsetof(struct disp_event_req, type), "request type");
_Static_assert(offsetof(struct legacy_als_request, display) == offsetof(struct disp_event_req, base.disp_id), "display ID");
_Static_assert(sizeof(struct legacy_als_event) == sizeof(struct disp_event_resp) + sizeof(__u32), "event size");
_Static_assert(offsetof(struct legacy_als_event, value) == offsetof(struct disp_event_resp, data), "payload offset");
_Static_assert(LEGACY_ALS_REGISTER == MI_DISP_IOCTL_REGISTER_EVENT, "register code");
_Static_assert(LEGACY_ALS_DEREGISTER == MI_DISP_IOCTL_DEREGISTER_EVENT, "deregister code");
_Static_assert(LEGACY_ALS_REGISTER == 0x400c4407, "command recovered from the installed HAL");

int main(void)
{
	const unsigned int old_types[] = {
		MI_DISP_EVENT_POWER, MI_DISP_EVENT_FPS,
		MI_DISP_EVENT_BRIGHTNESS_CLONE, MI_DISP_EVENT_51_BRIGHTNESS,
	};
	const unsigned int types[] = {
		LEGACY_ALS_POWER, LEGACY_ALS_FPS, LEGACY_ALS_CLONE, LEGACY_ALS_DBV,
	};
	const __u32 values[] = { MI_DISP_POWER_OFF, 120, 1540, 1225 };

	for (size_t i = 0; i < sizeof(types) / sizeof(types[0]); i++) {
		assert(types[i] == old_types[i]);
		assert(legacy_als_supported(types[i]));
		struct legacy_als_event event = legacy_als_event(types[i], values[i]);
		struct disp_event header;

		memcpy(&header, &event, sizeof(header));
		assert(header.disp_id == MI_DISP_PRIMARY);
		assert(header.type == types[i] && header.length == 16);
		assert(event.value == values[i]);
	}
	assert(!legacy_als_supported(MI_DISP_EVENT_HBM));
	assert(!legacy_als_supported(MI_DISP_EVENT_DC));
	assert(!legacy_als_supported(13));
	puts("PASS: stock ioctl layout and 16-byte primary-panel events");
	return 0;
}

