	.include "asm/macros.inc"
	.include "include/gpiBuddy.inc"

	.text

	arm_func_start GpiAuthBuddyRequest
GpiAuthBuddyRequest: ; 0x023021A0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	add r2, sp, #0
	ldr r5, [r4]
	bl GpiGetProfile
	cmp r0, #0
	bne _023021D0
	ldr r1, _02302268 ; =ov00_0231AF54
	mov r0, r4
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_023021D0:
	ldr r1, [sp]
	ldr r0, [r1, #0x14]
	cmp r0, #0
	bne _023021F4
	ldr r1, _02302268 ; =ov00_0231AF54
	mov r0, r4
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_023021F4:
	mov r0, r4
	bl GpiSendAuthBuddyRequest
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, [sp]
	ldr r0, [r1, #0x18]
	sub r0, r0, #1
	str r0, [r1, #0x18]
	ldr r0, [r5, #0x100]
	cmp r0, #0
	bne _02302260
	ldr r1, [sp]
	ldr r0, [r1, #0x18]
	cmp r0, #0
	bgt _02302260
	ldr r0, [r1, #0x14]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [sp]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _02302260
	ldr r1, [sp]
	mov r0, r4
	bl GpiRemoveProfile
_02302260:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02302268: .word ov00_0231AF54
	arm_func_end GpiAuthBuddyRequest

