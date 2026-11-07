	.include "asm/macros.inc"
	.include "asm/include/os_os_terminate.inc"

	.text

	arm_func_start OS_Terminate
OS_Terminate: ; 0x037FDE70
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl CTRDG_VibPulseEdgeUpdate
_037FDE7C:
	bl OS_DisableInterrupts
	bl sub_037F8478
	b _037FDE7C
	arm_func_end OS_Terminate
