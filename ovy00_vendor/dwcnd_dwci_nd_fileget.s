	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_fileget.inc"

	.text

	arm_func_start DWCi_Ndi_response_contents
DWCi_Ndi_response_contents: ; 0x022F0D44
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r1
	add r1, sp, #0
	bl NHTTP_GetBodyAll
	ldr r1, [r4, #0x14]
	cmp r0, r1
	moveq r0, #1
	movne r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end DWCi_Ndi_response_contents

