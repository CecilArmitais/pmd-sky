#include "main_0206C184.h"

void sub_0206C184(s32 unused, s32 a)
{
    OS_AllocFromHeap(OS_ARENA_MAIN, OS_CURRENT_HEAP_HANDLE, (u32)a);
}

s32 sub_0206C19C(s32 unused, s32 a)
{
    OS_FreeToHeap(OS_ARENA_MAIN, OS_CURRENT_HEAP_HANDLE, (void *)a);

    return a;
}
