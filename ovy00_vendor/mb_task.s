	.include "asm/macros.inc"
	.include "include/mb_task.inc"

	.text

	arm_func_start MBi_TaskThread
MBi_TaskThread: ; 0x022C7A94
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
_022C7A9C:
	bl OS_DisableInterrupts
	ldr r1, [r7, #0xc0]
	mov r5, r0
	cmp r1, #0
	bne _022C7AD8
	mov r6, #0
	mov r4, r6
_022C7AB8:
	mov r0, r7
	mov r1, r6
	bl OS_SetThreadPriority
	mov r0, r4
	bl OS_SleepThread
	ldr r0, [r7, #0xc0]
	cmp r0, #0
	beq _022C7AB8
_022C7AD8:
	ldr r4, [r7, #0xc0]
	ldr r1, [r7, #0xc0]
	mov r0, r7
	ldr r1, [r1]
	str r1, [r7, #0xc0]
	ldr r1, [r4, #4]
	mov r1, r1, lsr #1
	bl OS_SetThreadPriority
	mov r0, r5
	bl OS_RestoreInterrupts
	ldr r1, [r4, #8]
	cmp r1, #0
	beq _022C7B14
	mov r0, r4
	blx r1
_022C7B14:
	bl OS_DisableInterrupts
	mov r5, r0
	mov r0, r7
	ldr r6, [r4, #0xc]
	bl OS_GetThreadPriority
	ldr r1, [r7, #0xc0]
	cmp r1, #0
	moveq r1, #0
	beq _022C7B58
	ldr r1, [r7, #0xc0]
	ldr r1, [r1, #4]
	cmp r0, r1, lsr #1
	movhs r1, r0
	bhs _022C7B58
	ldr r1, [r7, #0xc0]
	ldr r1, [r1, #4]
	mov r1, r1, lsr #1
_022C7B58:
	cmp r1, r0
	beq _022C7B68
	mov r0, r7
	bl OS_SetThreadPriority
_022C7B68:
	mov r0, #0
	str r0, [r4]
	ldr r0, [r4, #4]
	cmp r6, #0
	bic r0, r0, #1
	str r0, [r4, #4]
	beq _022C7B8C
	mov r0, r4
	blx r6
_022C7B8C:
	add r0, r7, #0xc4
	cmp r4, r0
	beq _022C7BA4
	mov r0, r5
	bl OS_RestoreInterrupts
	b _022C7A9C
_022C7BA4:
	bl OS_ExitThread
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end MBi_TaskThread

	arm_func_start MBi_InitTaskThread
MBi_InitTaskThread: ; 0x022C7BAC
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	mov r5, r0
	mov r6, r1
	bl OS_DisableInterrupts
	ldr r1, _022C7C24 ; =ov00_02325060
	mov r4, r0
	ldr r0, [r1]
	cmp r0, #0
	bne _022C7C14
	add r0, r5, #0xc4
	str r5, [r1]
	bl MBi_InitTaskInfo
	sub r0, r6, #0xe4
	mov lr, #0
	bic ip, r0, #3
	add r3, r5, #0xe4
	str lr, [r5, #0xc0]
	ldr r1, _022C7C28 ; =MBi_TaskThread
	mov r0, r5
	mov r2, r5
	add r3, r3, ip
	stmia sp, {ip, lr}
	bl OS_CreateThread
	mov r0, r5
	bl OS_WakeupThreadDirect
_022C7C14:
	mov r0, r4
	bl OS_RestoreInterrupts
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022C7C24: .word ov00_02325060
_022C7C28: .word MBi_TaskThread
	arm_func_end MBi_InitTaskThread

	arm_func_start MBi_IsTaskAvailable
MBi_IsTaskAvailable: ; 0x022C7C2C
	ldr r0, _022C7C44 ; =ov00_02325060
	ldr r0, [r0]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_022C7C44: .word ov00_02325060
	arm_func_end MBi_IsTaskAvailable

	arm_func_start MBi_InitTaskInfo
MBi_InitTaskInfo: ; 0x022C7C48
	ldr ip, _022C7C58 ; =MI_CpuFill8
	mov r1, #0
	mov r2, #0x20
	bx ip
	.align 2, 0
_022C7C58: .word MI_CpuFill8
	arm_func_end MBi_InitTaskInfo

	arm_func_start MBi_IsTaskBusy
MBi_IsTaskBusy: ; 0x022C7C5C
	ldr r0, [r0, #4]
	mov r0, r0, lsl #0x1f
	movs r0, r0, lsr #0x1f
	movne r0, #1
	moveq r0, #0
	bx lr
	arm_func_end MBi_IsTaskBusy

	arm_func_start MBi_SetTask
MBi_SetTask: ; 0x022C7C74
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r4, _022C7DD4 ; =ov00_02325060
	mov sb, r0
	ldr r4, [r4]
	mov r8, r1
	mov r7, r2
	mov r6, r3
	bl MBi_IsTaskAvailable
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldr r0, [sb, #4]
	mov r0, r0, lsl #0x1f
	movs r0, r0, lsr #0x1f
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	cmp r6, #0x1f
	bls _022C7CF8
	mov r0, r4
	bl OS_GetThreadPriority
	cmp r6, #0x20
	bne _022C7CD4
	cmp r0, #0
	subne r6, r0, #1
	moveq r6, #0
	b _022C7CF8
_022C7CD4:
	cmp r6, #0x21
	bne _022C7CEC
	cmp r0, #0x1f
	addlo r6, r0, #1
	movhs r6, #0x1f
	b _022C7CF8
_022C7CEC:
	cmp r6, #0x22
	moveq r6, r0
	movne r6, #0x1f
_022C7CF8:
	bl OS_DisableInterrupts
	ldr r1, [sb, #4]
	mov r5, r0
	bic r0, r1, #1
	orr r1, r0, #1
	and r0, r1, #1
	str r1, [sb, #4]
	orr r0, r0, r6, lsl #1
	stmib sb, {r0, r8}
	str r7, [sb, #0xc]
	ldr r0, [r4, #0xc0]
	cmp r0, #0
	add r0, r4, #0xc4
	bne _022C7D50
	cmp sb, r0
	ldreq r0, _022C7DD4 ; =ov00_02325060
	moveq r1, #0
	streq r1, [r0]
	mov r0, r4
	str sb, [r4, #0xc0]
	bl OS_WakeupThreadDirect
	b _022C7DC8
_022C7D50:
	cmp sb, r0
	ldr r1, [r4, #0xc0]
	bne _022C7D8C
	ldr r0, [r1]
	cmp r0, #0
	beq _022C7D78
_022C7D68:
	mov r1, r0
	ldr r0, [r0]
	cmp r0, #0
	bne _022C7D68
_022C7D78:
	ldr r0, _022C7DD4 ; =ov00_02325060
	str sb, [r1]
	mov r1, #0
	str r1, [r0]
	b _022C7DC8
_022C7D8C:
	ldr r0, [r1, #4]
	cmp r6, r0, lsr #1
	strlo sb, [r4, #0xc0]
	strlo r1, [sb]
	blo _022C7DC8
	b _022C7DA8
_022C7DA4:
	mov r1, r2
_022C7DA8:
	ldr r2, [r1]
	cmp r2, #0
	beq _022C7DC0
	ldr r0, [r2, #4]
	cmp r6, r0, lsr #1
	bhs _022C7DA4
_022C7DC0:
	str r2, [sb]
	str sb, [r1]
_022C7DC8:
	mov r0, r5
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022C7DD4: .word ov00_02325060
	arm_func_end MBi_SetTask

	arm_func_start MBi_EndTaskThread
MBi_EndTaskThread: ; 0x022C7DD8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	mov r4, r0
	bl MBi_IsTaskAvailable
	cmp r0, #0
	beq _022C7E10
	ldr r0, _022C7E1C ; =ov00_02325060
	mov r1, #0
	ldr r0, [r0]
	mov r2, r5
	mov r3, r1
	add r0, r0, #0xc4
	bl MBi_SetTask
_022C7E10:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C7E1C: .word ov00_02325060
	arm_func_end MBi_EndTaskThread

