	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_os_nitro.inc"

	.text

	arm_func_start DWCi_Ndi_initLockGlobal
DWCi_Ndi_initLockGlobal: ; 0x022F0FF4
	stmdb sp!, {r3, lr}
	ldr r0, _022F1008 ; =ov00_02327928
	bl OS_InitMutex
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F1008: .word ov00_02327928
	arm_func_end DWCi_Ndi_initLockGlobal

	arm_func_start DWCi_Ndi_exitLockGlobal
DWCi_Ndi_exitLockGlobal: ; 0x022F100C
	bx lr
	arm_func_end DWCi_Ndi_exitLockGlobal

	arm_func_start DWCi_Ndi_lockGlobal
DWCi_Ndi_lockGlobal: ; 0x022F1010
	ldr ip, _022F101C ; =OS_LockMutex
	ldr r0, _022F1020 ; =ov00_02327928
	bx ip
	.align 2, 0
_022F101C: .word OS_LockMutex
_022F1020: .word ov00_02327928
	arm_func_end DWCi_Ndi_lockGlobal

	arm_func_start DWCi_Ndi_unlockGlobal
DWCi_Ndi_unlockGlobal: ; 0x022F1024
	ldr ip, _022F1030 ; =OS_UnlockMutex
	ldr r0, _022F1034 ; =ov00_02327928
	bx ip
	.align 2, 0
_022F1030: .word OS_UnlockMutex
_022F1034: .word ov00_02327928
	arm_func_end DWCi_Ndi_unlockGlobal

	arm_func_start DWCi_Ndi_initHttpCallback
DWCi_Ndi_initHttpCallback: ; 0x022F1038
	stmdb sp!, {r3, lr}
	ldr r0, _022F1058 ; =ov00_02327910
	bl OS_InitMutex
	ldr r0, _022F105C ; =ov00_0232790C
	mov r1, #0
	str r1, [r0]
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F1058: .word ov00_02327910
_022F105C: .word ov00_0232790C
	arm_func_end DWCi_Ndi_initHttpCallback

	arm_func_start DWCi_Ndi_exitHttpCallback
DWCi_Ndi_exitHttpCallback: ; 0x022F1060
	bx lr
	arm_func_end DWCi_Ndi_exitHttpCallback

	arm_func_start DWCi_Ndi_prepareHttpCallback
DWCi_Ndi_prepareHttpCallback: ; 0x022F1064
	stmdb sp!, {r4, lr}
	ldr r0, _022F10A4 ; =ov00_02327910
	bl OS_LockMutex
	ldr r0, _022F10A8 ; =ov00_0232790C
	ldr r0, [r0]
	cmp r0, #0
	moveq r4, #1
	movne r4, #0
	cmp r4, #0
	ldrne r0, _022F10A8 ; =ov00_0232790C
	movne r1, #1
	strne r1, [r0]
	ldr r0, _022F10A4 ; =ov00_02327910
	bl OS_UnlockMutex
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F10A4: .word ov00_02327910
_022F10A8: .word ov00_0232790C
	arm_func_end DWCi_Ndi_prepareHttpCallback

	arm_func_start DWCi_Ndi_unprepareHttpCallback
DWCi_Ndi_unprepareHttpCallback: ; 0x022F10AC
	stmdb sp!, {r3, lr}
	ldr r0, _022F10D0 ; =ov00_02327910
	bl OS_LockMutex
	ldr r1, _022F10D4 ; =ov00_0232790C
	mov r2, #0
	ldr r0, _022F10D0 ; =ov00_02327910
	str r2, [r1]
	bl OS_UnlockMutex
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F10D0: .word ov00_02327910
_022F10D4: .word ov00_0232790C
	arm_func_end DWCi_Ndi_unprepareHttpCallback

	arm_func_start DWCi_Ndi_kickThread
DWCi_Ndi_kickThread: ; 0x022F10D8
	ldr ip, _022F10E8 ; =OS_SendMessage
	mov r1, #0
	mov r2, r1
	bx ip
	.align 2, 0
_022F10E8: .word OS_SendMessage
	arm_func_end DWCi_Ndi_kickThread

	arm_func_start DWCi_Ndi_getMacAddress
DWCi_Ndi_getMacAddress: ; 0x022F10EC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x14
	mov sb, r0
	add r0, sp, #0
	bl OS_GetMacAddress
	mov r6, #0
	add r7, sp, #0
	mov r8, r6
	add r5, sp, #6
	mov r4, #2
_022F1114:
	ldrb r1, [r7], #1
	mov r2, r4
	add r0, r5, r8
	bl DWCi_Ndi_hexToStrFigure
	add r6, r6, #1
	cmp r6, #6
	add r8, r8, #2
	blt _022F1114
	add r1, sp, #6
	mov r0, sb
	mov r2, #0xc
	bl DWCi_Ndi_encodeBASE64
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	arm_func_end DWCi_Ndi_getMacAddress

