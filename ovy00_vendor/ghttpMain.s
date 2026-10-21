	.include "asm/macros.inc"
	.include "include/ghttpMain.inc"

	.text

	arm_func_start ghttpStartup
ghttpStartup: ; 0x022FBF48
	stmdb sp!, {r3, lr}
	bl ghiLock
	ldr r0, _022FBF90 ; =ov00_023289C0
	ldr r1, [r0]
	add r1, r1, #1
	str r1, [r0]
	cmp r1, #1
	bne _022FBF88
	bl ghiCreateLock
	ldr r0, _022FBF94 ; =ov00_0231A7F0
	mov r2, #0xfa
	ldr r1, _022FBF98 ; =ov00_0231A7F4
	mov r3, #0x7d
	str r2, [r0]
	str r3, [r1]
	ldmia sp!, {r3, pc}
_022FBF88:
	bl ghiUnlock
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FBF90: .word ov00_023289C0
_022FBF94: .word ov00_0231A7F0
_022FBF98: .word ov00_0231A7F4
	arm_func_end ghttpStartup

	arm_func_start ghttpCleanup
ghttpCleanup: ; 0x022FBF9C
	stmdb sp!, {r3, lr}
	bl ghiLock
	ldr r0, _022FBFF0 ; =ov00_023289C0
	ldr r1, [r0]
	subs r1, r1, #1
	str r1, [r0]
	bne _022FBFE8
	bl ghiCleanupConnections
	ldr r0, _022FBFF4 ; =ov00_023289AC
	ldr r0, [r0]
	cmp r0, #0
	beq _022FBFDC
	bl gsifree__cfg
	ldr r0, _022FBFF4 ; =ov00_023289AC
	mov r1, #0
	str r1, [r0]
_022FBFDC:
	bl ghiUnlock
	bl ghiFreeLock
	ldmia sp!, {r3, pc}
_022FBFE8:
	bl ghiUnlock
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FBFF0: .word ov00_023289C0
_022FBFF4: .word ov00_023289AC
	arm_func_end ghttpCleanup

	arm_func_start ghttpGetExA
ghttpGetExA: ; 0x022FBFF8
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	movs r8, r0
	ldrnesb r0, [r8]
	mov r7, r1
	mov r6, r2
	cmpne r0, #0
	mov r5, r3
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r5, #0
	mvnlt r0, #0
	ldmltia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r6, #0
	beq _022FC03C
	cmp r5, #0
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
_022FC03C:
	ldr r0, _022FC1C0 ; =ov00_023289C0
	ldr r0, [r0]
	cmp r0, #0
	bne _022FC050
	bl ghttpStartup
_022FC050:
	bl GhiNewConnection
	movs r4, r0
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r1, #0
	mov r0, r8
	str r1, [r4, #0xc]
	bl goastrdup
	str r0, [r4, #0x14]
	cmp r0, #0
	bne _022FC08C
	mov r0, r4
	bl ghiFreeConnection
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022FC08C:
	cmp r7, #0
	ldrnesb r0, [r7]
	cmpne r0, #0
	beq _022FC0C0
	mov r0, r7
	bl goastrdup
	str r0, [r4, #0x2c]
	cmp r0, #0
	bne _022FC0C0
	mov r0, r4
	bl ghiFreeConnection
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022FC0C0:
	ldr r1, [sp, #0x18]
	ldr r0, [sp, #0x20]
	str r1, [r4, #0x160]
	str r0, [r4, #0x34]
	ldr r1, [sp, #0x24]
	ldr r0, [sp, #0x28]
	str r1, [r4, #0x40]
	str r0, [r4, #0x44]
	ldr r1, [sp, #0x2c]
	ldr r0, [sp, #0x1c]
	str r1, [r4, #0x48]
	str r0, [r4, #0x158]
	cmp r6, #0
	movne r0, #1
	moveq r0, #0
	str r0, [r4, #0x108]
	cmp r0, #0
	beq _022FC120
	mov r0, r4
	mov r2, r6
	mov r3, r5
	add r1, r4, #0xe4
	bl GhiInitFixedBuffer
	b _022FC134
_022FC120:
	mov r2, #0x800
	mov r0, r4
	mov r3, r2
	add r1, r4, #0xe4
	bl GhiInitBuffer
_022FC134:
	cmp r0, #0
	bne _022FC14C
	mov r0, r4
	bl ghiFreeConnection
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022FC14C:
	ldr r0, [sp, #0x18]
	cmp r0, #0
	beq _022FC178
	mov r0, r4
	bl GhiPostInitState
	cmp r0, #0
	bne _022FC178
	mov r0, r4
	bl ghiFreeConnection
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022FC178:
	ldr r0, [sp, #0x20]
	cmp r0, #0
	beq _022FC1B8
	mov r0, r4
	bl GhiProcessConnection
	cmp r0, #0
	bne _022FC1B0
	mov r5, #0xa
_022FC198:
	mov r0, r5
	bl msleep
	mov r0, r4
	bl GhiProcessConnection
	cmp r0, #0
	beq _022FC198
_022FC1B0:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022FC1B8:
	ldr r0, [r4, #4]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022FC1C0: .word ov00_023289C0
	arm_func_end ghttpGetExA

	arm_func_start ghttpThink
ghttpThink: ; 0x022FC1C4
	ldr ip, _022FC1D0 ; =GhiEnumConnections
	ldr r0, _022FC1D4 ; =GhiProcessConnection
	bx ip
	.align 2, 0
_022FC1D0: .word GhiEnumConnections
_022FC1D4: .word GhiProcessConnection
	arm_func_end ghttpThink

	arm_func_start ghttpCancelRequest
ghttpCancelRequest: ; 0x022FC1D8
	stmdb sp!, {r3, lr}
	bl ghiRequestToConnection
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl ghiFreeConnection
	ldmia sp!, {r3, pc}
	arm_func_end ghttpCancelRequest

