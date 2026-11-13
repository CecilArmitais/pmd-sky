	.include "asm/macros.inc"
	.include "overlay_02_rakuraku.inc"

	.text

	arm_func_start DWCi_RAKUlInit
DWCi_RAKUlInit: ; 0x023393E0
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	mov r0, #0xc
	sub r1, r0, #0x10
	bl DWCi_HEAPlAllocEx
	ldr r1, _0233943C ; =Rakuraku_State
	ldr ip, _02339440 ; =memFree
	str r0, [r1]
	ldr r2, _02339444 ; =cbConfig
	ldr r3, _02339448 ; =memAlloc
	str ip, [sp]
	mov ip, #0x800
	mov r0, #0xf
	mov r1, #0x40
	str ip, [sp, #4]
	blx Atermi_ApConfigStart
	cmp r0, #1
	beq _0233942C
	bl OS_Terminate
_0233942C:
	mov r0, #0xa
	bl OS_Sleep
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233943C: .word Rakuraku_State
_02339440: .word memFree
_02339444: .word cbConfig
_02339448: .word memAlloc
	arm_func_end DWCi_RAKUlInit

	arm_func_start DWCi_RAKUlEnd
DWCi_RAKUlEnd: ; 0x0233944C
	stmdb sp!, {r3, lr}
	blx Atermi_ApConfigEnd
	cmp r0, #1
	beq _02339460
	bl OS_Terminate
_02339460:
	ldr r0, _0233946C ; =Rakuraku_State
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233946C: .word Rakuraku_State
	arm_func_end DWCi_RAKUlEnd

	arm_func_start DWCi_RAKUlGetState
DWCi_RAKUlGetState: ; 0x02339470
	stmdb sp!, {r3, lr}
	sub sp, sp, #0xe8
	ldr r1, _02339528 ; =Rakuraku_State
	ldr r1, [r1]
	ldr r1, [r1]
	cmp r1, #7
	addls pc, pc, r1, lsl #2
	b _02339520
_02339490: ; jump table
	b _023394B0 ; case 0
	b _023394B0 ; case 1
	b _023394BC ; case 2
	b _023394B0 ; case 3
	b _023394C8 ; case 4
	b _023394B0 ; case 5
	b _023394D4 ; case 6
	b _0233951C ; case 7
_023394B0:
	add sp, sp, #0xe8
	mov r0, #0
	ldmia sp!, {r3, pc}
_023394BC:
	add sp, sp, #0xe8
	mov r0, #1
	ldmia sp!, {r3, pc}
_023394C8:
	add sp, sp, #0xe8
	mov r0, #2
	ldmia sp!, {r3, pc}
_023394D4:
	add r0, sp, #0
	blx Atermi_ApConfigGetResult
	cmp r0, #1
	beq _023394E8
	bl OS_Terminate
_023394E8:
	ldr r0, [sp, #0x20]
	cmp r0, #0
	blt _02339510
	cmp r0, #3
	bgt _02339510
	ldr r0, [sp, #0x24]
	cmp r0, #1
	addeq sp, sp, #0xe8
	moveq r0, #3
	ldmeqia sp!, {r3, pc}
_02339510:
	add sp, sp, #0xe8
	mov r0, #5
	ldmia sp!, {r3, pc}
_0233951C:
	mov r0, #4
_02339520:
	add sp, sp, #0xe8
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339528: .word Rakuraku_State
	arm_func_end DWCi_RAKUlGetState

	arm_func_start DWCi_RAKUlSetResult
DWCi_RAKUlSetResult: ; 0x0233952C
	stmdb sp!, {r3, lr}
	sub sp, sp, #0xe8
	add r0, sp, #0
	blx Atermi_ApConfigGetResult
	cmp r0, #1
	beq _02339548
	bl OS_Terminate
_02339548:
	add r0, sp, #0
	bl DWCi_SETTINGlSetRaku
	add sp, sp, #0xe8
	ldmia sp!, {r3, pc}
	arm_func_end DWCi_RAKUlSetResult

	arm_func_start cbConfig
cbConfig: ; 0x02339558
	ldr r3, _0233956C ; =Rakuraku_State
	ldmia r0, {r0, r1, r2}
	ldr r3, [r3]
	stmia r3, {r0, r1, r2}
	bx lr
	.align 2, 0
_0233956C: .word Rakuraku_State
	arm_func_end cbConfig

	arm_func_start memAlloc
memAlloc: ; 0x02339570
	ldr ip, _0233957C ; =DWCi_HEAPlAllocEx
	mov r1, #0x20
	bx ip
	.align 2, 0
_0233957C: .word DWCi_HEAPlAllocEx
	arm_func_end memAlloc

	arm_func_start memFree
memFree: ; 0x02339580
	ldr ip, _02339588 ; =DWCi_HEAPlFree2
	bx ip
	.align 2, 0
_02339588: .word DWCi_HEAPlFree2
	arm_func_end memFree
