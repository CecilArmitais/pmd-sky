	.include "asm/macros.inc"
	.include "asm/include/os_os_message.inc"

	.text

	arm_func_start OS_InitMessageQueue
OS_InitMessageQueue: ; 0x037FC6AC
	mov r3, #0
	str r3, [r0, #4]
	str r3, [r0]
	str r3, [r0, #0xc]
	str r3, [r0, #8]
	str r1, [r0, #0x10]
	str r2, [r0, #0x14]
	str r3, [r0, #0x18]
	str r3, [r0, #0x1c]
	bx lr
	arm_func_end OS_InitMessageQueue

	arm_func_start OS_SendMessage
OS_SendMessage: ; 0x037FC6D4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r2
	mov r6, r0
	mov r5, r1
	bl OS_DisableInterrupts
	mov r4, r0
	and r7, r7, #1
	b _037FC714
_037FC6F4:
	cmp r7, #0
	bne _037FC70C
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #0
	b _037FC758
_037FC70C:
	mov r0, r6
	bl OS_SleepThread
_037FC714:
	ldr r2, [r6, #0x1c]
	ldr r1, [r6, #0x14]
	cmp r1, r2
	ble _037FC6F4
	ldr r0, [r6, #0x18]
	add r0, r0, r2
	bl _s32_div_f
	ldr r2, [r6, #0x10]
	add r0, r6, #8
	str r5, [r2, r1, lsl #2]
	ldr r1, [r6, #0x1c]
	add r1, r1, #1
	str r1, [r6, #0x1c]
	bl OS_WakeupThread
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #1
_037FC758:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end OS_SendMessage

	arm_func_start OS_ReceiveMessage
OS_ReceiveMessage: ; 0x037FC760
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r2
	mov r6, r0
	mov r5, r1
	bl OS_DisableInterrupts
	mov r4, r0
	and r7, r7, #1
	b _037FC7A0
_037FC780:
	cmp r7, #0
	bne _037FC798
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #0
	b _037FC7F4
_037FC798:
	add r0, r6, #8
	bl OS_SleepThread
_037FC7A0:
	ldr r0, [r6, #0x1c]
	cmp r0, #0
	beq _037FC780
	cmp r5, #0
	ldrne r1, [r6, #0x10]
	ldrne r0, [r6, #0x18]
	ldrne r0, [r1, r0, lsl #2]
	strne r0, [r5]
	ldr r0, [r6, #0x18]
	ldr r1, [r6, #0x14]
	add r0, r0, #1
	bl _s32_div_f
	str r1, [r6, #0x18]
	ldr r1, [r6, #0x1c]
	mov r0, r6
	sub r1, r1, #1
	str r1, [r6, #0x1c]
	bl OS_WakeupThread
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #1
_037FC7F4:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end OS_ReceiveMessage

	arm_func_start OS_ReadMessage
OS_ReadMessage: ; 0x037FC7FC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r2
	mov r7, r0
	mov r4, r1
	bl OS_DisableInterrupts
	mov r5, r0
	and r6, r6, #1
	b _037FC83C
_037FC81C:
	cmp r6, #0
	bne _037FC834
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, #0
	b _037FC868
_037FC834:
	add r0, r7, #8
	bl OS_SleepThread
_037FC83C:
	ldr r0, [r7, #0x1c]
	cmp r0, #0
	beq _037FC81C
	cmp r4, #0
	ldrne r1, [r7, #0x10]
	ldrne r0, [r7, #0x18]
	ldrne r0, [r1, r0, lsl #2]
	strne r0, [r4]
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, #1
_037FC868:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end OS_ReadMessage
