	.include "asm/macros.inc"
	.include "asm/include/wm_req_SetWEPKey.inc"

	.text

	arm_func_start WMSP_SetWEPKey
WMSP_SetWEPKey: ; 0x027E5434
	stmdb sp!, {r3, lr}
	ldr r1, _027E54D8 ; =_027F8878
	ldr r2, [r0, #4]
	ldr r3, [r1, #0x550]
	add r1, r3, #0x100
	strh r2, [r1, #0x96]
	ldrh r1, [r1, #0x96]
	cmp r1, #3
	addls pc, pc, r1, lsl #2
	b _027E5484
_027E545C: ; jump table
	b _027E546C ; case 0
	b _027E5478 ; case 1
	b _027E5478 ; case 2
	b _027E5478 ; case 3
_027E546C:
	mov r1, #0
	str r1, [r3, #0x198]
	b _027E548C
_027E5478:
	mov r1, #1
	str r1, [r3, #0x198]
	b _027E548C
_027E5484:
	mov r1, #0
	str r1, [r3, #0x198]
_027E548C:
	ldr r1, [r3, #0x198]
	mov r2, #0x50
	cmp r1, #1
	bne _027E54AC
	ldr r0, [r0, #8]
	add r1, r3, #0x19c
	bl MI_CpuCopy8
	b _027E54B8
_027E54AC:
	add r0, r3, #0x19c
	mov r1, #0
	bl MI_CpuFill8
_027E54B8:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x14
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E54D8: .word _027F8878
	arm_func_end WMSP_SetWEPKey

	arm_func_start WMSP_SetWEPKeyEx
WMSP_SetWEPKeyEx: ; 0x027E54DC
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x200
	ldr r1, _027E55D0 ; =_027F8878
	mov r5, r0
	ldr r4, [r1, #0x550]
	ldr r1, [r5, #4]
	add r0, r4, #0x100
	strh r1, [r0, #0x96]
	ldrh r0, [r0, #0x96]
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _027E5534
_027E550C: ; jump table
	b _027E551C ; case 0
	b _027E5528 ; case 1
	b _027E5528 ; case 2
	b _027E5528 ; case 3
_027E551C:
	mov r0, #0
	str r0, [r4, #0x198]
	b _027E553C
_027E5528:
	mov r0, #1
	str r0, [r4, #0x198]
	b _027E553C
_027E5534:
	mov r0, #0
	str r0, [r4, #0x198]
_027E553C:
	ldr r0, [r4, #0x198]
	mov r2, #0x50
	cmp r0, #1
	bne _027E555C
	ldr r0, [r5, #8]
	add r1, r4, #0x19c
	bl MI_CpuCopy8
	b _027E5568
_027E555C:
	add r0, r4, #0x19c
	mov r1, #0
	bl MI_CpuFill8
_027E5568:
	ldr r1, [r5, #0xc]
	add r0, sp, #0
	strh r1, [r4, #0xc4]
	ldrh r1, [r4, #0xc4]
	bl WMSP_WL_ParamSetWepKeyId
	ldrh r4, [r0, #4]
	cmp r4, #0
	beq _027E55AC
	bl WMSP_GetBuffer4Callback2Wm9
	mov r2, #0x14
	mov r1, #1
	strh r2, [r0]
	strh r1, [r0, #2]
	rsb r1, r1, #0x208
	strh r1, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E55AC:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x27
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	add sp, sp, #0x200
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E55D0: .word _027F8878
	arm_func_end WMSP_SetWEPKeyEx
