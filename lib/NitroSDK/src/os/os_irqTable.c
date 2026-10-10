#include <nitro.h>
#include <nitro/os/common/interrupt.h>

void OS_IrqDummy(void);
void OSi_IrqCallback(int index);
void OSi_IrqDma0(void);
void OSi_IrqDma1(void);
void OSi_IrqDma2(void);
void OSi_IrqDma3(void);
void OSi_IrqTimer0(void);
void OSi_IrqTimer1(void);
void OSi_IrqTimer2(void);
void OSi_IrqTimer3(void);

extern u16 _020B2B9C[];

void OS_IrqDummy (void)
{

}

void OSi_IrqCallback (int index)
{
    OSIrqMask imask = (1UL << _020B2B9C[index]);
    void (*callback) (void *) = OSi_IrqCallbackInfo[index].func;

    OSi_IrqCallbackInfo[index].func = NULL;

    if (callback) {
        (callback) (OSi_IrqCallbackInfo[index].arg);
    }

    OS_SetIrqCheckFlag(imask);

    if (!OSi_IrqCallbackInfo[index].enable) {
        (void)OS_DisableIrqMask(imask);
    }
}

void OSi_IrqDma0 (void)
{
    OSi_IrqCallback(OSi_IRQCALLBACK_NO_DMA0);
}

void OSi_IrqDma1 (void)
{
    OSi_IrqCallback(OSi_IRQCALLBACK_NO_DMA1);
}

void OSi_IrqDma2 (void)
{
    OSi_IrqCallback(OSi_IRQCALLBACK_NO_DMA2);
}

void OSi_IrqDma3 (void)
{
    OSi_IrqCallback(OSi_IRQCALLBACK_NO_DMA3);
}

void OSi_IrqTimer0 (void)
{
    OSi_IrqCallback(OSi_IRQCALLBACK_NO_TIMER0);
}

void OSi_IrqTimer1 (void)
{
    OSi_IrqCallback(OSi_IRQCALLBACK_NO_TIMER1);
}

void OSi_IrqTimer2 (void)
{
    OSi_IrqCallback(OSi_IRQCALLBACK_NO_TIMER2);
}

void OSi_IrqTimer3 (void)
{
    OSi_IrqCallback(OSi_IRQCALLBACK_NO_TIMER3);
}
