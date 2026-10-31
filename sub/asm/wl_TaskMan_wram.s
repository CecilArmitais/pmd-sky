	.include "asm/macros.inc"
	.include "asm/include/wl_TaskMan_wram.inc"

	.text

	arm_func_start MainTaskRoutine
MainTaskRoutine: ; 0x037F84E0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r7, _037F858C ; =0x0380FFF4
	mov r0, #0
	ldr r8, [r7]
	ldr r4, _037F8590 ; =0x01000010
	strh r0, [r8, #0x10]
	ldr sb, _037F8594 ; =0x0000FFFF
	strh r0, [r8, #0x14]
	add r6, sp, #0
	mov r5, r0
_037F8508:
	ldr r0, [r7]
	mov r1, r6
	ldr r0, [r0, #0x308]
	mov r2, r5
	bl OS_ReceiveMessage
	cmp r0, #0
	beq _037F852C
	mov r0, r6
	bl ExecuteMessage
_037F852C:
	mov r0, r4
	bl OS_DisableIrqMask
	ldrh r1, [r8, #0x10]
	strh r1, [r8, #0x12]
	mov r1, r1, lsl #1
	ldrh r1, [r8, r1]
	cmp r1, sb
	bne _037F8560
	ldrh r1, [r8, #0x10]
	add r1, r1, #1
	strh r1, [r8, #0x10]
	bl OS_EnableIrqMask
	b _037F8508
_037F8560:
	bl OS_EnableIrqMask
	ldrh r0, [r8, #0x12]
	bl DeleteTask
	strh r0, [r8, #0x14]
	ldrh r0, [r8, #0x14]
	add r0, r8, r0, lsl #3
	ldr r0, [r0, #0xc0]
	mov lr, pc
	bx r0
_037F8584: ; 0x037F8584
	strh sb, [r8, #0x14]
	b _037F8508
	.align 2, 0
_037F858C: .word 0x0380FFF4
_037F8590: .word 0x01000010
_037F8594: .word 0x0000FFFF
	arm_func_end MainTaskRoutine

	arm_func_start AddTask
AddTask: ; 0x037F8598
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r2, _037F8648 ; =0x0380FFF4
	mov r7, r0
	ldr r4, [r2]
	ldr r0, _037F864C ; =0x01000010
	mov r6, r1
	add r5, r4, #0xbc
	bl OS_DisableIrqMask
	add r2, r5, r6, lsl #3
	ldrh r1, [r2, #2]
	mov ip, r6, lsl #3
	cmp r1, #0
	bne _037F8610
	mov r3, #1
	strh r3, [r2, #2]
	rsb r1, r3, #0x10000
	strh r1, [r5, ip]
	add r1, r4, r7, lsl #1
	ldrh r2, [r1, #8]
	rsb r1, r3, #0x10000
	cmp r2, r1
	mov r1, r7, lsl #1
	streqh r6, [r4, r1]
	addne r1, r4, r2, lsl #3
	strneh r6, [r1, #0xbc]
	add r1, r4, r7, lsl #1
	strh r6, [r1, #8]
	ldrh r1, [r4, #0x10]
	cmp r7, r1
	strlth r7, [r4, #0x10]
_037F8610:
	bl OS_EnableIrqMask
	cmp r7, #3
	beq _037F8640
	ldrh r0, [r4, #0x12]
	cmp r0, #3
	bne _037F8640
	ldr r0, _037F8648 ; =0x0380FFF4
	mov r1, #0
	ldr r0, [r0]
	mov r2, r1
	ldr r0, [r0, #0x308]
	bl OS_SendMessage
_037F8640:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037F8648: .word 0x0380FFF4
_037F864C: .word 0x01000010
	arm_func_end AddTask

	arm_func_start DeleteTask
DeleteTask: ; 0x037F8650
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _037F86BC ; =0x0380FFF4
	mov r5, r0
	ldr r0, _037F86C0 ; =0x01000010
	ldr r4, [r1]
	bl OS_DisableIrqMask
	mov lr, r5, lsl #1
	ldrh r5, [r4, lr]
	ldr r2, _037F86C4 ; =0x0000FFFF
	cmp r5, r2
	beq _037F86AC
	add ip, r4, #0xbc
	add r1, ip, r5, lsl #3
	mov r3, #0
	strh r3, [r1, #2]
	mov r3, r5, lsl #3
	ldrh r1, [ip, r3]
	cmp r1, r2
	streqh r2, [r4, lr]
	addeq r1, r4, lr
	streqh r2, [r1, #8]
	strneh r1, [r4, lr]
	strneh r2, [ip, r3]
_037F86AC:
	bl OS_EnableIrqMask
	mov r0, r5
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037F86BC: .word 0x0380FFF4
_037F86C0: .word 0x01000010
_037F86C4: .word 0x0000FFFF
	arm_func_end DeleteTask

	arm_func_start LowestIdleTask
LowestIdleTask: ; 0x037F86C8
	stmdb sp!, {r3, lr}
	ldr r0, _037F8700 ; =0x0380FFF4
	add r1, sp, #0
	ldr r0, [r0]
	mov r2, #1
	ldr r0, [r0, #0x308]
	bl OS_ReceiveMessage
	add r0, sp, #0
	bl ExecuteMessage
	mov r0, #3
	mov r1, #0xc
	bl AddTask
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037F8700: .word 0x0380FFF4
	arm_func_end LowestIdleTask

	arm_func_start ExecuteMessage
ExecuteMessage: ; 0x037F8704
	stmdb sp!, {r3, lr}
	ldr r1, [r0]
	cmp r1, #0
	beq _037F8730
	ldr r0, _037F8738 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x200
	bl NewHeapBuf
	mov r0, #2
	mov r1, #0xb
	bl AddTask
_037F8730:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037F8738: .word 0x0380FFF4
	arm_func_end ExecuteMessage
