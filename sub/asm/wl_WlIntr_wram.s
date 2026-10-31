	.include "asm/macros.inc"
	.include "asm/include/wl_WlIntr_wram.inc"

	.text

	arm_func_start WlIntr
WlIntr: ; 0x037F92DC
	stmdb sp!, {r4, r5, r6, lr}
	ldr r5, _037F93A8 ; =0x04808010
	mov r4, #1
_037F92E8:
	ldrh r1, [r5]
	ldrh r0, [r5, #2]
	ands r6, r1, r0
	beq _037F9390
	tst r6, #0x80
	beq _037F9304
	bl WlIntrStartTx
_037F9304:
	tst r6, #0x40
	beq _037F9310
	bl WlIntrStartRx
_037F9310:
	tst r6, #0x8000
	beq _037F931C
	bl WlIntrPreTbtt
_037F931C:
	tst r6, #0x4000
	beq _037F9328
	bl WlIntrTbtt
_037F9328:
	tst r6, #0x2000
	beq _037F9334
	bl WlIntrActEnd
_037F9334:
	tst r6, #0x800
	beq _037F9340
	bl sub_027EB830
_037F9340:
	tst r6, #8
	beq _037F934C
	bl WlIntrTxErr
_037F934C:
	tst r6, #4
	beq _037F9358
	bl WlIntrRxCntup
_037F9358:
	tst r6, #1
	beq _037F9364
	bl WlIntrRxEnd
_037F9364:
	tst r6, #0x30
	beq _037F9370
	bl WlIntrCntOvf
_037F9370:
	tst r6, #2
	beq _037F937C
	bl WlIntrTxEnd
_037F937C:
	tst r6, #0x1000
	beq _037F92E8
	mov r0, r4
	bl WlIntrMpEnd
	b _037F92E8
_037F9390:
	ldr r1, _037F93AC ; =0x0380FFF8
	ldr r0, [r1]
	orr r0, r0, #0x1000000
	str r0, [r1]
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_037F93A8: .word 0x04808010
_037F93AC: .word 0x0380FFF8
	arm_func_end WlIntr

	arm_func_start WlIntrPreTbtt
WlIntrPreTbtt: ; 0x037F93B0
	stmdb sp!, {r4, lr}
	ldr r1, _037F9434 ; =0x0380FFF4
	ldr r0, _037F9438 ; =0x04808010
	ldr r2, [r1]
	mov r1, #0x8000
	strh r1, [r0]
	add r4, r2, #0x344
	ldrh r0, [r4, #8]
	cmp r0, #0x40
	bne _037F9424
	ldrh r0, [r4, #0x7e]
	cmp r0, #0
	beq _037F9424
	ldrh r1, [r4, #0x72]
	ldrh r0, [r4, #0x70]
	cmp r1, r0
	bne _037F9424
	ldrh r0, [r4, #0x80]
	add r0, r0, #1
	strh r0, [r4, #0x80]
	ldrh r1, [r4, #0x80]
	ldrh r0, [r4, #0x7e]
	cmp r1, r0
	bls _037F9424
	mov r2, #0
	mov r0, #1
	mov r1, #0xd
	strh r2, [r4, #0x80]
	bl AddTask
_037F9424:
	mov r0, #1
	strh r0, [r4, #0x10]
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037F9434: .word 0x0380FFF4
_037F9438: .word 0x04808010
	arm_func_end WlIntrPreTbtt

	arm_func_start WlIntrTbtt
WlIntrTbtt: ; 0x037F943C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r6, _037F96C0 ; =0x0380FFF4
	ldr r2, _037F96C4 ; =0x04808010
	ldr r3, [r6]
	mov r0, #0x4000
	strh r0, [r2]
	add r4, r3, #0x344
	ldrh r1, [r4, #0xc]
	add r0, r3, #0x2c
	cmp r1, #1
	add r5, r3, #0x31c
	add r7, r0, #0x400
	beq _037F9484
	cmp r1, #2
	beq _037F9538
	cmp r1, #3
	beq _037F957C
	b _037F96B8
_037F9484:
	ldr r1, [r7, #0x80]
	ldrh r6, [r6, #-4]
	ldrh r0, [r4, #0x96]
	add r1, r1, #0x24
	add r8, r1, r0
	add r0, r8, #8
	and r1, r6, #0xff
	bl WL_WriteByte
	mov r1, r6, lsr #8
	add r0, r8, #9
	and r1, r1, #0xff
	bl WL_WriteByte
	ldrh r0, [r4, #0xe]
	cmp r0, #1
	bne _037F94D8
	ldr r1, _037F96C8 ; =0x04808134
	ldrh r2, [r5, #0x20]
	ldrh r0, [r1]
	add r0, r2, r0
	add r0, r0, #1
	strh r0, [r1]
_037F94D8:
	ldr r0, _037F96C0 ; =0x0380FFF4
	ldr r1, _037F96CC ; =0x048080B6
	ldr r0, [r0]
	add r0, r0, #0x500
	ldrh r3, [r0, #0x2e]
	ldrh r2, [r0, #0x32]
	mvn r3, r3
	orr r2, r3, r2
	strh r2, [r0, #0x30]
	ldrh r0, [r1]
	tst r0, #0x18
	bne _037F9514
	and r0, r0, #6
	cmp r0, #2
	bne _037F9528
_037F9514:
	ldr r0, [r7, #0x8c]
	bic r0, r0, #2
	str r0, [r7, #0x8c]
	bl SetParentTbttTxq
	b _037F96B8
_037F9528:
	ldr r0, [r7, #0x8c]
	orr r0, r0, #2
	str r0, [r7, #0x8c]
	b _037F96B8
_037F9538:
	ldrh r0, [r4, #0x12]
	cmp r0, #0
	ldreq r1, _037F96D0 ; =0x0000FFFF
	addeq r0, r2, #0x124
	streqh r1, [r0]
	beq _037F9568
	add r1, r2, #0x124
	ldrh r2, [r5, #0x20]
	ldrh r0, [r1]
	add r0, r2, r0
	add r0, r0, #1
	strh r0, [r1]
_037F9568:
	ldrh r0, [r4, #0x1a]
	cmp r0, #2
	bne _037F957C
	mov r0, #2
	bl WSetPowerState
_037F957C:
	ldrh r0, [r4, #8]
	cmp r0, #0x40
	movne r1, #1
	bne _037F95C8
	ldrh r0, [r4, #0x72]
	mov r1, #0
	cmp r0, #1
	ldrh r0, [r4, #0x14]
	moveq r1, #1
	cmp r0, #0
	beq _037F95C8
	ldrh r0, [r4, #0x76]
	cmp r0, #1
	beq _037F95C4
	cmp r0, #0
	ldreqh r0, [r4, #0x74]
	cmpeq r0, #1
	bne _037F95C8
_037F95C4:
	mov r1, #1
_037F95C8:
	cmp r1, #0
	ldr r1, _037F96D4 ; =0x04808038
	ldrneh r0, [r1]
	orrne r0, r0, #1
	strneh r0, [r1]
	ldreqh r0, [r1]
	biceq r0, r0, #1
	streqh r0, [r1]
	ldr r1, _037F96D8 ; =0x04808118
	mov r8, #0
	ldrh r0, [r1]
	mov r6, #2
	cmp r0, #0xa
	movhi r0, #0
	strhih r0, [r1, #-0xd0]
	ldrh r0, [r4, #0x72]
	mov r5, r8
	sub r0, r0, #1
	strh r0, [r4, #0x72]
	ldrh r0, [r4, #0x72]
	mov sl, #0x14
	cmp r0, #0
	ldreqh r0, [r4, #0x70]
	streqh r0, [r4, #0x72]
	ldrh r1, [r4, #0x76]
	sub r0, r1, #1
	strh r0, [r4, #0x76]
	cmp r1, #0
	ldreqh r0, [r4, #0x74]
	subeq r0, r0, #1
	streqh r0, [r4, #0x76]
	mov r4, #0xe
_037F9648:
	mul r1, r8, sl
	ldrh r0, [r7, r1]
	add sb, r7, r1
	cmp r0, #0
	beq _037F96A0
	ldr r0, [sb, #0xc]
	ldrh r1, [r0, #8]
	cmp r1, #0
	bne _037F96A0
	bl CheckFrameTimeout
	cmp r0, #0
	beq _037F96A0
	mov r0, r8
	bl ResetTxqPri
	ldr r1, [sb, #8]
	mov r0, r5
	strh r6, [r1]
	mov r1, r4
	bl AddTask
	ldrh r0, [r7, #0xae]
	add r0, r0, #1
	strh r0, [r7, #0xae]
_037F96A0:
	add r8, r8, #1
	cmp r8, #2
	blo _037F9648
	ldr r0, _037F96DC ; =0x048080AE
	mov r1, #0xd
	strh r1, [r0]
_037F96B8:
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_037F96C0: .word 0x0380FFF4
_037F96C4: .word 0x04808010
_037F96C8: .word 0x04808134
_037F96CC: .word 0x048080B6
_037F96D0: .word 0x0000FFFF
_037F96D4: .word 0x04808038
_037F96D8: .word 0x04808118
_037F96DC: .word 0x048080AE
	arm_func_end WlIntrTbtt

	arm_func_start WlIntrActEnd
WlIntrActEnd: ; 0x037F96E0
	ldr r0, _037F9744 ; =0x0380FFF4
	ldr r1, _037F9748 ; =0x04808010
	ldr r2, [r0]
	mov r0, #0x2000
	strh r0, [r1]
	mov r0, #0xd
	add r2, r2, #0x344
	strh r0, [r1, #0x9c]
	ldrh r0, [r2, #0x1a]
	cmp r0, #1
	moveq r0, #2
	streqh r0, [r2, #0x1a]
	bxeq lr
	cmp r0, #2
	moveq r0, #0
	streqh r0, [r2, #0x1a]
	bxeq lr
	ldrh r0, [r2, #0xc]
	cmp r0, #2
	bxne lr
	ldrh r0, [r2, #8]
	cmp r0, #0x40
	movne r0, #0
	strneh r0, [r1, #0x38]
	bx lr
	.align 2, 0
_037F9744: .word 0x0380FFF4
_037F9748: .word 0x04808010
	arm_func_end WlIntrActEnd

	arm_func_start WlIntrCntOvf
WlIntrCntOvf: ; 0x037F974C
	stmdb sp!, {r3, lr}
	bl WUpdateCounter
	ldr r1, _037F9774 ; =0x048081AC
	ldr r2, _037F9778 ; =0x0000FFFF
	sub r0, r1, #0x19c
	strh r2, [r1]
	mov r1, #0x30
	strh r1, [r0]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037F9774: .word 0x048081AC
_037F9778: .word 0x0000FFFF
	arm_func_end WlIntrCntOvf

	arm_func_start WlIntrTxErr
WlIntrTxErr: ; 0x037F977C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _037F9880 ; =0x04808010
	mov r2, #8
	ldr r0, _037F9884 ; =0x0380FFF4
	strh r2, [r1]
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x3a]
	mov r0, r0, lsl #0x1b
	movs r0, r0, lsr #0x1f
	beq _037F97C4
	add r0, r1, #0x18c
	ldrh r0, [r0]
	tst r0, #1
	addeq r1, r1, #0x280
	ldreqh r0, [r1]
	eoreq r0, r0, #1
	streqh r0, [r1]
_037F97C4:
	ldr r0, _037F9884 ; =0x0380FFF4
	ldr r1, [r0]
	add r0, r1, #0x600
	ldrh r0, [r0, #0x90]
	tst r0, #8
	beq _037F9878
	ldr r4, _037F9888 ; =0x04808032
	add r0, r1, #0x2c
	mov r2, #0
	add r1, r1, #0x344
	add r3, r0, #0x400
	mov r5, r2
	mov lr, #0x8000
	mov ip, #0x14
_037F97FC:
	mul r6, r2, ip
	ldrh r0, [r3, r6]
	add r6, r3, r6
	cmp r0, #0
	beq _037F986C
	ldr r0, [r6, #8]
	ldrh r6, [r0, #0xc]
	tst r6, #0x4000
	beq _037F986C
	ldrh r6, [r0, #4]
	tst r6, #0xff
	beq _037F986C
	ldrh r6, [r0, #0xa]
	add r7, r0, #0xc
	add r6, r7, r6
	sub r6, r6, #7
	bic r7, r6, #1
	ldrh r6, [r7]
	cmp r6, #0
	ldreqh r6, [r7, #2]
	cmpeq r6, #0
	bne _037F986C
	strh r5, [r0, #4]
	strh r5, [r4]
	strh lr, [r4]
	ldrh r0, [r1, #0xba]
	add r0, r0, #1
	strh r0, [r1, #0xba]
_037F986C:
	add r2, r2, #1
	cmp r2, #3
	blo _037F97FC
_037F9878:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037F9880: .word 0x04808010
_037F9884: .word 0x0380FFF4
_037F9888: .word 0x04808032
	arm_func_end WlIntrTxErr

	arm_func_start WlIntrRxCntup
WlIntrRxCntup: ; 0x037F988C
	stmdb sp!, {r3, lr}
	ldr r1, _037F99EC ; =0x0380FFF4
	ldr ip, _037F99F0 ; =0x04808010
	ldr r2, [r1]
	mov r0, #4
	strh r0, [ip]
	ldr r0, [r1]
	add r1, ip, #0x198
	add r0, r0, #0x600
	ldrh r3, [r0, #0x90]
	add r0, r2, #0xdc
	add r2, r2, #0x2c
	ldrh r1, [r1]
	tst r3, #8
	add r0, r0, #0x400
	add r3, r2, #0x400
	beq _037F997C
	tst r1, #0x400
	beq _037F997C
	ldrh ip, [ip, #0xa0]
	tst ip, #1
	ldrneh r2, [r3]
	cmpne r2, #0
	bne _037F9938
	tst ip, #4
	ldrneh r2, [r3, #0x14]
	cmpne r2, #0
	bne _037F9938
	tst ip, #8
	ldrneh r2, [r3, #0x28]
	cmpne r2, #0
	bne _037F9938
	ldr r2, _037F99F4 ; =0x0480819C
	ldrh r2, [r2]
	tst r2, #1
	bne _037F9938
	ldr r3, _037F99F8 ; =0x04808032
	mov ip, #0
	strh ip, [r3]
	mov r2, #0x8000
	strh r2, [r3]
	strh ip, [r0, #2]
	b _037F997C
_037F9938:
	ldrh r3, [r0, #2]
	add r2, r3, #1
	strh r2, [r0, #2]
	cmp r3, #0xc
	bls _037F997C
	ldr r3, _037F99F8 ; =0x04808032
	mov r2, #0
	strh r2, [r0, #2]
	strh r2, [r3]
	mov r2, #0x8000
	ldr r0, _037F99EC ; =0x0380FFF4
	strh r2, [r3]
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r2, [r0, #0xfe]
	add r2, r2, #1
	strh r2, [r0, #0xfe]
_037F997C:
	ldr r0, _037F99EC ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x600
	ldrh r0, [r0, #0x90]
	tst r0, #1
	beq _037F99E4
	tst r1, #0x60
	beq _037F99E4
	ldr r2, _037F99FC ; =0x04808054
	ldrh r1, [r2]
	ldrh r0, [r2, #-2]
	sub r0, r0, #0x4000
	add r0, r0, r0, lsr #31
	cmp r1, r0, asr #1
	bge _037F99CC
	ldrh r0, [r2, #-4]
	sub r0, r0, #0x4000
	add r0, r0, r0, lsr #31
	cmp r1, r0, asr #1
	bge _037F99E0
_037F99CC:
	ldr r2, _037F9A00 ; =0x0480805A
	ldr r0, _037F9A04 ; =0x00008001
	ldrh r1, [r2]
	strh r1, [r2, #-4]
	strh r0, [r2, #-0x2a]
_037F99E0:
	bl WCheckTxBuf
_037F99E4:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037F99EC: .word 0x0380FFF4
_037F99F0: .word 0x04808010
_037F99F4: .word 0x0480819C
_037F99F8: .word 0x04808032
_037F99FC: .word 0x04808054
_037F9A00: .word 0x0480805A
_037F9A04: .word 0x00008001
	arm_func_end WlIntrRxCntup

	arm_func_start WlIntrTxEnd
WlIntrTxEnd: ; 0x037F9A08
	stmdb sp!, {r3, r4, r5, lr}
	ldr r3, _037F9C50 ; =0x0380FFF4
	ldr r0, _037F9C54 ; =0x04808010
	ldr r2, [r3]
	mov r1, #2
	strh r1, [r0]
	ldr r3, [r3]
	add r2, r2, #0x2c
	add r3, r3, #0x300
	ldrh r3, [r3, #0x4c]
	add r4, r2, #0x400
	cmp r3, #0x12
	bne _037F9A44
	bl IntrCarrierSuppresionSignal
	b _037F9C48
_037F9A44:
	ldrh r2, [r0, #0xa8]
	and r5, r2, #0xf00
	cmp r5, #0x300
	beq _037F9A68
	cmp r5, #0x800
	beq _037F9A9C
	cmp r5, #0xb00
	beq _037F9AD8
	b _037F9BD4
_037F9A68:
	ldr r0, [r4, #0x8c]
	tst r0, #2
	beq _037F9A78
	bl SetParentTbttTxq
_037F9A78:
	ldr r1, _037F9C50 ; =0x0380FFF4
	mov r0, #0
	ldr r3, [r1]
	mov r1, #8
	ldr r2, [r3, #0x558]
	add r2, r2, #1
	str r2, [r3, #0x558]
	bl AddTask
	b _037F9BD4
_037F9A9C:
	ldr r2, [r4, #0x44]
	ldrh r3, [r4, #0x9e]
	ldrh r2, [r2, #4]
	and r2, r2, #0xff
	mov r2, r2, lsl #0x10
	cmp r3, r2, lsr #16
	strlsh r1, [r0, #0x9c]
	ldrlsh r0, [r4, #0xa8]
	addls r0, r0, #1
	strlsh r0, [r4, #0xa8]
	ldr r1, [r4, #0x90]
	ldrh r0, [r1, #0x18]
	add r0, r0, #1
	strh r0, [r1, #0x18]
	b _037F9BD4
_037F9AD8:
	ldr r3, _037F9C58 ; =0x0000FFFF
	ldr r2, _037F9C5C ; =0x04805F70
	ldr r1, _037F9C60 ; =0x0480824E
	strh r3, [r2]
	strh r3, [r2, #2]
	add r0, r0, #0x23c
	strh r3, [r0]
	strh r3, [r1]
	ldrh r0, [r4, #0x3c]
	cmp r0, #0
	beq _037F9B30
	ldr r1, [r4, #0x44]
	ldrh r0, [r1, #0x22]
	cmp r0, r3
	bne _037F9B30
	ldrh r0, [r1, #4]
	cmp r0, #0
	movne r0, #0
	strneh r0, [r1, #4]
	ldrneh r1, [r4, #0x98]
	ldrne r0, [r4, #0x44]
	strneh r1, [r0, #2]
_037F9B30:
	ldr r0, [r4, #0x44]
	ldr r2, [r4, #0x90]
	ldrh r1, [r0, #2]
	ldrh r0, [r4, #0x98]
	cmp r1, #1
	add r2, r2, #0x1a
	bls _037F9B80
	ldr r3, _037F9C50 ; =0x0380FFF4
	ldr r3, [r3]
	add r3, r3, #0x300
	ldrh r3, [r3, #0x3a]
	mov r3, r3, lsl #0x1b
	movs r3, r3, lsr #0x1f
	beq _037F9B80
	ldr ip, _037F9C64 ; =0x0480819C
	ldrh r3, [ip]
	tst r3, #1
	ldreqh r3, [ip, #0xf4]
	eoreq r3, r3, #1
	streqh r3, [ip, #0xf4]
_037F9B80:
	ldr r3, _037F9C50 ; =0x0380FFF4
	ldr r3, [r3]
	add r3, r3, #0x600
	ldrh r3, [r3, #0x90]
	tst r3, #0x40
	beq _037F9BD4
	b _037F9BCC
_037F9B9C:
	mov r1, r1, lsl #0xf
	mov r1, r1, lsr #0x10
	tst r1, #1
	ldrneh r3, [r2, #6]
	mov r0, r0, lsl #0xf
	addne r3, r3, #1
	mov r0, r0, lsr #0x10
	strneh r3, [r2, #6]
	tst r0, #1
	ldrne r3, [r4, #0x90]
	ldrneh r3, [r3, #0x16]
	addne r2, r2, r3
_037F9BCC:
	cmp r1, #1
	bhi _037F9B9C
_037F9BD4:
	cmp r5, #0x800
	beq _037F9C3C
	ldr r2, _037F9C68 ; =0x048080B0
	ldrh r0, [r2]
	tst r0, #2
	bne _037F9C3C
	ldrh r0, [r4, #0x3c]
	cmp r0, #0
	beq _037F9C30
	mov r0, #2
	strh r0, [r2, #4]
	mov r1, #0
	strh r1, [r2, #-0x68]
	ldrh r1, [r2, #-0xa0]
	tst r1, #0x1000
	ldrneh r0, [r4, #0xac]
	addne r0, r0, #1
	strneh r0, [r4, #0xac]
	bne _037F9C24
	bl WlIntrMpEnd
_037F9C24:
	ldrh r0, [r4, #0xaa]
	add r0, r0, #1
	strh r0, [r4, #0xaa]
_037F9C30:
	ldr r0, _037F9C6C ; =0x048080AE
	mov r1, #2
	strh r1, [r0]
_037F9C3C:
	mov r0, #0
	mov r1, #0xe
	bl AddTask
_037F9C48:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037F9C50: .word 0x0380FFF4
_037F9C54: .word 0x04808010
_037F9C58: .word 0x0000FFFF
_037F9C5C: .word 0x04805F70
_037F9C60: .word 0x0480824E
_037F9C64: .word 0x0480819C
_037F9C68: .word 0x048080B0
_037F9C6C: .word 0x048080AE
	arm_func_end WlIntrTxEnd

	arm_func_start WlIntrRxEnd
WlIntrRxEnd: ; 0x037F9C70
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x38
	ldr r0, _037FA100 ; =0x0380FFF4
	ldr r2, _037FA104 ; =0x04808010
	ldr r3, [r0]
	mov r1, #1
	add r0, r3, #0x600
	ldrh r4, [r0, #0x90]
	add r6, r3, #0x344
	strh r1, [r2]
	ldrh r1, [r6, #0xc]
	add r0, r3, #0xdc
	cmp r1, #0
	add r7, r0, #0x400
	ldreqh r0, [r2, #0x44]
	and r4, r4, #1
	streqh r0, [r2, #0x4a]
	ldr r0, _037FA108 ; =0x04808098
	sub fp, r0, #0x70
	add r0, r0, #0x1b4
	str r0, [sp, #0x24]
	ldr r0, _037FA10C ; =0x0480824E
	sub r0, r0, #0x154
	str r0, [sp, #0x14]
	ldr r0, _037FA108 ; =0x04808098
	sub r0, r0, #0x44
	str r0, [sp, #0x10]
	ldr r0, _037FA110 ; =0x000008EF
	sub r0, r0, #0x29
	str r0, [sp, #0x28]
	ldr r0, _037FA110 ; =0x000008EF
	add r0, r0, #0x3d
	str r0, [sp, #0x2c]
	ldr r0, _037FA114 ; =0x04805F7E
	sub r0, r0, #0x24
	str r0, [sp, #0x30]
	ldr r0, _037FA110 ; =0x000008EF
	add r0, r0, #0x710
	str r0, [sp, #0x34]
_037F9D0C:
	ldr r0, [sp, #0x10]
	ldrh sb, [r7, #4]
	ldrh sl, [r0]
	cmp sb, sl
	beq _037FA080
	ldr r0, _037FA108 ; =0x04808098
	ldr r1, [sp, #0x14]
	ldrh r0, [r0, #0x60]
	ldrh r3, [r1]
	ldr r1, _037FA108 ; =0x04808098
	ldrh r2, [r1, #0x60]
	ldr r1, [sp, #0x14]
	cmp r0, r2
	ldrh r1, [r1]
	movhi r0, r1, lsl #0xc
	orrhi r0, r0, r2, lsr #4
	strhi r0, [sp, #4]
	movls r1, r3, lsl #0xc
	orrls r0, r1, r0, lsr #4
	strls r0, [sp, #4]
	ldr r0, [sp, #0x28]
	cmp sb, r0
	blo _037F9D78
	ldr r0, _037FA110 ; =0x000008EF
	cmp sb, r0
	bhi _037F9D78
	bl WUpdateCounter
_037F9D78:
	mov r0, sb, lsl #1
	str r0, [sp, #0x18]
	add r0, r0, #0x4000
	add r8, r0, #0x4800000
	add r0, r8, #2
	bl AdjustRingPointer
	mov r5, r0
	add r0, r5, #2
	bl AdjustRingPointer
	str r0, [sp, #0x1c]
	add r0, r0, #4
	bl AdjustRingPointer
	str r0, [sp, #0x20]
	add r0, r8, #0xe
	bl AdjustRingPointer
	str r0, [sp, #0xc]
	ldr r0, [sp, #0x18]
	ldrh r1, [r5]
	add r0, r0, #0x4800000
	add r0, r0, #0x4000
	mov r1, r1, lsl #1
	ldrh r2, [r0]
	and r1, r1, #0x400
	orr r1, r2, r1
	strh r1, [r0]
	ldr r1, [sp, #4]
	ldr r0, [sp, #0x1c]
	strh r1, [r0]
	ldr r0, [sp, #0x20]
	ldrh r1, [r0]
	add r0, r1, sb, lsl #1
	add r0, r0, #0xf
	mov r0, r0, lsr #2
	mov sb, r0, lsl #1
	cmp sb, #0xfb0
	ldrhsh r0, [r6, #0x9a]
	subhs sb, sb, r0, lsr #1
	ldr r0, [sp, #0x2c]
	cmp r1, r0
	bls _037F9E34
	ldr r0, _037FA118 ; =0x0000FFFF
	mov sb, sl
	strh r0, [r8]
	ldrh r0, [r6, #0xb4]
	add r0, r0, #1
	strh r0, [r6, #0xb4]
	b _037F9EBC
_037F9E34:
	cmp r4, #0
	cmpne sb, sl
	beq _037F9EBC
	ldr r3, [sp, #0x30]
	mov r2, sb, lsl #1
	add r0, r2, #0x4000
	add r0, r0, #0x4800000
	cmp r0, r3
	ldrloh r0, [r0, #6]
	add r2, r2, #0x4800000
	add r2, r2, #0x4000
	ldrhsh r3, [r6, #0x9a]
	andlo r0, r0, #0xff
	subhs r0, r0, r3
	ldrh r2, [r2]
	ldrhsh r0, [r0, #6]
	tst r2, #0x7c00
	bne _037F9E94
	cmp r0, #0xa
	cmpne r0, #0x14
	bne _037F9E94
	ldr r0, [sp, #0x34]
	cmp r1, r0
	bls _037F9EBC
_037F9E94:
	ldrh r0, [r6, #0xb4]
	ldr r1, _037FA118 ; =0x0000FFFF
	add r0, r0, #1
	strh r0, [r6, #0xb4]
	mov r0, sl, lsl #0x10
	strh r1, [r8]
	mov r0, r0, lsr #0x10
	strh r0, [r7, #4]
	strh r0, [r5]
	b _037FA080
_037F9EBC:
	ldrh r0, [r8]
	and r0, r0, #0xf
	cmp r0, #0xc
	bne _037FA01C
	add r0, r8, #0xc
	bl AdjustRingPointer
	ldrh r0, [r0]
	str r0, [sp, #8]
	add r0, r8, #0x22
	bl AdjustRingPointer
	ldrh sl, [r0]
	ldrh r0, [r7]
	cmp r0, sl
	bne _037F9F20
	ldr r0, [sp, #8]
	tst r0, #0x800
	beq _037F9F20
	ldr r0, _037FA100 ; =0x0380FFF4
	ldr r1, [r0]
	ldr r0, [r1, #0x57c]
	add r0, r0, #1
	str r0, [r1, #0x57c]
	ldr r0, _037FA118 ; =0x0000FFFF
	strh r0, [r8]
	b _037F9FF4
_037F9F20:
	ldr r0, _037FA100 ; =0x0380FFF4
	ldr r0, [r0]
	add r1, r0, #0x300
	ldrh r2, [r1, #0x3a]
	mov r2, r2, lsl #0x18
	movs r2, r2, lsr #0x1f
	ldreqh r1, [r1, #0x4c]
	cmpeq r1, #0x40
	bne _037F9FF4
	ldrh r1, [fp]
	cmp r1, #0
	beq _037F9FCC
	ldr r1, _037FA108 ; =0x04808098
	ldrh r1, [r1]
	tst r1, #0x8000
	beq _037F9FCC
	add r0, r0, #0x660
	bl OS_CancelAlarm
	ldr r0, [sp, #0xc]
	mov r3, #0
	ldrh r1, [r0]
	ldr r0, _037FA11C ; =0x000082EA
	mov r2, #0x3e8
	umull ip, r8, r1, r0
	mov r0, r3
	mla r8, r1, r0, r8
	mov r0, ip, lsr #6
	ldr r1, _037FA11C ; =0x000082EA
	mov ip, r3
	mla r8, ip, r1, r8
	mov r1, r8, lsr #6
	orr r0, r0, r8, lsl #26
	bl sub_03806B80
	mov r2, #0
	str r2, [sp]
	mov r2, r1
	mov r1, r0
	ldr r0, _037FA100 ; =0x0380FFF4
	ldr r3, _037FA120 ; =WClearKSID
	ldr r0, [r0]
	add r0, r0, #0x660
	bl OS_SetAlarm
	b _037F9FF4
_037F9FCC:
	ldr r1, _037FA118 ; =0x0000FFFF
	ldr r0, _037FA114 ; =0x04805F7E
	mov sl, r1
	strh r1, [r0]
	ldr r0, [sp, #0x24]
	strh r1, [r0]
	ldr r0, _037FA10C ; =0x0480824E
	strh r1, [r0]
	mov r0, r1
	strh r0, [r8]
_037F9FF4:
	strh sl, [r7]
	bl CheckKeyTxEnd
	tst r0, #1
	beq _037FA06C
	ldr r0, _037FA100 ; =0x0380FFF4
	ldr r1, [r0]
	ldr r0, [r1, #0x5a8]
	add r0, r0, #1
	str r0, [r1, #0x5a8]
	b _037FA06C
_037FA01C:
	cmp r0, #0xd
	bne _037FA06C
	ldr r0, _037FA100 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r1, [r0, #0x3a]
	mov r1, r1, lsl #0x18
	movs r1, r1, lsr #0x1f
	ldreqh r0, [r0, #0x4c]
	cmpeq r0, #0x40
	bne _037FA06C
	ldrh r0, [fp]
	cmp r0, #0
	beq _037FA064
	ldr r0, _037FA108 ; =0x04808098
	ldrh r0, [r0]
	tst r0, #0x8000
	bne _037FA06C
_037FA064:
	ldr r0, _037FA118 ; =0x0000FFFF
	strh r0, [r8]
_037FA06C:
	mov r0, sb, lsl #0x10
	mov r0, r0, lsr #0x10
	strh r0, [r7, #4]
	strh r0, [r5]
	b _037F9D0C
_037FA080:
	cmp r4, #0
	beq _037FA0D4
	ldr r0, _037FA124 ; =0x04808054
	ldrh r4, [r0]
	bl CheckKeyTxEnd
	mov r0, r0, lsl #0x10
	movs r1, r0, lsr #0x10
	beq _037FA0D4
	ldr r0, _037FA124 ; =0x04808054
	ldrh r0, [r0]
	cmp r4, r0
	bne _037FA0D4
	tst r1, #2
	beq _037FA0C4
	mov r0, #0x80
	bl SetFatalErr
	b _037FA0D4
_037FA0C4:
	tst r1, #1
	beq _037FA0D4
	mov r0, #0x100
	bl SetFatalErr
_037FA0D4:
	ldr r0, _037FA128 ; =0x0480805A
	ldrh r1, [r0]
	ldrh r0, [r0, #-6]
	cmp r1, r0
	beq _037FA0F4
	mov r0, #0
	mov r1, #0xf
	bl AddTask
_037FA0F4:
	add sp, sp, #0x38
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_037FA100: .word 0x0380FFF4
_037FA104: .word 0x04808010
_037FA108: .word 0x04808098
_037FA10C: .word 0x0480824E
_037FA110: .word 0x000008EF
_037FA114: .word 0x04805F7E
_037FA118: .word 0x0000FFFF
_037FA11C: .word 0x000082EA
_037FA120: .word WClearKSID
_037FA124: .word 0x04808054
_037FA128: .word 0x0480805A
	arm_func_end WlIntrRxEnd

	arm_func_start WlIntrMpEnd
WlIntrMpEnd: ; 0x037FA12C
	stmdb sp!, {r3, lr}
	ldr ip, _037FA210 ; =0x0380FFF4
	ldr r2, _037FA214 ; =0x04808010
	ldr r1, [ip]
	mov r3, #0x1000
	add r1, r1, #0x2c
	strh r3, [r2]
	add r3, r1, #0x400
	ldrh r1, [r3, #0x3c]
	cmp r1, #0
	beq _037FA208
	ldr r1, [ip]
	add r1, r1, #0x600
	ldrh r1, [r1, #0x90]
	tst r1, #0x10
	cmpne r0, #0
	beq _037FA1FC
	add r0, r2, #0x204
	ldrh r1, [r2, #0xa6]
	ldrh r0, [r0]
	cmp r0, #3
	cmpne r0, #5
	bne _037FA1FC
	cmp r1, #0
	bne _037FA1FC
	ldr r3, [r3, #0x44]
	mov r2, #0
	ldrh r0, [r3, #2]
	b _037FA1B0
_037FA1A0:
	and r1, r0, #1
	mov r0, r0, lsl #0xf
	add r2, r2, r1
	mov r0, r0, lsr #0x10
_037FA1B0:
	cmp r0, #0
	bne _037FA1A0
	ldrh r0, [r3, #0x24]
	ldrh r1, [r3, #0xa]
	add r0, r0, #0xa
	mul r0, r2, r0
	add r0, r0, #0xc0
	add r0, r0, r1, lsl #2
	mov r0, r0, lsl #0x10
	ldr r1, _037FA218 ; =MacBugTxMp
	mov r0, r0, lsr #0x10
	bl SetupUsTimeOut
	ldr r0, _037FA210 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x400
	ldrh r1, [r0]
	add r1, r1, #1
	strh r1, [r0]
	b _037FA208
_037FA1FC:
	mov r0, #0
	mov r1, #0x10
	bl AddTask
_037FA208:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FA210: .word 0x0380FFF4
_037FA214: .word 0x04808010
_037FA218: .word MacBugTxMp
	arm_func_end WlIntrMpEnd

	arm_func_start WlIntrStartTx
WlIntrStartTx: ; 0x037FA21C
	stmdb sp!, {r3, lr}
	ldr r3, _037FA318 ; =0x0380FFF4
	ldr r0, _037FA31C ; =0x04808010
	ldr r2, [r3]
	mov r1, #0x80
	strh r1, [r0]
	ldr r1, [r3]
	add r2, r2, #0x2c
	add r1, r1, #0x600
	ldrh r1, [r1, #0x90]
	tst r1, #0x20
	beq _037FA2B0
	add r1, r0, #0x204
	ldrh r3, [r1]
	add r1, r0, #0x258
	and r3, r3, #0xff
	ldrh ip, [r1]
	cmp r3, #3
	blo _037FA2B0
	cmp r3, #5
	bhi _037FA2B0
	ldr r3, [r2, #0x458]
	ldr r1, _037FA320 ; =0x00000FFF
	and r3, r1, r3, lsr #1
	cmp ip, r3
	blo _037FA2B0
	ldr r2, [r2, #0x430]
	and r1, r1, r2, lsr #1
	cmp ip, r1
	bhi _037FA2B0
	add r1, r0, #0x234
	ldrh r0, [r1]
	orr r0, r0, #0x80
	strh r0, [r1]
	ldrh r0, [r1]
	bic r0, r0, #0x80
	strh r0, [r1]
_037FA2B0:
	ldr r1, _037FA324 ; =0x04808000
	ldrh r0, [r1]
	cmp r0, #0x1440
	beq _037FA310
	add r0, r1, #0x19c
	ldrh r0, [r0]
	and r0, r0, #0x42
	cmp r0, #0x42
	bne _037FA310
	add r1, r1, #0x2b8
	ldrh r2, [r1]
	cmp r2, #0
	beq _037FA310
	mov r3, #0
	b _037FA304
_037FA2EC:
	cmp r3, #0x3e8
	add r3, r3, #1
	bls _037FA304
	mov r0, #0x40
	bl SetFatalErr
	b _037FA310
_037FA304:
	ldrh r0, [r1]
	cmp r2, r0
	beq _037FA2EC
_037FA310:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FA318: .word 0x0380FFF4
_037FA31C: .word 0x04808010
_037FA320: .word 0x00000FFF
_037FA324: .word 0x04808000
	arm_func_end WlIntrStartTx

	arm_func_start WlIntrStartRx
WlIntrStartRx: ; 0x037FA328
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r2, _037FA57C ; =0x0380FFF4
	ldr r0, _037FA580 ; =0x04808010
	ldr r3, [r2]
	mov r1, #0x40
	strh r1, [r0]
	ldr r2, [r2]
	add r1, r3, #0x2c
	add r2, r2, #0x600
	ldrh r2, [r2, #0x90]
	add r4, r3, #0x344
	tst r2, #0x20
	add r5, r1, #0x400
	beq _037FA574
	ldrh r2, [r5, #0xa4]
	ldr r1, _037FA584 ; =0x0000FFFF
	cmp r2, r1
	addeq r2, r0, #0x18c
	ldreqh r2, [r2]
	andeq r2, r2, #3
	cmpeq r2, #3
	bne _037FA574
	add r2, r0, #0x258
	ldrh r3, [r2]
	ldrh r2, [r0, #0x40]
	sub r1, r1, #0xf000
	and r1, r1, r2, lsr #1
	cmp r3, r1
	blt _037FA574
	ldrh r7, [r0, #0x44]
	mov r0, r7, lsl #1
	add r0, r0, #0x4000
	add r0, r0, #0x4800000
	add r0, r0, #8
	bl AdjustRingPointer
	add r0, r0, #4
	bl AdjustRingPointer
	ldrh r2, [r0]
	ldr r1, _037FA588 ; =0x0000E7FF
	and r1, r2, r1
	cmp r1, #0x228
	bne _037FA574
	add r0, r0, #2
	bl AdjustRingPointer
	ldr r2, _037FA58C ; =0x048080F8
	ldrh r1, [r2]
	sub r6, r1, #0x10000
	add r1, r2, #0x170
_037FA3E8:
	ldrh r3, [r1]
	sub r3, r3, r7
	mov r3, r3, lsl #0x10
	mov r8, r3, lsr #0x10
	tst r8, #0x8000
	ldrneh r3, [r4, #0x9a]
	addne r3, r8, r3, lsr #1
	movne r3, r3, lsl #0x10
	movne r8, r3, lsr #0x10
	cmp r8, #0xe
	bhi _037FA430
	ldrh r3, [r2]
	sub r3, r3, r6
	mov r3, r3, lsl #0x10
	mov r3, r3, lsr #0x10
	cmp r3, #0x40
	bhi _037FA574
	b _037FA3E8
_037FA430:
	add r0, r0, #8
	mov r8, #0
	b _037FA458
_037FA43C:
	bl AdjustRingPointer
	add r1, r4, r8, lsl #1
	ldrh r2, [r0], #2
	ldrh r1, [r1, #0x64]
	cmp r2, r1
	bne _037FA574
	add r8, r8, #1
_037FA458:
	cmp r8, #3
	blo _037FA43C
	add r0, r0, #0xa
	bl AdjustRingPointer
	ldr r3, _037FA58C ; =0x048080F8
	add r1, r3, #0x170
_037FA470:
	ldrh r2, [r1]
	sub r2, r2, r7
	mov r2, r2, lsl #0x10
	mov r8, r2, lsr #0x10
	tst r8, #0x8000
	ldrneh r2, [r4, #0x9a]
	addne r2, r8, r2, lsr #1
	movne r2, r2, lsl #0x10
	movne r8, r2, lsr #0x10
	cmp r8, #0x14
	bhi _037FA4B8
	ldrh r2, [r3]
	sub r2, r2, r6
	mov r2, r2, lsl #0x10
	mov r2, r2, lsr #0x10
	cmp r2, #0x70
	bhi _037FA574
	b _037FA470
_037FA4B8:
	ldr r2, _037FA590 ; =0x04808028
	ldrh r3, [r0]
	ldrh r0, [r2]
	mov r1, #1
	tst r3, r1, lsl r0
	bne _037FA574
	ldrh r1, [r2, #0x70]
	mov r0, #0x40
	strh r1, [r5, #0xa4]
	strh r0, [r2, #0x8c]
	ldrh r0, [r4, #0xbe]
	add r1, r2, #0x174
	add r0, r0, #1
	strh r0, [r4, #0xbe]
_037FA4F0:
	ldrh r0, [r1]
	and r0, r0, #3
	cmp r0, #3
	beq _037FA4F0
	ldr r0, _037FA594 ; =0x04808244
	mov r2, #8
	ldrh r1, [r0]
	sub r3, r0, #0x1c
	orr r1, r1, #0x40
	strh r1, [r0]
	ldrh r4, [r0]
	ldr r1, _037FA57C ; =0x0380FFF4
	bic r4, r4, #0x40
	strh r4, [r0]
	strh r2, [r3]
	mov r2, #0
	strh r2, [r3]
	ldr r1, [r1]
	ldr r2, _037FA584 ; =0x0000FFFF
	add r1, r1, #0x2c
	add r6, r1, #0x400
	ldrh r5, [r6, #0xa4]
	cmp r5, r2
	beq _037FA574
	sub r4, r0, #0x1b0
	ldrh r3, [r4]
	sub r1, r0, #0x214
	strh r5, [r4]
	ldrh r0, [r1]
	orr r0, r0, #0x80
	strh r0, [r1]
	strh r3, [r4]
	strh r2, [r6, #0xa4]
_037FA574:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_037FA57C: .word 0x0380FFF4
_037FA580: .word 0x04808010
_037FA584: .word 0x0000FFFF
_037FA588: .word 0x0000E7FF
_037FA58C: .word 0x048080F8
_037FA590: .word 0x04808028
_037FA594: .word 0x04808244
	arm_func_end WlIntrStartRx

	arm_func_start SetParentTbttTxq
SetParentTbttTxq: ; 0x037FA598
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _037FA65C ; =0x0380FFF4
	mov r0, #2
	ldr r1, [r1]
	mov r5, #0
	add r1, r1, #0x2c
	add r4, r1, #0x400
	bl ResetTxqPri
	mov r0, #1
	bl ResetTxqPri
	mov r0, r5
	bl ResetTxqPri
	ldrh r0, [r4, #0x28]
	cmp r0, #0
	beq _037FA5EC
	ldr r0, [r4, #0x30]
	ldrh r0, [r0]
	cmp r0, #0
	movne r5, #1
	moveq r0, r5
	streqh r0, [r4, #0x28]
_037FA5EC:
	ldrh r0, [r4, #0x14]
	cmp r0, #0
	beq _037FA610
	ldr r0, [r4, #0x1c]
	ldrh r0, [r0]
	cmp r0, #0
	moveq r0, #0
	streqh r0, [r4, #0x14]
	movne r5, #1
_037FA610:
	ldrh r0, [r4]
	cmp r0, #0
	beq _037FA634
	ldr r0, [r4, #8]
	ldrh r0, [r0]
	cmp r0, #0
	moveq r0, #0
	streqh r0, [r4]
	movne r5, #1
_037FA634:
	cmp r5, #0
	beq _037FA648
	mov r0, #0
	mov r1, #0xe
	bl AddTask
_037FA648:
	mov r0, #0
	mov r1, #0x14
	bl AddTask
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FA65C: .word 0x0380FFF4
	arm_func_end SetParentTbttTxq

	arm_func_start MacBugTxMp
MacBugTxMp: ; 0x037FA660
	stmdb sp!, {r4, lr}
	mov r0, #0x1000000
	bl OS_DisableIrqMask
	ldr r2, _037FA6C0 ; =0x04808210
	mov r1, #0x1000
	ldrh r3, [r2]
	mov r4, r0
	strh r1, [r2, #0x34]
	mov r1, #0x64
	b _037FA698
_037FA688:
	ldrh r0, [r2]
	cmp r3, r0
	bne _037FA6A0
	sub r1, r1, #1
_037FA698:
	cmp r1, #0
	bne _037FA688
_037FA6A0:
	ldr r1, _037FA6C4 ; =0x04808244
	mov r0, #0
	strh r0, [r1]
	bl WlIntrMpEnd
	mov r0, r4
	bl OS_EnableIrqMask
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FA6C0: .word 0x04808210
_037FA6C4: .word 0x04808244
	arm_func_end MacBugTxMp

	arm_func_start AdjustRingPointer
AdjustRingPointer: ; 0x037FA6C8
	ldr r1, _037FA6E8 ; =0x04805F60
	cmp r0, r1
	ldrhs r1, _037FA6EC ; =0x0380FFF4
	ldrhs r1, [r1]
	addhs r1, r1, #0x300
	ldrhsh r1, [r1, #0xde]
	subhs r0, r0, r1
	bx lr
	.align 2, 0
_037FA6E8: .word 0x04805F60
_037FA6EC: .word 0x0380FFF4
	arm_func_end AdjustRingPointer

	arm_func_start CheckKeyTxEnd
CheckKeyTxEnd: ; 0x037FA6F0
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _037FA724 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x2c
	add r5, r0, #0x400
	add r0, r5, #0x50
	bl CheckKeyTxEndMain
	mov r4, r0
	add r0, r5, #0x64
	bl CheckKeyTxEndMain
	orr r0, r4, r0
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FA724: .word 0x0380FFF4
	arm_func_end CheckKeyTxEnd
