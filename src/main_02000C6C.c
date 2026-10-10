#include "main_02000C6C.h"
#include <nitro.h>
#include "main_0200224C.h"
#include "main_0200330C.h"

extern u32 _02092448;
extern u32 _02092460;

extern void sub_020024D4();
extern void sub_020024E4();
extern void sub_020028AC();
extern void sub_0200294C();
extern void sub_02002A98();
extern void sub_02002C2C();
extern void sub_02002FB8();
extern void sub_02002F0C();
extern void sub_02003ECC();
extern void sub_020082F4(u32*);
extern void sub_0204A5D0();
extern void FX_Init();
extern void OS_InitTick();
extern void FS_Init(u32);
extern void sub_02008DAC();
extern void Card_SetThreadPriority(u32);
extern void Card_SetPulledOutCallback(void (*));
extern void Debug_Init();
extern void Debug_Print0(u32*, u32, u32);
extern void InitMemAllocTableVeneer();
extern void OS_Halt();

void NitroMain(void)
{
  u32 uVar2;
  u32 uVar3;
  u32 uVar4;
  u32 uVar5;
  u32 uVar6;
  u32 uVar7;
  u32 old_ime;


  u8 macAddr[6];

  OS_Init();
  Card_SetThreadPriority(0x12);
  Card_SetPulledOutCallback(sub_020024D4);
  OS_InitTick();
  FX_Init();
  FS_Init(0xffffffff);
  DC_Enable();
  IC_Enable();
  uVar2 = (u32)OS_GetArenaHi(OS_ARENA_MAIN);
  uVar3 = (u32)OS_GetArenaLo(OS_ARENA_MAIN);
  Debug_Print0(&_02092448,uVar3,uVar2);
  uVar4 = (u32)OS_GetArenaHi(OS_ARENA_MAIN);
  if ((u32)OS_GetArenaLo(OS_ARENA_MAIN) < uVar4) {
    uVar5 = (u32)OS_GetArenaHi(OS_ARENA_MAIN);
    uVar7 = (u32)OS_InitAlloc(OS_ARENA_MAIN,OS_GetArenaLo(OS_ARENA_MAIN),(void *)uVar5,1);
    OS_SetArenaLo(OS_ARENA_MAIN,(void *)uVar7);
    uVar6 = (u32)OS_GetArenaHi(OS_ARENA_MAIN);
    uVar7 = (u32)OS_CreateHeap(OS_ARENA_MAIN,OS_GetArenaLo(OS_ARENA_MAIN),(void *)uVar6);
    OS_SetCurrentHeap(OS_ARENA_MAIN,(OSHeapHandle)uVar7);
  }
  old_ime = reg_OS_IME;
  reg_OS_IME = 1;
  OS_EnableInterrupts();
  sub_02008DAC();
  OS_GetMacAddress(macAddr);
  sub_02002228(macAddr[0] * macAddr[1] +
               macAddr[2] * macAddr[3] +
               macAddr[4] * macAddr[5]);
  sub_020024E4();
  sub_020028AC();
  sub_0200294C();
  sub_02002A98();
  sub_02002C2C();
  sub_02002F0C();
  InitMemAllocTableVeneer();
  Debug_Init();
  sub_02002FB8();
  sub_020082F4(&_02092460);
  sub_0204A5D0();
  sub_02003ECC();
  TaskProcBoot();
  OS_DisableScheduler();
  do {
    OS_Halt();
  } while( 1 );
}
