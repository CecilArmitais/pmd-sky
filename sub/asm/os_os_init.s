	.include "asm/macros.inc"
	.include "asm/include/os_os_init.inc"

	.text

	arm_func_start OS_Init
OS_Init: ; 0x037FC9EC
	stmdb sp!, {r3, lr}
	bl OS_InitArena
	bl sub_037FE2B4
	bl OS_InitLock
	bl OS_InitIrqTable
	bl OS_InitTick
	bl OS_InitAlarm
	bl OS_InitThread
	bl OS_InitReset
	bl CTRDG_Init
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end OS_Init
