	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_attr.inc"

	.text

	arm_func_start DWCi_Ndi_freeAttr
DWCi_Ndi_freeAttr: ; 0x022EF7D0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, #0
	ldr r6, _022EF80C ; =DWCi_Ndi_dlattr
	ldr r4, _022EF810 ; =DWCi_Ndi_free
	mov r5, r7
_022EF7E4:
	ldr r0, [r6, r7, lsl #2]
	cmp r0, #0
	beq _022EF7FC
	ldr r1, [r4]
	blx r1
	str r5, [r6, r7, lsl #2]
_022EF7FC:
	add r7, r7, #1
	cmp r7, #3
	blt _022EF7E4
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EF80C: .word DWCi_Ndi_dlattr
_022EF810: .word DWCi_Ndi_free
	arm_func_end DWCi_Ndi_freeAttr

	arm_local_func_start setAttr
setAttr: ; 0x022EF814
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	ldrsb r1, [r6]
	mov r4, r0
	cmp r1, #0
	beq _022EF8D0
	mov r0, r6
	bl DWCi_Ndi_strlen
	cmp r0, #0xa
	ble _022EF850
	ldr r0, _022EF8D8 ; =DWCi_Ndi_error
	mov r1, #7
	str r1, [r0]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022EF850:
	mov r0, r6
	bl DWCi_Ndi_strlen
	mov r5, r0
	cmp r5, #0xa
	ble _022EF878
	ldr r0, _022EF8D8 ; =DWCi_Ndi_error
	mov r1, #7
	str r1, [r0]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022EF878:
	bl DWCi_Ndi_getEncodeLenBASE64
	ldr r1, _022EF8DC ; =DWCi_Ndi_alloc
	add r0, r0, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	ldr r1, _022EF8E0 ; =DWCi_Ndi_dlattr
	cmp r0, #0
	str r0, [r1, r4, lsl #2]
	bne _022EF8B4
	ldr r0, _022EF8D8 ; =DWCi_Ndi_error
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022EF8B4:
	mov r1, r6
	mov r2, r5
	bl DWCi_Ndi_encodeBASE64
	ldr r1, _022EF8E0 ; =DWCi_Ndi_dlattr
	mov r2, #0
	ldr r1, [r1, r4, lsl #2]
	strb r2, [r1, r0]
_022EF8D0:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022EF8D8: .word DWCi_Ndi_error
_022EF8DC: .word DWCi_Ndi_alloc
_022EF8E0: .word DWCi_Ndi_dlattr
	arm_func_end setAttr

	arm_func_start DWCi_NdSetAttr
DWCi_NdSetAttr: ; 0x022EF8E4
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl DWCi_Ndi_lockGlobal
	bl DWCi_Ndi_freeAttr
	mov r1, r6
	mov r0, #0
	bl setAttr
	cmp r0, #0
	beq _022EF944
	mov r1, r5
	mov r0, #1
	bl setAttr
	cmp r0, #0
	beq _022EF944
	mov r1, r4
	mov r0, #2
	bl setAttr
	cmp r0, #0
	beq _022EF944
	bl DWCi_Ndi_unlockGlobal
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022EF944:
	bl DWCi_Ndi_freeAttr
	bl DWCi_Ndi_unlockGlobal
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWCi_NdSetAttr
