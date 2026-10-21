	.include "asm/macros.inc"
	.include "include/overlay_00_022E054C.inc"

	.text

	arm_func_start DWC_InitInetEx
DWC_InitInetEx: ; 0x022E054C
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _022E05AC ; =ov00_02326D7C
	mov r4, r0
	ldr r2, [r2, #4]
	mov r6, r1
	mov r5, r3
	cmp r2, #0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r1, #0
	mov r2, #0x64
	bl MI_CpuFill8
	strh r6, [r4, #8]
	mov r0, #1
	strh r0, [r4, #0xa]
	strh r0, [r4, #4]
	mov r0, #0
	strh r0, [r4, #6]
	strb r0, [r4, #0xc]
	ldr r1, _022E05AC ; =ov00_02326D7C
	str r0, [r4, #0x10]
	mov r0, r5
	str r4, [r1, #4]
	bl Cps_SetSslLowThreadPriority
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E05AC: .word ov00_02326D7C
	arm_func_end DWC_InitInetEx

	arm_func_start DWC_InitInet
DWC_InitInet: ; 0x022E05B0
	ldr ip, _022E05C4 ; =DWC_InitInetEx
	mov r1, #3
	mov r2, #1
	mov r3, #0x14
	bx ip
	.align 2, 0
_022E05C4: .word DWC_InitInetEx
	arm_func_end DWC_InitInet

	arm_func_start DWC_SetAuthServer
DWC_SetAuthServer: ; 0x022E05C8
	stmdb sp!, {r3, lr}
	cmp r0, #0
	beq _022E05E8
	cmp r0, #1
	beq _022E05F4
	cmp r0, #2
	beq _022E0600
	ldmia sp!, {r3, pc}
_022E05E8:
	ldr r0, _022E060C ; =ov00_0231A0E0
	bl DWC_Auth_SetCustomNas
	ldmia sp!, {r3, pc}
_022E05F4:
	ldr r0, _022E0610 ; =ov00_0231A108
	bl DWC_Auth_SetCustomNas
	ldmia sp!, {r3, pc}
_022E0600:
	ldr r0, _022E0614 ; =ov00_0231A12C
	bl DWC_Auth_SetCustomNas
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E060C: .word ov00_0231A0E0
_022E0610: .word ov00_0231A108
_022E0614: .word ov00_0231A12C
	arm_func_end DWC_SetAuthServer

	arm_func_start DWC_ConnectInetAsync
DWC_ConnectInetAsync: ; 0x022E0618
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	ldr r0, _022E06BC ; =ov00_02326D7C
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _022E06A8
	ldrh r0, [r0, #4]
	cmp r0, #1
	addne sp, sp, #0xc
	ldmneia sp!, {pc}
	add r0, sp, #0
	mov r1, #0
	mov r2, #0xc
	bl MI_CpuFill8
	ldr r0, _022E06BC ; =ov00_02326D7C
	ldr r3, _022E06C0 ; =DWC_Alloc
	ldr lr, [r0, #4]
	ldr r2, _022E06C4 ; =DWC_Free
	ldrh ip, [lr, #8]
	add r0, sp, #0
	mov r1, #2
	strb ip, [sp, #8]
	ldrh ip, [lr, #0xa]
	strb ip, [sp, #9]
	str r3, [sp]
	str r2, [sp, #4]
	strh r1, [lr, #4]
	bl DWC_AC_Create
	cmp r0, #0
	addne sp, sp, #0xc
	ldmneia sp!, {pc}
	ldr r1, _022E06C8 ; =0xFFFF3BE9
	mov r0, #9
	bl DWCi_SetError
	add sp, sp, #0xc
	ldmia sp!, {pc}
_022E06A8:
	ldr r1, _022E06C8 ; =0xFFFF3BE9
	mov r0, #9
	bl DWCi_SetError
	add sp, sp, #0xc
	ldmia sp!, {pc}
	.align 2, 0
_022E06BC: .word ov00_02326D7C
_022E06C0: .word DWC_Alloc
_022E06C4: .word DWC_Free
_022E06C8: .word 0xFFFF3BE9
	arm_func_end DWC_ConnectInetAsync

	arm_func_start DWC_DebugConnectInetExAsync
DWC_DebugConnectInetExAsync: ; 0x022E06CC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	mov r4, r3
	bl DWC_ConnectInetAsync
	ldr r0, _022E0724 ; =ov00_02326D7C
	ldr r1, [r0, #4]
	cmp r1, #0
	movne r0, #1
	strneb r0, [r1, #0xc]
	bl Dwc_GetInetStatus
	cmp r0, #2
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr ip, [sp, #0x18]
	mov r0, r7
	mov r1, r6
	mov r2, r5
	mov r3, r4
	str ip, [sp]
	bl DWC_AC_SetSpecifyApEx
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022E0724: .word ov00_02326D7C
	arm_func_end DWC_DebugConnectInetExAsync

	arm_func_start DWC_CheckInet
DWC_CheckInet: ; 0x022E0728
	stmdb sp!, {r3, lr}
	ldr r0, _022E077C ; =ov00_02326D7C
	ldr r1, [r0, #4]
	cmp r1, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, [r1]
	cmp r0, #0
	beq _022E0774
	mov r0, #3
	strh r0, [r1, #4]
	bl Dwc_GetInetStatus
	ldr r0, _022E077C ; =ov00_02326D7C
	ldr r0, [r0, #4]
	ldrb r0, [r0, #0xc]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
_022E0774:
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E077C: .word ov00_02326D7C
	arm_func_end DWC_CheckInet

	arm_func_start Dwc_ProcessInet
Dwc_ProcessInet: ; 0x022E0780
	stmdb sp!, {r3, lr}
	ldr r0, _022E0898 ; =ov00_02326D7C
	ldr r1, [r0, #4]
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, [r1, #0x10]
	cmp r0, #5
	addls pc, pc, r0, lsl #2
	b _022E0838
_022E07A4: ; jump table
	b _022E0838 ; case 0
	b _022E07BC ; case 1
	b _022E07D8 ; case 2
	b _022E0814 ; case 3
	b _022E0834 ; case 4
	b _022E0834 ; case 5
_022E07BC:
	mov r0, #0
	str r0, [r1]
	bl Dwc_AC_ProcessGetWdsInfo
	ldr r1, _022E0898 ; =ov00_02326D7C
	ldr r1, [r1, #4]
	str r0, [r1, #0x10]
	ldmia sp!, {r3, pc}
_022E07D8:
	bl DWC_AC_CleanupGetWDSInfo
	ldr r0, _022E0898 ; =ov00_02326D7C
	mov r1, #8
	ldr r3, [r0, #4]
	str r1, [sp]
	ldr r2, [r3, #0x54]
	add r0, r3, #0x14
	add r1, r3, #0x34
	add r3, r3, #0x58
	bl DWC_DebugConnectInetExAsync
	ldr r0, _022E0898 ; =ov00_02326D7C
	mov r1, #0
	ldr r0, [r0, #4]
	str r1, [r0, #0x10]
	ldmia sp!, {r3, pc}
_022E0814:
	bl DWC_AC_CleanupGetWDSInfo
	ldr r0, _022E0898 ; =ov00_02326D7C
	mvn r3, #0
	ldr r2, [r0, #4]
	mov r1, #1
	str r3, [r2]
	ldr r0, [r0, #4]
	strb r1, [r0, #0xc]
_022E0834:
	ldmia sp!, {r3, pc}
_022E0838:
	ldrh r0, [r1, #4]
	cmp r0, #2
	bne _022E0858
	bl DWC_AC_Process
	ldr r1, _022E0898 ; =ov00_02326D7C
	ldr r1, [r1, #4]
	str r0, [r1]
	ldmia sp!, {r3, pc}
_022E0858:
	cmp r0, #4
	ldmneia sp!, {r3, pc}
	ldrh r0, [r1, #6]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl WCM_GetPhase
	cmp r0, #9
	ldmeqia sp!, {r3, pc}
	ldr r0, _022E0898 ; =ov00_02326D7C
	mov r3, #0
	ldr r2, [r0, #4]
	mov r1, #6
	strh r3, [r2, #6]
	ldr r0, [r0, #4]
	strh r1, [r0, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E0898: .word ov00_02326D7C
	arm_func_end Dwc_ProcessInet

	arm_func_start Dwc_GetInetStatus
Dwc_GetInetStatus: ; 0x022E089C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r0, _022E0A68 ; =ov00_02326D7C
	ldr r1, [r0, #4]
	cmp r1, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r1, #0x10]
	cmp r0, #5
	addls pc, pc, r0, lsl #2
	b _022E0930
_022E08C4: ; jump table
	b _022E0930 ; case 0
	b _022E08DC ; case 1
	b _022E08E4 ; case 2
	b _022E08EC ; case 3
	b _022E0920 ; case 4
	b _022E0928 ; case 5
_022E08DC:
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E08E4:
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E08EC:
	bl Dwc_ProcessInet
	ldr r1, _022E0A68 ; =ov00_02326D7C
	mov r0, #5
	ldr r1, [r1]
	bl DWCi_SetError
	ldr r1, _022E0A68 ; =ov00_02326D7C
	mov r0, #7
	ldr r3, [r1, #4]
	mov r2, #4
	strh r0, [r3, #4]
	ldr r1, [r1, #4]
	str r2, [r1, #0x10]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E0920:
	mov r0, #7
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E0928:
	mov r0, #5
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E0930:
	ldrh r0, [r1, #4]
	cmp r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWC_AC_GetStatus
	mov r4, r0
	cmp r4, #5
	bne _022E0974
	ldr r1, _022E0A68 ; =ov00_02326D7C
	mov r0, #4
	ldr r2, [r1, #4]
	mov r3, #1
	strh r0, [r2, #4]
	ldr r2, [r1, #4]
	strh r3, [r2, #6]
	ldr r1, [r1, #4]
	strb r3, [r1, #0xc]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E0974:
	cmp r4, #0
	bge _022E0A60
	mvn r0, #9
	cmp r4, r0
	blt _022E09B8
	ldr r0, _022E0A68 ; =ov00_02326D7C
	ldr r1, _022E0A6C ; =0xFFFF3BE9
	ldr r2, [r0, #4]
	mov r3, #1
	mov r0, #9
	strb r3, [r2, #0xc]
	bl DWCi_SetError
	ldr r1, _022E0A68 ; =ov00_02326D7C
	mov r0, #8
	ldr r1, [r1, #4]
	strh r0, [r1, #4]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E09B8:
	ldr r0, _022E0A68 ; =ov00_02326D7C
	ldr r5, [r0, #4]
	ldrb r1, [r5, #0xc]
	cmp r1, #0
	bne _022E0A34
	ldrh r7, [r5, #8]
	bl Cps_GetSslLowThreadPriority
	ldr r1, _022E0A68 ; =ov00_02326D7C
	mov r6, r0
	str r4, [r1]
	bl Dwc_CleanupInet
	mov r2, r6, lsl #0x10
	mov r3, r2, lsr #0x10
	mov r0, r5
	mov r1, r7
	mov r2, #1
	bl DWC_InitInetEx
	ldr r0, _022E0A68 ; =ov00_02326D7C
	mov r1, #1
	ldr r0, [r0, #4]
	add r0, r0, #0x14
	bl Dwc_AC_StartupGetWdsInfo
	ldr r1, _022E0A68 ; =ov00_02326D7C
	mov r3, #1
	ldr r2, [r1, #4]
	mov r0, #2
	str r3, [r2, #0x10]
	ldr r1, [r1, #4]
	mov r2, #0
	str r2, [r1]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E0A34:
	ldr r0, [r0]
	cmp r0, r4
	movlt r4, r0
	mov r1, r4
	mov r0, #5
	bl DWCi_SetError
	ldr r1, _022E0A68 ; =ov00_02326D7C
	mov r0, #7
	ldr r1, [r1, #4]
	strh r0, [r1, #4]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E0A60:
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022E0A68: .word ov00_02326D7C
_022E0A6C: .word 0xFFFF3BE9
	arm_func_end Dwc_GetInetStatus

	arm_func_start Dwc_CleanupInet
Dwc_CleanupInet: ; 0x022E0A70
	stmdb sp!, {r4, lr}
	ldr r0, _022E0AF8 ; =ov00_02326D7C
	ldr r1, [r0, #4]
	cmp r1, #0
	ldmeqia sp!, {r4, pc}
	ldrh r0, [r1, #4]
	cmp r0, #1
	bne _022E0AC4
	ldr r0, [r1, #0x10]
	cmp r0, #1
	bne _022E0AB4
	bl Dwc_AC_CancelGetWdsInfo
_022E0AA0:
	bl Dwc_AC_ProcessGetWdsInfo
	sub r0, r0, #2
	cmp r0, #2
	bhi _022E0AA0
	bl DWC_AC_CleanupGetWDSInfo
_022E0AB4:
	ldr r0, _022E0AF8 ; =ov00_02326D7C
	mov r1, #0
	str r1, [r0, #4]
	ldmia sp!, {r4, pc}
_022E0AC4:
	bl DWC_AC_Destroy
	cmp r0, #0
	bne _022E0AE8
	mov r4, #0xa
_022E0AD4:
	mov r0, r4
	bl OS_Sleep
	bl DWC_AC_Destroy
	cmp r0, #0
	beq _022E0AD4
_022E0AE8:
	ldr r0, _022E0AF8 ; =ov00_02326D7C
	mov r1, #0
	str r1, [r0, #4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E0AF8: .word ov00_02326D7C
	arm_func_end Dwc_CleanupInet

	arm_func_start Dwc_CleanupInetAsync
Dwc_CleanupInetAsync: ; 0x022E0AFC
	stmdb sp!, {r3, lr}
	ldr r0, _022E0BBC ; =ov00_02326D7C
	ldr r1, [r0, #4]
	cmp r1, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	ldrh r0, [r1, #4]
	cmp r0, #8
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	cmp r0, #1
	bne _022E0B90
	ldr r0, [r1, #0x10]
	cmp r0, #1
	bne _022E0B54
	bl Dwc_AC_CancelGetWdsInfo
	ldr r0, _022E0BBC ; =ov00_02326D7C
	mov r2, #5
	ldr r1, [r0, #4]
	mov r0, #0
	str r2, [r1, #0x10]
	ldmia sp!, {r3, pc}
_022E0B54:
	cmp r0, #5
	bne _022E0B7C
	bl Dwc_AC_ProcessGetWdsInfo
	cmp r0, #1
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	sub r0, r0, #2
	cmp r0, #2
	bhi _022E0B7C
	bl DWC_AC_CleanupGetWDSInfo
_022E0B7C:
	ldr r0, _022E0BBC ; =ov00_02326D7C
	mov r1, #0
	str r1, [r0, #4]
	mov r0, #1
	ldmia sp!, {r3, pc}
_022E0B90:
	mov r0, #5
	strh r0, [r1, #4]
	bl DWC_AC_Destroy
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, _022E0BBC ; =ov00_02326D7C
	mov r1, #0
	str r1, [r0, #4]
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E0BBC: .word ov00_02326D7C
	arm_func_end Dwc_CleanupInetAsync

	arm_func_start DWCi_CheckDisconnected
DWCi_CheckDisconnected: ; 0x022E0BC0
	ldr r0, _022E0BE8 ; =ov00_02326D7C
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _022E0BE0
	ldrh r0, [r0, #4]
	cmp r0, #6
	moveq r0, #1
	bxeq lr
_022E0BE0:
	mov r0, #0
	bx lr
	.align 2, 0
_022E0BE8: .word ov00_02326D7C
	arm_func_end DWCi_CheckDisconnected

	arm_func_start DWC_GetLinkLevel
DWC_GetLinkLevel: ; 0x022E0BEC
	ldr ip, _022E0BF4 ; =WCM_GetLinkLevel
	bx ip
	.align 2, 0
_022E0BF4: .word WCM_GetLinkLevel
	arm_func_end DWC_GetLinkLevel

	arm_func_start DWC_GetApInfo
DWC_GetApInfo: ; 0x022E0BF8
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	mov r1, #0
	mov r2, #0x3c
	mov r4, r0
	bl MI_CpuFill8
	mov r0, #0xff
	str r0, [r4, #4]
	bl Dwc_GetInetStatus
	cmp r0, #4
	addne sp, sp, #0xc
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, pc}
	bl DWC_AC_GetApType
	str r0, [r4]
	cmp r0, #0xff
	beq _022E0C44
	cmp r0, #0x63
	ble _022E0C58
_022E0C44:
	mov r0, #0x63
	str r0, [r4]
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_022E0C58:
	bl OS_DisableInterrupts
	mov r6, r0
	bl WCM_GetApMacAddress
	mov r5, r0
	mov r1, #6
	bl DC_InvalidateRange
	cmp r5, #0
	bne _022E0C8C
	mov r0, r6
	bl OS_RestoreInterrupts
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_022E0C8C:
	mov r0, r5
	add r1, r4, #0x33
	mov r2, #6
	bl MI_CpuCopy8
	ldr r0, [r4]
	cmp r0, #0
	blt _022E0CF0
	cmp r0, #3
	bge _022E0CF0
	add r0, sp, #0
	bl WCM_GetApEssid
	mov r5, r0
	mov r1, #0x20
	bl DC_InvalidateRange
	cmp r5, #0
	bne _022E0CE0
	mov r0, r6
	bl OS_RestoreInterrupts
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_022E0CE0:
	ldrh r2, [sp]
	mov r0, r5
	add r1, r4, #0x12
	bl MI_CpuCopy8
_022E0CF0:
	mov r0, r6
	bl OS_RestoreInterrupts
	add r0, sp, #2
	bl DWC_AC_GetApSpotInfo
	cmp r0, #0
	beq _022E0D44
	ldrb r1, [sp, #2]
	mov r0, #0
	cmp r1, #0x30
	blo _022E0D20
	cmp r1, #0x39
	movls r0, #1
_022E0D20:
	cmp r0, #0
	subne r3, r1, #0x30
	moveq r3, #0xff
	add r0, sp, #3
	add r1, r4, #8
	mov r2, #9
	str r3, [r4, #4]
	bl MI_CpuCopy8
	b _022E0D4C
_022E0D44:
	mov r0, #0xff
	str r0, [r4, #4]
_022E0D4C:
	mov r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end DWC_GetApInfo

	arm_func_start DWC_UpdateConnection
DWC_UpdateConnection: ; 0x022E0D58
	stmdb sp!, {r3, lr}
	bl Dwc_ProcessInet
	bl DWCi_CheckDisconnected
	cmp r0, #0
	beq _022E0DA0
	bl DWC_AC_GetApType
	mov r2, r0
	cmp r2, #0xff
	beq _022E0D84
	cmp r2, #0x63
	bls _022E0D88
_022E0D84:
	mov r2, #0x63
_022E0D88:
	ldr r1, _022E0DA8 ; =0xFFFF2D10
	mov r0, #8
	sub r1, r1, r2
	bl DWCi_SetError
	mov r0, #1
	ldmia sp!, {r3, pc}
_022E0DA0:
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E0DA8: .word 0xFFFF2D10
	arm_func_end DWC_UpdateConnection

