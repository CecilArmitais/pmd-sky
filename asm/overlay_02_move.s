	.include "asm/macros.inc"
	.include "overlay_02_move.inc"

	.text

	arm_func_start Dwci_MovlInit
Dwci_MovlInit: ; 0x02338FA0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x1c
	mov r4, r0
	ldr r0, _02339078 ; =0x0001E2A4
	mov r1, #0x20
	bl Dwci_HeaplAllocEx
	ldr r2, _0233907C ; =ov02_0235AA90
	add r1, r0, #0x1e000
	str r0, [r2]
	str r4, [r1, #0x298]
	ldr r0, [r2]
	mov r4, #0
	add r0, r0, #0x1e000
	strb r4, [r0, #0x2a0]
	ldr r0, [r2]
	ldr lr, _02339080 ; =ov02_02353560
	add r0, r0, #0x1e000
	strb r4, [r0, #0x2a1]
	add ip, sp, #0
	ldmia lr!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	ldmia lr, {r0, r1, r2}
	stmia ip, {r0, r1, r2}
	ldr r0, _02339084 ; =ov02_0235AA98
	mov r1, r4
	ldr r0, [r0]
	bl Dwci_MsglGet
	ldr r1, _02339084 ; =ov02_0235AA98
	str r0, [sp, #4]
	ldr r0, [r1]
	mov r1, #1
	bl Dwci_MsglGet
	str r0, [sp, #8]
	bl Dwci_Language__02339674
	strb r0, [sp, #0x18]
	ldr r0, _0233907C ; =ov02_0235AA90
	add r1, sp, #0
	ldr r0, [r0]
	bl Dwci_MovInit
	bl Dwci_MovStartAdmitChild
	cmp r0, #0
	bne _0233904C
	bl OS_Terminate
_0233904C:
	mov r0, #0
	ldr r1, _02339088 ; =Move_TaskFramework
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _0233907C ; =ov02_0235AA90
	ldr r1, [r1]
	add r1, r1, #0x1e000
	str r0, [r1, #0x29c]
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_02339078: .word 0x0001E2A4
_0233907C: .word ov02_0235AA90
_02339080: .word ov02_02353560
_02339084: .word ov02_0235AA98
_02339088: .word Move_TaskFramework
	arm_func_end Dwci_MovlInit

	arm_func_start Dwci_MovlEnd
Dwci_MovlEnd: ; 0x0233908C
	ldr ip, _023390A4 ; =Dwci_TsklForm
	mov r0, #0
	ldr r1, _023390A8 ; =Move_TaskEnd
	mov r2, r0
	mov r3, #0x78
	bx ip
	.align 2, 0
_023390A4: .word Dwci_TsklForm
_023390A8: .word Move_TaskEnd
	arm_func_end Dwci_MovlEnd

	arm_func_start Move_TaskEnd
Move_TaskEnd: ; 0x023390AC
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl Dwci_MovFinalize
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, _023390E4 ; =ov02_0235AA90
	mov r1, r4
	ldr r0, [r0]
	mov r3, #1
	add r2, r0, #0x1e000
	mov r0, #0
	strb r3, [r2, #0x2a1]
	bl Dwci_TsklDelete
	ldmia sp!, {r4, pc}
	.align 2, 0
_023390E4: .word ov02_0235AA90
	arm_func_end Move_TaskEnd

	arm_func_start Dwci_MovlIsEnd
Dwci_MovlIsEnd: ; 0x023390E8
	ldr r0, _02339100 ; =ov02_0235AA90
	ldr r0, [r0]
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_02339100: .word ov02_0235AA90
	arm_func_end Dwci_MovlIsEnd

	arm_func_start Dwci_MovlChangeCallback
Dwci_MovlChangeCallback: ; 0x02339104
	ldr r1, _02339118 ; =ov02_0235AA90
	ldr r1, [r1]
	add r1, r1, #0x1e000
	str r0, [r1, #0x298]
	bx lr
	.align 2, 0
_02339118: .word ov02_0235AA90
	arm_func_end Dwci_MovlChangeCallback

	arm_func_start Dwci_MovlAdmitChild
Dwci_MovlAdmitChild: ; 0x0233911C
	ldr ip, _02339124 ; =Dwci_MovStartDownloadandBootChild
	bx ip
	.align 2, 0
_02339124: .word Dwci_MovStartDownloadandBootChild
	arm_func_end Dwci_MovlAdmitChild

	arm_func_start Dwci_MovlGetChild
Dwci_MovlGetChild: ; 0x02339128
	ldr r0, _0233913C ; =ov02_0235AA90
	ldr r0, [r0]
	add r0, r0, #0x2280
	add r0, r0, #0x1c000
	bx lr
	.align 2, 0
_0233913C: .word ov02_0235AA90
	arm_func_end Dwci_MovlGetChild

	arm_func_start Move_TaskFramework
Move_TaskFramework: ; 0x02339140
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	bl Dwci_MovFramework
	ldr r0, _023393D8 ; =ov02_0235AA90
	ldr r0, [r0]
	add r0, r0, #0x1e000
	ldrb r1, [r0, #0x2a0]
	cmp r1, #0
	beq _02339194
	ldrb r1, [r0, #0x2a1]
	cmp r1, #0
	bne _02339194
	ldr r1, [r0, #0x298]
	cmp r1, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	mov r0, #0
	blx r1
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_02339194:
	add r0, sp, #1
	add r1, sp, #0
	bl Dwci_MovGetStatus
	ldrb r0, [sp, #1]
	cmp r0, #0x1a
	bgt _02339228
	bge _02339334
	cmp r0, #0x14
	bgt _02339218
	cmp r0, #0
	addge pc, pc, r0, lsl #2
	b _023393D0
_023391C4: ; jump table
	b _023393D0 ; case 0
	b _023393D0 ; case 1
	b _023393D0 ; case 2
	b _023393D0 ; case 3
	b _023393D0 ; case 4
	b _0233924C ; case 5
	b _023393D0 ; case 6
	b _023393D0 ; case 7
	b _023393D0 ; case 8
	b _023393D0 ; case 9
	b _023393D0 ; case 10
	b _023393D0 ; case 11
	b _02339378 ; case 12
	b _023392AC ; case 13
	b _023393D0 ; case 14
	b _023393D0 ; case 15
	b _023393D0 ; case 16
	b _023393D0 ; case 17
	b _023393D0 ; case 18
	b _023393D0 ; case 19
	b _023392F0 ; case 20
_02339218:
	cmp r0, #0x17
	beq _023392F0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_02339228:
	cmp r0, #0x1d
	bgt _0233923C
	beq _02339334
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_0233923C:
	cmp r0, #0x22
	beq _023393BC
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_0233924C:
	ldrb r0, [sp]
	cmp r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	ldr r0, _023393D8 ; =ov02_0235AA90
	ldr r0, [r0]
	add r4, r0, #0x2280
	bl Dwci_GetChildInfo
	add r1, r4, #0x1c000
	mov r2, #0x16
	bl MIi_CpuCopy16
	ldr r0, _023393D8 ; =ov02_0235AA90
	ldr r0, [r0]
	add r0, r0, #0x1e000
	ldr r1, [r0, #0x298]
	cmp r1, #0
	moveq r1, #1
	streqb r1, [r0, #0x2a0]
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	mov r0, #0
	blx r1
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_023392AC:
	ldrb r0, [sp]
	cmp r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	ldr r0, _023393D8 ; =ov02_0235AA90
	ldr r0, [r0]
	add r0, r0, #0x1e000
	ldr r1, [r0, #0x298]
	cmp r1, #0
	moveq r1, #1
	streqb r1, [r0, #0x2a0]
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	mov r0, #1
	blx r1
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_023392F0:
	ldrb r0, [sp]
	cmp r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	ldr r0, _023393D8 ; =ov02_0235AA90
	ldr r0, [r0]
	add r0, r0, #0x1e000
	ldr r1, [r0, #0x298]
	cmp r1, #0
	moveq r1, #1
	streqb r1, [r0, #0x2a0]
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	mov r0, #3
	blx r1
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_02339334:
	ldrb r0, [sp]
	cmp r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	ldr r0, _023393D8 ; =ov02_0235AA90
	ldr r0, [r0]
	add r0, r0, #0x1e000
	ldr r1, [r0, #0x298]
	cmp r1, #0
	moveq r1, #1
	streqb r1, [r0, #0x2a0]
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	mov r0, #4
	blx r1
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_02339378:
	ldrb r0, [sp]
	cmp r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	ldr r0, _023393D8 ; =ov02_0235AA90
	ldr r0, [r0]
	add r0, r0, #0x1e000
	ldr r1, [r0, #0x298]
	cmp r1, #0
	moveq r1, #1
	streqb r1, [r0, #0x2a0]
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	mov r0, #2
	blx r1
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_023393BC:
	mov r1, r4
	mov r0, #0
	bl Dwci_TsklDelete
	ldr r0, _023393DC ; =ov02_0235AA90
	bl Dwci_HeaplFree
_023393D0:
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_023393D8: .word ov02_0235AA90
_023393DC: .word ov02_0235AA90
	arm_func_end Move_TaskFramework
