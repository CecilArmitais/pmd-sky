	.include "asm/macros.inc"
	.include "include/ghttpCallbacks.inc"

	.text

	arm_func_start ghiCallCompletedCallback
ghiCallCompletedCallback: ; 0x022F93E4
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr ip, [r5, #0x44]
	cmp ip, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #0xc]
	cmp r0, #0
	ldreq r4, [r5, #0xe8]
	ldr r0, [r5, #0x48]
	movne r4, #0
	str r0, [sp]
	ldr r0, [r5, #4]
	ldr r1, [r5, #0x3c]
	ldr r3, [r5, #0x124]
	mov r2, r4
	blx ip
	cmp r4, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r0, #0
	moveq r0, #1
	streq r0, [r5, #0x100]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ghiCallCompletedCallback

	arm_func_start ghiCallProgressCallback
ghiCallProgressCallback: ; 0x022F943C
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	mov lr, r0
	ldr ip, [lr, #0x40]
	mov r3, r2
	cmp ip, #0
	addeq sp, sp, #0xc
	ldmeqia sp!, {pc}
	ldr r0, [lr, #0x124]
	mov r2, r1
	str r0, [sp]
	ldr r0, [lr, #0x128]
	str r0, [sp, #4]
	ldr r0, [lr, #0x48]
	str r0, [sp, #8]
	ldr r0, [lr, #4]
	ldr r1, [lr, #0x10]
	blx ip
	add sp, sp, #0xc
	ldmia sp!, {pc}
	arm_func_end ghiCallProgressCallback

	arm_func_start ghiCallPostCallback
ghiCallPostCallback: ; 0x022F948C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	mov r4, r0
	ldr r0, [r4, #0x174]
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x164]
	bl ArrayLength
	str r0, [sp]
	ldr r0, [r4, #0x48]
	str r0, [sp, #4]
	ldr r0, [r4, #4]
	ldr r1, [r4, #0x16c]
	ldr r2, [r4, #0x170]
	ldr r3, [r4, #0x168]
	ldr ip, [r4, #0x174]
	blx ip
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end ghiCallPostCallback
