	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_cancel.inc"

	.text

	arm_func_start DWCi_NdCancelAsync
DWCi_NdCancelAsync: ; 0x022EFE9C
	stmdb sp!, {r4, lr}
	bl DWCi_Ndi_prepareHttpCallback
	cmp r0, #0
	bne _022EFEC8
	bl DWCi_Ndi_lockGlobal
	ldr r0, _022EFED4 ; =ov00_02327748
	ldr r4, [r0]
	bl DWCi_Ndi_unlockGlobal
	mov r0, r4
	bl NHTTP_CancelRequestAsync
	ldmia sp!, {r4, pc}
_022EFEC8:
	bl DWCi_Ndi_unprepareHttpCallback
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EFED4: .word ov00_02327748
	arm_func_end DWCi_NdCancelAsync

