#include <nitro.h>
#include <nitro/os/common/interrupt.h>
#include <nitro/os/common/tick.h>

#define OSi_TICK_TIMERCONTROL  (REG_OS_TM0CNT_H_E_MASK | REG_OS_TM0CNT_H_I_MASK | OS_TIMER_PRESCALER_64)
#define OSi_TICK_TIMER         OS_TIMER_0
#define OSi_TICK_IE_TIMER      OS_IE_TIMER0

struct osi_tick_globals {
    u16 OSi_UseTick;
    u16 padding;
    BOOL OSi_NeedResetTimer;
    vu64 OSi_TickCounter;
};

extern struct osi_tick_globals OSi_UseTick;

extern void OSi_SetTimerReserved(int timerNum);

void OSi_CountUpTick(void);

void OS_InitTick (void)
{
    if (!OSi_UseTick.OSi_UseTick) {
        OSi_UseTick.OSi_UseTick = TRUE;

        OSi_SetTimerReserved(OSi_TICK_TIMER);

        OSi_UseTick.OSi_TickCounter = 0;
        OS_SetTimerControl(OSi_TICK_TIMER, 0);
        OS_SetTimerCount((OSTimer)OSi_TICK_TIMER, (u16)0);
        OS_SetTimerControl(OSi_TICK_TIMER, (u16)OSi_TICK_TIMERCONTROL);

        OS_SetIrqFunction(OSi_TICK_IE_TIMER, OSi_CountUpTick);

        (void)OS_EnableIrqMask(OSi_TICK_IE_TIMER);

        OSi_UseTick.OSi_NeedResetTimer = FALSE;
    }
}

BOOL OS_IsTickAvailable (void)
{
    return OSi_UseTick.OSi_UseTick;
}

void OSi_CountUpTick (void)
{
    OSi_UseTick.OSi_TickCounter++;

    if (OSi_UseTick.OSi_NeedResetTimer) {
        OS_SetTimerControl(OSi_TICK_TIMER, 0);
        OS_SetTimerCount((OSTimer)OSi_TICK_TIMER, (u16)0);
        OS_SetTimerControl(OSi_TICK_TIMER, (u16)OSi_TICK_TIMERCONTROL);

        OSi_UseTick.OSi_NeedResetTimer = FALSE;
    }

    OSi_EnterTimerCallback(OSi_TICK_TIMER, (void (*)(void *)) OSi_CountUpTick, 0);
}

OSTick OS_GetTick (void)
{
    vu16 countL;
    vu64 countH;

    OSIntrMode prev = OS_DisableInterrupts();

    countL = *(REGType16 *)((u32)REG_TM0CNT_L_ADDR + OSi_TICK_TIMER * 4);
    countH = OSi_UseTick.OSi_TickCounter & 0xffffffffffffULL;

    if (reg_OS_IF & OSi_TICK_IE_TIMER && !(countL & 0x8000)) {
        countH++;
    }

    (void)OS_RestoreInterrupts(prev);

    return (countH << 16) | countL;
}

u16 OS_GetTickLo (void)
{
    return *(REGType16 *)((u32)REG_TM0CNT_L_ADDR + OSi_TICK_TIMER * 4);
}

void OS_SetTick (OSTick count)
{
    OSIntrMode prev;

    prev = OS_DisableInterrupts();

    reg_OS_IF = OSi_TICK_IE_TIMER;

    OSi_UseTick.OSi_NeedResetTimer = TRUE;
    OSi_UseTick.OSi_TickCounter = (u64)(count >> 16);

    OS_SetTimerControl(OSi_TICK_TIMER, 0);
    OS_SetTimerCount((OSTimer)OSi_TICK_TIMER, (u16)(count & 0xffff));
    OS_SetTimerControl(OSi_TICK_TIMER, (u16)OSi_TICK_TIMERCONTROL);

    (void)OS_RestoreInterrupts(prev);
}
