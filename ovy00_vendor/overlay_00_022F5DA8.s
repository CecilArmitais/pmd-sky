	.include "asm/macros.inc"
	.include "include/overlay_00_022F5DA8.inc"

	.text

	arm_func_start GsiAvailableCheckThink
GsiAvailableCheckThink: ; 0x022F5DA8
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x58
	ldr r0, _022F5EE8 ; =ov00_02328884
	mov r2, #8
	ldr r0, [r0]
	sub r1, r2, #9
	str r2, [sp, #0xc]
	cmp r0, r1
	bne _022F5DE0
	ldr r1, _022F5EEC ; =ov00_02328800
	mov r0, #1
	str r0, [r1]
	add sp, sp, #0x58
	ldmia sp!, {r3, pc}
_022F5DE0:
	bl CanReceiveOnSocket
	cmp r0, #0
	beq _022F5E88
	add r0, sp, #0x10
	str r0, [sp]
	add r1, sp, #0xc
	str r1, [sp, #4]
	ldr r0, _022F5EE8 ; =ov00_02328884
	add r1, sp, #0x18
	ldr r0, [r0]
	mov r2, #0x40
	mov r3, #0
	bl recvfrom
	mov r1, r0
	add r0, sp, #0x18
	add r2, sp, #0x10
	add r3, sp, #8
	bl HandlePacket
	cmp r0, #0
	bne _022F5E88
	ldr r0, _022F5EE8 ; =ov00_02328884
	ldr r0, [r0]
	bl closesocket
	ldr r0, [sp, #8]
	tst r0, #1
	beq _022F5E58
	ldr r0, _022F5EEC ; =ov00_02328800
	mov r1, #2
	str r1, [r0]
	b _022F5E78
_022F5E58:
	tst r0, #2
	ldreq r0, _022F5EEC ; =ov00_02328800
	moveq r1, #1
	streq r1, [r0]
	beq _022F5E78
	ldr r0, _022F5EEC ; =ov00_02328800
	mov r1, #3
	str r1, [r0]
_022F5E78:
	ldr r0, _022F5EEC ; =ov00_02328800
	add sp, sp, #0x58
	ldr r0, [r0]
	ldmia sp!, {r3, pc}
_022F5E88:
	bl current_time
	ldr r1, _022F5EE8 ; =ov00_02328884
	ldr r2, [r1, #0x50]
	add r2, r2, #0x7d0
	cmp r0, r2
	bls _022F5EDC
	ldr r0, [r1, #0x54]
	cmp r0, #1
	bne _022F5EC8
	ldr r0, [r1]
	bl closesocket
	ldr r1, _022F5EEC ; =ov00_02328800
	mov r0, #1
	str r0, [r1]
	add sp, sp, #0x58
	ldmia sp!, {r3, pc}
_022F5EC8:
	bl SendPacket_Gsi
	ldr r0, _022F5EE8 ; =ov00_02328884
	ldr r1, [r0, #0x54]
	add r1, r1, #1
	str r1, [r0, #0x54]
_022F5EDC:
	mov r0, #0
	add sp, sp, #0x58
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5EE8: .word ov00_02328884
_022F5EEC: .word ov00_02328800
	arm_func_end GsiAvailableCheckThink

	arm_func_start GsiCryptRsaGeneratePad
GsiCryptRsaGeneratePad: ; 0x022F5EF0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r1
	mov r8, r0
	bl current_time
	bl Util_RandSeed
	mov r6, #0
	cmp r7, #0
	ldmlsia sp!, {r4, r5, r6, r7, r8, pc}
	mov r5, r6
	mov r4, #0xff
_022F5F18:
	mov r0, r5
	mov r1, r4
	bl Util_RandInt
	add r0, r0, #1
	strb r0, [r8, r6]
	add r6, r6, #1
	cmp r6, r7
	blo _022F5F18
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end GsiCryptRsaGeneratePad

	arm_func_start GsCryptRsaEncryptBuffer
GsCryptRsaEncryptBuffer: ; 0x022F5F3C
	ldr ip, _022F5F44 ; =GsCryptRsaPkcs1EncryptBuffer
	bx ip
	.align 2, 0
_022F5F44: .word GsCryptRsaPkcs1EncryptBuffer
	arm_func_end GsCryptRsaEncryptBuffer

	arm_func_start GsCryptRsaPkcs1EncryptBuffer
GsCryptRsaPkcs1EncryptBuffer: ; 0x022F5F48
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x184
	mov r7, r2
	mov sb, r0
	cmp r7, #0x75
	add r4, sp, #0x104
	mov r8, r1
	mov r6, r3
	addhi sp, sp, #0x184
	mvnhi r0, #0
	ldmhiia sp!, {r4, r5, r6, r7, r8, sb, pc}
	rsb r5, r7, #0x7d
	mov r3, #0
	mov r2, #2
	mov r1, r5
	add r0, r4, #2
	strb r3, [r4]
	strb r2, [r4, #1]
	bl GsiCryptRsaGeneratePad
	add r3, r4, #2
	rsb r0, r7, #0x7e
	add r4, r4, r5
	mov r5, #0
	mov r1, r8
	mov r2, r7
	add r0, r3, r0
	strb r5, [r4, #2]
	bl memcpy
	add r0, sp, #0
	add r1, sp, #0x104
	mov r2, #0x80
	bl GsLargeIntSetFromMemoryStream
	cmp r0, #0
	beq _022F6000
	add r0, sp, #0
	mov r2, sb
	mov r3, r0
	add r1, sb, #0x104
	bl GsLargeIntPowerMod
	cmp r0, #0
	beq _022F6000
	add r0, sp, #0
	mov r1, r6
	bl GsLargeIntWriteToMemoryStream
	cmp r0, #0
	bne _022F600C
_022F6000:
	add sp, sp, #0x184
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_022F600C:
	mov r0, r5
	add sp, sp, #0x184
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GsCryptRsaPkcs1EncryptBuffer

	arm_func_start GsiLargeIntTimerEnter
GsiLargeIntTimerEnter: ; 0x022F6018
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
	arm_func_end GsiLargeIntTimerEnter

	arm_func_start GsiLargeIntTimerExit
GsiLargeIntTimerExit: ; 0x022F6068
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
	arm_func_end GsiLargeIntTimerExit

	arm_func_start GsiLargeIntCompare
GsiLargeIntCompare: ; 0x022F60BC
	b _022F60C4
_022F60C0:
	sub r1, r1, #1
	arm_func_end GsiLargeIntCompare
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

	arm_func_start GsiLargeIntStripLeadingZeroes
GsiLargeIntStripLeadingZeroes: ; 0x022F614C
	b _022F615C
_022F6150:
	ldr r1, [r0]
	sub r1, r1, #1
	str r1, [r0]
	arm_func_end GsiLargeIntStripLeadingZeroes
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

	arm_func_start GsiLargeIntAdd
GsiLargeIntAdd: ; 0x022F617C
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
	bl GsiLargeIntTimerEnter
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
	bl GsiLargeIntTimerExit
	mov r0, #0
	cmp r4, r0
	cmpeq r5, r0
	moveq r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GsiLargeIntAdd

	arm_func_start GsiLargeIntSub
GsiLargeIntSub: ; 0x022F62BC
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
	bl GsiLargeIntTimerEnter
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
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntTimerExit
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GsiLargeIntSub

	arm_func_start GsiLargeIntMult
GsiLargeIntMult: ; 0x022F63C8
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
	bl GsiLargeIntTimerEnter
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
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntTimerExit
	mov r0, #1
	add sp, sp, #0x114
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GsiLargeIntMult

	arm_func_start GsLargeIntDiv
GsLargeIntDiv: ; 0x022F658C
	stmdb sp!, {r3, lr}
	str r3, [sp]
	mov ip, r1
	mov r3, r2
	ldr r1, [r0], #4
	mov r2, ip
	bl GsiLargeIntDiv
	ldmia sp!, {r3, pc}
	arm_func_end GsLargeIntDiv

	arm_func_start GsiLargeIntDiv
GsiLargeIntDiv: ; 0x022F65AC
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
	bl GsiLargeIntTimerEnter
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
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntCompare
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
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntCompare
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
	bl GsiLargeIntSubDivide
	cmp r0, #0
	bne _022F6854
	mov r0, #5
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntTimerExit
	mov r0, #1
	add sp, sp, #0x314
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GsiLargeIntDiv

	arm_func_start GsiLargeIntSubDivide
GsiLargeIntSubDivide: ; 0x022F6938
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x214
	mov r6, r0
	mov r0, #6
	mov r5, r2
	mov r4, r3
	bl GsiLargeIntTimerEnter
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
	bl GsiLargeIntMult
	cmp r0, #0
	bne _022F6A58
	mov r0, #6
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntCompare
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
	bl GsiLargeIntMult
	cmp r0, #0
	bne _022F6AD4
	mov r0, #6
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntCompare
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
	bl GsiLargeIntSub
	ldr r2, [sp, #0x10]
	ldr r1, [sp, #0x24c]
	mov r0, #6
	str r2, [r1]
	bl GsiLargeIntTimerExit
	mov r0, #1
	add sp, sp, #0x214
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end GsiLargeIntSubDivide

	arm_func_start GsLargeIntSquareMod
GsLargeIntSquareMod: ; 0x022F6B38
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
	bl GsiLargeIntTimerEnter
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
	bl GsiLargeIntAdd
	ldr r0, [sp, #0x10]
	ldr r2, [sp, #0xc]
	str r0, [sp]
	ldr r1, [sp, #0x14]
	add r0, sp, #0x218
	mov r3, #0
	bl GsiLargeIntDiv
	mov r4, r0
	mov r0, #7
	bl GsiLargeIntTimerExit
	mov r0, r4
	add sp, sp, #0x18
	add sp, sp, #0x400
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GsLargeIntSquareMod

	arm_func_start GsLargeIntPowerMod
GsLargeIntPowerMod: ; 0x022F6D28
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x28
	sub sp, sp, #0x800
	mov r6, r0
	mov r0, #8
	mov r5, r1
	mov r4, r2
	mov r8, r3
	bl GsiLargeIntTimerEnter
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
	bl GsiLargeIntStripLeadingZeroes
	add r0, sp, #0x10c
	bl GsiLargeIntStripLeadingZeroes
	add r0, sp, #8
	bl GsiLargeIntStripLeadingZeroes
	ldr r3, [sp, #8]
	cmp r3, #0
	bne _022F6EA8
	mov r1, #0
	mov r0, #8
	str r1, [r8]
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F6F3C:
	ldr r1, [sp, #0x210]
	add r0, sp, #0x214
	add r2, sp, #0xc
	bl GsiLargeIntCompare
	mvn r1, #0
	cmp r0, r1
	beq _022F6F6C
	add r0, sp, #0x210
	add r1, sp, #8
	mov r3, r0
	mov r2, #0
	bl GsLargeIntDiv
_022F6F6C:
	ldr r0, [sp, #0x210]
	cmp r0, #0
	bne _022F6F9C
	mov r1, #0
	str r1, [r8]
	mov r0, #8
	str r1, [r8, #4]
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntInverseMod
	add r0, sp, #0x700
	add r0, r0, #0x24
	add r1, sp, #8
	add r3, sp, #0x620
	mov r2, #0
	bl GsLargeIntDiv
	cmp r0, #0
	bne _022F7084
	mov r0, #8
	bl GsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F7084:
	add r2, sp, #0x500
	add r0, sp, #0x620
	add r1, sp, #8
	add r2, r2, #0x1c
	bl GsLargeIntSquareMod
	cmp r0, #0
	bne _022F70B8
	mov r0, #8
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntMultM
	cmp r0, #0
	bne _022F70F8
	mov r0, #8
	bl GsiLargeIntTimerExit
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
	bl GsiLargeIntMultM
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
	bl GsiLargeIntMultM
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
	bl GsiLargeIntMultM
	mov r0, #8
	bl GsiLargeIntTimerExit
	mov r0, #1
	add sp, sp, #0x28
	add sp, sp, #0x800
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GsLargeIntPowerMod

	arm_func_start GsiLargeIntMultM
GsiLargeIntMultM: ; 0x022F71B0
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
	bl GsiLargeIntMult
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
	bl GsiLargeIntCompare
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
	bl GsiLargeIntSub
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
	arm_func_end GsiLargeIntMultM

	arm_func_start GsiLargeIntInverseMod
GsiLargeIntInverseMod: ; 0x022F7478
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
	arm_func_end GsiLargeIntInverseMod

	arm_func_start GsLargeIntReverseBytes
GsLargeIntReverseBytes: ; 0x022F74FC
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
	arm_func_end GsLargeIntReverseBytes

	arm_func_start GsLargeIntSetFromMemoryStream
GsLargeIntSetFromMemoryStream: ; 0x022F7540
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
	bl GsLargeIntReverseBytes
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GsLargeIntSetFromMemoryStream

	arm_func_start GsLargeIntWriteToMemoryStream
GsLargeIntWriteToMemoryStream: ; 0x022F7584
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x104
	mov r2, r0
	mov r4, r1
	mov r1, r2
	add r0, sp, #0
	mov r2, #0x104
	bl memcpy
	add r0, sp, #0
	bl GsLargeIntReverseBytes
	ldr r2, [sp]
	add r1, sp, #4
	mov r0, r4
	mov r2, r2, lsl #2
	bl memcpy
	mov r0, #1
	add sp, sp, #0x104
	ldmia sp!, {r3, r4, pc}
	arm_func_end GsLargeIntWriteToMemoryStream

	arm_func_start swap_byte_gsi
swap_byte_gsi: ; 0x022F75CC
	ldrb r3, [r0]
	ldrb r2, [r1]
	strb r2, [r0]
	strb r3, [r1]
	bx lr
	arm_func_end swap_byte_gsi

	arm_func_start RC4Init_Gsi
RC4Init_Gsi: ; 0x022F75E0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r4, #0
	movs r8, r1
	mov r7, r2
	mov sb, r0
	mov r5, r4
	cmpne r7, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	strb r4, [sb]
	mov r1, r4
	strb r4, [sb, #1]
_022F760C:
	add r0, sb, r1
	strb r1, [r0, #2]
	add r1, r1, #1
	cmp r1, #0x100
	blt _022F760C
	mov r6, #0
	add sl, sb, #2
_022F7628:
	add r0, sb, r6
	ldrb r2, [r0, #2]
	ldrb r1, [r8, r5]
	add r0, sl, r6
	add r2, r4, r2
	add r1, r2, r1
	and r4, r1, #0xff
	add r1, sl, r4
	bl swap_byte_gsi
	mov r1, r7
	add r0, r5, #1
	bl _s32_div_f
	add r6, r6, #1
	cmp r6, #0x100
	and r5, r1, #0xff
	blt _022F7628
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end RC4Init_Gsi

	arm_func_start RC4Encrypt_Gsi
RC4Encrypt_Gsi: ; 0x022F766C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r6, r3
	mov sb, r0
	mov r8, r1
	mov r7, r2
	mov r5, #0
	cmp r6, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r4, sb, #2
_022F7690:
	ldrb r0, [sb]
	add r1, r0, #1
	and r0, r1, #0xff
	strb r1, [sb]
	add r0, sb, r0
	ldrb r1, [sb, #1]
	ldrb r0, [r0, #2]
	add r0, r1, r0
	strb r0, [sb, #1]
	ldrb r2, [sb]
	and r0, r0, #0xff
	add r1, r4, r0
	add r0, r4, r2
	bl swap_byte_gsi
	ldrb r2, [sb]
	ldrb r1, [sb, #1]
	ldrb r0, [r8, r5]
	add r2, sb, r2
	add r1, sb, r1
	ldrb r2, [r2, #2]
	ldrb r1, [r1, #2]
	add r1, r2, r1
	and r1, r1, #0xff
	add r1, sb, r1
	ldrb r1, [r1, #2]
	eor r0, r0, r1
	strb r0, [r7, r5]
	add r5, r5, #1
	cmp r5, r6
	blt _022F7690
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end RC4Encrypt_Gsi

	arm_func_start Sha1Reset_Gsi
Sha1Reset_Gsi: ; 0x022F770C
	cmp r0, #0
	moveq r0, #1
	bxeq lr
	mov r3, #0
	str r3, [r0, #0x14]
	str r3, [r0, #0x18]
	ldr r1, _022F7760 ; =0x67452301
	strh r3, [r0, #0x1c]
	ldr r2, _022F7764 ; =0xEFCDAB89
	str r1, [r0]
	ldr r1, _022F7768 ; =0x98BADCFE
	str r2, [r0, #4]
	ldr r2, _022F776C ; =0x10325476
	str r1, [r0, #8]
	ldr r1, _022F7770 ; =0xC3D2E1F0
	str r2, [r0, #0xc]
	str r1, [r0, #0x10]
	str r3, [r0, #0x60]
	str r3, [r0, #0x64]
	mov r0, r3
	bx lr
	.align 2, 0
_022F7760: .word 0x67452301
_022F7764: .word 0xEFCDAB89
_022F7768: .word 0x98BADCFE
_022F776C: .word 0x10325476
_022F7770: .word 0xC3D2E1F0
	arm_func_end Sha1Reset_Gsi

	arm_func_start Sha1Result_Gsi
Sha1Result_Gsi: ; 0x022F7774
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	mov r4, r1
	cmpne r4, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r5, #0x64]
	cmp r1, #0
	movne r0, r1
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, [r5, #0x60]
	cmp r1, #0
	bne _022F77D8
	bl Sha1PadMessage
	mov r2, #0
	mov r1, r2
_022F77B4:
	add r0, r5, r2
	add r2, r2, #1
	strb r1, [r0, #0x1e]
	cmp r2, #0x40
	blt _022F77B4
	str r1, [r5, #0x14]
	str r1, [r5, #0x18]
	mov r0, #1
	str r0, [r5, #0x60]
_022F77D8:
	mov r2, #0
_022F77DC:
	bic r1, r2, #3
	and r0, r2, #3
	rsb r0, r0, #3
	ldr r1, [r5, r1]
	mov r0, r0, lsl #3
	mov r0, r1, lsr r0
	strb r0, [r4, r2]
	add r2, r2, #1
	cmp r2, #0x14
	blt _022F77DC
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Sha1Result_Gsi

	arm_func_start Sha1Input_Ghi
Sha1Input_Ghi: ; 0x022F780C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r4, r2
	mov r6, r0
	mov r5, r1
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r6, #0
	cmpne r5, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r6, #0x60]
	cmp r0, #0
	movne r0, #3
	strne r0, [r6, #0x64]
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r6, #0x64]
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r7, #1
	b _022F78B0
_022F785C:
	ldrsh r0, [r6, #0x1c]
	mov r2, r0
	add r0, r0, #1
	strh r0, [r6, #0x1c]
	ldrb r1, [r5]
	add r0, r6, r2
	strb r1, [r0, #0x1e]
	ldr r0, [r6, #0x14]
	adds r0, r0, #8
	str r0, [r6, #0x14]
	bne _022F7898
	ldr r0, [r6, #0x18]
	adds r0, r0, #1
	str r0, [r6, #0x18]
	streq r7, [r6, #0x64]
_022F7898:
	ldrsh r0, [r6, #0x1c]
	cmp r0, #0x40
	bne _022F78AC
	mov r0, r6
	bl Sha1ProcessMessageBlock
_022F78AC:
	add r5, r5, #1
_022F78B0:
	cmp r4, #0
	sub r4, r4, #1
	beq _022F78C8
	ldr r0, [r6, #0x64]
	cmp r0, #0
	beq _022F785C
_022F78C8:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end Sha1Input_Ghi

	arm_func_start Sha1ProcessMessageBlock
Sha1ProcessMessageBlock: ; 0x022F78D0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x150
	ldr r1, _022F7B20 ; =ov00_02318474
	add r5, sp, #0
	mov lr, r0
	ldmia r1, {r0, r1, r2, r3}
	stmia r5, {r0, r1, r2, r3}
	mov r4, #0
	mov r5, r4
	add r2, sp, #0x10
_022F78F8:
	add r3, lr, r5
	ldrb r0, [r3, #0x1e]
	add r5, r5, #4
	mov r1, r0, lsl #0x18
	str r1, [r2, r4, lsl #2]
	ldrb r0, [r3, #0x1f]
	orr r1, r1, r0, lsl #16
	str r1, [r2, r4, lsl #2]
	ldrb r0, [r3, #0x20]
	orr r1, r1, r0, lsl #8
	str r1, [r2, r4, lsl #2]
	ldrb r0, [r3, #0x21]
	orr r0, r1, r0
	str r0, [r2, r4, lsl #2]
	add r4, r4, #1
	cmp r4, #0x10
	blt _022F78F8
	mov r5, #0x10
	add r4, sp, #0x10
_022F7944:
	add r3, r4, r5, lsl #2
	ldr r1, [r3, #-0xc]
	ldr r0, [r3, #-0x20]
	ldr r2, [r3, #-0x38]
	eor r0, r1, r0
	ldr r1, [r3, #-0x40]
	eor r0, r2, r0
	eor r1, r1, r0
	mov r0, r1, lsr #0x1f
	orr r0, r0, r1, lsl #1
	str r0, [r4, r5, lsl #2]
	add r5, r5, #1
	cmp r5, #0x50
	blt _022F7944
	ldmia lr, {r0, r1, r2, r3, ip}
	ldr r8, [sp]
	mov sb, #0
	add r7, sp, #0x10
_022F798C:
	mvn r6, r1
	mov r5, r0, lsr #0x1b
	and r4, r1, r2
	and sl, r6, r3
	ldr r6, [r7, sb, lsl #2]
	add sb, sb, #1
	orr r4, r4, sl
	orr r5, r5, r0, lsl #5
	add r4, r5, r4
	add r4, ip, r4
	mov ip, r3
	add r5, r6, r4
	mov r4, r1, lsr #2
	mov r3, r2
	orr r2, r4, r1, lsl #30
	cmp sb, #0x14
	mov r1, r0
	add r0, r8, r5
	blt _022F798C
	ldr r6, [sp, #4]
	mov r7, #0x14
	add r5, sp, #0x10
_022F79E4:
	mov sb, r0, lsr #0x1b
	eor r8, r1, r2
	ldr r4, [r5, r7, lsl #2]
	orr sb, sb, r0, lsl #5
	eor r8, r3, r8
	add r8, sb, r8
	add r8, ip, r8
	add r7, r7, #1
	mov ip, r3
	add r8, r4, r8
	mov r4, r1, lsr #2
	mov r3, r2
	orr r2, r4, r1, lsl #30
	cmp r7, #0x28
	mov r1, r0
	add r0, r6, r8
	blt _022F79E4
	ldr r8, [sp, #8]
	mov sb, #0x28
	add r7, sp, #0x10
_022F7A34:
	orr r6, r2, r3
	mov r5, r0, lsr #0x1b
	and r4, r2, r3
	and sl, r1, r6
	ldr r6, [r7, sb, lsl #2]
	add sb, sb, #1
	orr r4, r4, sl
	orr r5, r5, r0, lsl #5
	add r4, r5, r4
	add r4, ip, r4
	mov ip, r3
	add r5, r6, r4
	mov r4, r1, lsr #2
	mov r3, r2
	orr r2, r4, r1, lsl #30
	cmp sb, #0x3c
	mov r1, r0
	add r0, r8, r5
	blt _022F7A34
	ldr r6, [sp, #0xc]
	mov r7, #0x3c
	add r5, sp, #0x10
_022F7A8C:
	mov sb, r0, lsr #0x1b
	eor r8, r1, r2
	ldr r4, [r5, r7, lsl #2]
	orr sb, sb, r0, lsl #5
	eor r8, r3, r8
	add r8, sb, r8
	add r8, ip, r8
	add r4, r4, r8
	add r7, r7, #1
	mov ip, r3
	add r8, r6, r4
	mov r4, r1, lsr #2
	mov r3, r2
	orr r2, r4, r1, lsl #30
	cmp r7, #0x50
	mov r1, r0
	mov r0, r8
	blt _022F7A8C
	ldr r4, [lr]
	mov r0, #0
	add r4, r4, r8
	str r4, [lr]
	ldr r4, [lr, #4]
	add r1, r4, r1
	str r1, [lr, #4]
	ldr r1, [lr, #8]
	add r1, r1, r2
	str r1, [lr, #8]
	ldr r1, [lr, #0xc]
	add r1, r1, r3
	str r1, [lr, #0xc]
	ldr r1, [lr, #0x10]
	add r1, r1, ip
	str r1, [lr, #0x10]
	strh r0, [lr, #0x1c]
	add sp, sp, #0x150
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F7B20: .word ov00_02318474
	arm_func_end Sha1ProcessMessageBlock

	arm_func_start Sha1PadMessage
Sha1PadMessage: ; 0x022F7B24
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrsh r1, [r4, #0x1c]
	add r0, r1, #1
	cmp r1, #0x37
	strh r0, [r4, #0x1c]
	ble _022F7BB8
	add r0, r4, r1
	mov r1, #0x80
	strb r1, [r0, #0x1e]
	ldrsh r0, [r4, #0x1c]
	cmp r0, #0x40
	bge _022F7B7C
	mov r1, #0
_022F7B5C:
	ldrsh r2, [r4, #0x1c]
	add r0, r4, r0
	add r2, r2, #1
	strh r2, [r4, #0x1c]
	strb r1, [r0, #0x1e]
	ldrsh r0, [r4, #0x1c]
	cmp r0, #0x40
	blt _022F7B5C
_022F7B7C:
	mov r0, r4
	bl Sha1ProcessMessageBlock
	ldrsh r0, [r4, #0x1c]
	cmp r0, #0x38
	bge _022F7BF4
	mov r1, #0
_022F7B94:
	ldrsh r2, [r4, #0x1c]
	add r0, r4, r0
	add r2, r2, #1
	strh r2, [r4, #0x1c]
	strb r1, [r0, #0x1e]
	ldrsh r0, [r4, #0x1c]
	cmp r0, #0x38
	blt _022F7B94
	b _022F7BF4
_022F7BB8:
	add r0, r4, r1
	mov r1, #0x80
	strb r1, [r0, #0x1e]
	ldrsh r0, [r4, #0x1c]
	cmp r0, #0x38
	bge _022F7BF4
	mov r1, #0
_022F7BD4:
	ldrsh r2, [r4, #0x1c]
	add r0, r4, r0
	add r2, r2, #1
	strh r2, [r4, #0x1c]
	strb r1, [r0, #0x1e]
	ldrsh r0, [r4, #0x1c]
	cmp r0, #0x38
	blt _022F7BD4
_022F7BF4:
	ldr r1, [r4, #0x18]
	mov r0, r4
	mov r1, r1, lsr #0x18
	strb r1, [r4, #0x56]
	ldr r1, [r4, #0x18]
	mov r1, r1, lsr #0x10
	strb r1, [r4, #0x57]
	ldr r1, [r4, #0x18]
	mov r1, r1, lsr #8
	strb r1, [r4, #0x58]
	ldr r1, [r4, #0x18]
	strb r1, [r4, #0x59]
	ldr r1, [r4, #0x14]
	mov r1, r1, lsr #0x18
	strb r1, [r4, #0x5a]
	ldr r1, [r4, #0x14]
	mov r1, r1, lsr #0x10
	strb r1, [r4, #0x5b]
	ldr r1, [r4, #0x14]
	mov r1, r1, lsr #8
	strb r1, [r4, #0x5c]
	ldr r1, [r4, #0x14]
	strb r1, [r4, #0x5d]
	bl Sha1ProcessMessageBlock
	ldmia sp!, {r4, pc}
	arm_func_end Sha1PadMessage

	arm_func_start GsUdpEngineGetEngine
GsUdpEngineGetEngine: ; 0x022F7C58
	ldr r0, _022F7C60 ; =ov00_0232896C
	bx lr
	.align 2, 0
_022F7C60: .word ov00_0232896C
	arm_func_end GsUdpEngineGetEngine

	arm_func_start GsUdpMsgHandlerFree
GsUdpMsgHandlerFree: ; 0x022F7C64
	ldr ip, _022F7C70 ; =ArrayFree
	ldr r0, [r0, #0x20]
	bx ip
	.align 2, 0
_022F7C70: .word ArrayFree
	arm_func_end GsUdpMsgHandlerFree

	arm_func_start GsUdpMsgHandlerCompare
GsUdpMsgHandlerCompare: ; 0x022F7C74
	ldr ip, _022F7C80 ; =memcmp
	mov r2, #0x10
	bx ip
	.align 2, 0
_022F7C80: .word memcmp
	arm_func_end GsUdpMsgHandlerCompare

	arm_func_start GsUdpMsgHandlerCompare2
GsUdpMsgHandlerCompare2: ; 0x022F7C84
	ldr ip, _022F7C98 ; =memcmp
	add r0, r0, #0x10
	add r1, r1, #0x10
	mov r2, #0x10
	bx ip
	.align 2, 0
_022F7C98: .word memcmp
	arm_func_end GsUdpMsgHandlerCompare2

	arm_func_start GsUdpRemotePeerCompare
GsUdpRemotePeerCompare: ; 0x022F7C9C
	ldr r3, [r0]
	ldr r2, [r1]
	cmp r3, r2
	movne r0, #1
	bxne lr
	ldrh r2, [r0, #4]
	ldrh r0, [r1, #4]
	cmp r2, r0
	movne r0, #1
	moveq r0, #0
	bx lr
	arm_func_end GsUdpRemotePeerCompare

	arm_func_start GsUdpRemotePeerCompare2
GsUdpRemotePeerCompare2: ; 0x022F7CC8
	ldr r2, [r0, #8]
	ldr r0, [r1, #8]
	cmp r2, r0
	movne r0, #1
	moveq r0, #0
	bx lr
	arm_func_end GsUdpRemotePeerCompare2

	arm_func_start GsUdpSocketError
GsUdpSocketError: ; 0x022F7CE0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	bl GsUdpEngineGetEngine
	mov r7, r0
	ldr r2, [r7, #0x24]
	cmp r2, #0
	beq _022F7D04
	ldr r1, [r7, #0x2c]
	mov r0, #3
	blx r2
_022F7D04:
	ldr r0, [r7, #8]
	bl ArrayLength
	mov r6, r0
	mov r5, #0
	cmp r6, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, pc}
	mov r4, #3
_022F7D20:
	ldr r0, [r7, #8]
	mov r1, r5
	bl ArrayNth
	ldr r2, [r0, #0x34]
	cmp r2, #0
	beq _022F7D44
	ldr r1, [r0, #0x38]
	mov r0, r4
	blx r2
_022F7D44:
	add r5, r5, #1
	cmp r5, r6
	blt _022F7D20
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GsUdpSocketError

	arm_func_start GsUdpClosedRoutingCB
GsUdpClosedRoutingCB: ; 0x022F7D54
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x10
	mov r8, r1
	mov sb, r0
	bl GsUdpEngineGetEngine
	sub r1, r8, #2
	cmp r1, #1
	mov r5, r0
	movls r8, #2
	bls _022F7D84
	cmp r8, #4
	moveq r8, #3
_022F7D84:
	ldr r0, [r5, #8]
	bl ArrayLength
	mov r7, r0
	cmp r7, #0
	mov r6, #0
	ble _022F7DF0
_022F7D9C:
	ldr r0, [r5, #8]
	mov r1, r6
	bl ArrayNth
	mov r4, r0
	ldr r0, [r4, #0x24]
	cmp r0, #0
	beq _022F7DE4
	mov r0, sb
	bl gt2GetRemoteIP
	mov sl, r0
	mov r0, sb
	bl gt2GetRemotePort
	mov r1, r0
	mov r0, sl
	mov r2, r8
	ldr r3, [r4, #0x38]
	ldr r4, [r4, #0x24]
	blx r4
_022F7DE4:
	add r6, r6, #1
	cmp r6, r7
	blt _022F7D9C
_022F7DF0:
	ldr r0, [r5, #0x14]
	cmp r0, #0
	beq _022F7E28
	mov r0, sb
	bl gt2GetRemoteIP
	mov r4, r0
	mov r0, sb
	bl gt2GetRemotePort
	mov r1, r0
	ldr r3, [r5, #0x2c]
	mov r0, r4
	mov r2, r8
	ldr r4, [r5, #0x14]
	blx r4
_022F7E28:
	str sb, [sp, #0xc]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r5, #4]
	ldr r2, _022F7E68 ; =GsUdpRemotePeerCompare2
	add r1, sp, #4
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [r5, #4]
	bl ArrayDeleteAt
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F7E68: .word GsUdpRemotePeerCompare2
	arm_func_end GsUdpClosedRoutingCB

	arm_func_start GsUdpConnectedRoutingCB
GsUdpConnectedRoutingCB: ; 0x022F7E6C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x20
	mov r4, r1
	mov r5, r0
	bl GsUdpEngineGetEngine
	mov r7, r0
	cmp r4, #7
	addls pc, pc, r4, lsl #2
	b _022F7EE0
_022F7E90: ; jump table
	b _022F7ED4 ; case 0
	b _022F7EE0 ; case 1
	b _022F7EBC ; case 2
	b _022F7EE0 ; case 3
	b _022F7EE0 ; case 4
	b _022F7EE0 ; case 5
	b _022F7EC8 ; case 6
	b _022F7EB0 ; case 7
_022F7EB0:
	mov r0, #7
	str r0, [sp, #4]
	b _022F7EE8
_022F7EBC:
	mov r0, #2
	str r0, [sp, #4]
	b _022F7EE8
_022F7EC8:
	mov r0, #6
	str r0, [sp, #4]
	b _022F7EE8
_022F7ED4:
	mov r0, #0
	str r0, [sp, #4]
	b _022F7EE8
_022F7EE0:
	mov r0, #0xd
	str r0, [sp, #4]
_022F7EE8:
	cmp r4, #2
	bne _022F7F38
	mov r0, r5
	bl gt2GetRemoteIP
	str r0, [sp, #0x14]
	mov r0, r5
	bl gt2GetRemotePort
	strh r0, [sp, #0x18]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r7, #4]
	ldr r2, _022F8080 ; =GsUdpRemotePeerCompare
	add r1, sp, #0x14
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F7F38
	ldr r0, [r7, #4]
	bl ArrayDeleteAt
_022F7F38:
	ldr r0, [r7, #8]
	bl ArrayLength
	mov sb, r0
	cmp sb, #0
	mov r8, #0
	ble _022F8010
	mvn r6, #0
_022F7F54:
	ldr r0, [r7, #8]
	mov r1, r8
	bl ArrayNth
	mov sl, r0
	mov r0, r5
	bl gt2GetRemoteIP
	str r0, [sp, #8]
	mov r0, r5
	bl gt2GetRemotePort
	strh r0, [sp, #0xc]
	mov r0, #0
	str r0, [sp]
	ldr r0, [sl, #0x20]
	ldr r2, _022F8080 ; =GsUdpRemotePeerCompare
	add r1, sp, #8
	mov r3, #0
	bl ArraySearch
	mov fp, r0
	cmp fp, r6
	beq _022F8004
	ldr r0, [sl, #0x2c]
	cmp r0, #0
	beq _022F7FF0
	cmp r4, #2
	moveq r6, #1
	mov r0, r5
	movne r6, #0
	bl gt2GetRemoteIP
	mov r4, r0
	mov r0, r5
	bl gt2GetRemotePort
	ldr r1, [sl, #0x38]
	ldr r2, [sp, #4]
	str r1, [sp]
	mov r1, r0
	mov r0, r4
	ldr r4, [sl, #0x2c]
	mov r3, r6
	blx r4
_022F7FF0:
	ldr r0, [sl, #0x20]
	mov r1, fp
	bl ArrayDeleteAt
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F8004:
	add r8, r8, #1
	cmp r8, sb
	blt _022F7F54
_022F8010:
	ldr r0, [r7, #0x30]
	cmp r0, #0
	addle sp, sp, #0x20
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r7, #0x10]
	cmp r0, #0
	beq _022F806C
	cmp r4, #2
	moveq r8, #1
	mov r0, r5
	movne r8, #0
	bl gt2GetRemoteIP
	mov r6, r0
	mov r0, r5
	bl gt2GetRemotePort
	ldr r2, [r7, #0x2c]
	mov r1, r0
	str r2, [sp]
	ldr r4, [r7, #0x10]
	ldr r2, [sp, #4]
	mov r0, r6
	mov r3, r8
	blx r4
_022F806C:
	ldr r0, [r7, #0x30]
	sub r0, r0, #1
	str r0, [r7, #0x30]
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F8080: .word GsUdpRemotePeerCompare
	arm_func_end GsUdpConnectedRoutingCB

	arm_func_start GsUdpPingRoutingCB
GsUdpPingRoutingCB: ; 0x022F8084
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r5, r0
	mov r4, r1
	bl GsUdpEngineGetEngine
	mov r8, r0
	ldr r0, [r8, #8]
	bl ArrayLength
	mov sb, r0
	cmp sb, #0
	mov r6, #0
	ble _022F8108
_022F80B0:
	ldr r0, [r8, #8]
	mov r1, r6
	bl ArrayNth
	mov r7, r0
	ldr r0, [r7, #0x30]
	cmp r0, #0
	beq _022F80FC
	mov r0, r5
	bl gt2GetRemoteIP
	mov r6, r0
	mov r0, r5
	bl gt2GetRemotePort
	mov r1, r0
	ldr r3, [r7, #0x38]
	ldr r5, [r7, #0x30]
	mov r0, r6
	mov r2, r4
	blx r5
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F80FC:
	add r6, r6, #1
	cmp r6, sb
	blt _022F80B0
_022F8108:
	ldr r0, [r8, #0x18]
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	mov r0, r5
	bl gt2GetRemoteIP
	mov r6, r0
	mov r0, r5
	bl gt2GetRemotePort
	mov r1, r0
	ldr r3, [r8, #0x2c]
	ldr r5, [r8, #0x18]
	mov r0, r6
	mov r2, r4
	blx r5
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GsUdpPingRoutingCB

	arm_func_start GsUdpReceivedRoutingCB
GsUdpReceivedRoutingCB: ; 0x022F8144
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x44
	mov r5, r2
	mov r7, r0
	mov r6, r1
	mov r4, r3
	bl GsUdpEngineGetEngine
	mov sl, r0
	cmp r5, #0x10
	blt _022F8218
	add r8, sp, #0x18
	mov r3, r6
	mov r2, #8
_022F8178:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r8]
	strb r0, [r8, #1]
	add r8, r8, #2
	bne _022F8178
	mov r3, #0
	str r3, [sp]
	ldr r0, [sl, #8]
	ldr r2, _022F8268 ; =GsUdpMsgHandlerCompare2
	add r1, sp, #8
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F8218
	ldr r0, [sl, #8]
	bl ArrayNth
	mov sb, r0
	ldr r0, [sb, #0x28]
	cmp r0, #0
	beq _022F8218
	mov r0, r7
	bl gt2GetRemoteIP
	mov r8, r0
	mov r0, r7
	bl gt2GetRemotePort
	str r4, [sp]
	ldr r2, [sb, #0x38]
	mov r1, r0
	str r2, [sp, #4]
	ldr r4, [sb, #0x28]
	mov r0, r8
	add r2, r6, #0x10
	sub r3, r5, #0x10
	blx r4
	add sp, sp, #0x44
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F8218:
	ldr r0, [sl, #0x1c]
	cmp r0, #0
	addeq sp, sp, #0x44
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, r7
	bl gt2GetRemoteIP
	mov r8, r0
	mov r0, r7
	bl gt2GetRemotePort
	str r4, [sp]
	ldr r2, [sl, #0x2c]
	mov r1, r0
	str r2, [sp, #4]
	ldr r4, [sl, #0x1c]
	mov r0, r8
	mov r2, r6
	mov r3, r5
	blx r4
	add sp, sp, #0x44
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F8268: .word GsUdpMsgHandlerCompare2
	arm_func_end GsUdpReceivedRoutingCB

	arm_func_start GsUdpUnrecognizedMsgCB
GsUdpUnrecognizedMsgCB: ; 0x022F826C
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r6, r1
	mov r5, r2
	mov r4, r3
	bl GsUdpEngineGetEngine
	ldr lr, [r0, #0x28]
	cmp lr, #0
	beq _022F82C0
	ldr ip, [r0, #0x2c]
	ldr r3, [sp, #0x18]
	mov r0, r6
	mov r1, r5
	mov r2, r4
	str ip, [sp]
	blx lr
	cmp r0, #0
	movne r0, #1
	add sp, sp, #4
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_022F82C0:
	mov r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end GsUdpUnrecognizedMsgCB

	arm_func_start GsUdpConnAttemptCB
GsUdpConnAttemptCB: ; 0x022F82CC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x60
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl GsUdpEngineGetEngine
	ldr r1, [sp, #0x80]
	mov r4, r0
	cmp r1, #0x10
	blt _022F8390
	ldr r3, [sp, #0x7c]
	add ip, sp, #0x24
	mov r2, #8
_022F8300:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	bne _022F8300
	str r6, [sp, #0x18]
	strh r5, [sp, #0x1c]
	str r7, [sp, #0x20]
	ldr r0, [r4, #4]
	add r1, sp, #0x18
	bl ArrayAppend
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #8]
	ldr r2, _022F83F8 ; =GsUdpMsgHandlerCompare
	add r1, sp, #0x24
	bl ArraySearch
	mvn r1, #0
	cmp r0, r1
	beq _022F8390
	ldr r5, _022F83FC ; =GsUdpClosedRoutingCB
	ldr r4, _022F8400 ; =GsUdpConnectedRoutingCB
	ldr r3, _022F8404 ; =GsUdpPingRoutingCB
	ldr r2, _022F8408 ; =GsUdpReceivedRoutingCB
	ldr r0, [sp, #0x20]
	add r1, sp, #8
	str r5, [sp, #0x10]
	str r4, [sp, #8]
	str r3, [sp, #0x14]
	str r2, [sp, #0xc]
	bl gt2Accept
	add sp, sp, #0x60
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F8390:
	ldr ip, [r4, #0x20]
	cmp ip, #0
	beq _022F83C8
	ldr r0, [sp, #0x80]
	ldr r2, [sp, #0x78]
	str r0, [sp]
	ldr r4, [r4, #0x2c]
	ldr r3, [sp, #0x7c]
	mov r0, r6
	mov r1, r5
	str r4, [sp, #4]
	blx ip
	add sp, sp, #0x60
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F83C8:
	mov r1, #0
	mov r0, r7
	mov r2, r1
	bl gt2Reject
	ldr r0, [r4, #4]
	bl ArrayLength
	mov r1, r0
	ldr r0, [r4, #4]
	sub r1, r1, #1
	bl ArrayRemoveAt_Gsi
	add sp, sp, #0x60
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F83F8: .word GsUdpMsgHandlerCompare
_022F83FC: .word GsUdpClosedRoutingCB
_022F8400: .word GsUdpConnectedRoutingCB
_022F8404: .word GsUdpPingRoutingCB
_022F8408: .word GsUdpReceivedRoutingCB
	arm_func_end GsUdpConnAttemptCB

	arm_func_start GsUdpEngineIsInitialized
GsUdpEngineIsInitialized: ; 0x022F840C
	stmdb sp!, {r3, lr}
	bl GsUdpEngineGetEngine
	ldr r0, [r0, #0xc]
	ldmia sp!, {r3, pc}
	arm_func_end GsUdpEngineIsInitialized

	arm_func_start GsUdpEngineInitialize
GsUdpEngineInitialize: ; 0x022F841C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x1c
	mov r6, r1
	mov r7, r0
	mov r5, r2
	mov r8, r3
	bl GsUdpEngineGetEngine
	mov r4, r0
	cmp r6, #0
	ldreq r6, _022F8560 ; =0x000005DC
	cmp r5, #0
	ldr r0, [sp, #0x48]
	str r8, [r4, #0x24]
	str r0, [r4, #0x28]
	ldr r1, [sp, #0x38]
	ldr r0, [sp, #0x3c]
	str r1, [r4, #0x10]
	str r0, [r4, #0x14]
	ldr r1, [sp, #0x40]
	ldr r0, [sp, #0x44]
	str r1, [r4, #0x18]
	str r0, [r4, #0x1c]
	ldr r3, [sp, #0x4c]
	ldreq r5, _022F8564 ; =0x000005B4
	add r2, sp, #4
	mov r1, r7
	mov r0, #0
	str r3, [r4, #0x20]
	bl gt2AddressToString
	ldr r7, _022F8568 ; =GsUdpSocketError
	add r1, sp, #4
	mov r0, r4
	mov r2, r5
	mov r3, r6
	str r7, [sp]
	bl Gt2CreateSocket
	cmp r0, #0
	addne sp, sp, #0x1c
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r0, #0xc
	mov r1, #1
	mov r2, #0
	bl ArrayNew
	cmp r0, #0
	str r0, [r4, #4]
	addeq sp, sp, #0x1c
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r2, _022F856C ; =GsUdpMsgHandlerFree
	mov r0, #0x3c
	mov r1, #1
	bl ArrayNew
	cmp r0, #0
	str r0, [r4, #8]
	addeq sp, sp, #0x1c
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r0, [r4]
	ldr r1, _022F8570 ; =GsUdpUnrecognizedMsgCB
	bl gt2SetUnrecognizedMessageCallback
	ldr r0, [r4]
	ldr r1, _022F8574 ; =GsUdpConnAttemptCB
	bl gt2Listen
	ldr r0, [r4]
	bl gt2GetLocalIP
	str r0, [r4, #0x34]
	ldr r0, [r4]
	bl gt2GetLocalPort
	strh r0, [r4, #0x38]
	mov r2, #0
	ldr r1, [sp, #0x50]
	str r2, [r4, #0x30]
	mov r0, #1
	str r0, [r4, #0xc]
	cmp r1, #0
	strne r1, [r4, #0x2c]
	streq r2, [r4, #0x2c]
	mov r0, #0
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022F8560: .word 0x000005DC
_022F8564: .word 0x000005B4
_022F8568: .word GsUdpSocketError
_022F856C: .word GsUdpMsgHandlerFree
_022F8570: .word GsUdpUnrecognizedMsgCB
_022F8574: .word GsUdpConnAttemptCB
	arm_func_end GsUdpEngineInitialize

	arm_func_start GsUdpEngineGetPeerState
GsUdpEngineGetPeerState: ; 0x022F8578
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	bne _022F85B4
	mov r0, #3
	str r0, [r5]
	add sp, sp, #0x10
	mov r0, #0xb
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F85B4:
	str r7, [sp, #4]
	strh r6, [sp, #8]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #4]
	ldr r2, _022F8618 ; =GsUdpRemotePeerCompare
	add r1, sp, #4
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	bne _022F85F8
	mov r0, #3
	str r0, [r5]
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F85F8:
	ldr r0, [r4, #4]
	bl ArrayNth
	ldr r0, [r0, #8]
	bl gt2GetConnectionState
	str r0, [r5]
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F8618: .word GsUdpRemotePeerCompare
	arm_func_end GsUdpEngineGetPeerState

	arm_func_start GsUdpEngineStartTalkingToPeer
GsUdpEngineStartTalkingToPeer: ; 0x022F861C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x84
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x84
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	cmp r8, #0
	cmpne r7, #0
	addeq sp, sp, #0x84
	moveq r0, #0xa
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	str r8, [sp, #0x60]
	strh r7, [sp, #0x64]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #4]
	ldr r2, _022F8830 ; =GsUdpRemotePeerCompare
	add r1, sp, #0x60
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F8728
	ldr r0, [r4, #4]
	bl ArrayNth
	mov r5, r0
	ldr r0, [r5, #8]
	bl gt2GetConnectionState
	cmp r0, #1
	addeq sp, sp, #0x84
	moveq r0, #5
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	cmp r0, #0
	bne _022F8824
	add r3, sp, #0x24
	mov r2, #8
_022F86C8:
	ldrb r1, [r6]
	ldrb r0, [r6, #1]
	add r6, r6, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F86C8
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #8]
	ldr r2, _022F8834 ; =GsUdpMsgHandlerCompare
	add r1, sp, #0x24
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F8824
	ldr r0, [r4, #8]
	bl ArrayNth
	ldr r0, [r0, #0x20]
	mov r1, r5
	bl ArrayAppend
	b _022F8824
_022F8728:
	add r2, sp, #0x6c
	mov r0, r8
	mov r1, r7
	bl gt2AddressToString
	ldr r3, _022F8838 ; =GsUdpClosedRoutingCB
	ldr r2, _022F883C ; =GsUdpConnectedRoutingCB
	ldr r1, _022F8840 ; =GsUdpPingRoutingCB
	ldr r0, _022F8844 ; =GsUdpReceivedRoutingCB
	str r3, [sp, #0x1c]
	str r2, [sp, #0x14]
	str r1, [sp, #0x20]
	str r0, [sp, #0x18]
	mov r0, #0x10
	str r0, [sp]
	add r0, sp, #0x14
	str r5, [sp, #4]
	str r0, [sp, #8]
	mov r0, #0
	str r0, [sp, #0xc]
	ldr r0, [r4]
	add r1, sp, #0x68
	add r2, sp, #0x6c
	mov r3, r6
	bl gt2Connect
	ldr r0, [r4, #4]
	add r1, sp, #0x60
	bl ArrayAppend
	add r3, sp, #0x24
	mov r2, #8
_022F879C:
	ldrb r1, [r6]
	ldrb r0, [r6, #1]
	add r6, r6, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F879C
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #8]
	ldr r2, _022F8834 ; =GsUdpMsgHandlerCompare
	add r1, sp, #0x24
	bl ArraySearch
	mov r5, r0
	mvn r0, #0
	cmp r5, r0
	ldreq r0, [r4, #0x30]
	addeq r0, r0, #1
	streq r0, [r4, #0x30]
	beq _022F8824
	ldr r0, [r4, #4]
	bl ArrayLength
	mov r1, r0
	ldr r0, [r4, #4]
	sub r1, r1, #1
	bl ArrayNth
	str r0, [sp, #0x10]
	ldr r0, [r4, #8]
	mov r1, r5
	bl ArrayNth
	ldr r0, [r0, #0x20]
	add r1, sp, #0x10
	bl ArrayAppend
_022F8824:
	mov r0, #0
	add sp, sp, #0x84
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022F8830: .word GsUdpRemotePeerCompare
_022F8834: .word GsUdpMsgHandlerCompare
_022F8838: .word GsUdpClosedRoutingCB
_022F883C: .word GsUdpConnectedRoutingCB
_022F8840: .word GsUdpPingRoutingCB
_022F8844: .word GsUdpReceivedRoutingCB
	arm_func_end GsUdpEngineStartTalkingToPeer

	arm_func_start GsUdpEngineSendMessage
GsUdpEngineSendMessage: ; 0x022F8848
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x28
	mov sb, r0
	mov r5, r1
	mov r8, r2
	mov r7, r3
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x28
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldrsb r0, [r8]
	mov r3, #0
	ldr r2, _022F8984 ; =GsUdpRemotePeerCompare
	cmp r0, #0
	ldrne r0, [sp, #0x48]
	str sb, [sp, #0x1c]
	strh r5, [sp, #0x20]
	addne r6, r0, #0x10
	str r3, [sp]
	ldr r0, [r4, #4]
	add r1, sp, #0x1c
	ldreq r6, [sp, #0x48]
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	bne _022F88DC
	add r2, sp, #4
	mov r0, sb
	mov r1, r5
	bl gt2AddressToString
	add sp, sp, #0x28
	mov r0, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F88DC:
	ldr r0, [r4, #4]
	bl ArrayNth
	mov r4, r0
	ldr r0, [r4, #8]
	bl gt2GetOutgoingBufferSize
	cmp r6, r0
	ble _022F890C
	ldr r0, [sp, #0x4c]
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0xc
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F890C:
	mov r0, r6
	bl gsimalloc__cfg
	mov r5, r0
	mov r3, r5
	mov r2, #8
_022F8920:
	ldrb r1, [r8]
	ldrb r0, [r8, #1]
	add r8, r8, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F8920
	ldr r2, [sp, #0x48]
	mov r1, r7
	add r0, r5, #0x10
	bl memcpy
	ldr r0, [r4, #8]
	ldr r3, [sp, #0x4c]
	mov r1, r5
	mov r2, r6
	bl Gt2Send
	mov r4, r0
	mov r0, r5
	bl gsifree__cfg
	cmp r4, #0
	movne r0, #8
	moveq r0, #0
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022F8984: .word GsUdpRemotePeerCompare
	arm_func_end GsUdpEngineSendMessage

	arm_func_start GsUdpEngineThink
GsUdpEngineThink: ; 0x022F8988
	stmdb sp!, {r3, lr}
	bl GsUdpEngineGetEngine
	ldr r1, [r0, #0xc]
	cmp r1, #0
	moveq r0, #3
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0]
	bl gt2Think
	mov r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end GsUdpEngineThink

	arm_func_start GsUdpEngineShutdown
GsUdpEngineShutdown: ; 0x022F89B0
	stmdb sp!, {r4, lr}
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	moveq r0, #3
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4]
	bl gt2CloseSocket
	ldr r0, [r4, #8]
	bl ArrayFree
	ldr r0, [r4, #4]
	bl ArrayFree
	mov r0, #0
	str r0, [r4, #0xc]
	ldmia sp!, {r4, pc}
	arm_func_end GsUdpEngineShutdown

	arm_func_start GsUdpEngineGetLocalPort
GsUdpEngineGetLocalPort: ; 0x022F89F0
	stmdb sp!, {r3, lr}
	bl GsUdpEngineGetEngine
	ldr r1, [r0, #0xc]
	cmp r1, #0
	ldrneh r0, [r0, #0x38]
	moveq r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end GsUdpEngineGetLocalPort

	arm_func_start GsUdpEngineAddMsgHandler
GsUdpEngineAddMsgHandler: ; 0x022F8A0C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x3c
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x3c
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldrsb r0, [r8]
	cmp r0, #0
	addeq sp, sp, #0x3c
	moveq r0, #0xa
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldrsb r0, [r7]
	cmp r0, #0
	addeq sp, sp, #0x3c
	moveq r0, #0xa
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r2, [sp, #0x58]
	ldr r1, [sp, #0x5c]
	ldr r0, [sp, #0x60]
	str r2, [sp, #0x24]
	add r3, sp, #0
	str r5, [sp, #0x2c]
	str r1, [sp, #0x30]
	str r0, [sp, #0x28]
	str r6, [sp, #0x34]
	mov r2, #8
_022F8A90:
	ldrb r1, [r8]
	ldrb r0, [r8, #1]
	add r8, r8, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F8A90
	add r3, sp, #0x10
	mov r2, #8
_022F8AB8:
	ldrb r1, [r7]
	ldrb r0, [r7, #1]
	add r7, r7, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F8AB8
	mov r0, #4
	mov r1, #1
	mov r2, #0
	bl ArrayNew
	str r0, [sp, #0x20]
	cmp r0, #0
	addeq sp, sp, #0x3c
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r0, [sp, #0x64]
	add r1, sp, #0
	str r0, [sp, #0x38]
	ldr r0, [r4, #8]
	bl ArrayAppend
	mov r0, #0
	add sp, sp, #0x3c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	arm_func_end GsUdpEngineAddMsgHandler

	arm_func_start GsUdpEngineRemoveMsgHandler
GsUdpEngineRemoveMsgHandler: ; 0x022F8B1C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x40
	mov r5, r0
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x40
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r5, #0
	ldrnesb r0, [r5]
	cmpne r0, #0
	addeq sp, sp, #0x40
	moveq r0, #0xa
	ldmeqia sp!, {r3, r4, r5, pc}
	add r3, sp, #0x14
	mov r2, #8
_022F8B64:
	ldrb r1, [r5]
	ldrb r0, [r5, #1]
	add r5, r5, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F8B64
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #8]
	ldr r2, _022F8BC0 ; =GsUdpMsgHandlerCompare2
	add r1, sp, #4
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F8BB4
	ldr r0, [r4, #8]
	bl ArrayDeleteAt
_022F8BB4:
	mov r0, #0
	add sp, sp, #0x40
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F8BC0: .word GsUdpMsgHandlerCompare2
	arm_func_end GsUdpEngineRemoveMsgHandler

	arm_func_start GsUdpEngineNoMoreMsgHandlers
GsUdpEngineNoMoreMsgHandlers: ; 0x022F8BC4
	stmdb sp!, {r3, lr}
	bl GsUdpEngineGetEngine
	ldr r1, [r0, #0xc]
	cmp r1, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0, #8]
	bl ArrayLength
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end GsUdpEngineNoMoreMsgHandlers

	arm_func_start GsUdpEngineNoApp
GsUdpEngineNoApp: ; 0x022F8BF4
	stmdb sp!, {r3, lr}
	bl GsUdpEngineGetEngine
	ldr r1, [r0, #0xc]
	cmp r1, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	ldr r1, [r0, #0x14]
	cmp r1, #0
	ldreq r1, [r0, #0x20]
	cmpeq r1, #0
	ldreq r1, [r0, #0x10]
	cmpeq r1, #0
	ldreq r1, [r0, #0x24]
	cmpeq r1, #0
	ldreq r1, [r0, #0x18]
	cmpeq r1, #0
	ldreq r1, [r0, #0x1c]
	cmpeq r1, #0
	ldreq r0, [r0, #0x28]
	cmpeq r0, #0
	movne r0, #0
	moveq r0, #1
	ldmia sp!, {r3, pc}
	arm_func_end GsUdpEngineNoApp

	arm_func_start GsUdpEngineGetPeerOutBufferFreeSpace
GsUdpEngineGetPeerOutBufferFreeSpace: ; 0x022F8C50
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x10
	mov r6, r0
	mov r5, r1
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	str r6, [sp, #4]
	strh r5, [sp, #8]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #4]
	ldr r2, _022F8CCC ; =GsUdpRemotePeerCompare
	add r1, sp, #4
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, [r4, #4]
	bl ArrayNth
	ldr r0, [r0, #8]
	bl gt2GetOutgoingBufferFreeSpace
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F8CCC: .word GsUdpRemotePeerCompare
	arm_func_end GsUdpEngineGetPeerOutBufferFreeSpace

	arm_func_start GsXmlWriterGetData
GsXmlWriterGetData: ; 0x022F8CD0
	ldr r0, [r0]
	bx lr
	arm_func_end GsXmlWriterGetData

	arm_func_start GsXmlWriterGetDataLength
GsXmlWriterGetDataLength: ; 0x022F8CD8
	ldr r0, [r0, #4]
	bx lr
	arm_func_end GsXmlWriterGetDataLength

	arm_func_start GhiResizeBuffer
GhiResizeBuffer: ; 0x022F8CE0
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r1, #0
	movle r0, #0
	ldmleia sp!, {r3, r4, r5, pc}
	ldmib r5, {r0, r2}
	add r4, r2, r1
	mov r1, r4
	bl gsirealloc
	cmp r0, #0
	moveq r0, #0
	stmneib r5, {r0, r4}
	movne r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiResizeBuffer

	arm_func_start GhiInitBuffer
GhiInitBuffer: ; 0x022F8D20
	stmdb sp!, {r4, lr}
	mov r4, r1
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r4, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r2, #0
	movle r0, #0
	ldmleia sp!, {r4, pc}
	cmp r3, #0
	movle r0, #0
	ldmleia sp!, {r4, pc}
	str r0, [r4]
	mov ip, #0
	str ip, [r4, #4]
	str ip, [r4, #8]
	str ip, [r4, #0xc]
	str ip, [r4, #0x10]
	str r3, [r4, #0x14]
	str ip, [r4, #0x18]
	str ip, [r4, #0x1c]
	mov r0, r4
	mov r1, r2
	str ip, [r4, #0x20]
	bl GhiResizeBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #4]
	mov r1, #0
	strb r1, [r0]
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end GhiInitBuffer

	arm_func_start GhiInitFixedBuffer
GhiInitFixedBuffer: ; 0x022F8DAC
	cmp r0, #0
	moveq r0, #0
	bxeq lr
	cmp r1, #0
	moveq r0, #0
	bxeq lr
	cmp r2, #0
	moveq r0, #0
	bxeq lr
	cmp r3, #0
	movle r0, #0
	bxle lr
	stmia r1, {r0, r2, r3}
	mov r2, #0
	str r2, [r1, #0xc]
	str r2, [r1, #0x10]
	str r2, [r1, #0x14]
	mov r0, #1
	str r0, [r1, #0x18]
	str r0, [r1, #0x1c]
	str r2, [r1, #0x20]
	ldr r1, [r1, #4]
	strb r2, [r1]
	bx lr
	arm_func_end GhiInitFixedBuffer

	arm_func_start GhiInitReadOnlyBuffer
GhiInitReadOnlyBuffer: ; 0x022F8E0C
	cmp r0, #0
	moveq r0, #0
	bxeq lr
	cmp r1, #0
	moveq r0, #0
	bxeq lr
	cmp r2, #0
	moveq r0, #0
	bxeq lr
	cmp r3, #0
	movle r0, #0
	bxle lr
	stmia r1, {r0, r2, r3}
	mov r0, #0
	str r0, [r1, #0x10]
	str r0, [r1, #0x14]
	mov r0, #1
	str r0, [r1, #0x18]
	str r0, [r1, #0x1c]
	str r0, [r1, #0x20]
	str r3, [r1, #0xc]
	bx lr
	arm_func_end GhiInitReadOnlyBuffer

	arm_func_start GhiFreeBuffer
GhiFreeBuffer: ; 0x022F8E64
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldrne r0, [r4, #4]
	cmpne r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #0x1c]
	cmp r1, #0
	bne _022F8E88
	bl gsifree__cfg
_022F8E88:
	mov r0, r4
	mov r1, #0
	mov r2, #0x24
	bl memset
	ldmia sp!, {r4, pc}
	arm_func_end GhiFreeBuffer

	arm_func_start ghiAppendDataToBuffer
ghiAppendDataToBuffer: ; 0x022F8E9C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r7, r0
	mov r6, r1
	mov r5, r2
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r6, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r5, #0
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r7, #0x20]
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r5, #0
	bne _022F8EF0
	mov r0, r6
	bl strlen
	mov r5, r0
_022F8EF0:
	ldr r1, [r7, #0xc]
	ldr r0, [r7, #8]
	add r4, r1, r5
	cmp r4, r0
	blt _022F8F6C
_022F8F04:
	ldr r0, [r7, #0x18]
	cmp r0, #0
	beq _022F8F30
	ldr r0, [r7]
	mov r1, #1
	str r1, [r0, #0x120]
	ldr r0, [r7]
	mov r1, #2
	str r1, [r0, #0x3c]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F8F30:
	ldr r1, [r7, #0x14]
	mov r0, r7
	bl GhiResizeBuffer
	cmp r0, #0
	bne _022F8F60
	ldr r0, [r7]
	mov r2, #1
	str r2, [r0, #0x120]
	ldr r1, [r7]
	mov r0, #0
	str r2, [r1, #0x3c]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F8F60:
	ldr r0, [r7, #8]
	cmp r4, r0
	bge _022F8F04
_022F8F6C:
	ldr r3, [r7, #4]
	ldr r0, [r7, #0xc]
	mov r1, r6
	mov r2, r5
	add r0, r3, r0
	bl memcpy
	str r4, [r7, #0xc]
	ldr r0, [r7, #4]
	mov r1, #0
	strb r1, [r0, r4]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end ghiAppendDataToBuffer

	arm_func_start GhiEncryptDataToBuffer
GhiEncryptDataToBuffer: ; 0x022F8F9C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0xc
	mov r6, #0
	movs sl, r0
	str r6, [sp, #8]
	mov sb, r1
	mov r8, r2
	addeq sp, sp, #0xc
	moveq r0, r6
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	cmp sb, #0
	addeq sp, sp, #0xc
	moveq r0, r6
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	cmp r8, #0
	addlt sp, sp, #0xc
	movlt r0, r6
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [sl, #0x20]
	cmp r0, #0
	addne sp, sp, #0xc
	movne r0, r6
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [sl]
	ldr r0, [r1, #0x194]
	cmp r0, #0
	ldrne r0, [r1, #0x19c]
	cmpne r0, #0
	bne _022F9028
	mov r0, sl
	mov r1, sb
	mov r2, r8
	bl ghiAppendDataToBuffer
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F9028:
	cmp r8, #0
	bne _022F903C
	mov r0, sb
	bl strlen
	mov r8, r0
_022F903C:
	cmp r8, #0
	addeq sp, sp, #0xc
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [sl, #8]
	ldr r0, [sl, #0xc]
	ldr r5, _022F910C ; =0x00003F01
	sub r0, r1, r0
	str r0, [sp, #8]
	add r4, sp, #8
_022F9064:
	ldr r1, [sl, #0xc]
	ldmia sl, {r0, r2}
	add r1, r2, r1
	stmia sp, {r1, r4}
	cmp r8, r5
	movlt r7, r8
	ldr ip, [r0, #0x1a8]
	mov r3, r8
	add r1, r0, #0x190
	add r2, sb, r6
	movge r7, r5
	blx ip
	cmp r0, #2
	bne _022F90CC
	ldr r1, [sl, #0x14]
	mov r0, sl
	bl GhiResizeBuffer
	cmp r0, #0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [sl, #8]
	ldr r0, [sl, #0xc]
	sub r0, r1, r0
	str r0, [sp, #8]
	b _022F90F8
_022F90CC:
	cmp r0, #1
	bne _022F90EC
	ldr r1, [sl, #8]
	ldr r0, [sp, #8]
	add r6, r6, r7
	sub r0, r1, r0
	str r0, [sl, #0xc]
	b _022F90F8
_022F90EC:
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F90F8:
	cmp r6, r8
	blt _022F9064
	mov r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F910C: .word 0x00003F01
	arm_func_end GhiEncryptDataToBuffer

