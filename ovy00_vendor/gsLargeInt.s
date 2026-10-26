	.include "asm/macros.inc"
	.include "include/gsLargeInt.inc"

	.text

	arm_func_start gsiLargeIntTimerEnter
gsiLargeIntTimerEnter: ; 0x022F6018
	stmdb sp!, {r4, lr}
	ldr r1, _022F605C ; =ov00_023288E8
	mov r4, r0
	ldr r0, [r1, r4, lsl #4]
	cmp r0, #0
	ldmneia sp!, {r4, pc}
	ldr r1, _022F6060 ; =ov00_023288E4
	ldr r0, [r1, r4, lsl #4]
	add r0, r0, #1
	str r0, [r1, r4, lsl #4]
	bl current_time_hires_gsi
	ldr r2, _022F6064 ; =ov00_023288DC
	ldr r1, _022F605C ; =ov00_023288E8
	str r0, [r2, r4, lsl #4]
	mov r0, #1
	str r0, [r1, r4, lsl #4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F605C: .word ov00_023288E8
_022F6060: .word ov00_023288E4
_022F6064: .word ov00_023288DC
	arm_func_end gsiLargeIntTimerEnter

	arm_func_start gsiLargeIntTimerExit
gsiLargeIntTimerExit: ; 0x022F6068
	stmdb sp!, {r4, lr}
	ldr r1, _022F60B0 ; =ov00_023288E8
	mov r4, r0
	ldr r0, [r1, r4, lsl #4]
	cmp r0, #1
	ldmneia sp!, {r4, pc}
	bl current_time_hires_gsi
	ldr r1, _022F60B4 ; =ov00_023288DC
	ldr r3, _022F60B8 ; =ov00_023288E0
	ldr r1, [r1, r4, lsl #4]
	ldr r2, [r3, r4, lsl #4]
	sub r0, r0, r1
	add r1, r2, r0
	ldr r0, _022F60B0 ; =ov00_023288E8
	str r1, [r3, r4, lsl #4]
	mov r1, #0
	str r1, [r0, r4, lsl #4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F60B0: .word ov00_023288E8
_022F60B4: .word ov00_023288DC
_022F60B8: .word ov00_023288E0
	arm_func_end gsiLargeIntTimerExit

	arm_func_start gsiLargeIntCompare
gsiLargeIntCompare: ; 0x022F60BC
	b _022F60C4
_022F60C0:
	sub r1, r1, #1
_022F60C4:
	add ip, r0, r1, lsl #2
	ldr ip, [ip, #-4]
	cmp ip, #0
	bne _022F60E4
	cmp r1, #0
	bne _022F60C0
	b _022F60E4
_022F60E0:
	sub r3, r3, #1
_022F60E4:
	add ip, r2, r3, lsl #2
	ldr ip, [ip, #-4]
	cmp ip, #0
	bne _022F60FC
	cmp r3, #0
	bne _022F60E0
_022F60FC:
	cmp r1, r3
	mvnlo r0, #0
	bxlo lr
	movhi r0, #1
	bxhi lr
	cmp r1, #0
	beq _022F6144
_022F6118:
	add ip, r2, r1, lsl #2
	add r3, r0, r1, lsl #2
	ldr ip, [ip, #-4]
	ldr r3, [r3, #-4]
	cmp r3, ip
	mvnlo r0, #0
	bxlo lr
	movhi r0, #1
	bxhi lr
	subs r1, r1, #1
	bne _022F6118
_022F6144:
	mov r0, #0
	bx lr
	arm_func_end gsiLargeIntCompare

	arm_func_start gsiLargeIntStripLeadingZeroes
gsiLargeIntStripLeadingZeroes: ; 0x022F614C
	b _022F615C
_022F6150:
	ldr r1, [r0]
	sub r1, r1, #1
	str r1, [r0]
_022F615C:
	ldr r1, [r0]
	cmp r1, #0
	beq _022F6174
	ldr r1, [r0, r1, lsl #2]
	cmp r1, #0
	beq _022F6150
_022F6174:
	mov r0, #1
	bx lr
	arm_func_end gsiLargeIntStripLeadingZeroes

	arm_func_start gsiLargeIntAdd
gsiLargeIntAdd: ; 0x022F617C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r6, #0
	mov sl, r0
	mov r0, #3
	mov fp, r1
	mov sb, r2
	mov r8, r3
	mov r5, r6
	mov r4, r6
	ldr r7, [sp, #0x28]
	bl gsiLargeIntTimerEnter
	ldr r0, [sp, #0x30]
	cmp r0, fp
	cmphs r0, r8
	movlo r0, #0
	ldmloia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp fp, r8
	movlo r0, fp
	movlo r1, sb
	movhs r0, r8
	movhs r8, fp
	movhs r1, sl
	cmp r0, #0
	bls _022F620C
	mov r2, #0
_022F61E0:
	ldr fp, [sl, r6, lsl #2]
	ldr r3, [sb, r6, lsl #2]
	adds fp, fp, r3
	adc r3, r2, #0
	adds r5, r5, fp
	str r5, [r7, r6, lsl #2]
	adc r5, r4, r3
	add r6, r6, #1
	cmp r6, r0
	mov r4, #0
	blo _022F61E0
_022F620C:
	mov r2, #0
	mov r0, r2
	b _022F6230
_022F6218:
	ldr r3, [r1, r6, lsl #2]
	adds r3, r5, r3
	str r3, [r7, r6, lsl #2]
	adc r5, r4, #0
	add r6, r6, #1
	mov r4, #0
_022F6230:
	cmp r4, r2
	cmpeq r5, r0
	beq _022F6244
	cmp r6, r8
	blo _022F6218
_022F6244:
	mov r0, #0
	cmp r4, r0
	cmpeq r5, r0
	beq _022F6270
	ldr r2, [sp, #0x30]
	cmp r2, r6
	ldmlsia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	str r5, [r7, r6, lsl #2]
	mov r5, r0
	mov r4, r0
	add r6, r6, #1
_022F6270:
	cmp r6, r8
	bhs _022F6298
	add r1, r1, r6, lsl #2
	add r0, r7, r6, lsl #2
	cmp r0, r1
	beq _022F6294
	sub r2, r8, r6
	mov r2, r2, lsl #2
	bl memcpy
_022F6294:
	mov r6, r8
_022F6298:
	ldr r1, [sp, #0x2c]
	mov r0, #3
	str r6, [r1]
	bl gsiLargeIntTimerExit
	mov r0, #0
	cmp r4, r0
	cmpeq r5, r0
	moveq r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gsiLargeIntAdd

	arm_func_start gsiLargeIntSub
gsiLargeIntSub: ; 0x022F62BC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov fp, r1
	mov r8, r3
	cmp fp, r8
	strlo fp, [sp]
	mov r5, #0
	mov sl, r0
	strhs r8, [sp]
	mov r0, #4
	mov sb, r2
	mov r4, r5
	ldr r7, [sp, #0x28]
	mov r6, #0
	bl gsiLargeIntTimerEnter
	ldr r0, [sp]
	cmp r0, #0
	bls _022F6338
	mov r1, r6
_022F6304:
	ldr r2, [sb, r6, lsl #2]
	ldr r0, [sl, r6, lsl #2]
	subs r2, r2, r0
	rsc r0, r1, #0
	subs r3, r2, r5
	sbc r2, r0, r4
	str r3, [r7, r6, lsl #2]
	ldr r0, [sp]
	add r6, r6, #1
	cmp r6, r0
	mov r5, r2, lsr #0x1f
	mov r4, #0
	blo _022F6304
_022F6338:
	cmp r6, r8
	bhs _022F6364
_022F6340:
	ldr r0, [sb, r6, lsl #2]
	subs r1, r0, r5
	rsc r0, r4, #0
	str r1, [r7, r6, lsl #2]
	add r6, r6, #1
	cmp r6, r8
	mov r5, r0, lsr #0x1f
	mov r4, #0
	blo _022F6340
_022F6364:
	cmp r4, #0
	cmpeq r5, #0
	beq _022F6380
	mov r0, #4
	bl gsiLargeIntTimerExit
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F6380:
	cmp r6, fp
	bhs _022F63B0
_022F6388:
	ldr r0, [sl, r6, lsl #2]
	cmp r0, #0
	beq _022F63A4
	mov r0, #4
	bl gsiLargeIntTimerExit
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F63A4:
	add r6, r6, #1
	cmp r6, fp
	blo _022F6388
_022F63B0:
	ldr r1, [sp, #0x2c]
	mov r0, #4
	str r8, [r1]
	bl gsiLargeIntTimerExit
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gsiLargeIntSub

	arm_func_start gsiLargeIntMult
gsiLargeIntMult: ; 0x022F63C8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x114
	str r0, [sp]
	ldr r0, [sp, #0x13c]
	ldr r4, [sp, #0x140]
	str r0, [sp, #0x13c]
	mov r0, #0
	str r1, [sp, #4]
	str r2, [sp, #8]
	str r3, [sp, #0xc]
	add r6, sp, #0x10
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r5, #8
_022F6404:
	stmia r6!, {r0, r1, r2, r3}
	stmia r6!, {r0, r1, r2, r3}
	subs r5, r5, #1
	bne _022F6404
	ldr r1, [sp, #0x13c]
	str r0, [r6]
	mov r0, #0
	str r0, [r1]
	bl gsiLargeIntTimerEnter
	ldr r0, [sp, #0xc]
	mov fp, #0
	cmp r0, #0
	bls _022F6534
_022F6438:
	ldr r0, [sp, #8]
	ldr r0, [r0, fp, lsl #2]
	cmp r0, #0
	beq _022F6524
	ldr r0, [sp, #4]
	mov r7, #0
	cmp r0, #0
	bls _022F6524
	add r6, sp, #0x10
	mov r3, r7
	mov r2, r7
	mov r1, r7
	mov r0, r7
	mov ip, r7
_022F6470:
	ldr r5, [sp]
	ldr r8, [sp, #8]
	ldr r5, [r5, r7, lsl #2]
	ldr r8, [r8, fp, lsl #2]
	add sl, fp, r7
	umull sb, r8, r5, r8
	cmp sl, r4
	blo _022F64A4
	mov r0, #0
	bl gsiLargeIntTimerExit
	add sp, sp, #0x114
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F64A4:
	cmp r8, #0
	cmpeq sb, ip
	beq _022F6508
_022F64B0:
	add r5, r6, sl, lsl #2
	ldr lr, [r5, #4]
	add sl, sl, #1
	adds sb, sb, lr
	str sb, [r5, #4]
	adc sb, r8, #0
	cmp sl, r4
	mov r8, #0
	bhi _022F64E8
	cmp sl, r4
	bne _022F64FC
	cmp r8, r3
	cmpeq sb, r2
	beq _022F64FC
_022F64E8:
	mov r0, #0
	bl gsiLargeIntTimerExit
	add sp, sp, #0x114
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F64FC:
	cmp r8, r1
	cmpeq sb, r0
	bne _022F64B0
_022F6508:
	ldr r5, [sp, #0x10]
	add r7, r7, #1
	cmp sl, r5
	ldr r5, [sp, #4]
	strhi sl, [sp, #0x10]
	cmp r7, r5
	blo _022F6470
_022F6524:
	ldr r0, [sp, #0xc]
	add fp, fp, #1
	cmp fp, r0
	blo _022F6438
_022F6534:
	add r1, sp, #0x10
	b _022F6548
_022F653C:
	ldr r0, [sp, #0x10]
	sub r0, r0, #1
	str r0, [sp, #0x10]
_022F6548:
	ldr r4, [sp, #0x10]
	cmp r4, #0
	beq _022F6560
	ldr r0, [r1, r4, lsl #2]
	cmp r0, #0
	beq _022F653C
_022F6560:
	ldr r3, [sp, #0x13c]
	ldr r0, [sp, #0x138]
	add r1, sp, #0x14
	mov r2, r4, lsl #2
	str r4, [r3]
	bl memcpy
	mov r0, #0
	bl gsiLargeIntTimerExit
	mov r0, #1
	add sp, sp, #0x114
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gsiLargeIntMult

	arm_func_start gsLargeIntDiv
gsLargeIntDiv: ; 0x022F658C
	stmdb sp!, {r3, lr}
	str r3, [sp]
	mov ip, r1
	mov r3, r2
	ldr r1, [r0], #4
	mov r2, ip
	bl gsiLargeIntDiv
	ldmia sp!, {r3, pc}
	arm_func_end gsLargeIntDiv

	arm_func_start gsiLargeIntDiv
gsiLargeIntDiv: ; 0x022F65AC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x314
	mov r4, r0
	mov r0, #5
	mov r6, r1
	mov r5, r3
	add r8, r2, #4
	ldr fp, [sp, #0x338]
	ldr sb, [r2]
	mov r7, #0x1f
	mov sl, #0
	bl gsiLargeIntTimerEnter
	mov r0, sl
	add ip, sp, #0x10
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov lr, #0x10
_022F65F4:
	stmia ip!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	subs lr, lr, #1
	bne _022F65F4
	cmp r6, #0x40
	bls _022F6624
	cmp r5, #0
	addne sp, sp, #0x314
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	b _022F6624
_022F6620:
	sub r6, r6, #1
_022F6624:
	cmp r6, #0
	beq _022F6644
	add r0, r4, r6, lsl #2
	ldr r0, [r0, #-4]
	cmp r0, #0
	beq _022F6620
	b _022F6644
_022F6640:
	sub sb, sb, #1
_022F6644:
	cmp sb, #0
	beq _022F665C
	add r0, r8, sb, lsl #2
	ldr r0, [r0, #-4]
	cmp r0, #0
	beq _022F6640
_022F665C:
	mov r0, r6, lsl #2
	str r0, [sp, #8]
	ldr r2, [sp, #8]
	add r0, sp, #0x10
	mov r1, r4
	bl memcpy
	mov r0, #0
	add ip, sp, #0x210
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r4, #8
_022F668C:
	stmia ip!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	subs r4, r4, #1
	bne _022F668C
	cmp r6, #0
	str r0, [ip]
	cmpne sb, #0
	bne _022F66E8
	cmp r5, #0
	movne r0, #0
	strne r0, [r5, #4]
	strne r0, [r5]
	cmp fp, #0
	movne r0, #0
	strne r0, [fp, #4]
	strne r0, [fp]
	mov r0, #5
	bl gsiLargeIntTimerExit
	cmp sb, #0
	moveq r0, #0
	add sp, sp, #0x314
	movne r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F66E8:
	add r0, sp, #0x10
	mov r1, r6
	mov r2, r8
	mov r3, sb
	bl gsiLargeIntCompare
	mvn r1, #0
	cmp r0, r1
	bne _022F6740
	cmp r5, #0
	movne r0, #0
	strne r0, [r5]
	strne r0, [r5, #4]
	ldr r2, [sp, #8]
	add r1, sp, #0x10
	add r0, fp, #4
	str r6, [fp]
	bl memcpy
	mov r0, #5
	bl gsiLargeIntTimerExit
	add sp, sp, #0x314
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F6740:
	sub r2, sb, #1
	ldr r1, [r8, r2, lsl #2]
	mov r0, #1
	b _022F6754
_022F6750:
	sub r7, r7, #1
_022F6754:
	tst r1, r0, lsl r7
	bne _022F6764
	cmp r7, #0
	bge _022F6750
_022F6764:
	mvn r0, #0
	cmp r7, r0
	bne _022F6784
	mov r0, #5
	bl gsiLargeIntTimerExit
	add sp, sp, #0x314
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F6784:
	mov r4, sb
	add r7, r7, r2, lsl #5
	sub r6, r6, sb
_022F6790:
	add r0, sp, #0x10
	mov r1, r4
	mov r2, r8
	mov r3, sb
	add r0, r0, r6, lsl #2
	bl gsiLargeIntCompare
	mvn r1, #0
	cmp r0, r1
	bne _022F67C8
	cmp r6, #0
	subgt r6, r6, #1
	addgt r4, r4, #1
	movle sl, #1
	b _022F68CC
_022F67C8:
	cmp r0, #0
	mov r1, #0
	add r0, sp, #0x10
	bne _022F6818
	mov r2, r4, lsl #2
	add r0, r0, r6, lsl #2
	bl memset
	add r0, sp, #0x210
	add r2, r0, r6, lsl #2
	ldr r0, [r2, #4]
	add r1, r6, r4
	add r0, r0, #1
	str r0, [r2, #4]
	ldr r0, [sp, #0x210]
	cmp r0, r1
	strlo r1, [sp, #0x210]
	subs r6, r6, r4
	mov r4, #1
	movmi sl, r4
	b _022F68CC
_022F6818:
	str r1, [sp, #0xc]
	add ip, sp, #0xc
	mov r1, r4
	mov r2, r8
	mov r3, sb
	add r0, r0, r6, lsl #2
	stmia sp, {r7, ip}
	bl gsiLargeIntSubDivide
	cmp r0, #0
	bne _022F6854
	mov r0, #5
	bl gsiLargeIntTimerExit
	add sp, sp, #0x314
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F6854:
	add r0, sp, #0x210
	add r2, r0, r6, lsl #2
	ldr r3, [sp, #0xc]
	ldr r0, [r2, #4]
	add r1, r6, r4
	add r0, r3, r0
	str r0, [r2, #4]
	ldr r0, [sp, #0x210]
	cmp r0, r1
	add r0, sp, #0x10
	strlo r1, [sp, #0x210]
	add r1, r0, r6, lsl #2
	b _022F688C
_022F6888:
	sub r4, r4, #1
_022F688C:
	add r0, r1, r4, lsl #2
	ldr r0, [r0, #-4]
	cmp r0, #0
	bne _022F68A4
	cmp r4, #1
	bgt _022F6888
_022F68A4:
	add r0, sp, #0x10
	add r1, r0, r4, lsl #2
	b _022F68B4
_022F68B0:
	sub r6, r6, #1
_022F68B4:
	add r0, r1, r6, lsl #2
	ldr r0, [r0, #-4]
	cmp r0, #0
	bne _022F68CC
	cmp r6, #1
	bgt _022F68B0
_022F68CC:
	cmp sl, #0
	beq _022F6790
	cmp r6, #0
	movlt r0, #0
	strlt r0, [fp, #4]
	strlt r0, [fp]
	blt _022F6900
	add r1, sp, #0x10
	add r0, fp, #4
	add r1, r1, r6, lsl #2
	mov r2, r4, lsl #2
	bl memcpy
	str r4, [fp]
_022F6900:
	cmp r5, #0
	beq _022F6924
	ldr r2, [sp, #0x210]
	add r1, sp, #0x214
	add r0, r5, #4
	mov r2, r2, lsl #2
	bl memcpy
	ldr r0, [sp, #0x210]
	str r0, [r5]
_022F6924:
	mov r0, #5
	bl gsiLargeIntTimerExit
	mov r0, #1
	add sp, sp, #0x314
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gsiLargeIntDiv

	arm_func_start gsiLargeIntSubDivide
gsiLargeIntSubDivide: ; 0x022F6938
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x214
	mov r6, r0
	mov r0, #6
	mov r5, r2
	mov r4, r3
	bl gsiLargeIntTimerEnter
	ldr r2, [sp, #0x23c]
	cmp r2, r4
	subls r0, r2, #1
	ldrls sb, [r6, r0, lsl #2]
	movls ip, #0
	bls _022F6994
	sub r1, r2, #2
	sub r0, r4, #1
	sub r2, r2, #1
	ldr r2, [r6, r2, lsl #2]
	ldr r1, [r6, r1, lsl #2]
	ldr r0, [r5, r0, lsl #2]
	orr ip, r2, #0
	and r0, r1, r0
	orr sb, r0, #0
_022F6994:
	sub r0, r4, #1
	ldr r2, [r5, r0, lsl #2]
	mov r0, sb
	mov r1, ip
	mov r3, #0
	bl _ll_udiv
	mov sb, r0
	mov r0, #0
	mov ip, r1
	add r8, sp, #0xc
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #8
_022F69CC:
	stmia r8!, {r0, r1, r2, r3}
	stmia r8!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F69CC
	str r0, [r8]
	str sb, [sp, #0x10]
	str ip, [sp, #0x14]
	cmp ip, #0
	beq _022F6A00
	mvn r1, #0
	mov r0, #0
	str r1, [sp, #0x10]
	str r0, [sp, #0x14]
_022F6A00:
	mov r0, #1
	str r0, [sp, #0xc]
	add r1, sp, #0x114
	str r1, [sp]
	add r0, sp, #0x110
	str r0, [sp, #4]
	mov r0, #0x40
	str r0, [sp, #8]
	ldr r3, [sp, #0xc]
	add r2, sp, #0x10
	mov r0, r5
	mov r1, r4
	bl gsiLargeIntMult
	cmp r0, #0
	bne _022F6A58
	mov r0, #6
	bl gsiLargeIntTimerExit
	add sp, sp, #0x214
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	add sp, sp, #0x10
	bx lr
_022F6A58:
	ldr r1, [sp, #0x110]
	ldr r3, [sp, #0x23c]
	add r0, sp, #0x114
	mov r2, r6
	bl gsiLargeIntCompare
	cmp r0, #1
	bne _022F6AF0
	add sl, sp, #0x114
	add sb, sp, #0x110
	mov r8, #0x40
	add r7, sp, #0x10
_022F6A84:
	ldr r1, [sp, #0x10]
	mov r0, r5
	mov r1, r1, lsr #1
	str r1, [sp, #0x10]
	str sl, [sp]
	str sb, [sp, #4]
	str r8, [sp, #8]
	ldr r3, [sp, #0xc]
	mov r1, r4
	mov r2, r7
	bl gsiLargeIntMult
	cmp r0, #0
	bne _022F6AD4
	mov r0, #6
	bl gsiLargeIntTimerExit
	add sp, sp, #0x214
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	add sp, sp, #0x10
	bx lr
_022F6AD4:
	ldr r1, [sp, #0x110]
	ldr r3, [sp, #0x23c]
	mov r0, sl
	mov r2, r6
	bl gsiLargeIntCompare
	cmp r0, #1
	beq _022F6A84
_022F6AF0:
	add r0, sp, #0x23c
	str r6, [sp]
	str r0, [sp, #4]
	ldr r1, [sp, #0x110]
	ldr r3, [sp, #0x23c]
	add r0, sp, #0x114
	mov r2, r6
	bl gsiLargeIntSub
	ldr r2, [sp, #0x10]
	ldr r1, [sp, #0x24c]
	mov r0, #6
	str r2, [r1]
	bl gsiLargeIntTimerExit
	mov r0, #1
	add sp, sp, #0x214
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end gsiLargeIntSubDivide

	arm_func_start gsLargeIntSquareMod
gsLargeIntSquareMod: ; 0x022F6B38
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	sub sp, sp, #0x400
	mov r7, r0
	ldr r4, [r7]
	mov r6, #0
	mov r0, #7
	str r1, [sp, #0xc]
	str r2, [sp, #0x10]
	mov r5, r6
	mov fp, r6
	str r6, [sp, #0x14]
	bl gsiLargeIntTimerEnter
	mov r0, r6
	add sb, sp, #0x218
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r8, #0x10
_022F6B84:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r8, r8, #1
	bne _022F6B84
	mov r0, #0
	add sb, sp, #0x18
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r8, #0x10
_022F6BAC:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r8, r8, #1
	bne _022F6BAC
	cmp r4, #1
	mov sb, #1
	ble _022F6C44
	mov r0, #0
_022F6BCC:
	mov sl, #0
	cmp sb, #0
	ble _022F6C18
	add r1, sp, #0x18
	add ip, r1, sb, lsl #2
	add r3, r7, sb, lsl #2
_022F6BE4:
	ldr r8, [ip, sl, lsl #2]
	ldr r2, [r3, #4]
	add r1, r7, sl, lsl #2
	ldr r1, [r1, #4]
	mov lr, #0
	umlal r8, lr, r2, r1
	adds r1, r6, r8
	str r1, [ip, sl, lsl #2]
	adc r6, r5, lr
	mov r5, #0
	add sl, sl, #1
	cmp sl, sb
	blt _022F6BE4
_022F6C18:
	cmp r5, #0
	cmpeq r6, r0
	beq _022F6C38
	add r2, sb, sl
	add r1, sp, #0x18
	str r6, [r1, r2, lsl #2]
	mov r6, r5
	mov r5, #0
_022F6C38:
	add sb, sb, #1
	cmp sb, r4
	blt _022F6BCC
_022F6C44:
	mov r1, r4, lsl #1
	cmp r1, #0
	mov r8, #0
	ble _022F6C8C
	mov r2, r8
	mov r3, #1
	add r5, sp, #0x18
_022F6C60:
	ldr r6, [r5, r8, lsl #2]
	and r0, r6, #0x80000000
	cmp r0, #0x80000000
	moveq sb, r3
	add r0, fp, r6, lsl #1
	movne sb, r2
	str r0, [r5, r8, lsl #2]
	add r8, r8, #1
	mov fp, sb
	cmp r8, r1
	blt _022F6C60
_022F6C8C:
	cmp r4, #0
	mov r8, #0
	ble _022F6CC8
	mov r6, r8
	add r2, sp, #0x218
_022F6CA0:
	add r0, r7, r8, lsl #2
	ldr r5, [r0, #4]
	add r8, r8, #1
	umull r0, r3, r5, r5
	str r0, [r2, r6, lsl #2]
	add r0, r2, r6, lsl #2
	str r3, [r0, #4]
	cmp r8, r4
	add r6, r6, #2
	blt _022F6CA0
_022F6CC8:
	add r2, sp, #0x218
	str r1, [sp, #0x14]
	add r0, sp, #0x14
	str r2, [sp]
	str r0, [sp, #4]
	mov r4, #0x80
	add r0, sp, #0x18
	mov r3, r1
	str r4, [sp, #8]
	bl gsiLargeIntAdd
	ldr r0, [sp, #0x10]
	ldr r2, [sp, #0xc]
	str r0, [sp]
	ldr r1, [sp, #0x14]
	add r0, sp, #0x218
	mov r3, #0
	bl gsiLargeIntDiv
	mov r4, r0
	mov r0, #7
	bl gsiLargeIntTimerExit
	mov r0, r4
	add sp, sp, #0x18
	add sp, sp, #0x400
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gsLargeIntSquareMod

	arm_func_start gsLargeIntPowerMod
gsLargeIntPowerMod: ; 0x022F6D28
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x28
	sub sp, sp, #0x800
	mov r6, r0
	mov r0, #8
	mov r5, r1
	mov r4, r2
	mov r8, r3
	bl gsiLargeIntTimerEnter
	mov r0, #0
	add sb, sp, #0x700
	add sb, sb, #0x24
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #8
_022F6D68:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F6D68
	str r0, [sb]
	mov r0, #0
	add sb, sp, #0x620
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #8
_022F6D94:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F6D94
	str r0, [sb]
	mov r0, #0
	add sb, sp, #0x500
	add sb, sb, #0x1c
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #8
_022F6DC4:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F6DC4
	str r0, [sb]
	mov r0, #0
	add sb, sp, #0x400
	add sb, sb, #0x18
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #8
_022F6DF4:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F6DF4
	str r0, [sb]
	mov r0, #0
	add sb, sp, #0x314
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #8
_022F6E20:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F6E20
	str r0, [sb]
	add r0, sp, #0x210
	mov r1, r6
	mov r2, #0x104
	bl memcpy
	add r0, sp, #0x10c
	mov r1, r5
	mov r2, #0x104
	bl memcpy
	add r0, sp, #8
	mov r1, r4
	mov r2, #0x104
	bl memcpy
	add r0, sp, #0x210
	bl gsiLargeIntStripLeadingZeroes
	add r0, sp, #0x10c
	bl gsiLargeIntStripLeadingZeroes
	add r0, sp, #8
	bl gsiLargeIntStripLeadingZeroes
	ldr r3, [sp, #8]
	cmp r3, #0
	bne _022F6EA8
	mov r1, #0
	mov r0, #8
	str r1, [r8]
	bl gsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F6EA8:
	cmp r3, #1
	ldreq r0, [sp, #0xc]
	cmpeq r0, #1
	bne _022F6EDC
	mov r1, #0
	str r1, [r8]
	mov r0, #8
	str r1, [r8, #4]
	bl gsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F6EDC:
	ldr r0, [sp, #0x10c]
	cmp r0, #0
	bne _022F6F0C
	mov r1, #1
	str r1, [r8]
	mov r0, #8
	str r1, [r8, #4]
	bl gsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F6F0C:
	ldr r0, [sp, #0xc]
	tst r0, #1
	bne _022F6F3C
	mov r1, #0
	str r1, [r8]
	mov r0, #8
	str r1, [r8, #4]
	bl gsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F6F3C:
	ldr r1, [sp, #0x210]
	add r0, sp, #0x214
	add r2, sp, #0xc
	bl gsiLargeIntCompare
	mvn r1, #0
	cmp r0, r1
	beq _022F6F6C
	add r0, sp, #0x210
	add r1, sp, #8
	mov r3, r0
	mov r2, #0
	bl gsLargeIntDiv
_022F6F6C:
	ldr r0, [sp, #0x210]
	cmp r0, #0
	bne _022F6F9C
	mov r1, #0
	str r1, [r8]
	mov r0, #8
	str r1, [r8, #4]
	bl gsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F6F9C:
	ldr r1, [sp, #0x10c]
	add r0, sp, #0x110
	sub r5, r1, #1
	ldr r0, [r0, r5, lsl #2]
	mov r4, #0x20
	tst r0, #0x80000000
	bne _022F6FD8
	add r0, sp, #0x10c
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #4]
	mov r2, #1
_022F6FC8:
	sub r4, r4, #1
	sub r1, r4, #1
	tst r0, r2, lsl r1
	beq _022F6FC8
_022F6FD8:
	mov r0, #0
	add r6, sp, #0x700
	add r4, r4, r5, lsl #5
	add r6, r6, #0x24
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r5, #8
_022F6FF8:
	stmia r6!, {r0, r1, r2, r3}
	stmia r6!, {r0, r1, r2, r3}
	subs r5, r5, #1
	bne _022F6FF8
	ldr r1, [sp, #8]
	str r0, [r6]
	add r3, r1, #1
	cmp r3, #0x40
	str r3, [sp, #0x724]
	addhi sp, sp, #0x28
	addhi sp, sp, #0x800
	movhi r0, #0
	ldmhiia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r2, sp, #0x700
	add r2, r2, #0x28
	add r0, sp, #8
	add r1, sp, #4
	sub r3, r3, #1
	mov r5, #1
	str r5, [r2, r3, lsl #2]
	bl gsiLargeIntInverseMod
	add r0, sp, #0x700
	add r0, r0, #0x24
	add r1, sp, #8
	add r3, sp, #0x620
	mov r2, #0
	bl gsLargeIntDiv
	cmp r0, #0
	bne _022F7084
	mov r0, #8
	bl gsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F7084:
	add r2, sp, #0x500
	add r0, sp, #0x620
	add r1, sp, #8
	add r2, r2, #0x1c
	bl gsLargeIntSquareMod
	cmp r0, #0
	bne _022F70B8
	mov r0, #8
	bl gsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F70B8:
	add r1, sp, #0x314
	str r1, [sp]
	add r1, sp, #0x500
	ldr r3, [sp, #4]
	add r0, sp, #0x210
	add r1, r1, #0x1c
	add r2, sp, #8
	bl gsiLargeIntMultM
	cmp r0, #0
	bne _022F70F8
	mov r0, #8
	bl gsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F70F8:
	add r1, sp, #0x620
	mov r0, r8
	mov r2, #0x104
	bl memcpy
	subs r7, r4, #1
	bmi _022F7170
	add sb, sp, #0x314
	add r6, sp, #8
	add r4, sp, #0x10c
_022F711C:
	str r8, [sp]
	ldr r3, [sp, #4]
	mov r0, r8
	mov r1, r8
	mov r2, r6
	bl gsiLargeIntMultM
	mov r0, r7, lsr #5
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #4]
	and r1, r7, #0x1f
	and r0, r0, r5, lsl r1
	cmp r0, r5, lsl r1
	bne _022F7168
	str r8, [sp]
	ldr r3, [sp, #4]
	mov r0, r8
	mov r1, sb
	mov r2, r6
	bl gsiLargeIntMultM
_022F7168:
	subs r7, r7, #1
	bpl _022F711C
_022F7170:
	mov r0, #1
	str r0, [sp, #0x418]
	str r0, [sp, #0x41c]
	str r8, [sp]
	add r1, sp, #0x400
	ldr r3, [sp, #4]
	add r1, r1, #0x18
	add r2, sp, #8
	mov r0, r8
	bl gsiLargeIntMultM
	mov r0, #8
	bl gsiLargeIntTimerExit
	mov r0, #1
	add sp, sp, #0x28
	add sp, sp, #0x800
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end gsLargeIntPowerMod

	arm_func_start gsiLargeIntMultM
gsiLargeIntMultM: ; 0x022F71B0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x218
	mov r6, r0
	mov r0, #0
	mov r5, r1
	ldr r1, [sp, #0x240]
	mov r4, r2
	str r3, [sp, #0xc]
	str r0, [sp, #0x14]
	str r1, [sp, #0x240]
	ldr r1, [r4]
	add r8, sp, #0x18
	str r1, [sp, #0x10]
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #0x10
_022F71F4:
	stmia r8!, {r0, r1, r2, r3}
	stmia r8!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F71F4
	add r1, sp, #0x18
	add r0, sp, #0x14
	str r1, [sp]
	str r0, [sp, #4]
	mov r0, #0x80
	str r0, [sp, #8]
	ldr r1, [r6]
	ldr r3, [r5]
	add r0, r6, #4
	add r2, r5, #4
	bl gsiLargeIntMult
	cmp r0, #0
	addeq sp, sp, #0x218
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r6, [r4]
	ldr r0, [sp, #0x14]
	add r2, sp, #0x18
	sub r3, r6, #1
	add r1, r4, #4
	cmp r0, r6, lsl #1
	add fp, r2, r3, lsl #2
	add r5, r1, r3, lsl #2
	bhs _022F7284
	rsb r1, r0, r6, lsl #1
	add r0, r2, r0, lsl #2
	mov r2, r1, lsl #2
	mov r1, #0
	bl memset
	ldr r0, [r4]
	mov r0, r0, lsl #1
	str r0, [sp, #0x14]
_022F7284:
	add lr, sp, #0x18
	cmp lr, fp
	bhi _022F735C
_022F7290:
	ldr r1, [lr]
	ldr r0, [sp, #0xc]
	add r6, r4, #4
	umull sb, r1, r0, r1
	mov sl, #0
	cmp r6, r5
	mov r7, lr
	mov r8, sl
	cmpls r6, r5
	bhi _022F72EC
	mov r0, sl
_022F72BC:
	ldr r1, [r6], #4
	ldr ip, [r7]
	umull r3, r2, sb, r1
	adds r3, ip, r3
	mla r2, sb, r0, r2
	mla r2, r8, r1, r2
	adc r1, r2, #0
	adds sl, sl, r3
	str sl, [r7], #4
	adc sl, r1, #0
	cmp r6, r5
	bls _022F72BC
_022F72EC:
	ldr r0, [sp, #0x14]
	mov r3, #0
	add r1, sp, #0x18
	sub r0, r0, #1
	add r2, r1, r0, lsl #2
	mov r8, r3
	mov r1, r3
	mov r0, r3
	b _022F7320
_022F7310:
	ldr r6, [r7]
	adds sl, r6, sl
	str sl, [r7], #4
	adc sl, r3, #0
_022F7320:
	cmp r8, r1
	cmpeq sl, r0
	beq _022F7334
	cmp r7, r2
	bls _022F7310
_022F7334:
	cmp r8, #0
	cmpeq sl, #0
	beq _022F7350
	ldr r0, [sp, #0x14]
	str sl, [r7]
	add r0, r0, #1
	str r0, [sp, #0x14]
_022F7350:
	add lr, lr, #4
	cmp lr, fp
	bls _022F7290
_022F735C:
	ldr r0, [sp, #0x10]
	add r1, sp, #0x18
	add r5, r1, r0, lsl #2
	ldr r2, [sp, #0x14]
	ldr r1, [sp, #0x10]
	ldr r3, [r4]
	sub r1, r2, r1
	mov r0, r5
	add r2, r4, #4
	bl gsiLargeIntCompare
	mvn r1, #0
	cmp r0, r1
	beq _022F740C
	ldr r0, [sp, #0x240]
	ldr r3, [sp, #0x10]
	add r0, r0, #4
	str r0, [sp]
	ldr r0, [sp, #0x240]
	mov r2, r5
	str r0, [sp, #4]
	ldr r6, [sp, #0x14]
	ldr r1, [r4]
	add r0, r4, #4
	sub r3, r6, r3
	bl gsiLargeIntSub
	cmp r0, #0
	bne _022F746C
	mov r0, #0
	add r5, sp, #0x18
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r4, #0x10
_022F73E0:
	stmia r5!, {r0, r1, r2, r3}
	stmia r5!, {r0, r1, r2, r3}
	subs r4, r4, #1
	bne _022F73E0
	ldr r0, [sp, #0x240]
	mov r1, #0
	mov r2, #0x104
	bl memset
	add sp, sp, #0x218
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F740C:
	ldr r0, [sp, #0x240]
	mov r1, #0
	mov r2, #0x104
	bl memset
	ldr r1, [r4]
	ldr r0, [sp, #0x240]
	add r3, sp, #0x18
	str r1, [r0], #4
	ldr r2, [sp, #0x14]
	ldr r1, [sp, #0x10]
	sub r2, r2, r1
	add r1, r3, r1, lsl #2
	mov r2, r2, lsl #2
	bl memcpy
	mov r0, #0
	add r5, sp, #0x18
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r4, #0x10
_022F745C:
	stmia r5!, {r0, r1, r2, r3}
	stmia r5!, {r0, r1, r2, r3}
	subs r4, r4, #1
	bne _022F745C
_022F746C:
	mov r0, #1
	add sp, sp, #0x218
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gsiLargeIntMultM

	arm_func_start gsiLargeIntInverseMod
gsiLargeIntInverseMod: ; 0x022F7478
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r3, #2
	mov r2, #0
	ldr r5, [r0, #4]
	mov r0, r2
	mov lr, r3
	mov ip, #1
	mov r4, r2
	mvn r6, #0
_022F749C:
	umull sl, sb, r5, ip
	mla sb, r5, r0, sb
	mov r7, r2, lsl #1
	adds r8, r6, r3, lsl #1
	and r8, sl, r8
	orr r7, r7, r3, lsr #31
	adc r7, r7, r6
	mla sb, r4, ip, sb
	and r7, sb, r7
	cmp r2, r7
	cmpeq r3, r8
	bhs _022F74D4
	adds ip, ip, r3
	adc r0, r0, r2
_022F74D4:
	mov r2, r2, lsl #1
	add lr, lr, #1
	orr r2, r2, r3, lsr #31
	cmp lr, #0x20
	mov r3, r3, lsl #1
	bls _022F749C
	subs r0, r3, ip
	str r0, [r1]
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end gsiLargeIntInverseMod

	arm_func_start gsLargeIntReverseBytes
gsLargeIntReverseBytes: ; 0x022F74FC
	ldr r1, [r0]
	add r2, r0, #4
	add r0, r2, r1, lsl #2
	cmp r1, #0
	sub r3, r0, #1
	moveq r0, #1
	bxeq lr
	cmp r2, r3
	bhs _022F7538
_022F7520:
	ldrsb r0, [r3]
	ldrsb r1, [r2]
	strb r0, [r2], #1
	strb r1, [r3], #-1
	cmp r2, r3
	blo _022F7520
_022F7538:
	mov r0, #1
	bx lr
	arm_func_end gsLargeIntReverseBytes

	arm_func_start gsLargeIntSetFromMemoryStream
gsLargeIntSetFromMemoryStream: ; 0x022F7540
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r2
	and r3, r5, #3
	mov r4, r0
	rsb r0, r3, #4
	mov ip, #0
	add r3, r4, #4
	and r0, r0, #3
	add r0, r3, r0
	str ip, [r4, #4]
	bl memcpy
	add r0, r5, #3
	mov r1, r0, lsr #2
	mov r0, r4
	str r1, [r4]
	bl gsLargeIntReverseBytes
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gsLargeIntSetFromMemoryStream

	arm_func_start gsLargeIntWriteToMemoryStream
gsLargeIntWriteToMemoryStream: ; 0x022F7584
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x104
	mov r2, r0
	mov r4, r1
	mov r1, r2
	add r0, sp, #0
	mov r2, #0x104
	bl memcpy
	add r0, sp, #0
	bl gsLargeIntReverseBytes
	ldr r2, [sp]
	add r1, sp, #4
	mov r0, r4
	mov r2, r2, lsl #2
	bl memcpy
	mov r0, #1
	add sp, sp, #0x104
	ldmia sp!, {r3, r4, pc}
	arm_func_end gsLargeIntWriteToMemoryStream
