	.include "asm/macros.inc"
	.include "include/overlay_00_022E354C.inc"

	.text

	arm_func_start DWC_GetFriendStatus
DWC_GetFriendStatus: ; 0x022E354C
	ldr ip, _022E3560 ; =Dwc_GetFriendStatusSC
	mov r3, r1
	mov r1, #0
	mov r2, r1
	bx ip
	.align 2, 0
_022E3560: .word Dwc_GetFriendStatusSC
	arm_func_end DWC_GetFriendStatus

	arm_func_start Dwc_GetFriendStatusSC
Dwc_GetFriendStatusSC: ; 0x022E3564
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x218
	mov r6, r1
	add r1, sp, #4
	mov r4, r2
	mov r5, r3
	bl Dwci_GetFriendBuddyStatus
	cmp r0, #0
	beq _022E3654
	ldr r0, [sp, #8]
	cmp r0, #6
	bne _022E3618
	cmp r6, #0
	beq _022E35D4
	ldr r0, _022E3678 ; =ov00_0231A1A4
	add r1, sp, #0
	add r2, sp, #0xc
	mov r3, #0x2f
	bl Dwc_GetCommonValueString
	cmp r0, #0
	movle r0, #0
	strleb r0, [r6]
	ble _022E35D4
	add r0, sp, #0
	mov r1, #0
	mov r2, #0xa
	bl strtoul
	strb r0, [r6]
_022E35D4:
	cmp r4, #0
	beq _022E3630
	ldr r0, _022E367C ; =ov00_0231A1A8
	add r1, sp, #0
	add r2, sp, #0xc
	mov r3, #0x2f
	bl Dwc_GetCommonValueString
	cmp r0, #0
	movle r0, #0
	strleb r0, [r4]
	ble _022E3630
	add r0, sp, #0
	mov r1, #0
	mov r2, #0xa
	bl strtoul
	strb r0, [r4]
	b _022E3630
_022E3618:
	cmp r6, #0
	movne r0, #0
	strneb r0, [r6]
	cmp r4, #0
	movne r0, #0
	strneb r0, [r4]
_022E3630:
	cmp r5, #0
	beq _022E3644
	add r1, sp, #0x10c
	mov r0, r5
	bl strcpy
_022E3644:
	ldr r0, [sp, #8]
	add sp, sp, #0x218
	and r0, r0, #0xff
	ldmia sp!, {r4, r5, r6, pc}
_022E3654:
	cmp r6, #0
	movne r0, #0
	strneb r0, [r6]
	cmp r4, #0
	movne r0, #0
	strneb r0, [r4]
	mov r0, #0
	add sp, sp, #0x218
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E3678: .word ov00_0231A1A4
_022E367C: .word ov00_0231A1A8
	arm_func_end Dwc_GetFriendStatusSC

	arm_func_start Dwc_DeleteBuddyFriendData
Dwc_DeleteBuddyFriendData: ; 0x022E3680
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _022E3710 ; =ov00_02326F34
	mov r4, r0
	ldr r0, [r1, #0xc]
	cmp r0, #0
	beq _022E36FC
	bl DWCi_CheckLogin
	cmp r0, #0
	beq _022E36FC
	bl DWCi_GetUserData
	cmp r0, #0
	beq _022E36FC
	bl DWCi_GetUserData
	mov r1, r4
	bl Dwc_GetGsProfileId
	movs r5, r0
	mvnne r0, #0
	cmpne r5, r0
	beq _022E36FC
	ldr r0, _022E3710 ; =ov00_02326F34
	mov r1, r5
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #4]
	bl GpIsBuddy
	cmp r0, #0
	beq _022E36FC
	ldr r0, _022E3710 ; =ov00_02326F34
	mov r1, r5
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #4]
	bl GpDeleteBuddy
_022E36FC:
	mov r0, r4
	mov r1, #0
	mov r2, #0xc
	bl MI_CpuFill8
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E3710: .word ov00_02326F34
	arm_func_end Dwc_DeleteBuddyFriendData

	arm_func_start Dwc_SetBuddyFriendCallback
Dwc_SetBuddyFriendCallback: ; 0x022E3714
	ldr r2, _022E373C ; =ov00_02326F34
	ldr r3, [r2, #0xc]
	cmp r3, #0
	moveq r0, #0
	bxeq lr
	str r0, [r3, #0x44]
	ldr r2, [r2, #0xc]
	mov r0, #1
	str r1, [r2, #0x48]
	bx lr
	.align 2, 0
_022E373C: .word ov00_02326F34
	arm_func_end Dwc_SetBuddyFriendCallback

	arm_func_start Dwci_FriendInit
Dwci_FriendInit: ; 0x022E3740
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r6, _022E3858 ; =ov00_02326F34
	ldr r5, [sp, #0x18]
	str r0, [r6, #0xc]
	mov r4, #0
	str r4, [r0]
	ldr r0, [r6, #0xc]
	cmp r5, #0
	str r1, [r0, #4]
	ldr r0, [r6, #0xc]
	str r4, [r0, #8]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0xc]
	str r4, [r0, #0x10]
	str r5, [r0, #0x14]
	ldr r0, [r6, #0xc]
	str r3, [r0, #0x18]
	ldr r0, [r6, #0xc]
	strb r4, [r0, #0x1c]
	ldr r0, [r6, #0xc]
	strb r4, [r0, #0x1d]
	ldr r0, [r6, #0xc]
	strb r4, [r0, #0x1e]
	ldr r0, [r6, #0xc]
	strb r4, [r0, #0x1f]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x20]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x24]
	ldr r0, [r6, #0xc]
	str r2, [r0, #0x28]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x2c]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x30]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x34]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x38]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x3c]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x40]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x44]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x48]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x4c]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x50]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x54]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x58]
	ldr r0, [r6, #0xc]
	str r4, [r0, #0x5c]
	ldmleia sp!, {r4, r5, r6, r7, r8, pc}
	mov r8, r4
	mov r7, r4
_022E3830:
	ldr r0, [r6, #0xc]
	mov r1, r7
	ldr r0, [r0, #0x18]
	add r0, r0, r8
	bl Dwci_SetSentBuddyReqFlag
	add r4, r4, #1
	cmp r4, r5
	add r8, r8, #0xc
	blt _022E3830
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022E3858: .word ov00_02326F34
	arm_func_end Dwci_FriendInit

	arm_func_start Dwci_FriendProcess
Dwci_FriendProcess: ; 0x022E385C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	ldr r0, _022E3B30 ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	bl DWCi_IsError
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, _022E3B30 ; =ov00_02326F34
	ldr r1, [r0, #0xc]
	ldr r0, [r1, #0x18]
	cmp r0, #0
	bne _022E38C0
	ldr r0, [r1, #4]
	cmp r0, #0
	ldrne r0, [r0]
	cmpne r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	bl Dwci_GpProcess
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022E38C0:
	bl Dwci_GetPersCallbackLevel
	cmp r0, #0
	bne _022E38D8
	bl IsStatsConnected
	cmp r0, #0
	beq _022E3910
_022E38D8:
	ldr r0, _022E3B30 ; =ov00_02326F34
	mov r1, #1
	str r1, [r0, #4]
	mov r1, #0
	str r1, [r0]
	bl PersistThink
	ldr r0, _022E3B30 ; =ov00_02326F34
	mov r2, #0
	str r2, [r0, #4]
	ldr r1, [r0]
	cmp r1, #1
	bne _022E3910
	str r2, [r0]
	bl CloseStatsConnection
_022E3910:
	ldr r0, _022E3B30 ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #4]
	cmp r0, #0
	ldrne r0, [r0]
	cmpne r0, #0
	beq _022E39B4
	bl Dwci_GpProcess
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, _022E3B30 ; =ov00_02326F34
	ldr r3, [r0, #0xc]
	ldr r0, [r3]
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, [r3, #0x18]
	cmp r0, #0
	ldrneb r2, [r3, #0x1e]
	cmpne r2, #3
	beq _022E39B4
	ldr r1, [r3, #8]
	cmp r1, #7
	bls _022E39B4
	cmp r2, #1
	bhi _022E3984
	ldr r1, [r3, #0x14]
	bl Dwci_UpdateFriendReq
_022E3984:
	ldr r0, _022E3B30 ; =ov00_02326F34
	ldr r3, [r0, #0xc]
	ldrb r2, [r3, #0x1c]
	ldr r1, [r3, #0x14]
	cmp r2, r1
	blt _022E39B4
	mov r1, #3
	strb r1, [r3, #0x1e]
	ldr r1, [r0, #0xc]
	ldrb r0, [r1, #0x1f]
	add r0, r0, #1
	strb r0, [r1, #0x1f]
_022E39B4:
	ldr r6, _022E3B30 ; =ov00_02326F34
	ldr r1, [r6, #0xc]
	ldrb r0, [r1, #0x1f]
	cmp r0, #2
	addlo sp, sp, #8
	ldmloia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, [r1, #4]
	cmp r0, #0
	ldrne r0, [r0]
	cmpne r0, #0
	beq _022E3B18
	ldr r0, [r1, #0x14]
	mov r4, #0
	mov r5, r4
	mov r7, r4
	cmp r0, #0
	ble _022E3A28
	mov r8, r4
_022E39FC:
	ldr r0, [r1, #0x18]
	add r0, r0, r8
	bl DWC_GetFriendDataType
	cmp r0, #3
	ldr r1, [r6, #0xc]
	add r7, r7, #1
	ldr r0, [r1, #0x14]
	addeq r5, r5, #1
	add r8, r8, #0xc
	cmp r7, r0
	blt _022E39FC
_022E3A28:
	cmp r5, #0
	bne _022E3A44
	mov r0, #0
	strb r0, [r1, #0x1f]
	bl Dwci_EndUpdateServers
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022E3A44:
	mov r1, r5, lsl #2
	mov r0, #4
	bl DWC_Alloc
	ldr r8, _022E3B30 ; =ov00_02326F34
	ldr r1, [r8, #0xc]
	str r0, [r1, #0x5c]
	ldr r1, [r8, #0xc]
	ldr r0, [r1, #0x5c]
	cmp r0, #0
	bne _022E3A80
	ldr r1, _022E3B34 ; =0xFFFEEE8F
	mov r0, #9
	bl DWCi_StopFriendProcess
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022E3A80:
	ldr r0, [r1, #0x14]
	mov r7, #0
	cmp r0, #0
	ble _022E3AE4
	mov r6, r7
_022E3A94:
	ldr r0, [r1, #0x18]
	add r0, r0, r6
	bl DWC_GetFriendDataType
	cmp r0, #3
	bne _022E3ACC
	bl DWCi_GetUserData
	ldr r1, [r8, #0xc]
	ldr r1, [r1, #0x18]
	add r1, r1, r6
	bl Dwc_GetGsProfileId
	ldr r1, [r8, #0xc]
	ldr r1, [r1, #0x5c]
	str r0, [r1, r4, lsl #2]
	add r4, r4, #1
_022E3ACC:
	ldr r1, [r8, #0xc]
	add r7, r7, #1
	ldr r0, [r1, #0x14]
	add r6, r6, #0xc
	cmp r7, r0
	blt _022E3A94
_022E3AE4:
	ldr r0, _022E3B30 ; =ov00_02326F34
	ldr r1, _022E3B38 ; =Dwci_GetReverseBuddiesCallback
	ldr r2, [r0, #0xc]
	mov r3, #0
	stmia sp, {r1, r3}
	ldr r0, [r2, #4]
	ldr r1, [r2, #0x5c]
	mov r2, r5
	bl GpGetReversBuddiesList
	bl Dwci_HandleGpError_Friend
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
_022E3B18:
	ldr r0, _022E3B30 ; =ov00_02326F34
	mov r1, #0
	ldr r0, [r0, #0xc]
	strb r1, [r0, #0x1f]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022E3B30: .word ov00_02326F34
_022E3B34: .word 0xFFFEEE8F
_022E3B38: .word Dwci_GetReverseBuddiesCallback
	arm_func_end Dwci_FriendProcess

	arm_func_start Dwci_UpdateServersAsync
Dwci_UpdateServersAsync: ; 0x022E3B3C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022E3BE4 ; =ov00_02326F34
	ldr r5, [sp, #0x10]
	ldr r1, [r0, #0xc]
	ldr r4, [sp, #0x14]
	str r2, [r1, #0x2c]
	ldr r1, [r0, #0xc]
	ldr lr, [sp, #0x18]
	str r3, [r1, #0x30]
	ldr r1, [r0, #0xc]
	ldr ip, [sp, #0x1c]
	str r5, [r1, #0x34]
	ldr r1, [r0, #0xc]
	mov r3, #0
	str r4, [r1, #0x38]
	ldr r1, [r0, #0xc]
	mov r2, #1
	str lr, [r1, #0x3c]
	ldr r1, [r0, #0xc]
	str ip, [r1, #0x40]
	ldr r1, [r0, #0xc]
	strb r3, [r1, #0x1d]
	ldr r1, [r0, #0xc]
	strb r3, [r1, #0x1e]
	ldr r1, [r0, #0xc]
	strb r3, [r1, #0x1f]
	ldr r1, [r0, #0xc]
	strb r3, [r1, #0x1c]
	ldr r1, [r0, #0xc]
	str r2, [r1]
	ldr r1, [r0, #0xc]
	ldr r0, [r1, #0x18]
	cmp r0, #0
	ldreqb r0, [r1, #0x1f]
	addeq r0, r0, #1
	streqb r0, [r1, #0x1f]
	ldr r0, _022E3BE4 ; =ov00_02326F34
	ldr r1, [r0, #0xc]
	ldrb r0, [r1, #0x1f]
	add r0, r0, #1
	strb r0, [r1, #0x1f]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E3BE4: .word ov00_02326F34
	arm_func_end Dwci_UpdateServersAsync

	arm_func_start DWCi_StopFriendProcess
DWCi_StopFriendProcess: ; 0x022E3BE8
	stmdb sp!, {r4, lr}
	ldr r2, _022E3C6C ; =ov00_02326F34
	mov r4, r0
	ldr r2, [r2, #0xc]
	cmp r2, #0
	cmpne r4, #0
	ldmeqia sp!, {r4, pc}
	bl DWCi_SetError
	ldr r0, _022E3C6C ; =ov00_02326F34
	ldr r1, [r0, #0xc]
	ldr r0, [r1]
	cmp r0, #0
	cmpne r0, #2
	beq _022E3C64
	ldr r1, [r1, #0x5c]
	cmp r1, #0
	beq _022E3C48
	mov r0, #4
	mov r2, #0
	bl DWC_Free
	ldr r0, _022E3C6C ; =ov00_02326F34
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0x5c]
_022E3C48:
	ldr r1, _022E3C6C ; =ov00_02326F34
	mov r0, r4
	ldr r3, [r1, #0xc]
	ldrb r1, [r3, #0x1d]
	ldr r2, [r3, #0x30]
	ldr r3, [r3, #0x2c]
	blx r3
_022E3C64:
	bl Dwci_CloseFriendProcess
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E3C6C: .word ov00_02326F34
	arm_func_end DWCi_StopFriendProcess

	arm_func_start Dwci_GpRecvBuddyRequestCallback
Dwci_GpRecvBuddyRequestCallback: ; 0x022E3C70
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r2, _022E3CB4 ; =ov00_02326F34
	ldr r2, [r2, #0xc]
	ldr r2, [r2, #0x18]
	cmp r2, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, pc}
	ldr r3, _022E3CB8 ; =Dwci_GpGetInfoCallback_RecvBuddyRequest
	mov r2, #0
	str r3, [sp]
	str r2, [sp, #4]
	ldr r1, [r1]
	mov r3, r2
	bl gpGetInfo
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E3CB4: .word ov00_02326F34
_022E3CB8: .word Dwci_GpGetInfoCallback_RecvBuddyRequest
	arm_func_end Dwci_GpRecvBuddyRequestCallback

	arm_func_start Dwci_GpRecvBuddyAuthCallback
Dwci_GpRecvBuddyAuthCallback: ; 0x022E3CBC
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r3, _022E3CE8 ; =Dwci_GpGetInfoCallback_RecvAuthMessage
	mov r2, #0
	str r3, [sp]
	str r2, [sp, #4]
	ldr r1, [r1]
	mov r3, r2
	bl gpGetInfo
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E3CE8: .word Dwci_GpGetInfoCallback_RecvAuthMessage
	arm_func_end Dwci_GpRecvBuddyAuthCallback

	arm_func_start Dwci_GpRecvBuddyStatusCallback
Dwci_GpRecvBuddyStatusCallback: ; 0x022E3CEC
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x214
	ldr r2, _022E3D6C ; =ov00_02326F34
	mov r6, r0
	ldr r0, [r2, #0xc]
	mov r5, r1
	ldr r0, [r0, #0x34]
	cmp r0, #0
	addeq sp, sp, #0x214
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, [r5]
	bl DWCi_GetFriendListIndex
	mov r4, r0
	mvn r0, #0
	cmp r4, r0
	addeq sp, sp, #0x214
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r1, [r5, #8]
	add r2, sp, #0
	mov r0, r6
	bl GpGetBuddyStatus
	ldr r0, _022E3D6C ; =ov00_02326F34
	ldr r1, [sp, #4]
	ldr r0, [r0, #0xc]
	add r2, sp, #0x108
	ldr r3, [r0, #0x38]
	ldr ip, [r0, #0x34]
	mov r0, r4
	and r1, r1, #0xff
	blx ip
	add sp, sp, #0x214
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022E3D6C: .word ov00_02326F34
	arm_func_end Dwci_GpRecvBuddyStatusCallback

	arm_func_start DWCi_GetProfileIDFromList
DWCi_GetProfileIDFromList: ; 0x022E3D70
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _022E3DB4 ; =ov00_02326F34
	mov r5, r0
	ldr r0, [r1, #0xc]
	ldr r4, [r0, #0x18]
	cmp r4, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	bl DWCi_GetUserData
	mov r1, #0xc
	mla r1, r5, r1, r4
	bl Dwc_GetGsProfileId
	cmp r0, #0
	mvnne r1, #0
	cmpne r0, r1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E3DB4: .word ov00_02326F34
	arm_func_end DWCi_GetProfileIDFromList

	arm_func_start DWCi_GetFriendListIndex
DWCi_GetFriendListIndex: ; 0x022E3DB8
	stmdb sp!, {r4, r5, r6, lr}
	ldr r4, _022E3E18 ; =ov00_02326F34
	mov r6, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	cmpne r6, #0
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, [r0, #0x14]
	mov r5, #0
	cmp r0, #0
	ble _022E3E10
_022E3DE8:
	mov r0, r5
	bl DWCi_GetProfileIDFromList
	cmp r6, r0
	moveq r0, r5
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, [r4, #0xc]
	add r5, r5, #1
	ldr r0, [r0, #0x14]
	cmp r5, r0
	blt _022E3DE8
_022E3E10:
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E3E18: .word ov00_02326F34
	arm_func_end DWCi_GetFriendListIndex

	arm_func_start Dwci_InitGpProcessCount
Dwci_InitGpProcessCount: ; 0x022E3E1C
	stmdb sp!, {r3, lr}
	ldr r0, _022E3E50 ; =ov00_02326F34
	ldr r1, [r0, #0xc]
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	str r0, [r1, #8]
	bl OS_GetTick
	ldr r2, _022E3E50 ; =ov00_02326F34
	ldr r2, [r2, #0xc]
	str r0, [r2, #0xc]
	str r1, [r2, #0x10]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E3E50: .word ov00_02326F34
	arm_func_end Dwci_InitGpProcessCount

	arm_func_start DWCi_SetGPStatus
DWCi_SetGPStatus: ; 0x022E3E54
	stmdb sp!, {r4, r5, r6, lr}
	ldr r3, _022E3F04 ; =ov00_02326F34
	mov r6, r0
	ldr r0, [r3, #0xc]
	mov r5, r1
	mov r4, r2
	cmp r0, #0
	beq _022E3E80
	bl DWCi_CheckLogin
	cmp r0, #0
	bne _022E3E88
_022E3E80:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022E3E88:
	mvn r0, #0
	cmp r6, r0
	bne _022E3EA8
	ldr r0, _022E3F04 ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #4]
	ldr r0, [r0]
	ldr r6, [r0, #0x23c]
_022E3EA8:
	cmp r5, #0
	bne _022E3EC4
	ldr r0, _022E3F04 ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #4]
	ldr r0, [r0]
	add r5, r0, #0x3b8
_022E3EC4:
	cmp r4, #0
	bne _022E3EE4
	ldr r0, _022E3F04 ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #4]
	ldr r0, [r0]
	add r0, r0, #0xb8
	add r4, r0, #0x400
_022E3EE4:
	ldr r0, _022E3F04 ; =ov00_02326F34
	mov r1, r6
	ldr r0, [r0, #0xc]
	mov r2, r5
	ldr r0, [r0, #4]
	mov r3, r4
	bl GpSetStatusA
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E3F04: .word ov00_02326F34
	arm_func_end DWCi_SetGPStatus

	arm_func_start Dwci_GetGpStatus
Dwci_GetGpStatus: ; 0x022E3F08
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x214
	ldr r1, _022E3F8C ; =ov00_02326F34
	mov r4, r0
	ldr r3, [r1, #0xc]
	ldr r2, [r3, #0x44]
	cmp r2, #0
	ldrne r1, [r3]
	cmpne r1, #1
	beq _022E3F38
	ldr r1, [r3, #0x48]
	blx r2
_022E3F38:
	ldr r0, _022E3F8C ; =ov00_02326F34
	ldr r1, [r0, #0xc]
	ldr r0, [r1, #0x34]
	cmp r0, #0
	addeq sp, sp, #0x214
	ldmeqia sp!, {r3, r4, pc}
	ldr r1, [r1, #0x18]
	mov r0, #0xc
	mla r0, r4, r0, r1
	add r1, sp, #0x108
	bl DWC_GetFriendStatus
	ldr r2, _022E3F8C ; =ov00_02326F34
	mov r1, r0
	ldr r0, [r2, #0xc]
	add r2, sp, #0x108
	ldr r3, [r0, #0x38]
	ldr ip, [r0, #0x34]
	mov r0, r4
	blx ip
	add sp, sp, #0x214
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022E3F8C: .word ov00_02326F34
	arm_func_end Dwci_GetGpStatus

	arm_func_start Dwci_ShutdownFriend
Dwci_ShutdownFriend: ; 0x022E3F90
	ldr r0, _022E3FA0 ; =ov00_02326F34
	mov r1, #0
	str r1, [r0, #0xc]
	bx lr
	.align 2, 0
_022E3FA0: .word ov00_02326F34
	arm_func_end Dwci_ShutdownFriend

	arm_func_start Dwci_GpProcess
Dwci_GpProcess: ; 0x022E3FA4
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022E4028 ; =ov00_02326F34
	mov r4, #0
	ldr r5, [r0, #0xc]
	bl OS_GetTick
	ldr r3, [r5, #0xc]
	ldr r2, [r5, #0x10]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022E402C ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, r4
	bl _ll_udiv
	cmp r1, #0
	cmpeq r0, #0x12c
	blo _022E4020
	ldr r1, [r5, #8]
	ldr r0, _022E4028 ; =ov00_02326F34
	add r1, r1, #1
	str r1, [r5, #8]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #4]
	bl gpProcess
	mov r4, r0
	bl OS_GetTick
	ldr r2, _022E4028 ; =ov00_02326F34
	ldr r2, [r2, #0xc]
	str r0, [r2, #0xc]
	str r1, [r2, #0x10]
_022E4020:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E4028: .word ov00_02326F34
_022E402C: .word 0x000082EA
	arm_func_end Dwci_GpProcess

	arm_func_start Dwci_CloseFriendProcess
Dwci_CloseFriendProcess: ; 0x022E4030
	ldr r0, _022E405C ; =ov00_02326F34
	ldr r1, [r0, #0xc]
	cmp r1, #0
	bxeq lr
	mov r2, #0
	str r2, [r1]
	ldr r1, [r0, #0xc]
	strb r2, [r1, #0x1e]
	ldr r0, [r0, #0xc]
	strb r2, [r0, #0x1f]
	bx lr
	.align 2, 0
_022E405C: .word ov00_02326F34
	arm_func_end Dwci_CloseFriendProcess

	arm_func_start Dwci_UpdateFriendReq
Dwci_UpdateFriendReq: ; 0x022E4060
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x24c
	ldr r2, _022E4328 ; =ov00_02326F34
	mov sl, r0
	ldr r2, [r2, #0xc]
	mov sb, r1
	ldrb r0, [r2, #0x1e]
	cmp r0, #0
	bne _022E41C4
	ldr r0, [r2, #4]
	add r1, sp, #0x1c
	bl GpGetNumBuddies
	bl Dwci_HandleGpError_Friend
	ldr r0, [sp, #0x1c]
	mov r1, #0
	str r1, [sp, #0x18]
	cmp r0, #0
	ble _022E41B4
_022E40A8:
	ldr r0, _022E4328 ; =ov00_02326F34
	ldr r1, [sp, #0x18]
	ldr r0, [r0, #0xc]
	add r2, sp, #0x38
	ldr r0, [r0, #4]
	bl GpGetBuddyStatus
	bl Dwci_HandleGpError_Friend
	cmp sb, #0
	mov r4, #0
	ble _022E4164
_022E40D0:
	mov r0, r4
	bl DWCi_GetProfileIDFromList
	ldr r1, [sp, #0x38]
	cmp r1, r0
	bne _022E4158
	mov r0, #0xc
	mul r5, r4, r0
	add r0, sl, r5
	bl DWCi_IsBuddyFriendData__wrap
	cmp r0, #0
	bne _022E4164
	ldr r1, [sp, #0x38]
	add r0, sl, r5
	bl DWC_SetGsProfileId
	add r0, sl, r5
	bl DWCi_SetBuddyFriendData
	ldr r0, _022E4328 ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r5
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _022E4144
	ldr r0, _022E4328 ; =ov00_02326F34
	mov r1, #1
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r5
	bl Dwci_SetExpIsBuddyFriendFlag
_022E4144:
	ldr r0, _022E4328 ; =ov00_02326F34
	mov r1, #1
	ldr r0, [r0, #0xc]
	strb r1, [r0, #0x1d]
	b _022E4164
_022E4158:
	add r4, r4, #1
	cmp r4, sb
	blt _022E40D0
_022E4164:
	cmp r4, sb
	bne _022E419C
	ldr r0, _022E4328 ; =ov00_02326F34
	ldr r1, [sp, #0x38]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #4]
	bl GpDeleteBuddy
	bl Dwci_HandleGpError_Friend
	ldr r1, [sp, #0x1c]
	ldr r0, [sp, #0x18]
	sub r1, r1, #1
	sub r0, r0, #1
	str r1, [sp, #0x1c]
	str r0, [sp, #0x18]
_022E419C:
	ldr r1, [sp, #0x18]
	ldr r0, [sp, #0x1c]
	add r1, r1, #1
	str r1, [sp, #0x18]
	cmp r1, r0
	blt _022E40A8
_022E41B4:
	ldr r0, _022E4328 ; =ov00_02326F34
	mov r1, #1
	ldr r0, [r0, #0xc]
	strb r1, [r0, #0x1e]
_022E41C4:
	ldr r7, _022E4328 ; =ov00_02326F34
	ldr r0, [r7, #0xc]
	ldrb r1, [r0, #0x1c]
	cmp r1, sb
	addge sp, sp, #0x24c
	ldmgeia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov fp, #0xc
	mvn r5, #0
	mov r4, fp
	mov r6, fp
_022E41EC:
	mla r0, r1, r6, sl
	bl Dwci_IsBuddyMsgAlreadySent
	cmp r0, #0
	bne _022E4300
	ldr r0, [r7, #0xc]
	ldrb r0, [r0, #0x1c]
	bl DWCi_GetProfileIDFromList
	movs r8, r0
	beq _022E4270
	ldr r1, [r7, #0xc]
	mov r0, sl
	ldrb r1, [r1, #0x1c]
	mov r2, r8
	bl Dwci_RefreshFriendListForth
	cmp r0, #0
	bne _022E4300
	ldr r0, [r7, #0xc]
	mov r1, r8
	ldr r0, [r0, #4]
	add r2, sp, #0x18
	bl GpGetBuddyIndex
	bl Dwci_HandleGpError_Friend
	ldr r0, [sp, #0x18]
	cmp r0, r5
	bne _022E4300
	mov r0, r8
	bl Dwci_GpSendBuddyRequest
	ldr r0, [r7, #0xc]
	mov r1, #1
	ldrb r2, [r0, #0x1c]
	mla r0, r2, r4, sl
	bl Dwci_SetSentBuddyReqFlag
	b _022E4300
_022E4270:
	bl DWCi_GetUserData
	ldr r1, [r7, #0xc]
	ldrb r2, [r1, #0x1c]
	mla r1, r2, fp, sl
	bl Dwc_GetGsProfileId
	cmp r0, r5
	bne _022E4300
	bl DWCi_GetUserData
	ldr r2, _022E4328 ; =ov00_02326F34
	mov r1, #0xc
	ldr r3, [r2, #0xc]
	add r2, sp, #0x20
	ldrb r3, [r3, #0x1c]
	mla r1, r3, r1, sl
	bl DWC_LoginIdToUserName
	ldr r0, _022E4328 ; =ov00_02326F34
	mov r1, #0
	ldr r4, [r0, #0xc]
	add r2, sp, #0x20
	stmia sp, {r1, r2}
	str r1, [sp, #8]
	ldr r0, _022E432C ; =Dwci_GpProfileSearchCallback
	str r1, [sp, #0xc]
	str r0, [sp, #0x10]
	ldrb r0, [r4, #0x1c]
	mov r2, r1
	mov r3, r1
	str r0, [sp, #0x14]
	ldr r0, [r4, #4]
	bl GpProfileSearchA
	ldr r0, _022E4328 ; =ov00_02326F34
	mov r1, #2
	ldr r0, [r0, #0xc]
	add sp, sp, #0x24c
	strb r1, [r0, #0x1e]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022E4300:
	ldr r1, [r7, #0xc]
	ldrb r0, [r1, #0x1c]
	add r0, r0, #1
	strb r0, [r1, #0x1c]
	ldr r0, [r7, #0xc]
	ldrb r1, [r0, #0x1c]
	cmp r1, sb
	blt _022E41EC
	add sp, sp, #0x24c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022E4328: .word ov00_02326F34
_022E432C: .word Dwci_GpProfileSearchCallback
	arm_func_end Dwci_UpdateFriendReq

	arm_func_start Dwci_EndUpdateServers
Dwci_EndUpdateServers: ; 0x022E4330
	stmdb sp!, {r3, lr}
	ldr r1, _022E4364 ; =ov00_02326F34
	mov r0, #0
	ldr r3, [r1, #0xc]
	ldrb r1, [r3, #0x1d]
	ldr r2, [r3, #0x30]
	ldr r3, [r3, #0x2c]
	blx r3
	ldr r0, _022E4364 ; =ov00_02326F34
	mov r1, #2
	ldr r0, [r0, #0xc]
	str r1, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E4364: .word ov00_02326F34
	arm_func_end Dwci_EndUpdateServers

	arm_func_start Dwci_DeleteFriendFromList
Dwci_DeleteFriendFromList: ; 0x022E4368
	stmdb sp!, {r3, r4, r5, lr}
	ldr r3, _022E43BC ; =ov00_02326F34
	mov r5, r1
	ldr r1, [r3, #0xc]
	mov r4, r2
	cmp r1, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r2, #0xc
	mla r0, r5, r2, r0
	mov r1, #0
	bl MI_CpuFill8
	ldr r0, _022E43BC ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r3, [r0, #0x3c]
	cmp r3, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r2, [r0, #0x40]
	mov r0, r5
	mov r1, r4
	blx r3
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E43BC: .word ov00_02326F34
	arm_func_end Dwci_DeleteFriendFromList

	arm_func_start Dwci_RefreshFriendListForth
Dwci_RefreshFriendListForth: ; 0x022E43C0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r1
	mov r1, #0xc
	mul r4, r7, r1
	mov r8, r0
	add r0, r8, r4
	mov r6, r2
	bl DWC_GetFriendDataType
	cmp r0, #1
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r7, #0
	mov r5, #0
	ble _022E4478
_022E43F8:
	mov r0, r5
	bl DWCi_GetProfileIDFromList
	cmp r0, #0
	beq _022E446C
	cmp r0, r6
	bne _022E446C
	add r0, r8, r4
	bl DWCi_IsBuddyFriendData__wrap
	cmp r0, #0
	beq _022E4448
	mov r0, #0xc
	mla r0, r5, r0, r8
	bl DWCi_IsBuddyFriendData__wrap
	cmp r0, #0
	bne _022E4448
	mov r0, r8
	mov r1, r5
	mov r2, r7
	bl Dwci_DeleteFriendFromList
	b _022E4458
_022E4448:
	mov r0, r8
	mov r1, r7
	mov r2, r5
	bl Dwci_DeleteFriendFromList
_022E4458:
	ldr r1, _022E4480 ; =ov00_02326F34
	mov r0, #1
	ldr r1, [r1, #0xc]
	strb r0, [r1, #0x1d]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022E446C:
	add r5, r5, #1
	cmp r5, r7
	blt _022E43F8
_022E4478:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022E4480: .word ov00_02326F34
	arm_func_end Dwci_RefreshFriendListForth

	arm_func_start Dwci_RefreshFriendListAll
Dwci_RefreshFriendListAll: ; 0x022E4484
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x10
	mov fp, r1
	str r0, [sp]
	mvn r0, #0
	str r2, [sp, #4]
	cmp fp, #0
	str r0, [sp, #0xc]
	mov r6, #0
	ble _022E45C0
	ldr r0, [sp]
	mov sb, r6
	str r0, [sp, #8]
	mov r8, r0
_022E44BC:
	mov r0, r6
	bl DWCi_GetProfileIDFromList
	movs r5, r0
	beq _022E45A0
	ldr r0, [sp, #4]
	add r7, r6, #1
	cmp r5, r0
	streq r6, [sp, #0xc]
	cmp r7, fp
	bge _022E45A0
	ldr r0, [sp]
	mov r1, #0xc
	mla sl, r7, r1, r0
	ldr r4, _022E45CC ; =ov00_02326F34
_022E44F4:
	mov r0, r7
	bl DWCi_GetProfileIDFromList
	cmp r5, r0
	bne _022E4590
	ldr r0, [sp, #8]
	bl DWC_GetFriendDataType
	cmp r0, #2
	bne _022E4530
	mov r0, sl
	bl DWC_GetFriendDataType
	cmp r0, #3
	bne _022E4530
	mov r0, r8
	mov r1, r5
	bl DWC_SetGsProfileId
_022E4530:
	mov r0, sl
	bl DWCi_IsBuddyFriendData__wrap
	cmp r0, #0
	beq _022E4574
	mov r0, r8
	bl DWCi_SetBuddyFriendData
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _022E4574
	ldr r0, [r4, #0xc]
	mov r1, #1
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl Dwci_SetExpIsBuddyFriendFlag
_022E4574:
	ldr r0, [sp]
	mov r1, r7
	mov r2, r6
	bl Dwci_DeleteFriendFromList
	ldr r1, [r4, #0xc]
	mov r0, #1
	strb r0, [r1, #0x1d]
_022E4590:
	add sl, sl, #0xc
	add r7, r7, #1
	cmp r7, fp
	blt _022E44F4
_022E45A0:
	ldr r0, [sp, #8]
	add r6, r6, #1
	add r0, r0, #0xc
	cmp r6, fp
	str r0, [sp, #8]
	add r8, r8, #0xc
	add sb, sb, #0xc
	blt _022E44BC
_022E45C0:
	ldr r0, [sp, #0xc]
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022E45CC: .word ov00_02326F34
	arm_func_end Dwci_RefreshFriendListAll

	arm_func_start Dwci_GpSendBuddyRequest
Dwci_GpSendBuddyRequest: ; 0x022E45D0
	stmdb sp!, {r4, lr}
	ldr r2, _022E45FC ; =ov00_02326F34
	mov r1, r0
	ldr r0, [r2, #0xc]
	ldr r2, _022E4600 ; =ov00_0231A1AC
	ldr r0, [r0, #4]
	bl GpSendBuddyRequestA
	mov r4, r0
	bl Dwci_HandleGpError_Friend
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E45FC: .word ov00_02326F34
_022E4600: .word ov00_0231A1AC
	arm_func_end Dwci_GpSendBuddyRequest

	arm_func_start Dwci_GetFriendBuddyStatus
Dwci_GetFriendBuddyStatus: ; 0x022E4604
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _022E46BC ; =ov00_02326F34
	mov r3, #0
	ldr r2, [r2, #0xc]
	mov r5, r0
	mov r4, r1
	str r3, [sp]
	cmp r2, #0
	beq _022E4634
	bl DWCi_CheckLogin
	cmp r0, #0
	bne _022E463C
_022E4634:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022E463C:
	bl DWCi_GetUserData
	mov r1, r5
	bl Dwc_GetGsProfileId
	mov r5, r0
	cmp r5, #0
	ble _022E4678
	ldr r0, _022E46BC ; =ov00_02326F34
	add r2, sp, #0
	ldr r0, [r0, #0xc]
	mov r1, r5
	ldr r0, [r0, #4]
	bl GpGetBuddyIndex
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
_022E4678:
	cmp r5, #0
	ble _022E4690
	ldr r1, [sp]
	mvn r0, #0
	cmp r1, r0
	bne _022E4698
_022E4690:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022E4698:
	ldr r0, _022E46BC ; =ov00_02326F34
	mov r2, r4
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #4]
	bl GpGetBuddyStatus
	cmp r0, #0
	movne r0, #0
	moveq r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E46BC: .word ov00_02326F34
	arm_func_end Dwci_GetFriendBuddyStatus

	arm_func_start Dwci_HandleGpError_Friend
Dwci_HandleGpError_Friend: ; 0x022E46C0
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r4, #4
	addls pc, pc, r4, lsl #2
	b _022E471C
_022E46DC: ; jump table
	b _022E471C ; case 0
	b _022E46F0 ; case 1
	b _022E46FC ; case 2
	b _022E4708 ; case 3
	b _022E4714 ; case 4
_022E46F0:
	mov r0, #9
	sub r2, r0, #0xa
	b _022E471C
_022E46FC:
	mov r0, #9
	sub r2, r0, #0xb
	b _022E471C
_022E4708:
	mov r0, #6
	sub r2, r0, #0x10
	b _022E471C
_022E4714:
	mov r0, #6
	sub r2, r0, #0x1a
_022E471C:
	ldr r1, _022E4730 ; =0xFFFEEAA8
	add r1, r2, r1
	bl DWCi_StopFriendProcess
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E4730: .word 0xFFFEEAA8
	arm_func_end Dwci_HandleGpError_Friend

	arm_func_start Dwci_GpProfileSearchCallback
Dwci_GpProfileSearchCallback: ; 0x022E4734
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sb, r1
	ldr r1, [sb]
	mov sl, r0
	mov r8, r2
	cmp r1, #0
	bne _022E496C
	ldr r0, [sb, #4]
	cmp r0, #0
	beq _022E496C
	mov r0, #0xc
	ldr r1, _022E49D4 ; =ov00_02326F34
	mul r6, r8, r0
	ldr r0, [r1, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r6
	bl DWC_GetFriendDataType
	cmp r0, #0
	beq _022E496C
	ldr r7, _022E49D4 ; =ov00_02326F34
	ldr r0, [r7, #0xc]
	ldr r0, [r0]
	cmp r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sb, #4]
	mov r4, #0
	cmp r0, #0
	ble _022E4808
	mov r5, r4
_022E47A8:
	ldr r0, [r7, #0xc]
	ldr r1, [sb, #0xc]
	ldr r0, [r0, #0x18]
	ldr r2, [r1, r5]
	mov r1, r8
	bl Dwci_RefreshFriendListForth
	cmp r0, #0
	beq _022E47F4
	ldr r0, _022E49D4 ; =ov00_02326F34
	mov r2, #1
	ldr r4, [r0, #0xc]
	add r1, r2, #0x600
	ldrb r3, [r4, #0x1c]
	add r3, r3, #1
	strb r3, [r4, #0x1c]
	ldr r0, [r0, #0xc]
	strb r2, [r0, #0x1e]
	str r1, [sb, #8]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022E47F4:
	ldr r0, [sb, #4]
	add r4, r4, #1
	cmp r4, r0
	add r5, r5, #0xac
	blt _022E47A8
_022E4808:
	cmp r0, #0
	mov r7, #0
	ble _022E493C
	ldr fp, _022E49D4 ; =ov00_02326F34
	mov r5, r7
	mvn r4, #0
_022E4820:
	ldr r1, [sb, #0xc]
	mov r0, sl
	ldr r1, [r1, r5]
	add r2, sp, #0
	bl GpGetBuddyIndex
	bl Dwci_HandleGpError_Friend
	ldr r0, [sp]
	cmp r0, r4
	bne _022E4868
	ldr r0, [sb, #0xc]
	ldr r0, [r0, r5]
	bl Dwci_GpSendBuddyRequest
	ldr r0, [fp, #0xc]
	mov r1, #1
	ldr r0, [r0, #0x18]
	add r0, r0, r6
	bl Dwci_SetSentBuddyReqFlag
	b _022E4928
_022E4868:
	mov r0, #0xc
	ldr r1, _022E49D4 ; =ov00_02326F34
	mul r4, r8, r0
	ldr r1, [r1, #0xc]
	ldr r0, [sb, #0xc]
	ldr r2, [r1, #0x18]
	ldr r1, [r0]
	add r0, r2, r4
	bl DWC_SetGsProfileId
	ldr r0, _022E49D4 ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r4
	bl DWCi_SetBuddyFriendData
	ldr r0, _022E49D4 ; =ov00_02326F34
	mov r1, #1
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r4
	bl Dwci_SetReverseBuddyFlag
	ldr r0, _022E49D4 ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r4
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _022E48EC
	ldr r0, _022E49D4 ; =ov00_02326F34
	mov r1, #1
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r6
	bl Dwci_SetExpIsBuddyFriendFlag
_022E48EC:
	mov r0, r8
	bl Dwci_GetGpStatus
	ldr r0, _022E49D4 ; =ov00_02326F34
	mov r3, #1
	ldr r4, [r0, #0xc]
	add r1, r3, #0x600
	ldrb r2, [r4, #0x1c]
	add r2, r2, #1
	strb r2, [r4, #0x1c]
	ldr r2, [r0, #0xc]
	strb r3, [r2, #0x1e]
	str r1, [sb, #8]
	ldr r0, [r0, #0xc]
	strb r3, [r0, #0x1d]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022E4928:
	ldr r0, [sb, #4]
	add r7, r7, #1
	cmp r7, r0
	add r5, r5, #0xac
	blt _022E4820
_022E493C:
	ldr r0, [sb, #8]
	cmp r0, #0x600
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, _022E49D4 ; =ov00_02326F34
	mov r1, #1
	ldr r3, [r0, #0xc]
	ldrb r2, [r3, #0x1c]
	add r2, r2, #1
	strb r2, [r3, #0x1c]
	ldr r0, [r0, #0xc]
	strb r1, [r0, #0x1e]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022E496C:
	ldr r0, [sb]
	cmp r0, #0
	beq _022E4984
	bl Dwci_HandleGpError_Friend
	cmp r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022E4984:
	ldr r0, _022E49D4 ; =ov00_02326F34
	ldr r1, [r0, #0xc]
	ldr r0, [r1]
	cmp r0, #1
	beq _022E49B0
	ldr r1, [r1, #0x18]
	mov r0, #0xc
	mla r0, r8, r0, r1
	bl DWC_GetFriendDataType
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022E49B0:
	ldr r0, _022E49D4 ; =ov00_02326F34
	mov r1, #1
	ldr r3, [r0, #0xc]
	ldrb r2, [r3, #0x1c]
	add r2, r2, #1
	strb r2, [r3, #0x1c]
	ldr r0, [r0, #0xc]
	strb r1, [r0, #0x1e]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022E49D4: .word ov00_02326F34
	arm_func_end Dwci_GpProfileSearchCallback

	arm_func_start Dwci_GpGetInfoCallback_RecvBuddyRequest
Dwci_GpGetInfoCallback_RecvBuddyRequest: ; 0x022E49D8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x28
	mov sb, r1
	ldr r1, [sb]
	mov sl, r0
	cmp r1, #0
	mov r6, #0
	addne sp, sp, #0x28
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r4, _022E4C00 ; =ov00_02326F34
	mov r5, r6
	ldr r1, [r4, #0xc]
	ldr r0, [r1, #0x14]
	cmp r0, #0
	ble _022E4BD4
	mov r7, r6
	add fp, sp, #0x11
_022E4A1C:
	ldr r0, [r1, #0x18]
	add r0, r0, r7
	bl DWC_GetFriendDataType
	cmp r0, #1
	bne _022E4AC4
	bl DWCi_GetUserData
	ldr r1, [r4, #0xc]
	mov r2, fp
	ldr r1, [r1, #0x18]
	add r1, r1, r7
	bl DWC_LoginIdToUserName
	mov r0, fp
	add r1, sb, #0x8e
	bl strcmp
	cmp r0, #0
	bne _022E4BBC
	ldr r1, [sb, #4]
	mov r0, sl
	bl GpAuthBuddyRequest
	ldr r0, [r4, #0xc]
	ldr r1, [sb, #4]
	ldr r0, [r0, #0x18]
	add r0, r0, r7
	bl DWC_SetGsProfileId
	ldr r0, [r4, #0xc]
	mov r1, #1
	ldr r0, [r0, #0x18]
	add r0, r0, r7
	bl Dwci_SetReverseBuddyFlag
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r7
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _022E4ABC
	ldr r0, [r4, #0xc]
	mov r1, #1
	ldr r0, [r0, #0x18]
	add r0, r0, r7
	bl Dwci_SetExpIsBuddyFriendFlag
_022E4ABC:
	mov r6, #1
	b _022E4BBC
_022E4AC4:
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r7
	bl DWC_GetFriendDataType
	cmp r0, #3
	beq _022E4AF4
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r7
	bl DWC_GetFriendDataType
	cmp r0, #2
	bne _022E4BBC
_022E4AF4:
	bl DWCi_GetUserData
	ldr r1, [r0, #0x24]
	add r0, sp, #0xc
	mov r2, r1, lsr #0x10
	and r2, r2, #0xff
	str r2, [sp]
	mov r2, r1, lsr #8
	and r2, r2, #0xff
	str r2, [sp, #4]
	and r2, r1, #0xff
	str r2, [sp, #8]
	mov r1, r1, lsr #0x18
	and r3, r1, #0xff
	ldr r2, _022E4C04 ; =ov00_0231A1B0
	mov r1, #5
	bl OS_SNPrintf
	ldr r8, [sb, #4]
	bl DWCi_GetUserData
	ldr r1, [r4, #0xc]
	ldr r1, [r1, #0x18]
	add r1, r1, r7
	bl Dwc_GetGsProfileId
	cmp r8, r0
	bne _022E4BBC
	add r0, sp, #0xc
	add r1, sb, #0x97
	mov r2, #4
	bl memcmp
	cmp r0, #0
	bne _022E4BBC
	mov r1, r8
	mov r0, sl
	bl GpAuthBuddyRequest
	ldr r0, [r4, #0xc]
	mov r1, #1
	ldr r0, [r0, #0x18]
	add r0, r0, r7
	bl Dwci_SetReverseBuddyFlag
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r7
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _022E4BB8
	ldr r0, [r4, #0xc]
	mov r1, #1
	ldr r0, [r0, #0x18]
	add r0, r0, r7
	bl Dwci_SetExpIsBuddyFriendFlag
_022E4BB8:
	mov r6, #1
_022E4BBC:
	add r7, r7, #0xc
	add r5, r5, #1
	ldr r1, [r4, #0xc]
	ldr r0, [r1, #0x14]
	cmp r5, r0
	blt _022E4A1C
_022E4BD4:
	cmp r6, #0
	beq _022E4BEC
	ldr r0, [sb, #4]
	bl Dwci_GpSendBuddyRequest
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022E4BEC:
	ldr r1, [sb, #4]
	mov r0, sl
	bl GpDenyBuddyRequest
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022E4C00: .word ov00_02326F34
_022E4C04: .word ov00_0231A1B0
	arm_func_end Dwci_GpGetInfoCallback_RecvBuddyRequest

	arm_func_start Dwci_GpGetInfoCallback_RecvAuthMessage
Dwci_GpGetInfoCallback_RecvAuthMessage: ; 0x022E4C08
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	mov sl, r1
	ldr r0, [sl]
	mov r7, #0
	cmp r0, #0
	mov r8, r7
	addne sp, sp, #0x18
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r4, _022E4E58 ; =ov00_02326F34
	mov r6, r7
	ldr r0, [r4, #0xc]
	ldr r1, [r0, #0x14]
	cmp r1, #0
	ble _022E4DC0
	mov sb, r7
	mov fp, #1
	add r5, sp, #0
_022E4C50:
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl DWC_GetFriendDataType
	cmp r0, #1
	bne _022E4CE8
	bl DWCi_GetUserData
	ldr r1, [r4, #0xc]
	mov r2, r5
	ldr r1, [r1, #0x18]
	add r1, r1, sb
	bl DWC_LoginIdToUserName
	mov r0, r5
	add r1, sl, #0x8e
	bl strcmp
	cmp r0, #0
	bne _022E4DA8
	ldr r0, [r4, #0xc]
	ldr r1, [sl, #4]
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl DWC_SetGsProfileId
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl DWCi_SetBuddyFriendData
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _022E4CE0
	ldr r0, [r4, #0xc]
	mov r1, fp
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl Dwci_SetExpIsBuddyFriendFlag
_022E4CE0:
	mov r7, #1
	b _022E4DA8
_022E4CE8:
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl DWC_GetFriendDataType
	cmp r0, #3
	beq _022E4D18
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl DWC_GetFriendDataType
	cmp r0, #2
	bne _022E4DA8
_022E4D18:
	bl DWCi_GetUserData
	ldr r1, [r4, #0xc]
	ldr r1, [r1, #0x18]
	add r1, r1, sb
	bl Dwc_GetGsProfileId
	ldr r1, [sl, #4]
	cmp r1, r0
	bne _022E4DA8
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl DWCi_IsBuddyFriendData__wrap
	cmp r0, #1
	moveq r8, #1
	beq _022E4DA8
	ldr r0, [r4, #0xc]
	ldr r1, [sl, #4]
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl DWC_SetGsProfileId
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl DWCi_SetBuddyFriendData
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _022E4DA4
	ldr r0, [r4, #0xc]
	mov r1, #1
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl Dwci_SetExpIsBuddyFriendFlag
_022E4DA4:
	mov r7, #1
_022E4DA8:
	ldr r0, [r4, #0xc]
	add r6, r6, #1
	add sb, sb, #0xc
	ldr r1, [r0, #0x14]
	cmp r6, r1
	blt _022E4C50
_022E4DC0:
	cmp r7, #0
	addeq sp, sp, #0x18
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r0, #0x18]
	ldr r2, [sl, #4]
	bl Dwci_RefreshFriendListAll
	mov r4, r0
	cmp r8, #0
	bne _022E4E40
	mov r0, #0xc
	ldr r1, _022E4E58 ; =ov00_02326F34
	mul r5, r4, r0
	ldr r0, [r1, #0xc]
	mov r1, #1
	ldr r0, [r0, #0x18]
	add r0, r0, r5
	bl Dwci_SetReverseBuddyFlag
	ldr r0, _022E4E58 ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r5
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _022E4E38
	ldr r0, _022E4E58 ; =ov00_02326F34
	mov r1, #1
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r5
	bl Dwci_SetExpIsBuddyFriendFlag
_022E4E38:
	mov r0, r4
	bl Dwci_GetGpStatus
_022E4E40:
	ldr r0, _022E4E58 ; =ov00_02326F34
	mov r1, #1
	ldr r0, [r0, #0xc]
	strb r1, [r0, #0x1d]
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022E4E58: .word ov00_02326F34
	arm_func_end Dwci_GpGetInfoCallback_RecvAuthMessage

	arm_func_start Dwci_GetPersCallbackLevel
Dwci_GetPersCallbackLevel: ; 0x022E4E5C
	ldr r0, _022E4E6C ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x20]
	bx lr
	.align 2, 0
_022E4E6C: .word ov00_02326F34
	arm_func_end Dwci_GetPersCallbackLevel

	arm_func_start Dwci_BeginCloseStatsConnection
Dwci_BeginCloseStatsConnection: ; 0x022E4E70
	ldr r0, _022E4E80 ; =ov00_02326F34
	mov r1, #1
	str r1, [r0, #0x10]
	bx lr
	.align 2, 0
_022E4E80: .word ov00_02326F34
	arm_func_end Dwci_BeginCloseStatsConnection

	arm_func_start Dwci_EndCloseStatsConnection
Dwci_EndCloseStatsConnection: ; 0x022E4E84
	ldr r0, _022E4E94 ; =ov00_02326F34
	mov r1, #0
	str r1, [r0, #0x10]
	bx lr
	.align 2, 0
_022E4E94: .word ov00_02326F34
	arm_func_end Dwci_EndCloseStatsConnection

	arm_func_start Dwci_GetReverseBuddiesCallback
Dwci_GetReverseBuddiesCallback: ; 0x022E4E98
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r0, _022E507C ; =ov00_02326F34
	mov r8, r1
	ldr r0, [r0, #0xc]
	ldr r1, [r0, #0x5c]
	cmp r1, #0
	beq _022E4ED0
	mov r0, #4
	mov r2, #0
	bl DWC_Free
	ldr r0, _022E507C ; =ov00_02326F34
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0x5c]
_022E4ED0:
	ldr r0, [r8]
	cmp r0, #0
	beq _022E4EE4
	bl Dwci_EndUpdateServers
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022E4EE4:
	ldr r0, _022E507C ; =ov00_02326F34
	mov r4, #0
	ldr r1, [r0, #0xc]
	ldr r0, [r1, #0x14]
	cmp r0, #0
	ble _022E5074
	mov r6, r4
_022E4F00:
	ldr r0, [r1, #0x18]
	add r0, r0, r6
	bl DWC_GetFriendDataType
	cmp r0, #3
	bne _022E5058
	ldr r0, [r8, #4]
	mov r5, #0
	cmp r0, #0
	ble _022E4FD8
	ldr sb, _022E507C ; =ov00_02326F34
	mov r7, r5
_022E4F2C:
	bl DWCi_GetUserData
	ldr r1, [sb, #0xc]
	ldr r1, [r1, #0x18]
	add r1, r1, r6
	bl Dwc_GetGsProfileId
	ldr r1, [r8, #8]
	ldr r1, [r1, r7]
	cmp r1, r0
	bne _022E4FC4
	ldr r0, _022E507C ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r6
	bl Dwci_IsReverseBuddyFriendData
	cmp r0, #0
	bne _022E4FD8
	ldr r0, _022E507C ; =ov00_02326F34
	mov r1, #1
	ldr r2, [r0, #0xc]
	strb r1, [r2, #0x1d]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r6
	bl Dwci_SetReverseBuddyFlag
	ldr r0, _022E507C ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r6
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _022E4FD8
	ldr r0, _022E507C ; =ov00_02326F34
	mov r1, #1
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r6
	bl Dwci_SetExpIsBuddyFriendFlag
	b _022E4FD8
_022E4FC4:
	ldr r0, [r8, #4]
	add r5, r5, #1
	cmp r5, r0
	add r7, r7, #0x1c
	blt _022E4F2C
_022E4FD8:
	ldr r0, [r8, #4]
	cmp r5, r0
	bne _022E5024
	ldr r0, _022E507C ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r6
	bl Dwci_IsReverseBuddyFriendData
	cmp r0, #1
	bne _022E5024
	ldr r0, _022E507C ; =ov00_02326F34
	mov r3, #1
	ldr r2, [r0, #0xc]
	mov r1, #0
	strb r3, [r2, #0x1d]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r6
	bl Dwci_SetReverseBuddyFlag
_022E5024:
	ldr r0, _022E507C ; =ov00_02326F34
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r6
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _022E5058
	ldr r0, _022E507C ; =ov00_02326F34
	mov r1, #1
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, r6
	bl Dwci_SetExpIsBuddyFriendFlag
_022E5058:
	ldr r0, _022E507C ; =ov00_02326F34
	add r4, r4, #1
	ldr r1, [r0, #0xc]
	add r6, r6, #0xc
	ldr r0, [r1, #0x14]
	cmp r4, r0
	blt _022E4F00
_022E5074:
	bl Dwci_EndUpdateServers
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022E507C: .word ov00_02326F34
	arm_func_end Dwci_GetReverseBuddiesCallback

