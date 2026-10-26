	.include "asm/macros.inc"
	.include "include/ghttpConnection.inc"

	.text

	arm_func_start ghiFindFreeSlot
ghiFindFreeSlot: ; 0x022F98A0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r1, _022F9988 ; =ov00_023289B0
	mov r0, #0
	ldr r3, [r1]
	cmp r3, #0
_022F98B4:
	ble _022F98D8
	ldr r2, [r1, #0xc]
_022F98BC:
	ldr r1, [r2, r0, lsl #2]
	ldr r1, [r1]
	cmp r1, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r0, r0, #1
	cmp r0, r3
	blt _022F98BC
_022F98D8:
	ldr r0, _022F9988 ; =ov00_023289B0
	ldr r6, [r0]
	ldr r0, [r0, #0xc]
	add r5, r6, #4
	mov r1, r5, lsl #2
	bl gsirealloc
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldr r8, _022F9988 ; =ov00_023289B0
	mov r7, r6
	str r0, [r8, #0xc]
	cmp r6, r5
	bge _022F9978
	mov sb, #0
	mov r4, #0x1b4
_022F9918:
	mov r0, r4
	bl gsimalloc
	ldr r1, [r8, #0xc]
	str r0, [r1, r7, lsl #2]
	ldr r0, [r8, #0xc]
	ldr r0, [r0, r7, lsl #2]
	cmp r0, #0
	bne _022F9968
	sub r7, r7, #1
	cmp r7, r6
	blt _022F9960
	ldr r4, _022F9988 ; =ov00_023289B0
_022F9948:
	ldr r0, [r4, #0xc]
	ldr r0, [r0, r7, lsl #2]
	bl gsifree
	sub r7, r7, #1
	cmp r7, r6
	bge _022F9948
_022F9960:
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F9968:
	add r7, r7, #1
	str sb, [r0]
	cmp r7, r5
	blt _022F9918
_022F9978:
	ldr r1, _022F9988 ; =ov00_023289B0
	mov r0, r6
	str r5, [r1]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022F9988: .word ov00_023289B0
	arm_func_end ghiFindFreeSlot
	arm_func_start ghiNewConnection
ghiNewConnection: ; 0x022F998C
	stmdb sp!, {r3, r4, r5, lr}
	bl ghiLock
	bl ghiFindFreeSlot
	mov r5, r0
	mvn r0, #0
	cmp r5, r0
	bne _022F99B4
	bl ghiUnlock
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022F99B4:
	ldr r0, _022F9B3C ; =ov00_023289B0
	mov r1, #0
	ldr r0, [r0, #0xc]
	mov r2, #0x1b4
	ldr r4, [r0, r5, lsl #2]
	mov r0, r4
	bl memset
	mov r0, #1
	str r0, [r4]
	ldr r0, _022F9B3C ; =ov00_023289B0
	str r5, [r4, #4]
	ldr r2, [r0, #8]
	mov ip, #0
	add r1, r2, #1
	str r1, [r0, #8]
	str r2, [r4, #8]
	str ip, [r4, #0xc]
	str ip, [r4, #0x10]
	str ip, [r4, #0x14]
	str ip, [r4, #0x18]
	str ip, [r4, #0x1c]
	strh ip, [r4, #0x20]
	str ip, [r4, #0x24]
	str ip, [r4, #0x2c]
	str ip, [r4, #0x30]
	str ip, [r4, #0x34]
	str ip, [r4, #0x38]
	str ip, [r4, #0x3c]
	str ip, [r4, #0x40]
	str ip, [r4, #0x44]
	str ip, [r4, #0x48]
	sub r0, ip, #1
	str r0, [r4, #0x4c]
	str ip, [r4, #0x50]
	str ip, [r4, #0x108]
	str ip, [r4, #0x10c]
	str ip, [r4, #0x110]
	str ip, [r4, #0x114]
	str ip, [r4, #0x118]
	str ip, [r4, #0x11c]
	str ip, [r4, #0x120]
	str ip, [r4, #0x124]
	str r0, [r4, #0x128]
	str ip, [r4, #0x12c]
	str ip, [r4, #0x130]
	str ip, [r4, #0x134]
	str ip, [r4, #0x150]
	str ip, [r4, #0x158]
	str ip, [r4, #0x15c]
	str ip, [r4, #0x160]
	mov r0, #0x1f4
	str r0, [r4, #0x184]
	add r0, r4, #0x100
	mov r1, #0x50
	strh r1, [r0, #0x8c]
	str ip, [r4, #0x188]
	str ip, [r4, #0x190]
	mov r0, r4
	add r1, r4, #0x54
	mov r2, #0x800
	mov r3, #0x1000
	str ip, [r4, #0x1b0]
	bl ghiInitBuffer
	cmp r0, #0
	beq _022F9ACC
	mov r0, r4
	add r1, r4, #0x78
	mov r2, #0x800
	mov r3, #0x400
	bl ghiInitBuffer
_022F9ACC:
	cmp r0, #0
	beq _022F9AE8
	mov r2, #0x800
	mov r0, r4
	mov r3, r2
	add r1, r4, #0x9c
	bl ghiInitBuffer
_022F9AE8:
	cmp r0, #0
	beq _022F9B04
	mov r0, r4
	add r1, r4, #0xc0
	mov r2, #0x800
	mov r3, #0x400
	bl ghiInitBuffer
_022F9B04:
	cmp r0, #0
	bne _022F9B20
	mov r0, r4
	bl ghiFreeConnection
	bl ghiUnlock
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022F9B20:
	ldr r0, _022F9B3C ; =ov00_023289B0
	ldr r1, [r0, #4]
	add r1, r1, #1
	str r1, [r0, #4]
	bl ghiUnlock
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F9B3C: .word ov00_023289B0
	arm_func_end ghiNewConnection

	arm_func_start ghiFreeConnection
ghiFreeConnection: ; 0x022F9B40
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	movlt r0, #0
	ldmltia sp!, {r4, pc}
	ldr r0, _022F9C8C ; =ov00_023289B0
	ldr r0, [r0]
	cmp r1, r0
	movge r0, #0
	ldmgeia sp!, {r4, pc}
	bl ghiLock
	ldr r0, [r4, #0x14]
	bl gsifree
	ldr r0, [r4, #0x18]
	bl gsifree
	ldr r0, [r4, #0x24]
	bl gsifree
	ldr r0, [r4, #0x2c]
	bl gsifree
	ldr r0, [r4, #0x12c]
	bl gsifree
	ldr r0, [r4, #0x188]
	bl gsifree
	ldr r0, [r4, #0x4c]
	mvn r1, #0
	cmp r0, r1
	beq _022F9BD8
	mov r1, #2
	bl shutdown
	ldr r0, [r4, #0x4c]
	bl closesocket
_022F9BD8:
	add r0, r4, #0x54
	bl ghiFreeBuffer
	add r0, r4, #0x78
	bl ghiFreeBuffer
	add r0, r4, #0x9c
	bl ghiFreeBuffer
	add r0, r4, #0xc0
	bl ghiFreeBuffer
	add r0, r4, #0xe4
	bl ghiFreeBuffer
	ldr r0, [r4, #0x164]
	cmp r0, #0
	beq _022F9C14
	mov r0, r4
	bl ghiPostCleanupState
_022F9C14:
	ldr r0, [r4, #0x160]
	cmp r0, #0
	beq _022F9C3C
	bl ghiIsPostAutoFree
	cmp r0, #0
	beq _022F9C3C
	ldr r0, [r4, #0x160]
	bl ghiFreePost
	mov r0, #0
	str r0, [r4, #0x160]
_022F9C3C:
	ldr r0, [r4, #0x198]
	cmp r0, #0
	beq _022F9C68
	ldr r2, [r4, #0x1a4]
	cmp r2, #0
	beq _022F9C60
	mov r0, r4
	add r1, r4, #0x190
	blx r2
_022F9C60:
	mov r0, #0
	str r0, [r4, #0x198]
_022F9C68:
	mov r1, #0
	ldr r0, _022F9C8C ; =ov00_023289B0
	str r1, [r4]
	ldr r1, [r0, #4]
	sub r1, r1, #1
	str r1, [r0, #4]
	bl ghiUnlock
	mov r0, #1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F9C8C: .word ov00_023289B0
	arm_func_end ghiFreeConnection

	arm_func_start ghiRequestToConnection
ghiRequestToConnection: ; 0x022F9C90
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl ghiLock
	cmp r4, #0
	blt _022F9CB4
	ldr r0, _022F9CE0 ; =ov00_023289B0
	ldr r1, [r0]
	cmp r4, r1
	blt _022F9CC0
_022F9CB4:
	bl ghiUnlock
	mov r0, #0
	ldmia sp!, {r4, pc}
_022F9CC0:
	ldr r0, [r0, #0xc]
	ldr r4, [r0, r4, lsl #2]
	ldr r0, [r4]
	cmp r0, #0
	moveq r4, #0
	bl ghiUnlock
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F9CE0: .word ov00_023289B0
	arm_func_end ghiRequestToConnection

	arm_func_start ghiEnumConnections
ghiEnumConnections: ; 0x022F9CE4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _022F9D44 ; =ov00_023289B0
	mov r4, r0
	ldr r0, [r1, #4]
	cmp r0, #0
	ldmleia sp!, {r4, r5, r6, pc}
	bl ghiLock
	ldr r5, _022F9D44 ; =ov00_023289B0
	mov r6, #0
	ldr r0, [r5]
	cmp r0, #0
	ble _022F9D3C
_022F9D14:
	ldr r0, [r5, #0xc]
	ldr r0, [r0, r6, lsl #2]
	ldr r1, [r0]
	cmp r1, #0
	beq _022F9D2C
	blx r4
_022F9D2C:
	ldr r0, [r5]
	add r6, r6, #1
	cmp r6, r0
	blt _022F9D14
_022F9D3C:
	bl ghiUnlock
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F9D44: .word ov00_023289B0
	arm_func_end ghiEnumConnections

	arm_func_start ghiRedirectConnection
ghiRedirectConnection: ; 0x022F9D48
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0
	str r0, [r4, #0x10]
	ldr r0, [r4, #0x1b0]
	cmp r0, #0
	beq _022F9D78
	bl gsiCancelResolvingHostname
	ldr r0, [r4, #0x1b0]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x1b0]
_022F9D78:
	ldr r0, [r4, #0x14]
	bl gsifree
	ldr r1, [r4, #0x12c]
	mov r0, #0
	str r1, [r4, #0x14]
	str r0, [r4, #0x12c]
	ldr r0, [r4, #0x18]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x18]
	str r0, [r4, #0x1c]
	strh r0, [r4, #0x20]
	ldr r0, [r4, #0x24]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x24]
	ldr r0, [r4, #0x4c]
	mov r1, #2
	bl shutdown
	ldr r0, [r4, #0x4c]
	bl closesocket
	mvn r1, #0
	add r0, r4, #0x54
	str r1, [r4, #0x4c]
	bl ghiResetBuffer
	add r0, r4, #0x78
	bl ghiResetBuffer
	add r0, r4, #0x9c
	bl ghiResetBuffer
	add r0, r4, #0xc0
	bl ghiResetBuffer
	mov r0, #0
	str r0, [r4, #0x10c]
	str r0, [r4, #0x110]
	str r0, [r4, #0x114]
	str r0, [r4, #0x118]
	str r0, [r4, #0x11c]
	str r0, [r4, #0x154]
	ldr r0, [r4, #0x198]
	cmp r0, #0
	beq _022F9E5C
	ldr r2, [r4, #0x1a4]
	cmp r2, #0
	beq _022F9E34
	mov r0, r4
	add r1, r4, #0x190
	blx r2
_022F9E34:
	mov r0, #0
	str r0, [r4, #0x198]
	ldr r1, [r4, #0x14]
	ldr r0, _022F9E6C ; =ov00_0231A7F8
	mov r2, #8
	bl strncmp
	cmp r0, #0
	movne r0, #0
	strne r0, [r4, #0x194]
	strne r0, [r4, #0x190]
_022F9E5C:
	ldr r0, [r4, #0x130]
	add r0, r0, #1
	str r0, [r4, #0x130]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F9E6C: .word ov00_0231A7F8
	arm_func_end ghiRedirectConnection

	arm_func_start ghiCleanupConnections
ghiCleanupConnections: ; 0x022F9E70
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022F9EE0 ; =ov00_023289B0
	ldr r0, [r0, #0xc]
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, _022F9EE4 ; =ghiFreeConnection
	bl ghiEnumConnections
	ldr r4, _022F9EE0 ; =ov00_023289B0
	mov r5, #0
	ldr r0, [r4]
	cmp r0, #0
	ble _022F9EBC
_022F9EA0:
	ldr r0, [r4, #0xc]
	ldr r0, [r0, r5, lsl #2]
	bl gsifree
	ldr r0, [r4]
	add r5, r5, #1
	cmp r5, r0
	blt _022F9EA0
_022F9EBC:
	ldr r0, _022F9EE0 ; =ov00_023289B0
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, _022F9EE0 ; =ov00_023289B0
	mov r1, #0
	str r1, [r0, #0xc]
	str r1, [r0]
	str r1, [r0, #4]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F9EE0: .word ov00_023289B0
_022F9EE4: .word ghiFreeConnection
	arm_func_end ghiCleanupConnections
