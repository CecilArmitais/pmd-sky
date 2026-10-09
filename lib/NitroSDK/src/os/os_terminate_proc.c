#include <nitro/os/common/system.h>

SDK_WEAK_SYMBOL void OS_Terminate(void)
{
    while (TRUE) {
        OS_DisableInterrupts();
        OS_Halt();
    }
}

#include <nitro/code32.h>

SDK_WEAK_SYMBOL asm void OS_Halt(void)
{
    mov r0, #0
    mcr p15, 0, r0, c7, c0, 4
    bx lr
}

#include <nitro/codereset.h>
