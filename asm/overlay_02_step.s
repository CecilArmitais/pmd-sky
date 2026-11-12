	.include "asm/macros.inc"
	.include "overlay_02_step.inc"

	.text

	arm_func_start Dwci_SteplBegin
Dwci_SteplBegin: ; 0x02348174
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	str r0, [sp]
	mov r0, #0x1c
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r1, [sp]
	ldr r4, _0234825C ; =ov02_0235AB50
	add r3, r1, r1, lsl #2
	ldr r2, _02348260 ; =ov02_02352DC8
	ldr r1, _02348264 ; =ov02_02352DD7
	mov r8, #0
	mvn r7, #0
	ldr r5, _02348268 ; =ov02_02352DE6
	str r0, [r4, #4]
	add sb, r2, r3
	add sl, r1, r3
	sub r6, r7, #0x29
	mov fp, r8
_023481BC:
	ldrb r1, [sb], #1
	mov r0, #1
	mov r2, r0
	bl Dwci_CeinlSetExCell
	ldr r2, [r4, #4]
	mov r1, r7
	str r0, [r2, r8, lsl #2]
	ldr r0, [r4, #4]
	mov r2, fp
	ldr r0, [r0, r8, lsl #2]
	bl DWCi_CELLlSetPriority
	ldr r0, [r4, #4]
	add r3, r5, r8, lsl #2
	ldrh r3, [r3, #2]
	ldr r0, [r0, r8, lsl #2]
	mov r1, r7
	mov r2, r6
	bl DWCi_CELLlSetPosition
	ldr r0, [r4, #4]
	ldrb r3, [sl], #1
	ldr r0, [r0, r8, lsl #2]
	mov r1, r7
	mov r2, #0
	bl DWCi_CELLlSetPalette
	add r8, r8, #1
	cmp r8, #5
	blt _023481BC
	mov r0, #0
	ldr r1, _0234826C ; =Step_TaskBegin0
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _0234825C ; =ov02_0235AB50
	ldr r1, [r1, #4]
	str r0, [r1, #0x14]
	ldr r0, [sp]
	bl Dwci_SteplChangeScr
	mov r0, #0xd
	bl Dwci_SndlPlay
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0234825C: .word ov02_0235AB50
_02348260: .word ov02_02352DC8
_02348264: .word ov02_02352DD7
_02348268: .word ov02_02352DE6
_0234826C: .word Step_TaskBegin0
	arm_func_end Dwci_SteplBegin

	arm_func_start Step_TaskBegin0
Step_TaskBegin0: ; 0x02348270
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	ldr r1, _02348348 ; =ov02_0235AB50
	mov r4, r0
	ldr r0, [r1, #4]
	add r2, sp, #4
	ldr r0, [r0]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp, #4]
	add r0, r0, #8
	str r0, [sp, #4]
	cmp r0, #0x20
	blt _023482B4
	cmp r0, #0x100
	ble _023482F4
_023482B4:
	ldr r5, _0234834C ; =ov02_02352DE6
	ldr r4, _02348348 ; =ov02_0235AB50
	mov r7, #0
	mvn r6, #0
_023482C4:
	add r0, r5, r7, lsl #2
	ldr r1, [r4, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r7, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r6
	bl DWCi_CELLlSetPosition
	add r7, r7, #1
	cmp r7, #5
	blt _023482C4
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_023482F4:
	mov r0, #0x20
	ldr r6, _0234834C ; =ov02_02352DE6
	ldr r5, _02348348 ; =ov02_0235AB50
	str r0, [sp, #4]
	mov r8, #0
	mvn r7, #0
_0234830C:
	add r0, r6, r8, lsl #2
	ldr r1, [r5, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r8, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r7
	bl DWCi_CELLlSetPosition
	add r8, r8, #1
	cmp r8, #5
	blt _0234830C
	ldr r1, _02348350 ; =Step_TaskBegin1
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02348348: .word ov02_0235AB50
_0234834C: .word ov02_02352DE6
_02348350: .word Step_TaskBegin1
	arm_func_end Step_TaskBegin0

	arm_func_start Step_TaskBegin1
Step_TaskBegin1: ; 0x02348354
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	ldr r1, _0234842C ; =ov02_0235AB50
	mov r4, r0
	ldr r0, [r1, #4]
	add r2, sp, #4
	ldr r0, [r0, #4]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp, #4]
	add r0, r0, #8
	str r0, [sp, #4]
	cmp r0, #0x50
	blt _02348398
	cmp r0, #0x100
	ble _023483D8
_02348398:
	ldr r5, _02348430 ; =ov02_02352DE6
	ldr r4, _0234842C ; =ov02_0235AB50
	mov r7, #1
	mvn r6, #0
_023483A8:
	add r0, r5, r7, lsl #2
	ldr r1, [r4, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r7, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r6
	bl DWCi_CELLlSetPosition
	add r7, r7, #1
	cmp r7, #5
	blt _023483A8
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_023483D8:
	mov r0, #0x50
	ldr r6, _02348430 ; =ov02_02352DE6
	ldr r5, _0234842C ; =ov02_0235AB50
	str r0, [sp, #4]
	mov r8, #1
	mvn r7, #0
_023483F0:
	add r0, r6, r8, lsl #2
	ldr r1, [r5, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r8, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r7
	bl DWCi_CELLlSetPosition
	add r8, r8, #1
	cmp r8, #5
	blt _023483F0
	ldr r1, _02348434 ; =Step_TaskBegin2
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0234842C: .word ov02_0235AB50
_02348430: .word ov02_02352DE6
_02348434: .word Step_TaskBegin2
	arm_func_end Step_TaskBegin1

	arm_func_start Step_TaskBegin2
Step_TaskBegin2: ; 0x02348438
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	ldr r1, _02348510 ; =ov02_0235AB50
	mov r4, r0
	ldr r0, [r1, #4]
	add r2, sp, #4
	ldr r0, [r0, #8]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp, #4]
	add r0, r0, #8
	str r0, [sp, #4]
	cmp r0, #0x68
	blt _0234847C
	cmp r0, #0x100
	ble _023484BC
_0234847C:
	ldr r5, _02348514 ; =ov02_02352DE6
	ldr r4, _02348510 ; =ov02_0235AB50
	mov r7, #2
	mvn r6, #0
_0234848C:
	add r0, r5, r7, lsl #2
	ldr r1, [r4, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r7, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r6
	bl DWCi_CELLlSetPosition
	add r7, r7, #1
	cmp r7, #5
	blt _0234848C
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_023484BC:
	mov r0, #0x68
	ldr r6, _02348514 ; =ov02_02352DE6
	ldr r5, _02348510 ; =ov02_0235AB50
	str r0, [sp, #4]
	mov r8, #2
	mvn r7, #0
_023484D4:
	add r0, r6, r8, lsl #2
	ldr r1, [r5, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r8, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r7
	bl DWCi_CELLlSetPosition
	add r8, r8, #1
	cmp r8, #5
	blt _023484D4
	ldr r1, _02348518 ; =Step_TaskBegin3
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02348510: .word ov02_0235AB50
_02348514: .word ov02_02352DE6
_02348518: .word Step_TaskBegin3
	arm_func_end Step_TaskBegin2

	arm_func_start Step_TaskBegin3
Step_TaskBegin3: ; 0x0234851C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	ldr r1, _023485F4 ; =ov02_0235AB50
	mov r4, r0
	ldr r0, [r1, #4]
	add r2, sp, #4
	ldr r0, [r0, #0xc]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp, #4]
	add r0, r0, #8
	str r0, [sp, #4]
	cmp r0, #0x98
	blt _02348560
	cmp r0, #0x100
	ble _023485A0
_02348560:
	ldr r5, _023485F8 ; =ov02_02352DE6
	ldr r4, _023485F4 ; =ov02_0235AB50
	mov r7, #3
	mvn r6, #0
_02348570:
	add r0, r5, r7, lsl #2
	ldr r1, [r4, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r7, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r6
	bl DWCi_CELLlSetPosition
	add r7, r7, #1
	cmp r7, #5
	blt _02348570
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_023485A0:
	mov r0, #0x98
	ldr r6, _023485F8 ; =ov02_02352DE6
	ldr r5, _023485F4 ; =ov02_0235AB50
	str r0, [sp, #4]
	mov r8, #3
	mvn r7, #0
_023485B8:
	add r0, r6, r8, lsl #2
	ldr r1, [r5, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r8, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r7
	bl DWCi_CELLlSetPosition
	add r8, r8, #1
	cmp r8, #5
	blt _023485B8
	ldr r1, _023485FC ; =Step_TaskBegin4
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_023485F4: .word ov02_0235AB50
_023485F8: .word ov02_02352DE6
_023485FC: .word Step_TaskBegin4
	arm_func_end Step_TaskBegin3

	arm_func_start Step_TaskBegin4
Step_TaskBegin4: ; 0x02348600
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02348698 ; =ov02_0235AB50
	mov r4, r0
	ldr r0, [r1, #4]
	add r2, sp, #4
	ldr r0, [r0, #0x10]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp, #4]
	add r2, r0, #8
	str r2, [sp, #4]
	cmp r2, #0xb0
	blt _02348644
	cmp r2, #0x100
	ble _02348664
_02348644:
	ldr r0, _02348698 ; =ov02_0235AB50
	mvn r1, #0
	ldr r0, [r0, #4]
	mov r3, #0x21
	ldr r0, [r0, #0x10]
	bl DWCi_CELLlSetPosition
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_02348664:
	ldr r0, _02348698 ; =ov02_0235AB50
	mov r2, #0xb0
	ldr r0, [r0, #4]
	str r2, [sp, #4]
	ldr r0, [r0, #0x10]
	sub r1, r2, #0xb1
	mov r3, #0x21
	bl DWCi_CELLlSetPosition
	ldr r1, _0234869C ; =Step_TaskBegin5
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02348698: .word ov02_0235AB50
_0234869C: .word Step_TaskBegin5
	arm_func_end Step_TaskBegin4

	arm_func_start Step_TaskBegin5
Step_TaskBegin5: ; 0x023486A0
	stmdb sp!, {r3, lr}
	mov r1, r0
	mov r0, #0
	bl Dwci_TsklDelete
	ldr r0, _023486C4 ; =ov02_0235AB50
	mov r1, #0
	ldr r0, [r0, #4]
	str r1, [r0, #0x14]
	ldmia sp!, {r3, pc}
	.align 2, 0
_023486C4: .word ov02_0235AB50
	arm_func_end Step_TaskBegin5

	arm_func_start Dwci_SteplEnd
Dwci_SteplEnd: ; 0x023486C8
	stmdb sp!, {r3, lr}
	ldr r1, _02348700 ; =ov02_0235AB50
	mov r0, #0
	ldr ip, [r1, #4]
	mov lr, #1
	ldr r1, _02348704 ; =Step_TaskEnd0
	mov r2, r0
	mov r3, #0x78
	strb lr, [ip, #0x18]
	bl Dwci_TsklForm
	ldr r1, _02348700 ; =ov02_0235AB50
	ldr r1, [r1, #4]
	str r0, [r1, #0x14]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02348700: .word ov02_0235AB50
_02348704: .word Step_TaskEnd0
	arm_func_end Dwci_SteplEnd

	arm_func_start Dwci_SteplChange
Dwci_SteplChange: ; 0x02348708
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	str r0, [sp]
	add r2, r0, r0, lsl #2
	ldr r1, _023487C0 ; =ov02_02352DC8
	ldr r0, _023487C4 ; =ov02_02352DD7
	mov r8, #0
	ldr r5, _023487C8 ; =ov02_02352DE6
	ldr r4, _023487CC ; =ov02_0235AB50
	add sb, r1, r2
	add sl, r0, r2
	mov r7, r8
	mov fp, #1
	mvn r6, #0
_0234873C:
	ldr r0, [r4, #4]
	mov r1, r7
	ldr r0, [r0, r8, lsl #2]
	bl DWCi_CELLlGetObj
	mov r2, r0
	ldrb r1, [sb], #2
	mov r0, fp
	bl Dwci_CeinlSet
	ldr r0, [r4, #4]
	mov r1, r6
	ldr r0, [r0, r8, lsl #2]
	mov r2, #0
	bl DWCi_CELLlSetPriority
	ldr r0, [r4, #4]
	mov r1, r8, lsl #2
	add r3, r5, r8, lsl #2
	ldrh r2, [r5, r1]
	ldrh r3, [r3, #2]
	ldr r0, [r0, r8, lsl #2]
	mov r1, r6
	bl DWCi_CELLlSetPosition
	ldr r0, [r4, #4]
	ldrb r3, [sl], #2
	ldr r0, [r0, r8, lsl #2]
	mov r1, r6
	mov r2, #0
	bl DWCi_CELLlSetPalette
	add r8, r8, #2
	cmp r8, #5
	blt _0234873C
	ldr r0, [sp]
	bl Dwci_SteplChangeScr
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023487C0: .word ov02_02352DC8
_023487C4: .word ov02_02352DD7
_023487C8: .word ov02_02352DE6
_023487CC: .word ov02_0235AB50
	arm_func_end Dwci_SteplChange

	arm_func_start Dwci_SteplGet
Dwci_SteplGet: ; 0x023487D0
	ldr r0, _023487EC ; =ov02_0235AB50
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x14]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_023487EC: .word ov02_0235AB50
	arm_func_end Dwci_SteplGet

	arm_func_start Step_TaskEnd0
Step_TaskEnd0: ; 0x023487F0
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _0234887C ; =ov02_0235AB50
	mov r4, r0
	ldr r0, [r1, #4]
	add r2, sp, #4
	ldr r0, [r0, #0x10]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp, #4]
	mov r3, #0x21
	sub r2, r0, #8
	str r2, [sp, #4]
	cmp r2, #0x98
	ble _0234884C
	ldr r0, _0234887C ; =ov02_0235AB50
	mvn r1, #0
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x10]
	bl DWCi_CELLlSetPosition
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_0234884C:
	ldr r0, _0234887C ; =ov02_0235AB50
	mov r2, #0x98
	ldr r0, [r0, #4]
	str r2, [sp, #4]
	ldr r0, [r0, #0x10]
	sub r1, r2, #0x99
	bl DWCi_CELLlSetPosition
	ldr r1, _02348880 ; =Step_TaskEnd1
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234887C: .word ov02_0235AB50
_02348880: .word Step_TaskEnd1
	arm_func_end Step_TaskEnd0

	arm_func_start Step_TaskEnd1
Step_TaskEnd1: ; 0x02348884
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	ldr r1, _02348954 ; =ov02_0235AB50
	mov r4, r0
	ldr r0, [r1, #4]
	add r2, sp, #4
	ldr r0, [r0, #0xc]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp, #4]
	sub r0, r0, #8
	str r0, [sp, #4]
	cmp r0, #0x68
	ble _02348900
	ldr r5, _02348958 ; =ov02_02352DE6
	ldr r4, _02348954 ; =ov02_0235AB50
	mov r7, #3
	mvn r6, #0
_023488D0:
	add r0, r5, r7, lsl #2
	ldr r1, [r4, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r7, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r6
	bl DWCi_CELLlSetPosition
	add r7, r7, #1
	cmp r7, #5
	blt _023488D0
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02348900:
	mov r0, #0x68
	ldr r6, _02348958 ; =ov02_02352DE6
	ldr r5, _02348954 ; =ov02_0235AB50
	str r0, [sp, #4]
	mov r8, #3
	mvn r7, #0
_02348918:
	add r0, r6, r8, lsl #2
	ldr r1, [r5, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r8, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r7
	bl DWCi_CELLlSetPosition
	add r8, r8, #1
	cmp r8, #5
	blt _02348918
	ldr r1, _0234895C ; =Step_TaskEnd2
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02348954: .word ov02_0235AB50
_02348958: .word ov02_02352DE6
_0234895C: .word Step_TaskEnd2
	arm_func_end Step_TaskEnd1

	arm_func_start Step_TaskEnd2
Step_TaskEnd2: ; 0x02348960
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	ldr r1, _02348A30 ; =ov02_0235AB50
	mov r4, r0
	ldr r0, [r1, #4]
	add r2, sp, #4
	ldr r0, [r0, #8]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp, #4]
	sub r0, r0, #8
	str r0, [sp, #4]
	cmp r0, #0x50
	ble _023489DC
	ldr r5, _02348A34 ; =ov02_02352DE6
	ldr r4, _02348A30 ; =ov02_0235AB50
	mov r7, #2
	mvn r6, #0
_023489AC:
	add r0, r5, r7, lsl #2
	ldr r1, [r4, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r7, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r6
	bl DWCi_CELLlSetPosition
	add r7, r7, #1
	cmp r7, #5
	blt _023489AC
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_023489DC:
	mov r0, #0x50
	ldr r6, _02348A34 ; =ov02_02352DE6
	ldr r5, _02348A30 ; =ov02_0235AB50
	str r0, [sp, #4]
	mov r8, #2
	mvn r7, #0
_023489F4:
	add r0, r6, r8, lsl #2
	ldr r1, [r5, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r8, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r7
	bl DWCi_CELLlSetPosition
	add r8, r8, #1
	cmp r8, #5
	blt _023489F4
	ldr r1, _02348A38 ; =Step_TaskEnd3
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02348A30: .word ov02_0235AB50
_02348A34: .word ov02_02352DE6
_02348A38: .word Step_TaskEnd3
	arm_func_end Step_TaskEnd2

	arm_func_start Step_TaskEnd3
Step_TaskEnd3: ; 0x02348A3C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	ldr r1, _02348B0C ; =ov02_0235AB50
	mov r4, r0
	ldr r0, [r1, #4]
	add r2, sp, #4
	ldr r0, [r0, #4]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp, #4]
	sub r0, r0, #8
	str r0, [sp, #4]
	cmp r0, #0x20
	ble _02348AB8
	ldr r5, _02348B10 ; =ov02_02352DE6
	ldr r4, _02348B0C ; =ov02_0235AB50
	mov r7, #1
	mvn r6, #0
_02348A88:
	add r0, r5, r7, lsl #2
	ldr r1, [r4, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r7, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r6
	bl DWCi_CELLlSetPosition
	add r7, r7, #1
	cmp r7, #5
	blt _02348A88
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02348AB8:
	mov r0, #0x20
	ldr r6, _02348B10 ; =ov02_02352DE6
	ldr r5, _02348B0C ; =ov02_0235AB50
	str r0, [sp, #4]
	mov r8, #1
	mvn r7, #0
_02348AD0:
	add r0, r6, r8, lsl #2
	ldr r1, [r5, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r8, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r7
	bl DWCi_CELLlSetPosition
	add r8, r8, #1
	cmp r8, #5
	blt _02348AD0
	ldr r1, _02348B14 ; =Step_TaskEnd4
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02348B0C: .word ov02_0235AB50
_02348B10: .word ov02_02352DE6
_02348B14: .word Step_TaskEnd4
	arm_func_end Step_TaskEnd3

	arm_func_start Step_TaskEnd4
Step_TaskEnd4: ; 0x02348B18
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	ldr r1, _02348BE0 ; =ov02_0235AB50
	mov r5, r0
	ldr r0, [r1, #4]
	add r2, sp, #4
	ldr r0, [r0]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp, #4]
	ldr r7, _02348BE4 ; =ov02_02352DE6
	sub r0, r0, #8
	ldr r6, _02348BE0 ; =ov02_0235AB50
	mov r4, #0
	str r0, [sp, #4]
	mvn r8, #0
_02348B5C:
	add r0, r7, r4, lsl #2
	ldr r1, [r6, #4]
	ldrh r3, [r0, #2]
	ldr r0, [r1, r4, lsl #2]
	ldr r2, [sp, #4]
	mov r1, r8
	bl DWCi_CELLlSetPosition
	add r4, r4, #1
	cmp r4, #5
	blt _02348B5C
	ldr r1, [sp, #4]
	ldr r0, _02348BE8 ; =0x000001D6
	cmp r1, r0
	addgt sp, sp, #8
	ldmgtia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r1, #0x100
	addlt sp, sp, #8
	ldmltia sp!, {r4, r5, r6, r7, r8, pc}
	mov r1, r5
	mov r0, #0
	bl Dwci_TsklDelete
	ldr r4, _02348BE0 ; =ov02_0235AB50
	mov r5, #0
_02348BB8:
	ldr r0, [r4, #4]
	ldr r0, [r0, r5, lsl #2]
	bl DWCi_CELLlDelete
	add r5, r5, #1
	cmp r5, #5
	blt _02348BB8
	ldr r0, _02348BEC ; =ov02_0235AB54
	bl DWCi_HEAPlFree_
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02348BE0: .word ov02_0235AB50
_02348BE4: .word ov02_02352DE6
_02348BE8: .word 0x000001D6
_02348BEC: .word ov02_0235AB54
	arm_func_end Step_TaskEnd4

	arm_func_start Dwci_SteplIsEnd
Dwci_SteplIsEnd: ; 0x02348BF0
	ldr r0, _02348C18 ; =ov02_0235AB50
	ldr r0, [r0, #4]
	cmp r0, #0
	moveq r0, #1
	bxeq lr
	ldrb r0, [r0, #0x18]
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_02348C18: .word ov02_0235AB50
	arm_func_end Dwci_SteplIsEnd

	arm_func_start Dwci_SteplChangeScr
Dwci_SteplChangeScr: ; 0x02348C1C
	stmdb sp!, {r3, lr}
	ldr r1, _02348C58 ; =ov02_02353DD0
	ldr r0, [r1, r0, lsl #2]
	bl Dwci_Char
	mov r1, #0
	mov r2, #4
	bl Dwci_ArclReadEx
	ldr r2, _02348C5C ; =ov02_0235AB50
	ldr r1, _02348C60 ; =Step_TaskChange
	str r0, [r2]
	mov r0, #1
	mov r2, #0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldmia sp!, {r3, pc}
	.align 2, 0
_02348C58: .word ov02_02353DD0
_02348C5C: .word ov02_0235AB50
_02348C60: .word Step_TaskChange
	arm_func_end Dwci_SteplChangeScr

	arm_func_start Step_TaskChange
Step_TaskChange: ; 0x02348C64
	stmdb sp!, {r4, lr}
	ldr r1, _02348CAC ; =ov02_0235AB50
	mov r4, r0
	ldr r0, [r1]
	mov r1, #0x600
	bl DC_FlushRange
	ldr r0, _02348CAC ; =ov02_0235AB50
	mov r1, #0
	ldr r0, [r0]
	mov r2, #0x600
	bl GXS_LoadBG1Scr
	ldr r0, _02348CAC ; =ov02_0235AB50
	ldr r0, [r0]
	bl Dwci_ArclRelease
	mov r1, r4
	mov r0, #1
	bl Dwci_TsklDelete
	ldmia sp!, {r4, pc}
	.align 2, 0
_02348CAC: .word ov02_0235AB50
	arm_func_end Step_TaskChange
