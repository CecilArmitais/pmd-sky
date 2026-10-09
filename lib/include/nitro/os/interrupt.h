#ifndef NITRO_OS_INTERRUPT_H_
#define NITRO_OS_INTERRUPT_H_

#include <nitro/types.h>
#include <nitro/hw/io_reg.h>
#include <nitro/os/common/interrupt_shared.h>

#ifdef SDK_ARM9
#include <nitro/os/ARM9/interrupt.h>
#else
#include <nitro/os/ARM7/interrupt.h>
#endif

#endif
