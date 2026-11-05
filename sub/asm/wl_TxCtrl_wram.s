	.include "asm/macros.inc"
	.include "asm/include/wl_TxCtrl_wram.inc"

	.text

	arm_func_start InitTxCtrl
InitTxCtrl: ; 0x037FAEC0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _037FB190 ; =0x0380FFF4
	mov r0, #0
	ldr r7, [r1]
	mov r2, #0xb0
	add r1, r7, #0x2c
	add r4, r1, #0x400
	mov r1, r4
	add r5, r7, #0x344
	add r6, r7, #0x31c
	bl MIi_CpuClear32
	add r0, r7, #0x400
	mov r1, #0
	strh r1, [r0, #0x2c]
	str r1, [r4, #0xc]
	strh r1, [r4, #0x14]
	str r1, [r4, #0x20]
	strh r1, [r4, #0x28]
	ldr r0, _037FB194 ; =0x0000FFFF
	str r1, [r4, #0x34]
	strh r0, [r4, #0xa2]
	strh r0, [r4, #0xa4]
	ldrh r0, [r5, #0xc]
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _037FB174
_037FAF28: ; jump table
	b _037FAF38 ; case 0
	b _037FAFB4 ; case 1
	b _037FB050 ; case 2
	b _037FB0FC ; case 3
_037FAF38:
	ldr r7, _037FB198 ; =0x04804170
	ldr r0, _037FB19C ; =0x04804026
	str r7, [r4, #8]
	sub r1, r7, #0x148
	str r1, [r4, #0x1c]
	sub r2, r7, #0x170
	ldr r1, _037FB1A0 ; =TxqEndData
	str r2, [r4, #0x30]
	ldr r2, _037FB1A4 ; =TxqEndManCtrl
	str r1, [r4, #0x10]
	ldr r1, _037FB1A8 ; =TxqEndPsPoll
	str r2, [r4, #0x24]
	ldr r3, _037FB1AC ; =0x0000B6B8
	str r1, [r4, #0x38]
	sub r1, r7, #0x14c
	ldr r2, _037FB1B0 ; =0x00001D46
	strh r3, [r1]
	strh r2, [r0]
	strh r3, [r7, #-4]
	add r0, r0, #0x148
	strh r2, [r0]
	add r1, r7, #0x620
	ldr r0, _037FB1B4 ; =0x04804792
	strh r3, [r1]
	strh r2, [r0]
	mov r1, #8
	ldr r0, _037FB1B8 ; =0x048080AE
	strh r1, [r5, #0x8a]
	mov r1, #1
	strh r1, [r0]
	b _037FB174
_037FAFB4:
	ldr r3, _037FB1BC ; =0x04804AA0
	ldr r2, _037FB1C0 ; =0x04804334
	str r3, [r4, #8]
	sub r0, r3, #0x148
	str r0, [r4, #0x1c]
	ldr r0, _037FB1A0 ; =TxqEndData
	str r2, [r4, #0x30]
	ldr r1, _037FB1A4 ; =TxqEndManCtrl
	str r0, [r4, #0x10]
	ldr r0, _037FB1C4 ; =TxqEndBroadCast
	str r1, [r4, #0x24]
	ldr ip, _037FB1C8 ; =0x04804956
	str r0, [r4, #0x38]
	sub r1, r2, #0xfc
	str r1, [r4, #0x80]
	sub r7, r2, #0x334
	ldr r0, _037FB1AC ; =0x0000B6B8
	str r7, [r4, #0x44]
	sub r7, r2, #0x100
	ldr lr, _037FB1B0 ; =0x00001D46
	strh r0, [r7]
	strh lr, [r2, #-0xfe]
	strh r0, [r2, #-4]
	strh lr, [r2, #-2]
	add r2, r2, #0x620
	strh r0, [r2]
	strh lr, [ip]
	strh r0, [r3, #-4]
	add r2, ip, #0x148
	strh lr, [r2]
	add r3, r3, #0x620
	ldr r2, _037FB1CC ; =0x048050C2
	strh r0, [r3]
	strh lr, [r2]
	mov r0, #0x208
	strh r0, [r5, #0x8a]
	str r1, [r4, #0x80]
	bl MakeBeaconFrame
	b _037FB174
_037FB050:
	ldr r1, _037FB1D0 ; =0x048045D8
	ldr r3, _037FB1D4 ; =0x04804232
	str r1, [r4, #8]
	sub r0, r1, #0x148
	str r0, [r4, #0x1c]
	sub r2, r1, #0x170
	ldr ip, _037FB1D8 ; =0x04804000
	ldr r0, _037FB1A0 ; =TxqEndData
	str r2, [r4, #0x30]
	ldr r2, _037FB1A4 ; =TxqEndManCtrl
	str r0, [r4, #0x10]
	ldr r0, _037FB1A8 ; =TxqEndPsPoll
	str r2, [r4, #0x24]
	str r0, [r4, #0x38]
	str ip, [r4, #0x58]
	add r2, ip, #0x234
	ldr r0, _037FB1AC ; =0x0000B6B8
	str r2, [r4, #0x6c]
	add r2, ip, #0x230
	ldr r4, _037FB1B0 ; =0x00001D46
	strh r0, [r2]
	strh r4, [r3]
	sub r2, r1, #0x174
	strh r0, [r2]
	add r2, r3, #0x234
	strh r4, [r2]
	sub r2, r1, #0x14c
	strh r0, [r2]
	add r2, r3, #0x25c
	strh r4, [r2]
	strh r0, [r1, #-4]
	add r2, r3, #0x3a4
	strh r4, [r2]
	add r2, r1, #0x620
	ldr r1, _037FB1DC ; =0x04804BFA
	strh r0, [r2]
	strh r4, [r1]
	mov r1, #0x108
	ldr r0, _037FB1B8 ; =0x048080AE
	strh r1, [r5, #0x8a]
	mov r1, #0xd
	strh r1, [r0]
	b _037FB174
_037FB0FC:
	ldr ip, _037FB198 ; =0x04804170
	ldr r0, _037FB19C ; =0x04804026
	str ip, [r4, #8]
	sub r1, ip, #0x148
	str r1, [r4, #0x1c]
	sub r2, ip, #0x170
	ldr r1, _037FB1A0 ; =TxqEndData
	str r2, [r4, #0x30]
	ldr r2, _037FB1A4 ; =TxqEndManCtrl
	str r1, [r4, #0x10]
	ldr r1, _037FB1A8 ; =TxqEndPsPoll
	str r2, [r4, #0x24]
	ldr r3, _037FB1AC ; =0x0000B6B8
	str r1, [r4, #0x38]
	sub r1, ip, #0x14c
	ldr r2, _037FB1B0 ; =0x00001D46
	strh r3, [r1]
	strh r2, [r0]
	strh r3, [ip, #-4]
	add r0, r0, #0x148
	strh r2, [r0]
	add r1, ip, #0x620
	ldr r0, _037FB1B4 ; =0x04804792
	strh r3, [r1]
	strh r2, [r0]
	mov r1, #0x108
	ldr r0, _037FB1B8 ; =0x048080AE
	strh r1, [r5, #0x8a]
	mov r1, #0xd
	strh r1, [r0]
_037FB174:
	ldrh r0, [r6, #0x18]
	cmp r0, #0
	ldrneh r0, [r5, #0x8a]
	orrne r0, r0, #0x4000
	strneh r0, [r5, #0x8a]
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037FB190: .word 0x0380FFF4
_037FB194: .word 0x0000FFFF
_037FB198: .word 0x04804170
_037FB19C: .word 0x04804026
_037FB1A0: .word TxqEndData
_037FB1A4: .word TxqEndManCtrl
_037FB1A8: .word TxqEndPsPoll
_037FB1AC: .word 0x0000B6B8
_037FB1B0: .word 0x00001D46
_037FB1B4: .word 0x04804792
_037FB1B8: .word 0x048080AE
_037FB1BC: .word 0x04804AA0
_037FB1C0: .word 0x04804334
_037FB1C4: .word TxqEndBroadCast
_037FB1C8: .word 0x04804956
_037FB1CC: .word 0x048050C2
_037FB1D0: .word 0x048045D8
_037FB1D4: .word 0x04804232
_037FB1D8: .word 0x04804000
_037FB1DC: .word 0x04804BFA
	arm_func_end InitTxCtrl
