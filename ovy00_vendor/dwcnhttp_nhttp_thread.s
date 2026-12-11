	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_thread.inc"

	.text

	arm_local_func_start saveBuf
saveBuf: ; 0x022F2C60
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r5, [sp, #0x28]
	mov sl, r0
	mov sb, r1
	mov r8, r2
	mov r7, r3
	cmp r5, #0
	ble _022F2D08
	ldr r4, _022F2D10 ; =g_commBuf
	mov fp, #0
_022F2C88:
	ldr r0, [sl, #4]
	cmp r0, #0
	mvnne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r8]
	mov r1, r7
	rsb r6, r0, #0x400
	cmp r5, r6
	movle r6, r5
	mov r2, r6
	add r0, r4, r0
	bl NHTTPi_memcpy
	ldr r0, [r8]
	add r7, r7, r6
	add r0, r0, r6
	str r0, [r8]
	cmp r0, #0x400
	sub r5, r5, r6
	bne _022F2D00
	mov r0, sl
	mov r1, sb
	mov r2, r4
	mov r3, #0x400
	str fp, [sp]
	bl NHTTPi_SocSend
	cmp r0, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r8]
	sub r0, r1, r0
	str r0, [r8]
_022F2D00:
	cmp r5, #0
	bgt _022F2C88
