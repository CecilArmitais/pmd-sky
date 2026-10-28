	.include "asm/macros.inc"
	.include "include/ghttpMain.inc"

	.text

	arm_func_start ghiHandleStatus
ghiHandleStatus: ; 0x022FBD24
	stmdb sp!, {r3, lr}
	ldr lr, [r0, #0x114]
	ldr r3, _022FBDDC ; =0x51EB851F
	mov r1, lr, lsr #0x1f
	smull r2, ip, r3, lr
	add ip, r1, ip, asr #5
	cmp ip, #5
	addls pc, pc, ip, lsl #2
	ldmia sp!, {r3, pc}
_022FBD48: ; jump table
	ldmia sp!, {r3, pc} ; case 0
	b _022FBD60 ; case 1
	b _022FBD60 ; case 2
	b _022FBD60 ; case 3
	b _022FBD64 ; case 4
	b _022FBDD0 ; case 5
_022FBD60:
	ldmia sp!, {r3, pc}
_022FBD64:
	sub r1, lr, #0x91
	sub r1, r1, #0x100
	cmp r1, #9
	addls pc, pc, r1, lsl #2
	b _022FBDC4
_022FBD78: ; jump table
	b _022FBDA0 ; case 0
	b _022FBDC4 ; case 1
	b _022FBDAC ; case 2
	b _022FBDB8 ; case 3
	b _022FBDC4 ; case 4
	b _022FBDC4 ; case 5
	b _022FBDC4 ; case 6
	b _022FBDC4 ; case 7
	b _022FBDC4 ; case 8
	b _022FBDB8 ; case 9
_022FBDA0:
	mov r1, #9
	str r1, [r0, #0x3c]
	ldmia sp!, {r3, pc}
_022FBDAC:
	mov r1, #0xa
	str r1, [r0, #0x3c]
	ldmia sp!, {r3, pc}
_022FBDB8:
	mov r1, #0xb
	str r1, [r0, #0x3c]
	ldmia sp!, {r3, pc}
_022FBDC4:
	mov r1, #8
	str r1, [r0, #0x3c]
	ldmia sp!, {r3, pc}
_022FBDD0:
	mov r1, #0xc
	str r1, [r0, #0x3c]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FBDDC: .word 0x51EB851F
	arm_func_end ghiHandleStatus

	arm_func_start ghiProcessConnection
ghiProcessConnection: ; 0x022FBDE0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldr r1, [r4, #0x150]
	cmp r1, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r1, #1
	str r1, [r4, #0x150]
	ldr r1, [r4, #0x10]
	cmp r1, #0
	bne _022FBE10
	bl ghiDoSocketInit
_022FBE10:
	ldr r0, [r4, #0x10]
	cmp r0, #1
	bne _022FBE24
	mov r0, r4
	bl ghiDoHostLookup
_022FBE24:
	ldr r0, [r4, #0x10]
	cmp r0, #2
	bne _022FBE38
	mov r0, r4
	bl ghiDoLookupPending
_022FBE38:
	ldr r0, [r4, #0x10]
	cmp r0, #3
	bne _022FBE4C
	mov r0, r4
	bl ghiDoConnecting
_022FBE4C:
	ldr r0, [r4, #0x10]
	cmp r0, #4
	bne _022FBE60
	mov r0, r4
	bl ghiDoSecuringSession
_022FBE60:
	ldr r0, [r4, #0x10]
	cmp r0, #5
	bne _022FBE74
	mov r0, r4
	bl ghiDoSendingRequest
_022FBE74:
	ldr r0, [r4, #0x10]
	cmp r0, #6
	bne _022FBE88
	mov r0, r4
	bl ghiDoPosting
_022FBE88:
	ldr r0, [r4, #0x10]
	cmp r0, #7
	bne _022FBE9C
	mov r0, r4
	bl ghiDoWaiting
_022FBE9C:
	ldr r0, [r4, #0x10]
	cmp r0, #8
	bne _022FBEB0
	mov r0, r4
	bl ghiDoReceivingStatus
_022FBEB0:
	ldr r0, [r4, #0x10]
	cmp r0, #9
	bne _022FBEC4
	mov r0, r4
	bl ghiDoReceivingHeaders
_022FBEC4:
	ldr r0, [r4, #0x10]
	cmp r0, #0xa
	bne _022FBED8
	mov r0, r4
	bl ghiDoReceivingFile
_022FBED8:
	ldr r0, [r4, #0x12c]
	cmp r0, #0
	beq _022FBEEC
	mov r0, r4
	bl ghiRedirectConnection
_022FBEEC:
	ldr r0, [r4, #0x3c]
	ldr r5, [r4, #0x120]
	cmp r0, #0x12
	cmpeq r5, #0
	bne _022FBF14
	ldr r0, [r4, #0x4c]
	bl CanReceiveOnSocket
	cmp r0, #0
	moveq r0, #1
	streq r0, [r4, #0x120]
_022FBF14:
	ldr r0, [r4, #0x120]
	cmp r0, #0
	moveq r0, #0
	streq r0, [r4, #0x150]
	beq _022FBF40
	mov r0, r4
	bl ghiHandleStatus
	mov r0, r4
	bl ghiCallCompletedCallback
	mov r0, r4
	bl ghiFreeConnection
_022FBF40:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ghiProcessConnection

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
	ldr r0, _022FBF94 ; =ghiThrottleTimeDelay
	mov r2, #0xfa
	ldr r1, _022FBF98 ; =ghiThrottleBufferSize
	mov r3, #0x7d
	str r2, [r0]
	str r3, [r1]
	ldmia sp!, {r3, pc}
_022FBF88:
	bl ghiUnlock
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FBF90: .word ov00_023289C0
_022FBF94: .word ghiThrottleTimeDelay
_022FBF98: .word ghiThrottleBufferSize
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
	ldr r0, _022FBFF4 ; =ghiProxyAddress
	ldr r0, [r0]
	cmp r0, #0
	beq _022FBFDC
	bl gsifree
	ldr r0, _022FBFF4 ; =ghiProxyAddress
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
_022FBFF4: .word ghiProxyAddress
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
	bl ghiNewConnection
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
	bl ghiInitFixedBuffer
	b _022FC134
_022FC120:
	mov r2, #0x800
	mov r0, r4
	mov r3, r2
	add r1, r4, #0xe4
	bl ghiInitBuffer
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
	bl ghiPostInitState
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
	bl ghiProcessConnection
	cmp r0, #0
	bne _022FC1B0
	mov r5, #0xa
_022FC198:
	mov r0, r5
	bl msleep
	mov r0, r4
	bl ghiProcessConnection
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
	ldr ip, _022FC1D0 ; =ghiEnumConnections
	ldr r0, _022FC1D4 ; =ghiProcessConnection
	bx ip
	.align 2, 0
_022FC1D0: .word ghiEnumConnections
_022FC1D4: .word ghiProcessConnection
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

