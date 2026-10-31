	.include "asm/macros.inc"
	.include "asm/include/wl_WlNic_wram.inc"

	.text

	arm_func_start WStart
WStart: ; 0x037F8DE0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r0, _037F914C ; =0x0380FFF4
	ldr r0, [r0]
	add r6, r0, #0x344
	add r4, r0, #0x31c
	bl WStop
	ldr r1, _037F9150 ; =0x04808044
	ldrh r2, [r1]
	ldrh r0, [r1]
	ldrh r1, [r1]
	add r0, r2, r0, lsl #8
	bl RND_init
	mov r0, #1
	strh r0, [r6, #0x7c]
	ldrh r0, [r4, #0x1e]
	ldr r2, _037F9154 ; =0x04808032
	mov r0, r0, lsl #0x1d
	mov r0, r0, lsr #0x1f
	cmp r0, #1
	ldreqh r0, [r6, #0x7c]
	ldr r1, _037F9158 ; =0x04808134
	orreq r0, r0, #0x20
	streqh r0, [r6, #0x7c]
	ldrh r0, [r4, #0x18]
	mov r4, #0
	cmp r0, #0
	ldrneh r0, [r6, #0x7c]
	mov r3, #0x8000
	orrne r0, r0, #0x10
	strneh r0, [r6, #0x7c]
	strh r4, [r6, #0x12]
	ldr r0, _037F915C ; =0x0000FFFF
	strh r3, [r2]
	strh r0, [r1]
	strh r4, [r2, #-8]
	sub r0, r1, #0x10c
	strh r4, [r0]
	mov r0, #0xf
	strh r0, [r1, #-0xfc]
	bl InitCAM
	bl InitApList
	bl InitTxCtrl
	bl InitRxCtrl
	ldr r2, _037F9160 ; =0x04808030
	mov r1, #0x8000
	strh r1, [r2]
	ldr r0, _037F915C ; =0x0000FFFF
	ldr r1, _037F9164 ; =0x048081AE
	strh r0, [r2, #-0x20]
	sub r2, r0, #0xe000
	ldr r0, _037F914C ; =0x0380FFF4
	strh r2, [r1]
	ldr r0, [r0]
	add r0, r0, #0x600
	ldrh r0, [r0, #0x90]
	tst r0, #8
	movne r0, #0x400
	strneh r0, [r1, #-4]
	moveq r0, r4
	streqh r0, [r1, #-4]
	ldr r2, _037F9168 ; =0x04808008
	mov r3, #0
	strh r3, [r2]
	strh r3, [r2, #2]
	ldrh r0, [r6, #0xc]
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	b _037F9110
_037F8EF4: ; jump table
	b _037F8F08 ; case 0
	b _037F8F38 ; case 1
	b _037F901C ; case 2
	b _037F909C ; case 3
	b _037F90F4 ; case 4
_037F8F08:
	ldr r0, _037F915C ; =0x0000FFFF
	mov r1, #0x3f
	strh r1, [r2, #0xa]
	strh r0, [r2, #0xc8]
	mov r0, #8
	strh r0, [r2, #0xd8]
	strh r3, [r2]
	strh r3, [r2, #2]
	strh r3, [r2, #0xe0]
	mov r0, #1
	strh r0, [r2, #-4]
	b _037F9110
_037F8F38:
	ldr r3, _037F916C ; =0x0000703F
	ldr r0, _037F9170 ; =0x00001FFF
	ldr r1, _037F9164 ; =0x048081AE
	strh r3, [r2, #0xa]
	strh r0, [r1]
	rsb r0, r0, #0x2300
	strh r0, [r1, #-0xde]
	mov r0, #0xd
	strh r0, [r1, #-0xce]
	mov r0, #0xe000
	strh r0, [r2]
	mov r0, #1
	strh r0, [r2, #-4]
	ldrh r0, [r1, #-0xb6]
	add r7, sp, #0
	strh r0, [r7]
	ldrh r0, [r1, #-0xb4]
	mov r4, #0
	strh r0, [r7, #2]
	ldrh r2, [r1, #-0xb2]
	ldr r0, [sp]
	strh r2, [r7, #4]
	ldrh r1, [r1, #-0xb0]
	mov r3, r4
	strh r1, [r7, #6]
	ldrh r2, [r6, #0x6e]
	ldr r1, [sp, #4]
	mov r5, r2, lsl #0xa
	mov r2, r5
	bl sub_03806B80
	adds r3, r0, #1
	umull r2, r0, r3, r5
	mla r0, r3, r4, r0
	adc r1, r1, #0
	mla r0, r1, r5, r0
	str r0, [sp, #4]
	ldrh r0, [r7, #6]
	ldr r3, _037F9174 ; =0x048080F6
	str r2, [sp]
	strh r0, [r3]
	ldrh r0, [r7, #4]
	mov r1, #1
	strh r0, [r3, #-2]
	ldrh r2, [r7, #2]
	mov r0, #0x40
	strh r2, [r3, #-4]
	ldrh r2, [r7]
	orr r2, r2, #1
	strh r2, [r3, #-6]
	strh r1, [r3, #-0xe]
	strh r1, [r3, #-0xc]
	bl WSetStaState
	bl StartBeaconFrame
	ldr r0, _037F9178 ; =0x048080AE
	mov r1, #2
	strh r1, [r0]
	b _037F9110
_037F901C:
	ldr r1, _037F917C ; =0x0000E0BF
	ldr r0, _037F914C ; =0x0380FFF4
	strh r1, [r2, #0xa]
	ldr r0, [r0]
	add r0, r0, #0x600
	ldrh r0, [r0, #0x90]
	tst r0, #0x20
	beq _037F9058
	ldrh r0, [r2, #0xa]
	ldr r1, _037F9180 ; =0x048081AA
	orr r0, r0, #0x40
	strh r0, [r2, #0xa]
	ldrh r0, [r1]
	orr r0, r0, #0x68
	strh r0, [r1]
_037F9058:
	ldrh r0, [r6, #0x64]
	tst r0, #1
	ldr r0, _037F9184 ; =0x048080D0
	ldrne r1, _037F9188 ; =0x00000581
	strneh r1, [r0]
	ldreq r1, _037F918C ; =0x00000181
	streqh r1, [r0]
	ldr r2, _037F9190 ; =0x048080E0
	mov r0, #0xb
	strh r0, [r2]
	mov r1, #1
	strh r1, [r2, #-0xdc]
	strh r1, [r2, #8]
	mov r0, #0x20
	strh r1, [r2, #0xa]
	bl WSetStaState
	b _037F9110
_037F909C:
	ldr r1, _037F915C ; =0x0000FFFF
	strh r1, [r2, #8]
	sub r0, r1, #0x3fc0
	strh r0, [r2, #0xa]
	ldrh r0, [r6, #0x64]
	tst r0, #1
	rsbne r0, r1, #0x10400
	strneh r0, [r2, #0xc8]
	moveq r0, #1
	streqh r0, [r2, #0xc8]
	ldr r2, _037F9190 ; =0x048080E0
	mov r0, #0xb
	strh r0, [r2]
	mov r0, #1
	strh r0, [r2, #-0xdc]
	strh r0, [r2, #8]
	strh r0, [r2, #0xa]
	mov r1, #0
	mov r0, #0x20
	strh r1, [r2, #-0x98]
	bl WSetStaState
	b _037F9110
_037F90F4:
	ldr r0, _037F9164 ; =0x048081AE
	strh r3, [r2, #0xa]
	strh r3, [r0]
	mov r1, #1
	mov r0, #0x20
	strh r1, [r2, #-4]
	bl WSetStaState
_037F9110:
	ldr r0, _037F9194 ; =0x04808048
	mov r1, #0
	strh r1, [r0]
	bl WDisableTmpttPowerSave
	ldr r1, _037F9178 ; =0x048080AE
	mov r0, #2
	strh r0, [r1]
	ldrh r1, [r6, #0xe]
	cmp r1, #1
	bne _037F913C
	bl WSetPowerState
_037F913C:
	bl WaitLoop_Rxpe
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037F914C: .word 0x0380FFF4
_037F9150: .word 0x04808044
_037F9154: .word 0x04808032
_037F9158: .word 0x04808134
_037F915C: .word 0x0000FFFF
_037F9160: .word 0x04808030
_037F9164: .word 0x048081AE
_037F9168: .word 0x04808008
_037F916C: .word 0x0000703F
_037F9170: .word 0x00001FFF
_037F9174: .word 0x048080F6
_037F9178: .word 0x048080AE
_037F917C: .word 0x0000E0BF
_037F9180: .word 0x048081AA
_037F9184: .word 0x048080D0
_037F9188: .word 0x00000581
_037F918C: .word 0x00000181
_037F9190: .word 0x048080E0
_037F9194: .word 0x04808048
	arm_func_end WStart

	arm_func_start WStop
WStop: ; 0x037F9198
	stmdb sp!, {r4, lr}
	ldr r0, _037F9228 ; =0x0380FFF4
	ldr r1, [r0]
	add r0, r1, #0x208
	add r0, r0, #0x400
	add r4, r1, #0x344
	bl OS_CancelAlarm
	ldr r0, _037F9228 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x234
	add r0, r0, #0x400
	bl OS_CancelAlarm
	mov r0, #0x20
	bl WSetStaState
	mov r1, #0
	strh r1, [r4, #0xa4]
	ldr r0, _037F922C ; =0x04808012
	strh r1, [r4, #0x12]
	strh r1, [r0]
	strh r1, [r0, #-0xe]
	strh r1, [r0, #0xd8]
	strh r1, [r0, #0xd6]
	strh r1, [r0, #-0xa]
	strh r1, [r0, #-8]
	ldrh r0, [r4, #0xc]
	cmp r0, #1
	bne _037F9208
	bl StopBeaconFrame
_037F9208:
	ldr r1, _037F9230 ; =0x0000FFFF
	ldr r0, _037F9234 ; =0x048080AC
	strh r1, [r0]
	strh r1, [r0, #8]
	bl DeleteAllTxFrames
	bl ReleaseAllWlHeapBuf
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037F9228: .word 0x0380FFF4
_037F922C: .word 0x04808012
_037F9230: .word 0x0000FFFF
_037F9234: .word 0x048080AC
	arm_func_end WStop

	arm_func_start WSetStaState
WSetStaState: ; 0x037F9238
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _037F92D0 ; =0x0380FFF4
	mov r5, r0
	ldr r1, [r1]
	add r4, r1, #0x344
	ldrh r0, [r4, #8]
	cmp r0, r5
	beq _037F92C8
	cmp r0, #0x40
	bne _037F926C
	add r0, r1, #0x234
	add r0, r0, #0x400
	bl OS_CancelAlarm
_037F926C:
	cmp r5, #0
	beq _037F9288
	cmp r5, #0x10
	beq _037F9290
	cmp r5, #0x40
	beq _037F92A8
	b _037F92C4
_037F9288:
	bl WShutdown
	b _037F92C4
_037F9290:
	ldr r0, _037F92D4 ; =0x04808040
	mov r1, #0
	strh r1, [r0]
	bl WStop
	bl WWakeUp
	b _037F92C4
_037F92A8:
	ldrh r0, [r4, #0xc]
	cmp r0, #2
	bne _037F92B8
	bl WEnableTmpttPowerSave
_037F92B8:
	ldr r1, _037F92D8 ; =WIntervalTimer
	mov r0, #0x64
	bl SetupPeriodicTimeOut
_037F92C4:
	strh r5, [r4, #8]
_037F92C8:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037F92D0: .word 0x0380FFF4
_037F92D4: .word 0x04808040
_037F92D8: .word WIntervalTimer
	arm_func_end WSetStaState
