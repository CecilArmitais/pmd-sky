	.include "asm/macros.inc"
	.include "asm/include/wl_WlNic_wram.inc"

	.text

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