_022F2D08:
	ldr r0, [sp, #0x28]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F2D10: .word g_commBuf
	arm_func_end saveBuf

	arm_local_func_start skipLineBuf
skipLineBuf: ; 0x022F2D14
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #8
	mov r8, #0
	mov sl, r0
	mov sb, r1
	mov r7, r8
	strb r8, [sp, #4]
	strb r8, [sp, #5]
	mov r6, r8
	mov r5, #1
	add r4, sp, #4
	b _022F2D70
_022F2D44:
	mov r0, sl
	mov r1, sb
	mov r3, r5
	add r2, r4, r2
	str r6, [sp]
	bl NHTTPi_SocRecv
	cmp r0, #0
	addle sp, sp, #8
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add r8, r8, r0
	add r7, r7, #1
_022F2D70:
	and r2, r7, #1
	ldrsb r0, [r4, r2]
	cmp r0, #0xd
	bne _022F2D44
	sub r0, r7, #1
	and r0, r0, #1
	ldrsb r0, [r4, r0]
	cmp r0, #0xa
	bne _022F2D44
	mov r0, r8
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end skipLineBuf

	arm_local_func_start freeSslConnection
freeSslConnection: ; 0x022F2DA0
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x800]
	cmp r0, #0
	beq _022F2DC4
	ldr r1, _022F2DD8 ; =NHTTPi_free
	ldr r1, [r1]
	blx r1
_022F2DC4:
	ldr r1, _022F2DD8 ; =NHTTPi_free
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F2DD8: .word NHTTPi_free
	arm_func_end freeSslConnection

	arm_local_func_start putSocketToCloseQue
putSocketToCloseQue: ; 0x022F2DDC
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _022F2E70 ; =sdClosingQue_Wp
	mov r6, r0
	ldmia r2, {r0, r2}
	add r0, r0, #1
	and r4, r0, #7
	mov r5, r1
	cmp r4, r2
	bne _022F2E38
	ldr r1, _022F2E74 ; =sdClosingQue
	mov r0, #0
	ldr r1, [r1, r2, lsl #3]
	bl NHTTPi_SocCloseWait
	ldr r0, _022F2E70 ; =sdClosingQue_Wp
	ldr r1, _022F2E78 ; =sdClosingQue + 0x4
	ldr r0, [r0, #4]
	ldr r0, [r1, r0, lsl #3]
	bl freeSslConnection
	ldr r0, _022F2E70 ; =sdClosingQue_Wp
	ldr r1, [r0, #4]
	add r1, r1, #1
	and r1, r1, #7
	str r1, [r0, #4]
_022F2E38:
	ldr r0, [r5]
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, _022F2E70 ; =sdClosingQue_Wp
	ldr r1, _022F2E74 ; =sdClosingQue
	ldr ip, [r0]
	ldr r2, _022F2E78 ; =sdClosingQue + 0x4
	str r6, [r1, ip, lsl #3]
	ldr r3, [r5]
	mov r1, #0
	str r3, [r2, ip, lsl #3]
	str r1, [r5]
	str r4, [r0]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F2E70: .word sdClosingQue_Wp
_022F2E74: .word sdClosingQue
_022F2E78: .word sdClosingQue + 0x4
	arm_func_end putSocketToCloseQue

	arm_local_func_start clearCloseQue
clearCloseQue: ; 0x022F2E7C
	stmdb sp!, {r4, r5, r6, lr}
	ldr r6, _022F2ED4 ; =sdClosingQue_Wp
	ldmia r6, {r0, r1}
	cmp r0, r1
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r4, _022F2ED8 ; =sdClosingQue
	mov r5, #0
_022F2E98:
	ldr r1, [r4, r1, lsl #3]
	mov r0, r5
	bl NHTTPi_SocCloseWait
	ldr r0, [r6, #4]
	add r0, r4, r0, lsl #3
	ldr r0, [r0, #4]
	bl freeSslConnection
	ldr r0, [r6, #4]
	add r0, r0, #1
	and r1, r0, #7
	str r1, [r6, #4]
	ldr r0, [r6]
	cmp r0, r1
	bne _022F2E98
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F2ED4: .word sdClosingQue_Wp
_022F2ED8: .word sdClosingQue
	arm_func_end clearCloseQue

	arm_func_start NHTTPi_CommThreadProc
NHTTPi_CommThreadProc: ; 0x022F2EDC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x4c
	ldr r2, _022F3DFC ; =sdClosingQue_Wp
	mov r0, #0
	str r0, [sp, #0x3c]
	str r0, [r2]
	ldr r1, _022F3E00 ; =NHTTPi_isThreadEnd
	mvn r6, #0
	str r0, [r2, #4]
	ldr r1, [r1]
	str r0, [sp, #0x10]
	str r6, [sp, #0x18]
	str r6, [sp, #0x14]
	str r0, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	bne _022F41AC
_022F2F20:
	bl NHTTPi_lockReqList
	bl NHTTPi_getReqFromReqQueue
	cmp r0, #0
	mvneq r4, #0
	beq _022F2F44
	ldr r4, [r0, #8]
	ldr r8, [r0, #0xc]
	ldr r1, _022F3E04 ; =NHTTPi_reqCurrent
	str r0, [r1]
_022F2F44:
	bl NHTTPi_unlockReqList
	cmp r4, #0
	bge _022F2F58
	bl NHTTPi_idleCommThread
	b _022F419C
_022F2F58:
	ldr r0, [r8, #4]
	ldr sb, [r8, #0x30]
	cmp r0, #0
	bne _022F40CC
	mov r0, r8
	bl NHTTPi_resolveHostname
	str r0, [sp, #0x1c]
	cmp r0, #0
	moveq r0, #4
	streq r0, [sp, #4]
	beq _022F40CC
	mov r1, r0
	ldr r0, [sp, #0x18]
	mov r2, #0
	cmp r1, r0
	ldreq r1, [r8, #0x28]
	ldreq r0, [sp, #0x14]
	add r5, sp, #0x38
	cmpeq r1, r0
	ldreq r1, [r8, #8]
	ldreq r0, [sp, #0xc]
	add r4, sp, #0x40
	cmpeq r1, r0
	ldr r0, [r8, #0x28]
	moveq r2, #1
	str r0, [sp, #0x14]
	ldr r0, [r8, #8]
	str r0, [sp, #0xc]
	ldr r0, [sp, #0x1c]
	str r0, [sp, #0x18]
	ldr r0, [sp, #8]
	and r0, r0, r2
	str r0, [sp, #8]
	mvn r0, #0
	str r0, [sp, #0x20]
_022F2FE4:
	mov r0, #0
	cmp r6, #0
	str r0, [sp, #4]
	blt _022F3034
	mov r0, #9
	strh r0, [sp, #0x2c]
	ldr r2, _022F3E08 ; =0x0000CC8D
	add r0, sp, #0x28
	mov r1, #1
	mov r3, #0
	str r6, [sp, #0x28]
	bl SOC_Poll
	cmp r0, #0
	movle r0, #0
	strle r0, [sp, #8]
	ble _022F3034
	ldrsh r0, [sp, #0x2e]
	tst r0, #0xe0
	movne r0, #0
	strne r0, [sp, #8]
_022F3034:
	ldr r0, [sp, #8]
	cmp r0, #0
	bne _022F30FC
	cmp r6, #0
	blt _022F307C
	mov r0, r8
	mov r1, r6
	bl NHTTPi_SocClose
	cmp r0, #0
	movlt r0, #0xa
	strlt r0, [sp, #4]
	mov r0, r6
	add r1, sp, #0x3c
	bl putSocketToCloseQue
	ldr r0, [sp, #4]
	ldr r6, [sp, #0x20]
	cmp r0, #0
	bne _022F40CC
_022F307C:
	mov r0, r8
	bl NHTTPi_SocOpen
	movs r6, r0
	movmi r0, #3
	strmi r0, [sp, #4]
	bmi _022F40CC
	ldr r0, [r8, #8]
	cmp r0, #0
	beq _022F30B0
	ldr r0, [r8, #0x20]
	str r0, [sp, #0x3c]
	mov r0, #0
	str r0, [r8, #0x20]
_022F30B0:
	bl NHTTPi_lockReqList
	ldr r0, _022F3E04 ; =NHTTPi_reqCurrent
	ldr r0, [r0]
	str r6, [r0, #0x10]
	bl NHTTPi_unlockReqList
	ldr r0, [r8, #4]
	cmp r0, #0
	bne _022F40CC
	ldr r2, [sp, #0x1c]
	ldr r3, [r8, #0x28]
	mov r0, r8
	mov r1, r6
	bl NHTTPi_SocConnect
	cmp r0, #0
	movge r0, #1
	strge r0, [sp, #8]
	movlt r0, #0
	strlt r0, [sp, #8]
	b _022F3130
_022F30FC:
	ldr r0, [r8, #8]
	cmp r0, #0
	beq _022F3118
	ldr r0, [r8, #0x20]
	bl freeSslConnection
	mov r0, #0
	str r0, [r8, #0x20]
_022F3118:
	bl NHTTPi_SetSSLseed
	bl NHTTPi_lockReqList
	ldr r0, _022F3E04 ; =NHTTPi_reqCurrent
	ldr r0, [r0]
	str r6, [r0, #0x10]
	bl NHTTPi_unlockReqList
_022F3130:
	ldr r0, [r8, #4]
	cmp r0, #0
	bne _022F40CC
	ldr r0, [sp, #8]
	cmp r0, #0
	moveq r0, #5
	streq r0, [sp, #4]
	beq _022F40CC
	mov r0, #0
	str r0, [sp, #0x38]
	str r0, [sp, #8]
	ldr r0, [r8, #0x24]
	bl NHTTPi_strlen
	mov r7, r0
	mov r0, #0xa
	str r0, [sp, #4]
	ldr r0, [r8, #0x40]
	cmp r0, #0
	beq _022F3190
	cmp r0, #1
	beq _022F31BC
	cmp r0, #2
	beq _022F31E8
	b _022F3210
_022F3190:
	mov r0, #4
	str r0, [sp]
	ldr r3, _022F3E0C ; =ov00_0231A630
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	b _022F3210
_022F31BC:
	mov r0, #5
	str r0, [sp]
	ldr r3, _022F3E10 ; =ov00_0231A638
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	b _022F3210
_022F31E8:
	mov r0, #5
	str r0, [sp]
	ldr r3, _022F3E14 ; =ov00_0231A640
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F3210:
	ldr sl, [r8, #0x10]
	cmp r7, sl
	ble _022F3250
	subs r0, r7, sl
	beq _022F3278
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	ldr r3, [r8, #0x24]
	add r3, r3, sl
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	b _022F3278
_022F3250:
	mov r0, #1
	str r0, [sp]
	ldr r3, _022F3E18 ; =ov00_0231A648
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F3278:
	mov r0, #0xb
	str r0, [sp]
	ldr r3, _022F3E1C ; =ov00_0231A64C
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r8, #8]
	ldr r3, _022F3E20 ; =ov00_0231A658
	cmp r0, #0
	movne r0, #8
	moveq r0, #7
	str r0, [sp, #0x34]
	mov r0, #6
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r7, [sp, #0x34]
	ldr r0, [r8, #0xc]
	subs r0, r0, r7
	beq _022F3314
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	ldr r3, [r8, #0x24]
	add r3, r3, r7
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F3314:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	add r0, r8, #0x34
	bl NHTTPi_getHdrFromList
	movs r7, r0
	beq _022F3424
_022F334C:
	ldr r0, [r7, #8]
	bl NHTTPi_strlen
	cmp r0, #0
	beq _022F3380
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	ldr r3, [r7, #8]
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F3380:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E28 ; =ov00_0231A664
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r7, #0xc]
	bl NHTTPi_strlen
	cmp r0, #0
	beq _022F33DC
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	ldr r3, [r7, #0xc]
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F33DC:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r1, _022F3E2C ; =NHTTPi_free
	mov r0, r7
	ldr r1, [r1]
	blx r1
	add r0, r8, #0x34
	bl NHTTPi_getHdrFromList
	movs r7, r0
	bne _022F334C
_022F3424:
	ldr r0, [r8, #0x40]
	cmp r0, #1
	bne _022F3644
	ldr sl, [r8, #0x38]
	mov r7, #0
	mov r0, r7
	str r0, [sp, #0x10]
	cmp sl, #0
	mov r1, sl
	beq _022F3474
_022F344C:
	ldr r0, [r1, #0x14]
	cmp r0, #0
	movne r0, #1
	strne r0, [sp, #0x10]
	bne _022F3474
	ldr r0, [sl]
	cmp r1, r0
	ldrne r1, [r1, #4]
	cmpne r1, #0
	bne _022F344C
_022F3474:
	ldr r0, [sp, #0x10]
	cmp r0, #0
	beq _022F3550
	cmp sl, #0
	beq _022F34D0
_022F3488:
	ldr r0, [sl, #8]
	add r7, r7, #0x16
	bl NHTTPi_strlen
	add r0, r0, #0x29
	add r7, r7, r0
	ldr r0, [sl, #0x14]
	ldr r1, [sl, #0x10]
	cmp r0, #0
	ldr r0, [r8, #0x38]
	addne r7, r7, #0x4b
	ldr r0, [r0]
	add r2, r7, #2
	cmp sl, r0
	ldrne sl, [sl, #4]
	add r1, r2, r1
	add r7, r1, #2
	cmpne sl, #0
	bne _022F3488
_022F34D0:
	mov r0, #0x2c
	str r0, [sp]
	ldr r3, _022F3E30 ; =ov00_0231A668
	mov r0, r8
	mov r1, r6
	mov r2, r5
	add r7, r7, #0x18
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	mov r0, #0x12
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	add r3, r8, #0x46
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	b _022F35B8
_022F3550:
	cmp sl, #0
	beq _022F3590
_022F3558:
	ldr r0, [sl, #8]
	bl NHTTPi_getUrlEncodedSize
	add r0, r7, r0
	add r7, r0, #1
	ldr r0, [sl, #0xc]
	bl NHTTPi_getUrlEncodedSize
	add r7, r7, r0
	ldr r0, [r8, #0x38]
	ldr r0, [r0]
	cmp sl, r0
	ldrne sl, [sl, #4]
	addne r7, r7, #1
	cmpne sl, #0
	bne _022F3558
_022F3590:
	mov r0, #0x31
	str r0, [sp]
	ldr r3, _022F3E34 ; =ov00_0231A698
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F35B8:
	mov r0, #0x10
	str r0, [sp]
	ldr r3, _022F3E38 ; =ov00_0231A6CC
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	mov r1, r7
	mov r0, r4
	bl NHTTPi_intToStr
	str r0, [sp, #0x34]
	cmp r0, #0
	beq _022F361C
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F361C:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F3644:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r8, #0x40]
	cmp r0, #1
	bne _022F39C4
	ldr r0, [sp, #0x10]
	cmp r0, #0
	beq _022F3884
	ldr r7, [r8, #0x38]
	cmp r7, #0
	beq _022F3830
_022F3690:
	mov r0, #0x14
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	add r3, r8, #0x44
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	mov r0, #0x26
	str r0, [sp]
	ldr r3, _022F3E3C ; =strPostDispos
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r7, #8]
	bl NHTTPi_strlen
	cmp r0, #0
	beq _022F373C
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	ldr r3, [r7, #8]
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F373C:
	mov r0, #3
	str r0, [sp]
	ldr r3, _022F3E40 ; =ov00_0231A6E0
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r7, #0x14]
	cmp r0, #0
	beq _022F3798
	mov r0, #0x4b
	str r0, [sp]
	ldr r3, _022F3E44 ; =strPostTypeBin
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F3798:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r7, #0x10]
	cmp r0, #0
	beq _022F37F0
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	ldr r3, [r7, #0xc]
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F37F0:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r8, #0x38]
	ldr r0, [r0]
	cmp r7, r0
	ldrne r7, [r7, #4]
	cmpne r7, #0
	bne _022F3690
_022F3830:
	mov r0, #0x14
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	add r3, r8, #0x44
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	mov r0, #4
	str r0, [sp]
	ldr r3, _022F3E48 ; =ov00_0231A6E4
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	b _022F39C4
_022F3884:
	ldr sl, [r8, #0x38]
	cmp sl, #0
	beq _022F39C4
_022F3890:
	ldr r1, [sl, #8]
	mov r7, #0
	ldrsb r0, [r1]
	cmp r0, #0
	beq _022F38F4
_022F38A4:
	ldrsb r1, [r1, r7]
	mov r0, r4
	bl NHTTPi_encodeUrlChar
	str r0, [sp, #0x34]
	cmp r0, #0
	beq _022F38E0
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F38E0:
	add r7, r7, #1
	ldr r1, [sl, #8]
	ldrsb r0, [r1, r7]
	cmp r0, #0
	bne _022F38A4
_022F38F4:
	mov r0, #1
	str r0, [sp]
	ldr r3, _022F3E4C ; =ov00_0231A6EC
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r1, [sl, #0xc]
	mov r7, #0
	ldrsb r0, [r1]
	cmp r0, #0
	beq _022F3980
_022F3930:
	ldrsb r1, [r1, r7]
	mov r0, r4
	bl NHTTPi_encodeUrlChar
	str r0, [sp, #0x34]
	cmp r0, #0
	beq _022F396C
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F396C:
	add r7, r7, #1
	ldr r1, [sl, #0xc]
	ldrsb r0, [r1, r7]
	cmp r0, #0
	bne _022F3930
_022F3980:
	ldr r0, [r8, #0x38]
	ldr r0, [r0]
	cmp sl, r0
	beq _022F39C4
	mov r0, #1
	str r0, [sp]
	ldr r3, _022F3E50 ; =ov00_0231A6F0
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl saveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr sl, [sl, #4]
	cmp sl, #0
	bne _022F3890
_022F39C4:
	ldr r3, [sp, #0x38]
	cmp r3, #0
	ble _022F39F4
	mov r0, #0
	str r0, [sp]
	ldr r2, _022F3E54 ; =g_commBuf
	mov r0, r8
	mov r1, r6
	bl NHTTPi_SocSend
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F39F4:
	mov r0, #0
	str r0, [sb]
	strb r0, [sp, #0x40]
	strb r0, [sp, #0x41]
	mov r1, #7
	strb r0, [sp, #0x42]
	strb r0, [sp, #0x43]
	ldr r5, [sb, #0x1c]
	str r1, [sp, #4]
	str r0, [sp, #0x38]
	add sl, sb, #0x20
	add r4, sp, #0x40
_022F3A24:
	ldr r1, [r8, #4]
	cmp r1, #0
	bne _022F40CC
	cmp r0, #0x400
	bge _022F3A6C
	add r2, sl, r0
	mov r0, #0
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r3, #1
	bl NHTTPi_SocRecv
	ldr r3, [sp, #0x38]
	add r1, sb, r3
	ldrsb r2, [r1, #0x20]
	and r1, r3, #3
	strb r2, [r4, r1]
	b _022F3B00
_022F3A6C:
	ldr r1, _022F3E58 ; =0x000001FF
	ands r7, r0, r1
	bne _022F3ACC
	cmp r5, #0
	mov r0, #0x204
	mov r1, #4
	beq _022F3AA0
	ldr r2, _022F3E5C ; =NHTTPi_alloc
	ldr r2, [r2]
	blx r2
	str r0, [r5]
	mov r5, r0
	b _022F3AB4
_022F3AA0:
	ldr r2, _022F3E5C ; =NHTTPi_alloc
	ldr r2, [r2]
	blx r2
	mov r5, r0
	str r5, [sb, #0x1c]
_022F3AB4:
	cmp r5, #0
	moveq r0, #1
	streq r0, [sp, #4]
	beq _022F40CC
	mov r0, #0
	str r0, [r5]
_022F3ACC:
	mov r0, #0
	add r2, r5, #4
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	add r2, r2, r7
	mov r3, #1
	bl NHTTPi_SocRecv
	add r1, r5, r7
	ldrsb r2, [r1, #4]
	ldr r1, [sp, #0x38]
	and r1, r1, #3
	strb r2, [r4, r1]
_022F3B00:
	cmp r0, #0
	movle r0, #0xa
	strle r0, [sp, #4]
	ble _022F40CC
	ldr r1, [sp, #0x38]
	add r0, r1, r0
	str r0, [sp, #0x38]
	sub r1, r0, #4
	and r1, r1, #3
	ldrsb r1, [r4, r1]
	cmp r1, #0xd
	bne _022F3A24
	sub r1, r0, #3
	and r1, r1, #3
	ldrsb r1, [r4, r1]
	cmp r1, #0xa
	bne _022F3A24
	sub r1, r0, #2
	and r1, r1, #3
	ldrsb r1, [r4, r1]
	cmp r1, #0xd
	bne _022F3A24
	sub r1, r0, #1
	and r1, r1, #3
	ldrsb r1, [r4, r1]
	cmp r1, #0xa
	bne _022F3A24
	str r0, [sb]
	ldr r0, [sb]
	cmp r0, #0
	beq _022F40CC
	ldr r1, _022F3E54 ; =g_commBuf
	mov r0, sb
	mov r2, #0
	mov r3, #0xe
	bl NHTTPi_loadFromHdrRecvBuf
	cmp r0, #0
	beq _022F40CC
	ldr r0, _022F3E54 ; =g_commBuf
	ldr r1, _022F3E60 ; =ov00_0231A6F4
	mov r2, #5
	bl NHTTPi_strnicmp
	cmp r0, #0
	ldreq r0, _022F3E54 ; =g_commBuf
	ldreqsb r0, [r0, #8]
	cmpeq r0, #0x20
	bne _022F40CC
	ldr r0, _022F3E64 ; =g_commBuf + 0x9
	mov r1, #3
	bl NHTTPi_strToInt
	cmp r0, #0
	blt _022F40CC
	ldr r2, [sb]
	add r3, sp, #0x30
	mov r0, sb
	mov r1, #0xc
	bl NHTTPi_findNextLineHdrRecvBuf
	cmp r0, #0
	blt _022F40CC
	ldr r1, _022F3E68 ; =ov00_0231A6FC
	add r2, sp, #0x34
	mov r0, sb
	bl NHTTPi_getHeaderValue
	movs r5, r0
	moveq r0, #0
	streq r0, [sp, #4]
	beq _022F40CC
	cmp r5, #0x400
	bgt _022F40CC
	cmp r5, #0
	ble _022F3C54
	ldr r2, [sp, #0x34]
	ldr r1, _022F3E54 ; =g_commBuf
	mov r0, sb
	mov r3, r5
	bl NHTTPi_loadFromHdrRecvBuf
	cmp r0, #0
	beq _022F40CC
	ldr r0, _022F3E54 ; =g_commBuf
	mov r1, r5
	bl NHTTPi_strToInt
	movs r5, r0
	bmi _022F40CC
	str r5, [r8, #0x14]
	b _022F3C5C
_022F3C54:
	mvn r0, #0
	str r0, [r8, #0x14]
_022F3C5C:
	ldr r1, _022F3E6C ; =ov00_0231A70C
	add r2, sp, #0x34
	mov r0, sb
	bl NHTTPi_getHeaderValue
	str r0, [sp, #8]
	cmp r0, #0
	beq _022F40CC
	bge _022F3CBC
	ldr r0, _022F3E54 ; =g_commBuf
	mov r2, #0
	ldrsb r1, [r0, #5]
	ldrsb r3, [r0, #7]
	add r0, sp, #0x24
	strb r1, [sp, #0x24]
	mov r1, #2
	strb r3, [sp, #0x25]
	strb r2, [sp, #0x26]
	bl NHTTPi_strToInt
	cmp r0, #0xb
	movge r0, #1
	strge r0, [sp, #8]
	movlt r0, #0
	strlt r0, [sp, #8]
	b _022F3CFC
_022F3CBC:
	cmp r0, #0x400
	mov r0, #0
	strgt r0, [sp, #8]
	bgt _022F3CFC
	ldr r1, [sp, #0x34]
	ldr r2, [sp, #8]
	str r0, [sp]
	ldr r3, _022F3E70 ; =ov00_0231A718
	mov r0, sb
	add r2, r1, r2
	bl NHTTPi_compareTokenN_HdrRecvBuf
	cmp r0, #0
	moveq r0, #1
	streq r0, [sp, #8]
	movne r0, #0
	strne r0, [sp, #8]
_022F3CFC:
	ldr r1, _022F3E74 ; =ov00_0231A724
	add r2, sp, #0x34
	mov r0, sb
	bl NHTTPi_getHeaderValue
	cmp r0, #0
	beq _022F40CC
	cmp r0, #0x400
	movgt r1, #0
	bgt _022F3D58
	cmp r0, #0
	ble _022F3D54
	ldr r1, [sp, #0x34]
	ldr r3, _022F3E78 ; =ov00_0231A738
	add r2, r1, r0
	mov r0, #0x3b
	str r0, [sp]
	mov r0, sb
	bl NHTTPi_compareTokenN_HdrRecvBuf
	cmp r0, #0
	moveq r1, #1
	movne r1, #0
	b _022F3D58
_022F3D54:
	mov r1, #0
_022F3D58:
	ldr r0, [r8, #0x40]
	cmp r0, #2
	beq _022F40CC
	cmp r5, #0
	blt _022F3E7C
	mov r4, #0
	b _022F3DA8
_022F3D74:
	str r4, [sp]
	ldr r2, [sb, #4]
	mov r0, r8
	mov r1, r6
	mov r3, r5
	bl NHTTPi_RecvBufN
	cmp r0, #0
	blt _022F40CC
	beq _022F3DC4
	ldr r1, [sb, #4]
	sub r5, r5, r0
	add r0, r1, r0
	str r0, [sb, #4]
_022F3DA8:
	cmp r5, #0
	ble _022F3DC4
	ldr r1, [sb, #4]
	mov r0, sb
	bl NHTTPi_isRecvBufFull
	cmp r0, #0
	beq _022F3D74
_022F3DC4:
	cmp r5, #0
	beq _022F3DF0
	ldr r1, [sb, #4]
	mov r0, sb
	bl NHTTPi_isRecvBufFull
	cmp r0, #0
	movne r0, #6
	strne r0, [sp, #4]
	moveq r0, #0xa
	streq r0, [sp, #4]
	b _022F40CC
_022F3DF0:
	mov r0, #0
	str r0, [sp, #4]
	b _022F40CC
	.align 2, 0
_022F3DFC: .word sdClosingQue_Wp
_022F3E00: .word NHTTPi_isThreadEnd
_022F3E04: .word NHTTPi_reqCurrent
_022F3E08: .word 0x0000CC8D
_022F3E0C: .word ov00_0231A630
_022F3E10: .word ov00_0231A638
_022F3E14: .word ov00_0231A640
_022F3E18: .word ov00_0231A648
_022F3E1C: .word ov00_0231A64C
_022F3E20: .word ov00_0231A658
_022F3E24: .word ov00_0231A660
_022F3E28: .word ov00_0231A664
_022F3E2C: .word NHTTPi_free
_022F3E30: .word ov00_0231A668
_022F3E34: .word ov00_0231A698
_022F3E38: .word ov00_0231A6CC
_022F3E3C: .word strPostDispos
_022F3E40: .word ov00_0231A6E0
_022F3E44: .word strPostTypeBin
_022F3E48: .word ov00_0231A6E4
_022F3E4C: .word ov00_0231A6EC
_022F3E50: .word ov00_0231A6F0
_022F3E54: .word g_commBuf
_022F3E58: .word 0x000001FF
_022F3E5C: .word NHTTPi_alloc
_022F3E60: .word ov00_0231A6F4
_022F3E64: .word g_commBuf + 0x9
_022F3E68: .word ov00_0231A6FC
_022F3E6C: .word ov00_0231A70C
_022F3E70: .word ov00_0231A718
_022F3E74: .word ov00_0231A724
_022F3E78: .word ov00_0231A738
_022F3E7C:
	mov r0, #0xa
	cmp r1, #0
	str r0, [sp, #4]
	beq _022F4020
	mov r7, #0
	ldr r5, _022F3E54 ; =g_commBuf
	add r4, sp, #0x40
	mov sl, r7
_022F3E9C:
	mov r0, #0
	strb r0, [sp, #0x40]
	strb r0, [sp, #0x41]
	str r0, [sp, #0x38]
_022F3EAC:
	str r7, [sp]
	ldr r2, [sp, #0x38]
	mov r0, r8
	mov r1, r6
	mov r3, #1
	add r2, r5, r2
	bl NHTTPi_SocRecv
	cmp r0, #0
	blt _022F40CC
	ldr r1, [sp, #0x38]
	ldrsb r0, [r5, r1]
	and r2, r1, #1
	strb r0, [r4, r2]
	cmp r0, #0x3b
	beq _022F3F04
	cmp r0, #0xa
	bne _022F3F4C
	sub r2, r1, #1
	and r2, r2, #1
	ldrsb r2, [r4, r2]
	cmp r2, #0xd
	bne _022F3F4C
_022F3F04:
	cmp r0, #0xa
	subeq r0, r1, #1
	streq r0, [sp, #0x34]
	beq _022F3F2C
	str r1, [sp, #0x34]
	mov r0, r8
	mov r1, r6
	bl skipLineBuf
	cmp r0, #0
	ble _022F40CC
_022F3F2C:
	ldr r1, [sp, #0x34]
	cmp r1, #0
	beq _022F40CC
	mov r0, r5
	bl NHTTPi_strToHex
	movs fp, r0
	bmi _022F40CC
	b _022F3F60
_022F3F4C:
	ldr r0, [sp, #0x38]
	add r0, r0, #1
	str r0, [sp, #0x38]
	cmp r0, #0x400
	blt _022F3EAC
_022F3F60:
	ldr r0, [sp, #0x38]
	cmp r0, #0x400
	moveq r0, #7
	streq r0, [sp, #4]
	beq _022F40CC
	cmp fp, #0
	ble _022F4008
	ble _022F3E9C
_022F3F80:
	str sl, [sp]
	mov r0, r8
	mov r1, r6
	ldr r2, [sb, #4]
	mov r3, fp
	bl NHTTPi_RecvBufN
	cmp r0, #0
	ble _022F40CC
	ldr r1, [sb, #4]
	subs fp, fp, r0
	add r0, r1, r0
	str r0, [sb, #4]
	bne _022F3FFC
	mov r0, #0
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	mov r3, #1
	bl NHTTPi_SocRecv
	cmp r0, #0
	ble _022F40CC
	mov r0, #0
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	mov r3, #1
	bl NHTTPi_SocRecv
	cmp r0, #0
	ble _022F40CC
_022F3FFC:
	cmp fp, #0
	bgt _022F3F80
	b _022F3E9C
_022F4008:
	mov r0, r8
	mov r1, r6
	bl skipLineBuf
	mov r0, #0
	str r0, [sp, #4]
	b _022F40CC
_022F4020:
	ldr r1, [sb, #4]
	mov r0, sb
	bl NHTTPi_isRecvBufFull
	cmp r0, #0
	bne _022F40CC
	mov r5, #0
	ldr r4, _022F3E54 ; =g_commBuf
	mov sl, #1
	mov r7, r5
_022F4044:
	mov r0, r8
	mov r1, r6
	ldr r2, [sb, #4]
	mov r3, r7
	bl NHTTPi_RecvBuf
	cmp r0, #0
	blt _022F40CC
	moveq r0, #0
	streq r0, [sp, #4]
	beq _022F40CC
	ldr r1, [sb, #4]
	add r0, r1, r0
	str r0, [sb, #4]
	mov r0, sb
	ldr r1, [sb, #4]
	bl NHTTPi_isRecvBufFull
	cmp r0, #0
	beq _022F40B8
	str r5, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r4
	mov r3, sl
	bl NHTTPi_SocRecv
	cmp r0, #0
	blt _022F40CC
	movne r0, #6
	strne r0, [sp, #4]
	bne _022F40CC
_022F40B8:
	mov r0, sb
	ldr r1, [sb, #4]
	bl NHTTPi_isRecvBufFull
	cmp r0, #0
	beq _022F4044
_022F40CC:
	bl NHTTPi_lockReqList
	ldr r0, _022F3E04 ; =NHTTPi_reqCurrent
	ldr r1, _022F3E2C ; =NHTTPi_free
	ldr r0, [r0]
	ldr r1, [r1]
	blx r1
	ldr r0, _022F3E04 ; =NHTTPi_reqCurrent
	mov r1, #0
	str r1, [r0]
	bl NHTTPi_unlockReqList
	ldr r0, [r8, #4]
	cmp r0, #0
	movne r0, #8
	strne r0, [sp, #4]
	cmp r6, #0
	blt _022F4154
	ldr r0, [sp, #8]
	cmp r0, #0
	beq _022F4124
	ldr r0, [sp, #4]
	cmp r0, #0
	beq _022F4154
_022F4124:
	mov r0, r8
	mov r1, r6
	bl NHTTPi_SocClose
	cmp r0, #0
	movlt r0, #0xa
	strlt r0, [sp, #4]
	add r1, sp, #0x3c
	mov r0, r6
	bl putSocketToCloseQue
	mov r0, #0
	mvn r6, #0
	str r0, [sp, #8]
_022F4154:
	ldr r0, [sp, #4]
	cmp r0, #0
	moveq r0, #1
	streq r0, [sb, #8]
	beq _022F417C
	mov r0, #0
	str r0, [sb, #8]
	ldr r1, _022F41D8 ; =NHTTPi_error
	ldr r0, [sp, #4]
	str r0, [r1]
_022F417C:
	ldr r4, [r8, #0x2c]
	mov r0, r8
	ldr r5, [r8, #0x3c]
	bl NHTTPi_destroyRequestObject
	ldr r0, [sp, #4]
	mov r1, sb
	mov r2, r4
	blx r5
_022F419C:
	ldr r0, _022F3E00 ; =NHTTPi_isThreadEnd
	ldr r0, [r0]
	cmp r0, #0
	beq _022F2F20
_022F41AC:
	cmp r6, #0
	blt _022F41CC
	mov r0, r8
	mov r1, r6
	bl NHTTPi_SocClose
	add r1, sp, #0x3c
	mov r0, r6
	bl putSocketToCloseQue
_022F41CC:
	bl clearCloseQue
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F41D8: .word NHTTPi_error
	arm_func_end NHTTPi_CommThreadProc

	.rodata
strPostDispos:
	.byte 0x43, 0x6f, 0x6e, 0x74, 0x65, 0x6e, 0x74, 0x2d, 0x44, 0x69, 0x73, 0x70, 0x6f, 0x73, 0x69, 0x74
	.byte 0x69, 0x6f, 0x6e, 0x3a, 0x20, 0x66, 0x6f, 0x72, 0x6d, 0x2d, 0x64, 0x61, 0x74, 0x61, 0x3b, 0x20
	.byte 0x6e, 0x61, 0x6d, 0x65, 0x3d, 0x22, 0x00, 0x00
strPostTypeBin:
	.byte 0x43, 0x6f, 0x6e, 0x74, 0x65, 0x6e, 0x74, 0x2d, 0x54, 0x79, 0x70, 0x65, 0x3a, 0x20, 0x61, 0x70
	.byte 0x70, 0x6c, 0x69, 0x63, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2f, 0x6f, 0x63, 0x74, 0x65, 0x74, 0x2d
	.byte 0x73, 0x74, 0x72, 0x65, 0x61, 0x6d, 0x0d, 0x0a, 0x43, 0x6f, 0x6e, 0x74, 0x65, 0x6e, 0x74, 0x2d
	.byte 0x54, 0x72, 0x61, 0x6e, 0x73, 0x66, 0x65, 0x72, 0x2d, 0x45, 0x6e, 0x63, 0x6f, 0x64, 0x69, 0x6e
	.byte 0x67, 0x3a, 0x20, 0x62, 0x69, 0x6e, 0x61, 0x72, 0x79, 0x0d, 0x0a, 0x00

	.data
ov00_0231A630:
	.byte 0x47, 0x45, 0x54, 0x20, 0x00, 0x00, 0x00, 0x00
ov00_0231A638:
	.byte 0x50, 0x4f, 0x53, 0x54, 0x20, 0x00, 0x00, 0x00
ov00_0231A640:
	.byte 0x48, 0x45, 0x41, 0x44, 0x20, 0x00, 0x00, 0x00
ov00_0231A648:
	.byte 0x2f, 0x00, 0x00, 0x00
ov00_0231A64C:
	.byte 0x20, 0x48, 0x54, 0x54, 0x50, 0x2f, 0x31, 0x2e, 0x31, 0x0d, 0x0a, 0x00
ov00_0231A658:
	.byte 0x48, 0x6f, 0x73, 0x74, 0x3a, 0x20, 0x00, 0x00
ov00_0231A660:
	.byte 0x0d, 0x0a, 0x00, 0x00
ov00_0231A664:
	.byte 0x3a, 0x20, 0x00, 0x00
ov00_0231A668:
	.byte 0x43, 0x6f, 0x6e, 0x74, 0x65, 0x6e, 0x74, 0x2d, 0x54, 0x79, 0x70, 0x65, 0x3a, 0x20, 0x6d, 0x75
	.byte 0x6c, 0x74, 0x69, 0x70, 0x61, 0x72, 0x74, 0x2f, 0x66, 0x6f, 0x72, 0x6d, 0x2d, 0x64, 0x61, 0x74
	.byte 0x61, 0x3b, 0x20, 0x62, 0x6f, 0x75, 0x6e, 0x64, 0x61, 0x72, 0x79, 0x3d, 0x00, 0x00, 0x00, 0x00
ov00_0231A698:
	.byte 0x43, 0x6f, 0x6e, 0x74, 0x65, 0x6e, 0x74, 0x2d, 0x54, 0x79, 0x70, 0x65, 0x3a, 0x20, 0x61, 0x70
	.byte 0x70, 0x6c, 0x69, 0x63, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2f, 0x78, 0x2d, 0x77, 0x77, 0x77, 0x2d
	.byte 0x66, 0x6f, 0x72, 0x6d, 0x2d, 0x75, 0x72, 0x6c, 0x65, 0x6e, 0x63, 0x6f, 0x64, 0x65, 0x64, 0x0d
	.byte 0x0a, 0x00, 0x00, 0x00
ov00_0231A6CC:
	.byte 0x43, 0x6f, 0x6e, 0x74, 0x65, 0x6e, 0x74, 0x2d, 0x4c, 0x65, 0x6e, 0x67, 0x74, 0x68, 0x3a, 0x20
	.byte 0x00, 0x00, 0x00, 0x00
ov00_0231A6E0:
	.byte 0x22, 0x0d, 0x0a, 0x00
ov00_0231A6E4:
	.byte 0x2d, 0x2d, 0x0d, 0x0a, 0x00, 0x00, 0x00, 0x00
ov00_0231A6EC:
	.byte 0x3d, 0x00, 0x00, 0x00
ov00_0231A6F0:
	.byte 0x26, 0x00, 0x00, 0x00
ov00_0231A6F4:
	.byte 0x48, 0x54, 0x54, 0x50, 0x2f, 0x00, 0x00, 0x00
ov00_0231A6FC:
	.byte 0x43, 0x6f, 0x6e, 0x74, 0x65, 0x6e, 0x74, 0x2d, 0x4c, 0x65, 0x6e, 0x67, 0x74, 0x68, 0x00, 0x00
ov00_0231A70C:
	.byte 0x43, 0x6f, 0x6e, 0x6e, 0x65, 0x63, 0x74, 0x69, 0x6f, 0x6e, 0x00, 0x00
ov00_0231A718:
	.byte 0x4b, 0x65, 0x65, 0x70, 0x2d, 0x41, 0x6c, 0x69, 0x76, 0x65, 0x00, 0x00
ov00_0231A724:
	.byte 0x54, 0x72, 0x61, 0x6e, 0x73, 0x66, 0x65, 0x72, 0x2d, 0x45, 0x6e, 0x63, 0x6f, 0x64, 0x69, 0x6e
	.byte 0x67, 0x00, 0x00, 0x00
ov00_0231A738:
	.byte 0x63, 0x68, 0x75, 0x6e, 0x6b, 0x65, 0x64, 0x00

	.bss

sdClosingQue_Wp:
	.space 0x4
sdClosingQue_Rp:
	.space 0x4
sdClosingQue:
	.space 0x40
g_commBuf:
	.space 0x400
