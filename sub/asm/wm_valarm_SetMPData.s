	.include "asm/macros.inc"
	.include "asm/include/wm_valarm_SetMPData.inc"

	.text

	arm_func_start WMSP_VAlarmSetMPData
WMSP_VAlarmSetMPData: ; 0x027E6140
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _027E62D8 ; =_027F8878
	mov r1, #0
	ldr r4, [r0, #0x550]
	mov r2, #1
	strh r1, [r4, #0xce]
	strh r2, [r4, #0x88]
	ldrh r0, [r4, #0xc0]
	sub r0, r0, #1
	strh r0, [r4, #0xc0]
	ldrh r0, [r4, #0xc0]
	cmp r0, #0
	bne _027E61AC
	ldrh r1, [r4, #0xbe]
	rsb r0, r2, #0x10000
	cmp r1, r0
	moveq r0, #4
	streqh r0, [r4, #0xbe]
	ldrh r0, [r4, #0xbe]
	and r0, r0, #0xff
	bl WMSP_AddRssiToList
	bl WMSP_GetAverageLinkLevel
	strh r0, [r4, #0xbc]
	ldr r1, _027E62DC ; =0x0000FFFF
	mov r0, #1
	strh r1, [r4, #0xbe]
	strh r0, [r4, #0xc0]
_027E61AC:
	ldrh r0, [r4]
	cmp r0, #9
	bne _027E629C
	bl OS_DisableInterrupts
	add r1, r4, #0x100
	ldrh r1, [r1, #0x82]
	cmp r1, #0
	bne _027E61DC
	mov r1, #0
	strh r1, [r4, #0x62]
	bl OS_RestoreInterrupts
	b _027E62D0
_027E61DC:
	ldrsh r2, [r4, #0x62]
	mov r3, #1
	cmp r2, #0
	ldrgtsh r1, [r4, #0x64]
	cmpgt r1, #0
	movgt r3, #0
	cmp r2, #0
	movlt r1, #0
	strlth r1, [r4, #0x62]
	add r1, r4, #0x700
	ldrsh r2, [r4, #0x62]
	ldrsh r1, [r1, #0xc2]
	add r1, r2, r1
	strh r1, [r4, #0x62]
	ldrsh r1, [r4, #0x62]
	cmp r1, #0x100
	movgt r1, #0x100
	strgth r1, [r4, #0x62]
	add r1, r4, #0x700
	ldrh r1, [r1, #0xc4]
	cmp r3, #0
	strh r1, [r4, #0x64]
	beq _027E6250
	ldrsh r1, [r4, #0x62]
	cmp r1, #0
	ldrgtsh r1, [r4, #0x64]
	cmpgt r1, #0
	movgt r5, #1
	bgt _027E6254
_027E6250:
	mov r5, #0
_027E6254:
	bl OS_RestoreInterrupts
	cmp r5, #0
	beq _027E6268
	ldr r0, _027E62DC ; =0x0000FFFF
	bl WMSP_SendMaMP
_027E6268:
	add r0, r4, #0x700
	ldrh r0, [r0, #0xc6]
	cmp r0, #1
	ldreqh r0, [r4, #0xa0]
	subeq r0, r0, #1
	streqh r0, [r4, #0xa0]
	ldreqh r0, [r4, #0xa0]
	cmpeq r0, #0
	moveq r0, #1
	streqh r0, [r4, #0x9e]
	moveq r0, #0x3c
	streqh r0, [r4, #0xa0]
	b _027E62D0
_027E629C:
	cmp r0, #0xa
	bne _027E62D0
	mov r5, #0
	bl OS_DisableInterrupts
	ldr r1, [r4, #0x734]
	cmp r1, #1
	movne r1, r5
	movne r5, #1
	strneh r1, [r4, #0x60]
	bl OS_RestoreInterrupts
	cmp r5, #1
	bne _027E62D0
	bl WMSP_SendMaKeyData
_027E62D0:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E62D8: .word _027F8878
_027E62DC: .word 0x0000FFFF
	arm_func_end WMSP_VAlarmSetMPData

	arm_func_start WMSP_KickNextMP_Parent
WMSP_KickNextMP_Parent: ; 0x027E62E0
	stmdb sp!, {r3, lr}
	ldr r1, _027E6310 ; =_027F8878
	ldr r1, [r1, #0x550]
	ldrh r1, [r1]
	cmp r1, #9
	bne _027E6308
	ldr r0, [r0, #4]
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl WMSP_SendMaMP
_027E6308:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E6310: .word _027F8878
	arm_func_end WMSP_KickNextMP_Parent

	arm_func_start WMSP_KickNextMP_Child
WMSP_KickNextMP_Child: ; 0x027E6314
	stmdb sp!, {r3, lr}
	ldr r0, _027E6338 ; =_027F8878
	ldr r0, [r0, #0x550]
	ldrh r0, [r0]
	cmp r0, #0xa
	bne _027E6330
	bl WMSP_SendMaKeyData
_027E6330:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E6338: .word _027F8878
	arm_func_end WMSP_KickNextMP_Child

	arm_func_start WMSP_KickNextMP_Resume
WMSP_KickNextMP_Resume: ; 0x027E633C
	stmdb sp!, {r3, lr}
	ldr r1, _027E636C ; =_027F8878
	ldr r1, [r1, #0x550]
	ldrh r1, [r1]
	cmp r1, #9
	bne _027E6364
	ldr r0, [r0, #4]
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl WMSP_ResumeMaMP
_027E6364:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E636C: .word _027F8878
	arm_func_end WMSP_KickNextMP_Resume
