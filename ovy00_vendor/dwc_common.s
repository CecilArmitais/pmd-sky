	.include "asm/macros.inc"
	.include "include/dwc_common.inc"

	.text

	arm_func_start DWC_SetCommonKeyValueString
DWC_SetCommonKeyValueString: ; 0x022E13D0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0xc
	stmia sp, {r0, r3}
	mov r4, r2
	str r1, [sp, #8]
	ldr r2, _022E1404 ; =ov00_0231A184
	mov r0, r4
	mov r1, #0x1000
	bl OS_SNPrintf
	mov r0, r4
	bl strlen
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022E1404: .word ov00_0231A184
	arm_func_end DWC_SetCommonKeyValueString

	arm_func_start DWC_AddCommonKeyValueString
DWC_AddCommonKeyValueString: ; 0x022E1408
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r2
	mov r7, r0
	mov r6, r1
	mov r4, r3
	mov r0, r5
	mov r1, #0
	bl strchr
	mov r2, r0
	mov r0, r7
	mov r1, r6
	mov r3, r4
	bl DWC_SetCommonKeyValueString
	mov r0, r5
	bl strlen
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end DWC_AddCommonKeyValueString

	arm_func_start DWC_GetCommonValueString
DWC_GetCommonValueString: ; 0x022E1448
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r4, r1
	mov r7, r0
	mov r6, r3
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r2
	mov r1, r6
	bl strchr
	movs r5, r0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022E1478:
	mov r0, r7
	bl strlen
	mov r2, r0
	mov r1, r7
	add r0, r5, #1
	bl strncmp
	cmp r0, #0
	bne _022E14B0
	mov r0, r7
	bl strlen
	add r0, r0, r5
	ldrsb r0, [r0, #1]
	cmp r6, r0
	beq _022E14E4
_022E14B0:
	mov r1, r6
	add r0, r5, #1
	bl strchr
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r1, r6
	add r0, r0, #1
	bl strchr
	movs r5, r0
	bne _022E1478
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E14E4:
	mov r1, r6
	add r0, r5, #1
	bl strchr
	movs r5, r0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r1, r6
	add r0, r5, #1
	bl strchr
	cmp r0, #0
	addne r1, r5, #1
	subne r6, r0, r1
	bne _022E1524
	add r0, r5, #1
	bl strlen
	mov r6, r0
_022E1524:
	mov r0, r4
	mov r2, r6
	add r1, r5, #1
	bl strncpy
	mov r1, #0
	mov r0, r6
	strb r1, [r4, r6]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end DWC_GetCommonValueString

	arm_func_start DWCi_GetMathRand32
DWCi_GetMathRand32: ; 0x022E1544
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _022E1650 ; =ov00_02326D88
	mov r4, r0
	ldr r0, [r1, #4]
	ldr r2, [r1]
	cmp r0, #0
	cmpeq r2, #0
	mov r0, #0
	bne _022E1608
	ldr r2, [r1, #0xc]
	ldr r3, [r1, #8]
	cmp r2, r0
	cmpeq r3, r0
	bne _022E1608
	ldr r2, [r1, #0x14]
	ldr r1, [r1, #0x10]
	cmp r2, r0
	cmpeq r1, r0
	bne _022E1608
	add r0, sp, #0
	bl OS_GetMacAddress
	bl OS_GetTick
	mov r2, r1, lsl #0x18
	ldr ip, [sp]
	ldr r3, [sp, #4]
	mov lr, ip, lsr #0x18
	orr lr, lr, r3, lsl #8
	mvn r1, #0xff000000
	and r1, lr, r1
	orr lr, r1, r0, lsl #24
	mov ip, #0
	orr r2, r2, r0, lsr #8
	and r1, ip, r3, lsr #24
	orr r2, r1, r2
	ldr r0, _022E1654 ; =ov00_02326D88
	add r1, sp, #0
	str lr, [sp]
	str r2, [sp, #4]
	ldmia r1, {r2, r3}
	stmia r0, {r2, r3}
	ldr r1, _022E1658 ; =0x6C078965
	ldr r0, _022E1650 ; =ov00_02326D88
	ldr r2, _022E165C ; =0x5D588B65
	str r1, [r0, #8]
	ldr r1, _022E1660 ; =0x00269EC3
	str r2, [r0, #0xc]
	str r1, [r0, #0x10]
	str ip, [r0, #0x14]
_022E1608:
	ldr r1, _022E1650 ; =ov00_02326D88
	ldr r2, [r1]
	ldmib r1, {r0, r3}
	umull lr, ip, r3, r2
	mla ip, r3, r0, ip
	ldr r0, [r1, #0xc]
	ldr r3, [r1, #0x10]
	mla ip, r0, r2, ip
	ldr r0, [r1, #0x14]
	adds r2, r3, lr
	adc r0, r0, ip
	str r2, [r1]
	str r0, [r1, #4]
	cmp r4, #0
	umullne r2, r1, r0, r4
	movne r0, r1
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E1650: .word ov00_02326D88
_022E1654: .word ov00_02326D88
_022E1658: .word 0x6C078965
_022E165C: .word 0x5D588B65
_022E1660: .word 0x00269EC3
	arm_func_end DWCi_GetMathRand32

	arm_func_start DWCi_WStrLen
DWCi_WStrLen: ; 0x022E1664
	ldrh r1, [r0]
	mov r2, #0
	cmp r1, #0
	beq _022E1688
_022E1674:
	add r2, r2, #1
	mov r1, r2, lsl #1
	ldrh r1, [r0, r1]
	cmp r1, #0
	bne _022E1674
_022E1688:
	mov r0, r2
	bx lr
	arm_func_end DWCi_WStrLen

