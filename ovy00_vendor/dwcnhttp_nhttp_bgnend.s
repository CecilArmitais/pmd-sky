	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_bgnend.inc"

	.text

	arm_func_start NHTTP_Startup
NHTTP_Startup: ; 0x022F12D8
	stmdb sp!, {r4, lr}
	ldr r3, _022F139C ; =NHTTPi_isOpened
	mov ip, #0
	str r0, [r3, #8]
	str r1, [r3, #0xc]
	str ip, [r3, #4]
	str ip, [r3, #0x1c]
	str ip, [r3, #0x20]
	str ip, [r3, #0x10]
	mov r4, r2
	str ip, [r3, #0x14]
	bl NHTTPi_initLockReqList
	cmp r0, #0
	bne _022F1324
	ldr r0, _022F139C ; =NHTTPi_isOpened
	mov r1, #9
	str r1, [r0, #4]
	mov r0, #0
	ldmia sp!, {r4, pc}
_022F1324:
	ldr r1, _022F139C ; =NHTTPi_isOpened
	mov r0, #0x2000
	ldr r2, [r1, #8]
	mov r1, #8
	blx r2
	movs r1, r0
	ldr r0, _022F139C ; =NHTTPi_isOpened
	str r1, [r0, #0x18]
	bne _022F135C
	mov r1, #1
	str r1, [r0, #4]
	bl NHTTPi_exitLockReqList
	mov r0, #0
	ldmia sp!, {r4, pc}
_022F135C:
	mov r0, r4
	bl NHTTPi_createCommThread
	cmp r0, #0
	ldrne r1, _022F139C ; =NHTTPi_isOpened
	movne r0, #1
	strne r0, [r1]
	ldmneia sp!, {r4, pc}
	ldr r1, _022F139C ; =NHTTPi_isOpened
	mov r0, #9
	str r0, [r1, #4]
	ldr r0, [r1, #0x18]
	ldr r1, [r1, #0xc]
	blx r1
	bl NHTTPi_exitLockReqList
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F139C: .word NHTTPi_isOpened
	arm_func_end NHTTP_Startup

	arm_func_start NHTTP_CleanupAsync
NHTTP_CleanupAsync: ; 0x022F13A0
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	mov r2, r0
	mov ip, #0x800
	ldr r0, _022F13DC ; =g_CleanupThread
	ldr r1, _022F13E0 ; =NHTTPi_CleanupThreadProc
	ldr r3, _022F13E4 ; =g_CleanupThreadStack + 0x800
	str ip, [sp]
	mov ip, #0x10
	str ip, [sp, #4]
	bl OS_CreateThread
	ldr r0, _022F13DC ; =g_CleanupThread
	bl OS_WakeupThreadDirect
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F13DC: .word g_CleanupThread
_022F13E0: .word NHTTPi_CleanupThreadProc
_022F13E4: .word g_CleanupThreadStack + 0x800
	arm_func_end NHTTP_CleanupAsync

	arm_local_func_start NHTTPi_CleanupThreadProc
NHTTPi_CleanupThreadProc: ; 0x022F13E8
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl NHTTPi_cancelAllRequests
	bl NHTTPi_destroyCommThread
	ldr r1, _022F1420 ; =NHTTPi_isOpened
	ldr r0, [r1, #0x18]
	ldr r1, [r1, #0xc]
	blx r1
	bl NHTTPi_exitLockReqList
	ldr r0, _022F1420 ; =NHTTPi_isOpened
	mov r1, #0
	str r1, [r0]
	blx r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F1420: .word NHTTPi_isOpened
	arm_func_end NHTTPi_CleanupThreadProc

	.bss

	.global NHTTPi_isOpened
NHTTPi_isOpened:
	.space 0x4
	.global NHTTPi_error
NHTTPi_error:
	.space 0x4
	.global NHTTPi_alloc
NHTTPi_alloc:
	.space 0x4
	.global NHTTPi_free
NHTTPi_free:
	.space 0x4
	.global NHTTPi_reqCurrent
NHTTPi_reqCurrent:
	.space 0x4
	.global NHTTPi_isThreadEnd
NHTTPi_isThreadEnd:
	.space 0x4
g_CommThreadStack:
	.space 0x4
	.global NHTTPi_idRequest
NHTTPi_idRequest:
	.space 0x4
	.global NHTTPi_reqQueue
NHTTPi_reqQueue:
	.space 0x4
g_CleanupThread:
	.space 0xC0
g_CleanupThreadStack:
	.space 0x800
