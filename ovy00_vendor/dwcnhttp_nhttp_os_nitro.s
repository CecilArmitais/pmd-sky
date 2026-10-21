	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_os_nitro.inc"

	.text

	arm_func_start NHTTPi_initLockReqList
NHTTPi_initLockReqList: ; 0x022F18F8
	stmdb sp!, {r3, lr}
	ldr r0, _022F190C ; =ov00_02328228
	bl OS_InitMutex
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F190C: .word ov00_02328228
	arm_func_end NHTTPi_initLockReqList

	arm_func_start NHTTPi_exitLockReqList
NHTTPi_exitLockReqList: ; 0x022F1910
	bx lr
	arm_func_end NHTTPi_exitLockReqList

	arm_func_start NHTTPi_lockReqList
NHTTPi_lockReqList: ; 0x022F1914
	ldr ip, _022F1920 ; =OS_LockMutex
	ldr r0, _022F1924 ; =ov00_02328228
	bx ip
	.align 2, 0
_022F1920: .word OS_LockMutex
_022F1924: .word ov00_02328228
	arm_func_end NHTTPi_lockReqList

	arm_func_start NHTTPi_unlockReqList
NHTTPi_unlockReqList: ; 0x022F1928
	ldr ip, _022F1934 ; =OS_UnlockMutex
	ldr r0, _022F1938 ; =ov00_02328228
	bx ip
	.align 2, 0
_022F1934: .word OS_UnlockMutex
_022F1938: .word ov00_02328228
	arm_func_end NHTTPi_unlockReqList

	arm_func_start NHTTPi_createCommThread
NHTTPi_createCommThread: ; 0x022F193C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r0
	mov r4, r1
	bl OS_IsThreadAvailable
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, _022F19A4 ; =ov00_02328240
	ldr r1, _022F19A8 ; =ov00_02328224
	mov r2, #1
	bl OS_InitMessageQueue
	mov r0, #0x2000
	str r0, [sp]
	ldr r0, _022F19AC ; =ov00_02328260
	ldr r1, _022F19B0 ; =NHTTPi_CommThreadProc
	add r3, r4, #0x2000
	mov r2, #0
	str r5, [sp, #4]
	bl OS_CreateThread
	ldr r0, _022F19AC ; =ov00_02328260
	bl OS_WakeupThreadDirect
	mov r0, #1
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F19A4: .word ov00_02328240
_022F19A8: .word ov00_02328224
_022F19AC: .word ov00_02328260
_022F19B0: .word NHTTPi_CommThreadProc
	arm_func_end NHTTPi_createCommThread

	arm_func_start NHTTPi_destroyCommThread
NHTTPi_destroyCommThread: ; 0x022F19B4
	stmdb sp!, {r3, lr}
	ldr r0, _022F19D4 ; =ov00_02327954
	mov r1, #1
	str r1, [r0]
	bl NHTTPi_kickCommThread
	ldr r0, _022F19D8 ; =ov00_02328260
	bl OS_JoinThread
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F19D4: .word ov00_02327954
_022F19D8: .word ov00_02328260
	arm_func_end NHTTPi_destroyCommThread

	arm_func_start NHTTPi_idleCommThread
NHTTPi_idleCommThread: ; 0x022F19DC
	stmdb sp!, {r3, lr}
	ldr r0, _022F19F4 ; =ov00_02328240
	add r1, sp, #0
	mov r2, #1
	bl OS_ReceiveMessage
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F19F4: .word ov00_02328240
	arm_func_end NHTTPi_idleCommThread

	arm_func_start NHTTPi_kickCommThread
NHTTPi_kickCommThread: ; 0x022F19F8
	ldr ip, _022F1A0C ; =OS_SendMessage
	mov r1, #0
	ldr r0, _022F1A10 ; =ov00_02328240
	mov r2, r1
	bx ip
	.align 2, 0
_022F1A0C: .word OS_SendMessage
_022F1A10: .word ov00_02328240
	arm_func_end NHTTPi_kickCommThread

