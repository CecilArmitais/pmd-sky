#ifndef NITRO_OS_ARM9_INTERRUPT_H
#define NITRO_OS_ARM9_INTERRUPT_H

#include <nitro/hw/consts.h>

#define OS_IRQ_TABLE_MAX 22

extern OSIrqFunction OS_IRQTable[];
extern OSIrqCallbackInfo OSi_IrqCallbackInfo[8];

#endif
