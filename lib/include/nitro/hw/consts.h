#ifndef NITRO_HW_CONSTS_H_
#define NITRO_HW_CONSTS_H_

#include <nitro/hw/consts_shared.h>
#include <nitro/hw/common/armArch.h>
#include <nitro/hw/mmap.h>
#include <nitro/hw/io_reg.h>
#include <nitro/os/systemWork.h>

#define OSi_CONSOLE_NOT_DETECT     0xffffffff

#define OS_CONSOLE_NITRO           0x80000000
#define OS_CONSOLE_DEV_CARD        0x02000000
#define OS_CONSOLE_SIZE_MASK       0x00000003
#define OS_CONSOLE_SIZE_4MB        0x00000001

#define OSi_TCM_REGION_BASE_MASK   0xfffff000

#define OS_IE_V_BLANK              (1UL << 0)
#define OS_IE_H_BLANK              (1UL << 1)

#endif //NITRO_HW_CONSTS_H_
