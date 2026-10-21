	.include "asm/macros.inc"
	.include "include/dwc_login.inc"

	.text

	arm_func_start DWCi_LoginInit
DWCi_LoginInit: ; 0x022E2AA4
	stmdb sp!, {r4, r5, r6, lr}
	ldr ip, _022E2B24 ; =ov00_02326F28
	mov r6, r1
	mov r5, r2
	mov r1, #0
	mov r2, #0x280
	mov r4, r3
	str r0, [ip, #4]
	bl MI_CpuFill8
	ldr r0, _022E2B24 ; =ov00_02326F28
	mov r2, #0
	ldr r1, [r0, #4]
	ldr ip, [sp, #0x10]
	str r5, [r1]
	ldr r1, [r0, #4]
	ldr r5, [sp, #0x14]
	str r2, [r1, #4]
	ldr r1, [r0, #4]
	ldr r3, [sp, #0x18]
	str r4, [r1, #8]
	ldr r1, [r0, #4]
	ldr r2, [sp, #0x1c]
	str ip, [r1, #0xc]
	ldr r1, [r0, #4]
	str r5, [r1, #0x10]
	ldr r1, [r0, #4]
	str r3, [r1, #0x14]
	ldr r1, [r0, #4]
	str r2, [r1, #0x18]
	ldr r0, [r0, #4]
	str r6, [r0, #0x1c]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E2B24: .word ov00_02326F28
	arm_func_end DWCi_LoginInit

	arm_func_start DWCi_LoginAsync
DWCi_LoginAsync: ; 0x022E2B28
	stmdb sp!, {r3, lr}
	ldr r0, _022E2B58 ; =DWCi_RemoteAuthCallback
	mov r1, #0
	bl DWCi_RemoteLogin
	ldr r0, _022E2B5C ; =ov00_02326F28
	mov r3, #1
	ldr r2, [r0, #4]
	mov r1, #0
	str r3, [r2, #4]
	ldr r0, [r0, #4]
	str r1, [r0, #0x30]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E2B58: .word DWCi_RemoteAuthCallback
_022E2B5C: .word ov00_02326F28
	arm_func_end DWCi_LoginAsync

	arm_func_start DWCi_LoginProcess
DWCi_LoginProcess: ; 0x022E2B60
	stmdb sp!, {r3, lr}
	ldr r0, _022E2C48 ; =ov00_02326F28
	ldr r0, [r0, #4]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWCi_IsError
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _022E2C48 ; =ov00_02326F28
	ldr r1, [r0, #4]
	ldr r0, [r1, #4]
	cmp r0, #5
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r3, pc}
_022E2B98: ; jump table
	ldmia sp!, {r3, pc} ; case 0
	b _022E2BB0 ; case 1
	b _022E2BB8 ; case 2
	b _022E2BB8 ; case 3
	b _022E2BB8 ; case 4
	ldmia sp!, {r3, pc} ; case 5
_022E2BB0:
	bl DWCi_RemoteLoginProcess
	ldmia sp!, {r3, pc}
_022E2BB8:
	ldr r0, [r1]
	cmp r0, #0
	ldrne r1, [r0]
	cmpne r1, #0
	beq _022E2BD0
	bl gpProcess
_022E2BD0:
	ldr r0, _022E2C48 ; =ov00_02326F28
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x30]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl OS_GetTick
	ldr r3, _022E2C48 ; =ov00_02326F28
	ldr r2, _022E2C4C ; =0x000082EA
	ldr ip, [r3, #4]
	mov r3, #0
	ldr lr, [ip, #0x34]
	ldr ip, [ip, #0x38]
	subs lr, r0, lr
	sbc r0, r1, ip
	mov r1, r0, lsl #6
	orr r1, r1, lr, lsr #26
	mov r0, lr, lsl #6
	bl _ll_udiv
	ldr r2, _022E2C50 ; =0x0000EA60
	cmp r1, #0
	cmpeq r0, r2
	ldmlsia sp!, {r3, pc}
	ldr r1, _022E2C54 ; =0xFFFF1172
	mov r0, #6
	bl DWCi_StopLogin
	ldr r0, _022E2C48 ; =ov00_02326F28
	mov r1, #0
	ldr r0, [r0, #4]
	str r1, [r0, #0x30]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E2C48: .word ov00_02326F28
_022E2C4C: .word 0x000082EA
_022E2C50: .word 0x0000EA60
_022E2C54: .word 0xFFFF1172
	arm_func_end DWCi_LoginProcess

	arm_func_start DWCi_GetUserData
DWCi_GetUserData: ; 0x022E2C58
	ldr r0, _022E2C70 ; =ov00_02326F28
	ldr r0, [r0, #4]
	cmp r0, #0
	ldrne r0, [r0, #0x1c]
	moveq r0, #0
	bx lr
	.align 2, 0
_022E2C70: .word ov00_02326F28
	arm_func_end DWCi_GetUserData

	arm_func_start DWCi_StopLogin
DWCi_StopLogin: ; 0x022E2C74
	stmdb sp!, {r4, lr}
	ldr r2, _022E2CC0 ; =ov00_02326F28
	mov r4, r0
	ldr r2, [r2, #4]
	cmp r2, #0
	cmpne r4, #0
	ldmeqia sp!, {r4, pc}
	bl DWCi_SetError
	ldr r0, _022E2CC0 ; =ov00_02326F28
	ldr r0, [r0, #4]
	ldr r3, [r0, #0x14]
	cmp r3, #0
	beq _022E2CB8
	ldr r2, [r0, #0x18]
	mov r0, r4
	mov r1, #0
	blx r3
_022E2CB8:
	bl DWCi_CloseLogin
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E2CC0: .word ov00_02326F28
	arm_func_end DWCi_StopLogin

	arm_func_start DWCi_ShutdownLogin
DWCi_ShutdownLogin: ; 0x022E2CC4
	stmdb sp!, {r3, lr}
	ldr r0, _022E2D1C ; =ov00_02326F28
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x24]
	cmp r0, #0
	beq _022E2D0C
	bl DWC_Auth_Abort
	bl DWC_Auth_Destroy
	ldr r1, _022E2D1C ; =ov00_02326F28
	mov r0, #0
	ldr r1, [r1, #4]
	mov r2, r0
	ldr r1, [r1, #0x24]
	bl DWC_Free
	ldr r0, _022E2D1C ; =ov00_02326F28
	mov r1, #0
	ldr r0, [r0, #4]
	str r1, [r0, #0x24]
_022E2D0C:
	ldr r0, _022E2D1C ; =ov00_02326F28
	mov r1, #0
	str r1, [r0, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E2D1C: .word ov00_02326F28
	arm_func_end DWCi_ShutdownLogin

	arm_func_start DWCi_CloseLogin
DWCi_CloseLogin: ; 0x022E2D20
	ldr r0, _022E2D44 ; =ov00_02326F28
	ldr r2, [r0, #4]
	cmp r2, #0
	bxeq lr
	mov r1, #0
	str r1, [r2, #4]
	ldr r0, [r0, #4]
	str r1, [r0, #0x30]
	bx lr
	.align 2, 0
_022E2D44: .word ov00_02326F28
	arm_func_end DWCi_CloseLogin

	arm_func_start Dwci_HandleGpError_Login
Dwci_HandleGpError_Login: ; 0x022E2D48
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r4, #4
	addls pc, pc, r4, lsl #2
	b _022E2DA4
_022E2D64: ; jump table
	b _022E2DA4 ; case 0
	b _022E2D78 ; case 1
	b _022E2D84 ; case 2
	b _022E2D90 ; case 3
	b _022E2D9C ; case 4
_022E2D78:
	mov r0, #9
	sub r2, r0, #0xa
	b _022E2DA4
_022E2D84:
	mov r0, #9
	sub r2, r0, #0xb
	b _022E2DA4
_022E2D90:
	mov r0, #6
	sub r2, r0, #0x10
	b _022E2DA4
_022E2D9C:
	mov r0, #6
	sub r2, r0, #0x1a
_022E2DA4:
	ldr r1, _022E2DB8 ; =0xFFFF11B8
	add r1, r2, r1
	bl DWCi_StopLogin
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E2DB8: .word 0xFFFF11B8
	arm_func_end Dwci_HandleGpError_Login

	arm_func_start DWCi_GPConnectCallback
DWCi_GPConnectCallback: ; 0x022E2DBC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r2, _022E2EE4 ; =ov00_02326F28
	mov lr, #0
	ldr r3, [r2, #4]
	mov r4, r1
	str lr, [r3, #0x30]
	mov r7, r0
	ldr r0, [r4]
	cmp r0, #0
	bne _022E2ED8
	ldr ip, [r2, #4]
	mov r6, r4
	add r5, ip, #0x260
	ldmia r6!, {r0, r1, r2, r3}
	stmia r5!, {r0, r1, r2, r3}
	ldmia r6, {r0, r1, r2, r3}
	stmia r5, {r0, r1, r2, r3}
	ldr r0, [ip, #4]
	cmp r0, #2
	bne _022E2EA0
	ldr r1, [ip, #0x1c]
	ldr r0, [r4, #4]
	ldr r1, [r1, #0x1c]
	cmp r1, r0
	bne _022E2E8C
	ldr r1, _022E2EE8 ; =ov00_0231A1A0
	mov r3, #5
	mov r2, lr
	mov r0, #1
	str r3, [ip, #4]
	bl Dwci_SetGpStatus
	bl Dwci_HandleGpError_Login
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, _022E2EE4 ; =ov00_02326F28
	ldr r1, [r4, #4]
	ldr r3, [r0, #4]
	mov r0, #0
	ldr r2, [r3, #0x18]
	ldr r3, [r3, #0x14]
	blx r3
	bl Dwci_GT2Startup
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r4, #4]
	bl DWCi_QR2Startup
	add sp, sp, #8
	cmp r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E2E8C:
	ldr r1, _022E2EEC ; =0xFFFF15A0
	mov r0, #6
	bl DWCi_StopLogin
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E2EA0:
	cmp r0, #3
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _022E2EF0 ; =DWCi_GPGetInfoCallback
	mov r0, r7
	stmia sp, {r1, lr}
	ldr r1, [r4, #4]
	mov r2, lr
	mov r3, lr
	bl GpGetInfo
	bl Dwci_HandleGpError_Login
	add sp, sp, #8
	cmp r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E2ED8:
	bl Dwci_HandleGpError_Login
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022E2EE4: .word ov00_02326F28
_022E2EE8: .word ov00_0231A1A0
_022E2EEC: .word 0xFFFF15A0
_022E2EF0: .word DWCi_GPGetInfoCallback
	arm_func_end DWCi_GPConnectCallback

	arm_func_start DWCi_RemoteAuthCallback
DWCi_RemoteAuthCallback: ; 0x022E2EF4
	ldr ip, _022E2F04 ; =DWCi_GPConnect
	ldr r2, _022E2F08 ; =DWCi_GPConnectCallback
	mov r3, #2
	bx ip
	.align 2, 0
_022E2F04: .word DWCi_GPConnect
_022E2F08: .word DWCi_GPConnectCallback
	arm_func_end DWCi_RemoteAuthCallback

	arm_func_start DWCi_GPConnect
DWCi_GPConnect: ; 0x022E2F0C
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	ldr r4, _022E2FA4 ; =ov00_02326F28
	mov r6, r1
	ldr r4, [r4, #4]
	mov r1, r0
	add r0, r4, #0x48
	mov r5, r2
	mov r4, r3
	bl strcpy
	ldr r0, _022E2FA4 ; =ov00_02326F28
	mov r1, r6
	ldr r0, [r0, #4]
	add r0, r0, #0x148
	bl strcpy
	ldr r0, _022E2FA4 ; =ov00_02326F28
	ldr r6, [r0, #4]
	bl OS_GetTick
	str r0, [r6, #0x34]
	str r1, [r6, #0x38]
	mov r3, #1
	ldr r0, _022E2FA4 ; =ov00_02326F28
	str r3, [r6, #0x30]
	ldr r2, [r0, #4]
	mov r1, #0
	stmia sp, {r1, r5}
	str r1, [sp, #8]
	ldr r0, [r2]
	add r1, r2, #0x48
	add r2, r2, #0x148
	bl GpConnectPreAuthenticatedA
	bl Dwci_HandleGpError_Login
	cmp r0, #0
	ldreq r0, _022E2FA4 ; =ov00_02326F28
	ldreq r0, [r0, #4]
	streq r4, [r0, #4]
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022E2FA4: .word ov00_02326F28
	arm_func_end DWCi_GPConnect

	arm_func_start DWCi_RemoteLogin
DWCi_RemoteLogin: ; 0x022E2FA8
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x48
	mov r5, r0
	mov r4, r1
	add r0, sp, #0
	mov r1, #0
	mov r2, #0x48
	bl MI_CpuFill8
	ldr r0, _022E3158 ; =ov00_02326F28
	str r5, [r0, #8]
	str r4, [r0]
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x1c]
	bl DWCi_Acc_IsAuthentic
	cmp r0, #0
	beq _022E3008
	ldr r0, _022E3158 ; =ov00_02326F28
	ldr r1, [r0, #4]
	ldr r0, [r1, #0x1c]
	add r2, r1, #0x248
	ldr r1, [r0, #0x24]
	add r0, r0, #0x10
	bl DWCi_Acc_LoginIdToUserName
	b _022E30BC
_022E3008:
	ldr r0, _022E3158 ; =ov00_02326F28
	ldr r0, [r0, #4]
	add r0, r0, #0x3c
	bl DWCi_Acc_IsValidLoginId
	cmp r0, #0
	bne _022E3070
	ldr r0, _022E3158 ; =ov00_02326F28
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x1c]
	add r0, r0, #4
	bl DWCi_Acc_CheckConsoleUserId
	cmp r0, #0
	beq _022E305C
	ldr r0, _022E3158 ; =ov00_02326F28
	ldr r1, [r0, #4]
	ldr r0, [r1, #0x1c]
	add r3, r1, #0x3c
	add r0, r0, #4
	ldmia r0, {r0, r1, r2}
	stmia r3, {r0, r1, r2}
	b _022E30A4
_022E305C:
	ldr r0, _022E3158 ; =ov00_02326F28
	ldr r0, [r0, #4]
	add r0, r0, #0x3c
	bl DWCi_Acc_CreateTempLoginId
	b _022E30A4
_022E3070:
	bl OS_GetTick
	ldr r2, _022E315C ; =0x6C078965
	ldr r3, _022E3160 ; =0x5D588B65
	umull ip, r4, r0, r2
	mla r4, r0, r3, r4
	ldr r3, _022E3158 ; =ov00_02326F28
	ldr r0, _022E3164 ; =0x00269EC3
	mla r4, r1, r2, r4
	adds r0, ip, r0
	ldr r3, [r3, #4]
	adc r1, r4, #0
	add r0, r3, #0x3c
	bl DWCi_Acc_SetPlayerId
_022E30A4:
	ldr r0, _022E3158 ; =ov00_02326F28
	ldr r2, [r0, #4]
	ldr r1, [r2, #0xc]
	add r0, r2, #0x3c
	add r2, r2, #0x248
	bl DWCi_Acc_LoginIdToUserName
_022E30BC:
	ldr r0, _022E3158 ; =ov00_02326F28
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x10]
	bl DWCi_WStrLen
	ldr r1, _022E3158 ; =ov00_02326F28
	mov r2, r0, lsl #1
	ldr r1, [r1, #4]
	add r2, r2, #2
	ldr r0, [r1, #0x10]
	add r1, sp, #0
	bl MI_CpuCopy8
	ldr r1, _022E3158 ; =ov00_02326F28
	add r0, sp, #0x34
	ldr r1, [r1, #4]
	add r1, r1, #0x51
	add r1, r1, #0x200
	bl strcpy
	ldr r4, _022E3168 ; =DWC_Alloc
	ldr r3, _022E316C ; =DWC_Free
	ldr r1, _022E3170 ; =0x00001C14
	mov r0, #0
	mov r2, #4
	str r4, [sp, #0x40]
	str r3, [sp, #0x44]
	bl DWC_AllocEx
	ldr r1, _022E3158 ; =ov00_02326F28
	mov r4, r0
	ldr r0, [r1, #4]
	str r4, [r0, #0x24]
	bl OS_GetTick
	ldr r2, _022E3158 ; =ov00_02326F28
	ldr r2, [r2, #4]
	str r0, [r2, #0x28]
	str r1, [r2, #0x2c]
	mov r1, r4
	add r0, sp, #0
	bl DWC_Auth_Create
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E3158: .word ov00_02326F28
_022E315C: .word 0x6C078965
_022E3160: .word 0x5D588B65
_022E3164: .word 0x00269EC3
_022E3168: .word DWC_Alloc
_022E316C: .word DWC_Free
_022E3170: .word 0x00001C14
	arm_func_end DWCi_RemoteLogin

	arm_func_start DWCi_RemoteLoginProcess
DWCi_RemoteLoginProcess: ; 0x022E3174
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x3d0
	bl DWC_Auth_GetError
	cmp r0, #0x15
	bne _022E3244
	add r0, sp, #0x20c
	bl DWC_Auth_GetResult
	ldr r0, _022E3364 ; =ov00_02326F28
	add r1, sp, #0x200
	ldr r0, [r0, #4]
	add r1, r1, #0x56
	add r0, r0, #0x48
	bl strcpy
	ldr r0, _022E3364 ; =ov00_02326F28
	add r1, sp, #0x300
	ldr r0, [r0, #4]
	add r1, r1, #0x83
	add r0, r0, #0x148
	bl strcpy
	bl DWC_Auth_Destroy
	ldr r1, _022E3364 ; =ov00_02326F28
	mov r0, #0
	ldr r1, [r1, #4]
	mov r2, r0
	ldr r1, [r1, #0x24]
	bl DWC_Free
	ldr r0, _022E3364 ; =ov00_02326F28
	mov r2, #0
	ldr r1, [r0, #4]
	str r2, [r1, #0x24]
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x1c]
	bl DWCi_Acc_IsAuthentic
	cmp r0, #0
	beq _022E3220
	ldr r0, _022E3364 ; =ov00_02326F28
	ldr r2, [r0]
	ldmib r0, {r1, r3}
	add r0, r1, #0x48
	add r1, r1, #0x148
	blx r3
	add sp, sp, #0x3d0
	ldmia sp!, {r3, pc}
_022E3220:
	ldr r0, _022E3364 ; =ov00_02326F28
	ldr r2, _022E3368 ; =DWCi_GPConnectCallback
	ldr r1, [r0, #4]
	mov r3, #3
	add r0, r1, #0x48
	add r1, r1, #0x148
	bl DWCi_GPConnect
	add sp, sp, #0x3d0
	ldmia sp!, {r3, pc}
_022E3244:
	bl DWC_Auth_GetError
	cmp r0, #0
	addeq sp, sp, #0x3d0
	ldmeqia sp!, {r3, pc}
	bl OS_GetTick
	ldr r3, _022E3364 ; =ov00_02326F28
	ldr r2, _022E336C ; =0x000082EA
	ldr ip, [r3, #4]
	mov r3, #0
	ldr lr, [ip, #0x28]
	ldr ip, [ip, #0x2c]
	subs lr, r0, lr
	sbc r0, r1, ip
	mov r1, r0, lsl #6
	orr r1, r1, lr, lsr #26
	mov r0, lr, lsl #6
	bl _ll_udiv
	ldr r2, _022E3370 ; =0x00002710
	cmp r1, #0
	cmpeq r0, r2
	bls _022E32E0
	add r0, sp, #0x48
	bl DWC_Auth_GetResult
	bl DWC_Auth_Destroy
	ldr r1, _022E3364 ; =ov00_02326F28
	mov r0, #0
	ldr r1, [r1, #4]
	mov r2, r0
	ldr r1, [r1, #0x24]
	bl DWC_Free
	ldr r0, _022E3364 ; =ov00_02326F28
	mov r2, #0
	ldr r1, [r0, #4]
	mov r0, #2
	str r2, [r1, #0x24]
	ldr r1, [sp, #0x48]
	bl DWCi_StopLogin
	add sp, sp, #0x3d0
	ldmia sp!, {r3, pc}
_022E32E0:
	bl DWC_Auth_Destroy
	add r0, sp, #0
	mov r1, #0
	mov r2, #0x48
	bl MI_CpuFill8
	ldr r0, _022E3364 ; =ov00_02326F28
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x10]
	bl DWCi_WStrLen
	ldr r1, _022E3364 ; =ov00_02326F28
	mov r2, r0, lsl #1
	ldr r1, [r1, #4]
	add r2, r2, #2
	ldr r0, [r1, #0x10]
	add r1, sp, #0
	bl MI_CpuCopy8
	ldr r1, _022E3364 ; =ov00_02326F28
	add r0, sp, #0x34
	ldr r1, [r1, #4]
	add r1, r1, #0x51
	add r1, r1, #0x200
	bl strcpy
	ldr r2, _022E3374 ; =DWC_Alloc
	ldr r0, _022E3364 ; =ov00_02326F28
	str r2, [sp, #0x40]
	ldr r2, _022E3378 ; =DWC_Free
	ldr r1, [r0, #4]
	str r2, [sp, #0x44]
	ldr r1, [r1, #0x24]
	add r0, sp, #0
	bl DWC_Auth_Create
	add sp, sp, #0x3d0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E3364: .word ov00_02326F28
_022E3368: .word DWCi_GPConnectCallback
_022E336C: .word 0x000082EA
_022E3370: .word 0x00002710
_022E3374: .word DWC_Alloc
_022E3378: .word DWC_Free
	arm_func_end DWCi_RemoteLoginProcess

	arm_func_start DWCi_GPGetInfoCallback
DWCi_GPGetInfoCallback: ; 0x022E337C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x48
	mov r4, r1
	ldr r1, [r4]
	mov r5, r0
	cmp r1, #0
	addne sp, sp, #0x48
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, _022E3510 ; =ov00_02326F28
	ldr r2, [r1, #4]
	ldr r1, [r2, #4]
	cmp r1, #3
	bne _022E3454
	ldrsb r1, [r4, #0x8e]
	cmp r1, #0
	bne _022E342C
	ldr r0, [r2, #0x1c]
	ldr r1, [r2, #0xc]
	add r2, sp, #0x32
	add r0, r0, #4
	bl DWCi_Acc_LoginIdToUserName
	ldr r1, _022E3514 ; =0x00000705
	add r2, sp, #0x32
	mov r0, r5
	bl GpGetInfoNoWait
	bl Dwci_HandleGpError_Login
	cmp r0, #0
	addne sp, sp, #0x48
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, _022E3510 ; =ov00_02326F28
	mov r3, #4
	ldr r1, [r0, #4]
	ldr r0, _022E3518 ; =DWCi_GPGetInfoCallback
	mov r2, #0
	str r3, [r1, #4]
	stmia sp, {r0, r2}
	ldr r1, [r4, #4]
	mov r0, r5
	mov r3, r2
	bl GpGetInfo
	bl Dwci_HandleGpError_Login
	add sp, sp, #0x48
	cmp r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022E342C:
	bl gpDisconnect
	ldr r0, _022E351C ; =DWCi_RemoteAuthCallback
	mov r1, #0
	bl DWCi_RemoteLogin
	ldr r0, _022E3510 ; =ov00_02326F28
	mov r1, #1
	ldr r0, [r0, #4]
	add sp, sp, #0x48
	str r1, [r0, #4]
	ldmia sp!, {r3, r4, r5, pc}
_022E3454:
	cmp r1, #4
	addne sp, sp, #0x48
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, [r2, #0x1c]
	ldr r1, [r2, #0xc]
	add r2, sp, #0x1d
	add r0, r0, #4
	bl DWCi_Acc_LoginIdToUserName
	add r1, sp, #0x1d
	add r0, r4, #0x8e
	bl strcmp
	cmp r0, #0
	bne _022E34E4
	ldr r0, _022E3510 ; =ov00_02326F28
	add r2, sp, #8
	ldr r0, [r0, #4]
	ldr r1, [r0, #0xc]
	add r0, r0, #0x3c
	bl DWCi_Acc_LoginIdToUserName
	ldr r0, _022E3510 ; =ov00_02326F28
	ldr r2, [r4, #4]
	ldr r1, [r0, #4]
	ldr r0, [r1, #0x1c]
	add r1, r1, #0x3c
	bl DWCi_Acc_SetLoginIdToUserData
	ldr r1, _022E3510 ; =ov00_02326F28
	mov r3, #2
	ldr r2, [r1, #4]
	mov r0, r5
	str r3, [r2, #4]
	ldr r1, [r1, #4]
	mov r2, #0
	add r1, r1, #0x260
	bl DWCi_GPConnectCallback
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022E34E4:
	ldr r0, _022E3518 ; =DWCi_GPGetInfoCallback
	mov r2, #0
	stmia sp, {r0, r2}
	ldr r1, [r4, #4]
	mov r0, r5
	mov r3, r2
	bl GpGetInfo
	bl Dwci_HandleGpError_Login
	cmp r0, #0
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E3510: .word ov00_02326F28
_022E3514: .word 0x00000705
_022E3518: .word DWCi_GPGetInfoCallback
_022E351C: .word DWCi_RemoteAuthCallback
	arm_func_end DWCi_GPGetInfoCallback

	arm_func_start DWCi_CheckLogin
DWCi_CheckLogin: ; 0x022E3520
	ldr r0, _022E3548 ; =ov00_02326F28
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _022E3540
	ldr r0, [r0, #4]
	cmp r0, #5
	moveq r0, #1
	bxeq lr
_022E3540:
	mov r0, #0
	bx lr
	.align 2, 0
_022E3548: .word ov00_02326F28
	arm_func_end DWCi_CheckLogin

