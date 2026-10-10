#include <nitro.h>

//static u16 OSi_TimerReserved = 0;
extern u16 OSi_TimerReserved;

void OSi_SetTimerReserved(int timerNum);

void OSi_SetTimerReserved(int timerNum) {
    OSi_TimerReserved |= (1 << timerNum);
}
