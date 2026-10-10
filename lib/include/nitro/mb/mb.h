#ifndef NITRO_MB_MB_H_
#define NITRO_MB_MB_H_

#include <nitro/types.h>
#include <nitro/memorymap.h>

#define MB_TYPE_MULTIBOOT 2

static inline BOOL MB_IsMultiBootChild (void)
{
	return *(const u16 *)HW_WM_BOOT_BUF == MB_TYPE_MULTIBOOT;
}

#endif
