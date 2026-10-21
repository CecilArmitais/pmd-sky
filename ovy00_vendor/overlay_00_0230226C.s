	.include "asm/macros.inc"
	.include "include/overlay_00_0230226C.inc"

	.text

	arm_func_start GpiFixBuddyIndices
GpiFixBuddyIndices: ; 0x0230226C
	ldr r3, [r1, #8]
	cmp r3, #0
	beq _0230228C
	ldr r0, [r3]
	cmp r0, r2
	subgt r0, r0, #1
	strgt r0, [r3]
	bgt _023022A8
_0230228C:
	ldr r1, [r1, #0xc]
	cmp r1, #0
	beq _023022A8
	ldr r0, [r1]
	cmp r0, r2
	subgt r0, r0, #1
	strgt r0, [r1]
_023022A8:
	mov r0, #1
	bx lr
	arm_func_end GpiFixBuddyIndices

	arm_func_start GpiDeleteBuddy
GpiDeleteBuddy: ; 0x023022B0
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r5, r2
	mov r6, r0
	add r2, sp, #0
	ldr r4, [r6]
	bl GpiGetProfile
	cmp r0, #0
	bne _023022EC
	ldr r1, _02302504 ; =ov00_0231AF54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #4
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, pc}
_023022EC:
	cmp r5, #1
	bne _02302358
	ldr r2, _02302508 ; =ov00_0231AF94
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _0230250C ; =ov00_0231ADE4
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02302510 ; =ov00_0231AFA0
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, [sp]
	ldr r2, [r2]
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02302514 ; =ov00_0231AE08
	bl gpiAppendStringToBuffer
_02302358:
	ldr r0, [sp]
	ldr r1, [r0, #8]
	cmp r1, #0
	beq _023023F4
	ldr r0, [r1, #8]
	ldr r5, [r1]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #8]
	str r1, [r0, #8]
	ldr r0, [sp]
	ldr r0, [r0, #8]
	ldr r0, [r0, #0xc]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #8]
	str r1, [r0, #0xc]
	ldr r0, [sp]
	ldr r0, [r0, #8]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [sp]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _023023D8
	ldr r1, [sp]
	mov r0, r6
	bl GpiRemoveProfile
_023023D8:
	ldr r0, [r4, #0x5d0]
	ldr r1, _02302518 ; =GpiFixBuddyIndices
	sub r3, r0, #1
	mov r0, r6
	mov r2, r5
	str r3, [r4, #0x5d0]
	bl gpiProfileMap
_023023F4:
	ldr r0, [sp]
	ldr r1, [r0, #0xc]
	cmp r1, #0
	beq _023024F8
	ldr r0, [r1, #8]
	ldr r5, [r1]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #8]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0xc]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0xc]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x10]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0x10]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x14]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0x14]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x38]
	cmp r0, #0
	beq _023024C0
	bl ArrayFree
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0x38]
_023024C0:
	ldr r0, [sp]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _023024DC
	ldr r1, [sp]
	mov r0, r6
	bl GpiRemoveProfile
_023024DC:
	ldr r0, [r4, #0x5d0]
	ldr r1, _02302518 ; =GpiFixBuddyIndices
	sub r3, r0, #1
	mov r0, r6
	mov r2, r5
	str r3, [r4, #0x5d0]
	bl gpiProfileMap
_023024F8:
	mov r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_02302504: .word ov00_0231AF54
_02302508: .word ov00_0231AF94
_0230250C: .word ov00_0231ADE4
_02302510: .word ov00_0231AFA0
_02302514: .word ov00_0231AE08
_02302518: .word GpiFixBuddyIndices
	arm_func_end GpiDeleteBuddy

	arm_func_start GpiAppendCharToBuffer
GpiAppendCharToBuffer: ; 0x0230251C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r4, r1
	ldr r5, [r4, #8]
	ldr r6, [r4, #4]
	mov r8, r0
	mov r7, r2
	cmp r6, r5
	ldr r0, [r4]
	bne _02302568
	add r6, r6, #0x800
	add r1, r6, #1
	bl gsirealloc
	cmp r0, #0
	bne _02302568
	ldr r1, _02302590 ; =ov00_0231AFB0
	mov r0, r8
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02302568:
	strb r7, [r0, r5]
	add r1, r5, #1
	mov r2, #0
	strb r2, [r0, r1]
	ldr r1, [r4, #8]
	add r1, r1, #1
	str r1, [r4, #8]
	stmia r4, {r0, r6}
	mov r0, r2
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02302590: .word ov00_0231AFB0
	arm_func_end GpiAppendCharToBuffer

	arm_func_start gpiAppendStringToBufferLen
gpiAppendStringToBufferLen: ; 0x02302594
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	movs r8, r2
	mov sl, r0
	mov sb, r1
	mov r7, r3
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r4, [sb, #8]
	ldr r5, [sb, #4]
	ldr r6, [sb]
	sub r0, r5, r4
	cmp r0, r7
	bge _02302600
	cmp r7, #0x800
	movlt r0, #0x800
	movge r0, r7
	add r5, r5, r0
	mov r0, r6
	add r1, r5, #1
	bl gsirealloc
	movs r6, r0
	bne _02302600
	ldr r1, _02302634 ; =ov00_0231AFB0
	mov r0, sl
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_02302600:
	mov r1, r8
	mov r2, r7
	add r0, r6, r4
	bl memcpy
	add r1, r4, r7
	mov r0, #0
	strb r0, [r6, r1]
	ldr r1, [sb, #8]
	add r1, r1, r7
	str r1, [sb, #8]
	str r5, [sb, #4]
	str r6, [sb]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_02302634: .word ov00_0231AFB0
	arm_func_end gpiAppendStringToBufferLen

