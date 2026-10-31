	.include "asm/macros.inc"
	.include "asm/include/os_os_mutex.inc"

	.text

	arm_func_start OS_InitMutex
OS_InitMutex: ; 0x037FC870
	mov r1, #0
	str r1, [r0, #4]
	str r1, [r0]
	str r1, [r0, #8]
	str r1, [r0, #0xc]
	bx lr
	arm_func_end OS_InitMutex

	arm_func_start OS_LockMutex
OS_LockMutex: ; 0x037FC888
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r1, _037FC908 ; =_038076A4
	mov r4, r0
	ldr r7, [r1, #4]
	mov r6, #0
_037FC8A4:
	ldr r0, [r5, #8]
	cmp r0, #0
	bne _037FC8D0
	str r7, [r5, #8]
	ldr r1, [r5, #0xc]
	mov r0, r7
	add r2, r1, #1
	mov r1, r5
	str r2, [r5, #0xc]
	bl OSi_EnqueueTail
	b _037FC8F8
_037FC8D0:
	cmp r0, r7
	ldreq r0, [r5, #0xc]
	addeq r0, r0, #1
	streq r0, [r5, #0xc]
	beq _037FC8F8
	str r5, [r7, #0x68]
	mov r0, r5
	bl OS_SleepThread
	str r6, [r7, #0x68]
	b _037FC8A4
_037FC8F8:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037FC908: .word _038076A4
	arm_func_end OS_LockMutex

	arm_func_start OS_UnlockMutex
OS_UnlockMutex: ; 0x037FC90C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r1, _037FC968 ; =_038076A4
	mov r4, r0
	ldr r0, [r1, #4]
	ldr r1, [r5, #8]
	cmp r1, r0
	bne _037FC958
	ldr r1, [r5, #0xc]
	subs r1, r1, #1
	str r1, [r5, #0xc]
	bne _037FC958
	mov r1, r5
	bl OSi_DequeueItem
	mov r1, #0
	mov r0, r5
	str r1, [r5, #8]
	bl OS_WakeupThread
_037FC958:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FC968: .word _038076A4
	arm_func_end OS_UnlockMutex

	arm_func_start OSi_UnlockAllMutex
OSi_UnlockAllMutex: ; 0x037FC96C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, #0
	b _037FC990
_037FC97C:
	add r0, r5, #0x6c
	bl OSi_RemoveMutexLinkFromQueue
	str r4, [r0, #0xc]
	str r4, [r0, #8]
	bl OS_WakeupThread
_037FC990:
	ldr r0, [r5, #0x6c]
	cmp r0, #0
	bne _037FC97C
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end OSi_UnlockAllMutex

	arm_func_start OSi_EnqueueTail
OSi_EnqueueTail: ; 0x037FC9A4
	ldr r2, [r0, #0x70]
	cmp r2, #0
	streq r1, [r0, #0x6c]
	strne r1, [r2, #0x10]
	str r2, [r1, #0x14]
	mov r2, #0
	str r2, [r1, #0x10]
	str r1, [r0, #0x70]
	bx lr
	arm_func_end OSi_EnqueueTail

	arm_func_start OSi_DequeueItem
OSi_DequeueItem: ; 0x037FC9C8
	ldr r2, [r1, #0x10]
	ldr r1, [r1, #0x14]
	cmp r2, #0
	streq r1, [r0, #0x70]
	strne r1, [r2, #0x14]
	cmp r1, #0
	streq r2, [r0, #0x6c]
	strne r2, [r1, #0x10]
	bx lr
	arm_func_end OSi_DequeueItem
