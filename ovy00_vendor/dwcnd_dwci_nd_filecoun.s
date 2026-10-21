	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_filecoun.inc"

	.text

	arm_func_start DWCi_Ndi_response_count
DWCi_Ndi_response_count: ; 0x022F0CF0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r1
	add r1, sp, #0
	bl NHTTP_GetBodyAll
	movs r1, r0
	bmi _022F0D38
	ldr r0, [sp]
	bl DWCi_Ndi_strToInt
	ldr r1, [r4, #0x10]
	add sp, sp, #4
	str r0, [r1]
	ldr r0, [r4, #0x10]
	ldr r0, [r0]
	cmp r0, #0
	movge r0, #1
	movlt r0, #0
	ldmia sp!, {r3, r4, pc}
_022F0D38:
	mov r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end DWCi_Ndi_response_count

