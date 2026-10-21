	.include "asm/macros.inc"
	.include "include/overlay_00_02308D68.inc"

	.text

	arm_func_start GpiRemoveBuddyStatus
GpiRemoveBuddyStatus: ; 0x02308D68
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0xc]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0xc]
	ldr r0, [r4, #8]
	bl gsifree__cfg
	mov r1, #0
	mov r0, r4
	str r1, [r4, #8]
	bl gsifree__cfg
	ldmia sp!, {r4, pc}
	arm_func_end GpiRemoveBuddyStatus

	arm_func_start GpiRemoveBuddyStatusInfo
GpiRemoveBuddyStatusInfo: ; 0x02308D9C
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #8]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #8]
	ldr r0, [r4, #0xc]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0xc]
	ldr r0, [r4, #0x10]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0x10]
	ldr r0, [r4, #0x14]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0x14]
	ldr r0, [r4, #0x38]
	bl ArrayFree
	mov r1, #0
	mov r0, r4
	str r1, [r4, #0x38]
	bl gsifree__cfg
	ldmia sp!, {r4, pc}
	arm_func_end GpiRemoveBuddyStatusInfo

	arm_func_start GpiCanFreeProfile
GpiCanFreeProfile: ; 0x02308E00
	cmp r0, #0
	beq _02308E38
	ldr r1, [r0, #0x10]
	cmp r1, #0
	ldreq r1, [r0, #8]
	cmpeq r1, #0
	ldreq r1, [r0, #0xc]
	cmpeq r1, #0
	ldreq r1, [r0, #0x1c]
	cmpeq r1, #0
	ldreq r0, [r0, #0x14]
	cmpeq r0, #0
	moveq r0, #1
	bxeq lr
_02308E38:
	mov r0, #0
	bx lr
	arm_func_end GpiCanFreeProfile

