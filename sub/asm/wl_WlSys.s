	.include "asm/macros.inc"
	.include "asm/include/wl_WlSys.inc"

	.text

	arm_func_start WlessLibReboot
WlessLibReboot: ; 0x027E8994
	stmdb sp!, {r3, lr}
	bl ClearTimeOut
	bl WShutdown
	bl InitMac
	bl ReleaseAllWlHeapBuf
	bl InitializeTask
	ldr r0, _027E89DC ; =0x0380FFF4
	ldr r0, [r0]
	add r1, r0, #0x300
	ldr r0, [r0, #0x31c]
	ldrh r1, [r1, #0x20]
	bl InitializeParam
	bl InitializeCmdIf
	bl InitializeMLME
	bl InitializeCAM
	bl WSetDefaultParameters
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E89DC: .word 0x0380FFF4
	arm_func_end WlessLibReboot

	arm_func_start WL_InitDriver
WL_InitDriver: ; 0x027E89E0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0xc
	mov r4, r0
	ldr r1, [r4]
	ldr r3, _027E8BA0 ; =0x0380FFF4
	ldr r2, _027E8BA4 ; =0x00000694
	mov r0, #0
	str r1, [r3]
	bl MIi_CpuClearFast
	bl OS_GetLockID
	ldr r2, _027E8BA0 ; =0x0380FFF4
	ldr r1, [r2]
	str r0, [r1, #0x314]
	ldr r1, [r4, #0x18]
	ldr r0, [r2]
	str r1, [r0, #0x30c]
	ldr r1, [r4, #0x1c]
	ldr r0, [r2]
	mov r1, r1, lsr #1
	str r1, [r0, #0x310]
	ldr r1, [r2]
	ldr r0, [r1, #0x310]
	cmp r0, #0
	mvneq r0, #0
	streq r0, [r1, #0x310]
	add r0, r4, #0x20
	bl InitializeHeapBuf
	bl FLASH_MakeImage
	ldr r3, _027E8BA8 ; =0x04000304
	ldr r1, _027E8BA0 ; =0x0380FFF4
	ldrh r2, [r3]
	mov r0, #0x30
	orr r2, r2, #2
	strh r2, [r3]
	strh r0, [r3, #-0xfe]
	ldr r0, [r1]
	mov r2, #3
	str r2, [r0, #0x68c]
	ldr r1, [r1]
	mov r0, #0x3c
	add r1, r1, #0x92
	add r2, r1, #0x600
	mov r1, #2
	bl FLASH_Read
	ldr r1, _027E8BA0 ; =0x0380FFF4
	mov r0, #0x3e
	ldr r2, [r1]
	mov r1, #2
	add r2, r2, #0x690
	bl FLASH_Read
	ldr r2, _027E8BA0 ; =0x0380FFF4
	ldr r3, [r4, #0x10]
	ldr r0, [r2]
	mov r1, #0x1c
	str r3, [r0, #0x308]
	ldr r0, [r2]
	ldr r2, [r4, #0x14]
	str r2, [r0, #0x304]
	ldr r0, [r4, #0x30]
	bl _u32_div_f
	mov r1, r0
	ldr r0, [r4, #0x2c]
	bl InitializeParam
	bl InitializeTask
	bl InitializeCmdIf
	bl InitializeMLME
	bl InitializeCAM
	bl InitializeAlarm
	add r0, sp, #8
	bl FLASH_VerifyCheckSum
	cmp r0, #0
	beq _027E8B1C
	ldr r0, _027E8BA0 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r1, [r0, #0x3e]
	orr r1, r1, #0x80
	strh r1, [r0, #0x3e]
	b _027E8B44
_027E8B1C:
	bl WConfigDevice
	bl DiagMacRegister
	bl WWakeUp
	bl InitMac
	bl InitRF
	bl DiagMacMemory
	bl DiagBaseBand
	bl InitBaseBand
	bl WSetDefaultParameters
	bl WShutdown
_027E8B44:
	ldr r1, [r4, #8]
	ldr r0, _027E8BA0 ; =0x0380FFF4
	str r1, [sp]
	ldr r2, [r4, #0xc]
	ldr r1, _027E8BAC ; =MainTaskRoutine
	str r2, [sp, #4]
	ldr r0, [r0]
	ldr r3, [r4, #4]
	add r0, r0, #0x18
	mov r2, #0
	bl OS_CreateThread
	ldr r0, _027E8BA0 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x18
	bl OS_WakeupThreadDirect
	bl InitializeIntr
	ldr r0, _027E8BA0 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x3e]
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, lr}
	bx lr
	.align 2, 0
_027E8BA0: .word 0x0380FFF4
_027E8BA4: .word 0x00000694
_027E8BA8: .word 0x04000304
_027E8BAC: .word MainTaskRoutine
	arm_func_end WL_InitDriver

	arm_func_start WL_GetThreadStruct
WL_GetThreadStruct: ; 0x027E8BB0
	ldr r0, _027E8BC0 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x18
	bx lr
	.align 2, 0
_027E8BC0: .word 0x0380FFF4
	arm_func_end WL_GetThreadStruct
