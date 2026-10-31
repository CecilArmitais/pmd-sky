	.include "asm/macros.inc"
	.include "asm/include/wm_req_Enable.inc"

	.text

	arm_func_start WMSP_Enable
WMSP_Enable: ; 0x027E7DF8
	stmdb sp!, {r3, lr}
	ldr r3, [r0, #4]
	ldr r1, _027E7E44 ; =_027F8878
	str r3, [r1, #0x54c]
	ldr r2, [r0, #8]
	str r2, [r1, #0x550]
	str r2, [r3]
	ldr r1, [r0, #0xc]
	str r1, [r3, #8]
	ldr r0, [r0, #0x10]
	bl WMSPi_CommonInit
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #3
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E7E44: .word _027F8878
	arm_func_end WMSP_Enable

	arm_func_start WMSPi_CommonInit
WMSPi_CommonInit: ; 0x027E7E48
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r1, _027E7FE8 ; =_027F8878
	mov r8, r0
	ldr r7, [r1, #0x550]
	ldr r4, [r1, #0x54c]
	mov r5, #0
	bl OS_DisableInterrupts
	ldr r1, [r7, #0xc]
	mov r6, r0
	cmp r1, #1
	bne _027E7E88
	mov r0, r5
	str r0, [r7, #0xc]
	mov r5, #1
	bl WMSP_CancelVAlarm
	bl WMSP_SetThreadPriorityLow
_027E7E88:
	add ip, r7, #0x100
	mov r1, #0
	strh r1, [ip, #0x82]
	strh r1, [r7, #0x86]
	str r1, [r7, #0x14]
	str r1, [r7, #0x10]
	str r1, [r7, #0x1c]
	strh r1, [r7, #0xce]
	strh r1, [r7, #0xc2]
	mov r0, #1
	strh r0, [r7, #0x58]
	strh r0, [r7, #0x5a]
	mov r0, #6
	strh r0, [r7, #0x5c]
	strh r1, [r7, #0x98]
	strh r1, [r7, #0x92]
	strh r1, [r7, #0x94]
	strh r1, [r7, #0x9a]
	strh r1, [r7, #0x9c]
	ldrh r0, [r7, #0x58]
	add r3, r7, #0x700
	strh r0, [r3, #0xc0]
	ldrh r2, [r7, #0x5a]
	add r0, r7, #0x19c
	strh r2, [r3, #0xc2]
	ldrh lr, [r7, #0x5c]
	mov r2, #0x50
	strh lr, [r3, #0xc4]
	ldrh lr, [r7, #0x98]
	strh lr, [r3, #0xca]
	ldrh lr, [r7, #0x92]
	strh lr, [r3, #0xc6]
	ldrh lr, [r7, #0x94]
	strh lr, [r3, #0xc8]
	ldrh lr, [r7, #0x9a]
	strh lr, [r3, #0xcc]
	str r1, [r7, #0x198]
	strh r1, [ip, #0x96]
	bl MI_CpuFill8
	bl WMSP_ResetSizeVars
	mov r0, #0x104
	strh r0, [r7, #0x40]
	mov r0, #0xf0
	strh r0, [r7, #0x42]
	mov r0, #0x3e8
	strh r0, [r7, #0x44]
	mov r1, #0
	ldr r0, _027E7FEC ; =0x0000020B
	strh r1, [r7, #0x46]
	str r0, [r7, #0x48]
	str r1, [r7, #0x4c]
	str r1, [r7, #0x50]
	str r1, [r7, #0x54]
	strh r1, [r7, #0xc6]
	add r0, r7, #0x100
	mov r1, #1
	strh r1, [r0, #0xee]
	mov r0, r6
	str r8, [r7, #0xc8]
	bl OS_RestoreInterrupts
	cmp r5, #0
	beq _027E7F88
	ldr r0, _027E7FF0 ; =0x0000FFFF
	bl WMSP_CleanSendQueue
_027E7F88:
	mov r2, #0
	mov r1, #0x8000
_027E7F90:
	add r0, r4, r2, lsl #4
	add r2, r2, #1
	str r1, [r0, #0xd0]
	cmp r2, #0x20
	blt _027E7F90
	add r1, r7, #0x1f8
	mov r0, #1
	mov r2, #0x100
	bl MIi_CpuClear16
	bl WMSP_InitAlarm
	add r0, r7, #0x31c
	add r0, r0, #0x400
	bl OS_InitMutex
	bl WMSP_InitVAlarm
	tst r8, #2
	bne _027E7FD8
	mov r0, #0xf
	bl PM_SetLEDPattern
_027E7FD8:
	mov r0, #1
	strh r0, [r7]
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_027E7FE8: .word _027F8878
_027E7FEC: .word 0x0000020B
_027E7FF0: .word 0x0000FFFF
	arm_func_end WMSPi_CommonInit
