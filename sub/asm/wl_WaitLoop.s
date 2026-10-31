	.include "asm/macros.inc"
	.include "asm/include/wl_WaitLoop.inc"

	.text

	arm_func_start WaitLoop_Rxpe
WaitLoop_Rxpe: ; 0x037FB300
	ldr r1, _037FB328 ; =0x0480819C
	mov r2, #0xfa0
	b _037FB31C
_037FB30C:
	ldrh r0, [r1]
	tst r0, #0x80
	bxne lr
	sub r2, r2, #1
_037FB31C:
	cmp r2, #0
	bne _037FB30C
	bx lr
	.align 2, 0
_037FB328: .word 0x0480819C
	arm_func_end WaitLoop_Rxpe

	arm_func_start WaitLoop_Waitus
WaitLoop_Waitus: ; 0x037FB32C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	ldr r2, _037FB3AC ; =0x000082EA
	mov r3, #0
	umull lr, ip, r0, r2
	mla ip, r0, r3, ip
	mov r0, r3
	mla ip, r0, r2, ip
	mov r0, lr, lsr #6
	mov r4, #1
	mov r5, r1
	mov r1, ip, lsr #6
	orr r0, r0, ip, lsl #26
	mov r2, #0x3e8
	str r4, [sp, #4]
	bl sub_03806B80
	add r3, sp, #4
	str r3, [sp]
	ldr r2, _037FB3B0 ; =0x0380FFF4
	mov r3, r5
	ldr r2, [r2]
	add ip, r2, #0x234
	mov r2, r1
	mov r1, r0
	add r0, ip, #0x400
	bl OS_SetAlarm
_037FB394:
	ldr r0, [sp, #4]
	cmp r0, #0
	bne _037FB394
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FB3AC: .word 0x000082EA
_037FB3B0: .word 0x0380FFF4
	arm_func_end WaitLoop_Waitus

	arm_func_start WaitLoop_ClrAid
WaitLoop_ClrAid: ; 0x037FB3B4
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _037FB418 ; =0x04808028
	ldr lr, _037FB41C ; =0x04000208
	mov r5, #1
	add r2, r1, #0x1ec
	add r3, r1, #0x174
	mov ip, #0
	b _037FB408
_037FB3D4:
	ldrh r4, [lr]
	strh ip, [lr]
	ldrh r0, [r3]
	and r0, r0, #3
	cmp r0, #3
	ldrneh r0, [r2]
	cmpne r0, #5
	cmpne r0, #7
	cmpne r0, #8
	strneh ip, [r1]
	ldrh r0, [lr]
	movne r5, ip
	strh r4, [lr]
_037FB408:
	cmp r5, #0
	bne _037FB3D4
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FB418: .word 0x04808028
_037FB41C: .word 0x04000208
	arm_func_end WaitLoop_ClrAid

	arm_func_start WaitLoop_BbpAccess
WaitLoop_BbpAccess: ; 0x037FB420
	ldr r1, _037FB450 ; =0x0480815E
	mov r2, #0
	b _037FB440
_037FB42C:
	ldrh r0, [r1]
	tst r0, #1
	moveq r0, #0
	bxeq lr
	add r2, r2, #1
_037FB440:
	cmp r2, #0x2800
	blo _037FB42C
	mov r0, #1
	bx lr
	.align 2, 0
_037FB450: .word 0x0480815E
	arm_func_end WaitLoop_BbpAccess

	arm_func_start WaitLoop_RfAccess
WaitLoop_RfAccess: ; 0x037FB454
	ldr r1, _037FB484 ; =0x04808180
	mov r2, #0
	b _037FB474
_037FB460:
	ldrh r0, [r1]
	tst r0, #1
	moveq r0, #0
	bxeq lr
	add r2, r2, #1
_037FB474:
	cmp r2, #0x2800
	blo _037FB460
	mov r0, #1
	bx lr
	.align 2, 0
_037FB484: .word 0x04808180
	arm_func_end WaitLoop_RfAccess
