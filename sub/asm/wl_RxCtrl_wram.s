	.include "asm/macros.inc"
	.include "asm/include/wl_RxCtrl_wram.inc"

	.text

	arm_func_start InitRxCtrl
InitRxCtrl: ; 0x037FB1E0
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _037FB2D8 ; =0x0380FFF4
	mov r0, #0
	ldr r3, [r1]
	mov r2, #0x50
	add r1, r3, #0xdc
	add r5, r1, #0x400
	mov r1, r5
	add r4, r3, #0x344
	bl MIi_CpuClear32
	ldr r1, _037FB2DC ; =0x04808030
	mov r2, #0x8000
	ldr r0, _037FB2D8 ; =0x0380FFF4
	strh r2, [r1]
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x50]
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _037FB25C
_037FB230: ; jump table
	b _037FB240 ; case 0
	b _037FB248 ; case 1
	b _037FB250 ; case 2
	b _037FB258 ; case 3
_037FB240:
	ldr r6, _037FB2E0 ; =0x00000794
	b _037FB25C
_037FB248:
	ldr r6, _037FB2E4 ; =0x000010C4
	b _037FB25C
_037FB250:
	ldr r6, _037FB2E8 ; =0x00000BFC
	b _037FB25C
_037FB258:
	ldr r6, _037FB2E0 ; =0x00000794
_037FB25C:
	ldr r3, _037FB2EC ; =0x04808050
	add r0, r6, #0x4000
	ldr r1, _037FB2F0 ; =0x00005F60
	add r2, r0, #0x4800000
	mov r0, r6, lsl #0xf
	strh r2, [r3]
	mov r0, r0, lsr #0x10
	strh r0, [r3, #6]
	strh r1, [r3, #2]
	strh r0, [r3, #0xa]
	ldr r2, _037FB2F4 ; =0x0000FFFF
	strh r0, [r5, #4]
	sub r0, r1, #0x4000
	strh r2, [r5]
	sub r0, r0, r6
	strh r0, [r4, #0x9a]
	sub r0, r1, #2
	strh r0, [r3, #0x12]
	rsb r0, r2, #0x18000
	strh r0, [r3, #-0x20]
	add r0, r3, #0x1fc
	ldr r1, _037FB2F8 ; =0x0480824E
	strh r2, [r0]
	ldr r0, _037FB2FC ; =0x04805F70
	strh r2, [r1]
	strh r2, [r0]
	strh r2, [r0, #2]
	strh r2, [r0, #0xe]
	strh r2, [r0, #6]
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_037FB2D8: .word 0x0380FFF4
_037FB2DC: .word 0x04808030
_037FB2E0: .word 0x00000794
_037FB2E4: .word 0x000010C4
_037FB2E8: .word 0x00000BFC
_037FB2EC: .word 0x04808050
_037FB2F0: .word 0x00005F60
_037FB2F4: .word 0x0000FFFF
_037FB2F8: .word 0x0480824E
_037FB2FC: .word 0x04805F70
	arm_func_end InitRxCtrl
