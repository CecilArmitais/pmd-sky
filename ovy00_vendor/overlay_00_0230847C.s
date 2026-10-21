	.include "asm/macros.inc"
	.include "include/overlay_00_0230847C.inc"

	.text

	arm_func_start GpiPeerLeftCallback
GpiPeerLeftCallback: ; 0x0230847C
	stmdb sp!, {r3, lr}
	mov ip, r0
	mov r2, r1
	mov r0, r3
	mov r1, ip
	bl GpiGetPeerByAddr
	cmp r0, #0
	movne r1, #0x6a
	strne r1, [r0]
	ldmia sp!, {r3, pc}
	arm_func_end GpiPeerLeftCallback

	arm_func_start GpiPeerMessageCallback
GpiPeerMessageCallback: ; 0x023084A4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r4, [sp, #0x24]
	mov r7, r0
	mov r6, r1
	mov sl, r2
	mov r0, r4
	mov r1, r7
	mov r2, r6
	mov sb, r3
	bl GpiGetPeerByAddr
	movs r5, r0
	bne _023084FC
	mov r0, r4
	mvn r1, #0
	mov r2, #0
	bl GpiAddPeer
	movs r5, r0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, #0x68
	str r0, [r5]
	str r7, [r5, #8]
	strh r6, [r5, #0xc]
_023084FC:
	ldr r7, [r5, #0x24]
	ldr r8, [r5, #0x20]
	ldr r6, [r5, #0x1c]
	sub r0, r8, r7
	cmp sb, r0
	ble _02308564
	cmp sb, #0x800
	movlt r0, #0x800
	movge r0, sb
	add r8, r7, r0
	mov r0, r6
	add r1, r8, #1
	bl gsirealloc
	cmp r0, #0
	bne _02308560
	mov r0, r6
	bl gsifree__cfg
	ldr r1, _02308598 ; =ov00_0231B838
	mov r0, r4
	bl gpiSetErrorString
	mov r0, r4
	mov r1, #1
	mov r2, #0
	bl gpiCallErrorCallback
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_02308560:
	mov r6, r0
_02308564:
	mov r1, sl
	mov r2, sb
	add r0, r6, r7
	bl memcpy
	str r6, [r5, #0x1c]
	ldr r0, [r5, #0x24]
	mov r1, #0
	add r0, r0, sb
	str r0, [r5, #0x24]
	str r8, [r5, #0x20]
	ldr r0, [r5, #0x24]
	strb r1, [r6, r0]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_02308598: .word ov00_0231B838
	arm_func_end GpiPeerMessageCallback

	arm_func_start GpiPeerAcceptedCallback
GpiPeerAcceptedCallback: ; 0x0230859C
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r2, r1
	mov r1, r4
	ldr r0, [sp, #8]
	mov r4, r3
	bl GpiGetPeerByAddr
	cmp r0, #0
	cmpne r4, #0
	movne r1, #0x6a
	strne r1, [r0]
	ldmia sp!, {r4, pc}
	arm_func_end GpiPeerAcceptedCallback

	arm_func_start GpiPeerPingReplyCallback
GpiPeerPingReplyCallback: ; 0x023085CC
	bx lr
	arm_func_end GpiPeerPingReplyCallback

	arm_func_start GpiPeerAddOp
GpiPeerAddOp: ; 0x023085D0
	cmp r0, #0
	cmpne r1, #0
	bxeq lr
	ldr r2, [r0, #0x40]
	cmp r2, #0
	bne _023085F8
	str r1, [r0, #0x44]
	str r1, [r0, #0x48]
	str r1, [r0, #0x40]
	bx lr
_023085F8:
	ldr r3, [r0, #0x48]
	ldr r2, [r0, #0x44]
	cmp r2, r3
	streq r1, [r2, #0xc]
	streq r1, [r0, #0x48]
	strne r1, [r3, #0xc]
	strne r1, [r0, #0x48]
	bx lr
	arm_func_end GpiPeerAddOp

	arm_func_start GpiPeerRemoveOp
GpiPeerRemoveOp: ; 0x02308618
	stmdb sp!, {r3, lr}
	cmp r0, #0
	cmpne r1, #0
	ldmeqia sp!, {r3, pc}
	ldr r2, [r0, #0x40]
	cmp r2, #0
	ldmeqia sp!, {r3, pc}
	ldr r3, [r0, #0x44]
	ldr r2, [r0, #0x48]
	cmp r3, r2
	cmpeq r3, r1
	bne _0230865C
	ldr r2, [r1, #0xc]
	str r2, [r0, #0x48]
	str r2, [r0, #0x44]
	str r2, [r0, #0x40]
	b _023086A0
_0230865C:
	cmp r3, r1
	bne _02308674
	ldr r2, [r3, #0xc]
	str r2, [r0, #0x44]
	str r2, [r0, #0x40]
	b _023086A0
_02308674:
	ldr r0, [r3, #0xc]
	cmp r0, r1
	beq _02308698
_02308680:
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r3, r0
	ldr r0, [r0, #0xc]
	cmp r0, r1
	bne _02308680
_02308698:
	ldr r0, [r1, #0xc]
	str r0, [r3, #0xc]
_023086A0:
	mov r0, r1
	bl gsifree__cfg
	ldmia sp!, {r3, pc}
	arm_func_end GpiPeerRemoveOp

