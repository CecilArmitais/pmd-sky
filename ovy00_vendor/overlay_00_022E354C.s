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
	bl Dwci_StopFriendProcess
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

	arm_func_start Dwci_StopFriendProcess
Dwci_StopFriendProcess: ; 0x022E3BE8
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
	arm_func_end Dwci_StopFriendProcess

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
	bl GpGetInfo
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
	bl GpGetInfo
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
	bl Dwci_GetFriendListIndex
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

	arm_func_start Dwci_GetProfileIdFromList
Dwci_GetProfileIdFromList: ; 0x022E3D70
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
	arm_func_end Dwci_GetProfileIdFromList

	arm_func_start Dwci_GetFriendListIndex
Dwci_GetFriendListIndex: ; 0x022E3DB8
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
	bl Dwci_GetProfileIdFromList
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
	arm_func_end Dwci_GetFriendListIndex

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

	arm_func_start Dwci_SetGpStatus
Dwci_SetGpStatus: ; 0x022E3E54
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
	arm_func_end Dwci_SetGpStatus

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
	bl Dwci_GetProfileIdFromList
	ldr r1, [sp, #0x38]
	cmp r1, r0
	bne _022E4158
	mov r0, #0xc
	mul r5, r4, r0
	add r0, sl, r5
	bl DWC_IsBuddyFriendData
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
	bl Dwc_IsBuddyFriendData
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
	bl Dwci_GetProfileIdFromList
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
	bl Dwci_GetProfileIdFromList
	cmp r0, #0
	beq _022E446C
	cmp r0, r6
	bne _022E446C
	add r0, r8, r4
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _022E4448
	mov r0, #0xc
	mla r0, r5, r0, r8
	bl DWC_IsBuddyFriendData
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
	bl Dwci_GetProfileIdFromList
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
	bl Dwci_GetProfileIdFromList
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
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	beq _022E4574
	mov r0, r8
	bl DWCi_SetBuddyFriendData
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x18]
	add r0, r0, sb
	bl Dwc_IsBuddyFriendData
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
	bl Dwci_StopFriendProcess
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
	bl Dwc_IsBuddyFriendData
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
	bl Dwc_IsBuddyFriendData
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
	bl Dwc_IsBuddyFriendData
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
	bl Dwc_IsBuddyFriendData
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
	bl DWC_IsBuddyFriendData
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
	bl Dwc_IsBuddyFriendData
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
	bl Dwc_IsBuddyFriendData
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
	bl Dwc_IsBuddyFriendData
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
	bl Dwc_IsBuddyFriendData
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

	arm_func_start DWCi_NNFreeNegotiateList
DWCi_NNFreeNegotiateList: ; 0x022E5080
	stmdb sp!, {r3, lr}
	ldr r0, _022E50A4 ; =ov00_02326F48
	ldr r1, [r0, #0x10]
	cmp r1, #0
	movne r1, #1
	strne r1, [r0, #0xc]
	ldmneia sp!, {r3, pc}
	bl NnFreeNegotiateList
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E50A4: .word ov00_02326F48
	arm_func_end DWCi_NNFreeNegotiateList

	arm_func_start DWCi_MatchInit
DWCi_MatchInit: ; 0x022E50A8
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	mov r5, r2
	mov r4, r3
	bl DWCi_SetMatchCnt
	bl DWCi_GetMatchCnt
	str r6, [r0]
	bl DWCi_GetMatchCnt
	str r5, [r0, #4]
	bl DWCi_GetMatchCnt
	str r4, [r0, #8]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x10]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1c]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strh r1, [r0, #0x1a]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0xe4]
	mov r0, r1
	bl DWCi_SetMatchStatus
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0xf]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x19]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1af]
	bl DWCi_GetMatchCnt
	mov r1, #0
	add r0, r0, #0x100
	strh r1, [r0, #0xb6]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1dc]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x200]
	bl DWCi_GetMatchCnt
	ldr r1, [sp, #0x10]
	str r1, [r0, #0x2f4]
	bl DWCi_GetMatchCnt
	ldr r1, [sp, #0x14]
	str r1, [r0, #0x2f8]
	bl DWCi_GetMatchCnt
	ldr r1, [sp, #0x18]
	str r1, [r0, #0x2fc]
	bl DWCi_GetMatchCnt
	ldr r1, [sp, #0x1c]
	str r1, [r0, #0x300]
	bl DWCi_GetMatchCnt
	add r0, r0, #0x304
	mov r1, #0
	mov r2, #0x40
	bl MI_CpuFill8
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x344]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x464]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x468]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x474]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x478]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x47c]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x480]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x174]
	str r1, [r0, #0x178]
	bl DWCi_ClearGameMatchKeys
	ldr r1, _022E5220 ; =ov00_02326F48
	mov r0, #0
	strb r0, [r1, #0x1c]
	strb r0, [r1, #0x1d]
	strh r0, [r1, #0x1e]
	bl Dwci_ResetMatchParam
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E5220: .word ov00_02326F48
	arm_func_end DWCi_MatchInit

	arm_func_start DWCi_QR2Startup
DWCi_QR2Startup: ; 0x022E5224
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x28
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	bl DWCi_GetMatchCnt
	str r4, [r0, #0x200]
	ldr r4, _022E539C ; =DWCi_QR2ServerKeyCallback
	ldr fp, _022E53A0 ; =DWCi_QR2PlayerKeyCallback
	mov sl, #0
	mov r5, #1
_022E5260:
	bl DWCi_GetMatchCnt
	mov sb, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2GetSocketSOCKET
	mov r8, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2GetLocalPort
	mov r7, r0
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldr r3, [r0, #0x2f8]
	mov r1, r8
	stmia sp, {r3, r5}
	str r5, [sp, #8]
	str r4, [sp, #0xc]
	ldr r3, _022E53A4 ; =DWCi_QR2TeamKeyCallback
	str fp, [sp, #0x10]
	str r3, [sp, #0x14]
	ldr r3, _022E53A8 ; =DWCi_QR2KeyListCallback
	mov r2, r7
	str r3, [sp, #0x18]
	ldr r3, _022E53AC ; =DWCi_QR2CountCallback
	add r0, sb, #0x10
	str r3, [sp, #0x1c]
	ldr r3, _022E53B0 ; =DWCi_QR2AddErrorCallback
	str r3, [sp, #0x20]
	mov r3, #0
	str r3, [sp, #0x24]
	ldr r3, [r6, #0x2f4]
	bl qr2_init_socketa
	movs r6, r0
	beq _022E533C
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	bl qr2_shutdown
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x10]
	cmp r6, #3
	bne _022E531C
	cmp sl, #4
	bne _022E5330
_022E531C:
	mov r0, r6
	bl DWCi_HandleQR2Error
	add sp, sp, #0x28
	mov r0, r6
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022E5330:
	add sl, sl, #1
	cmp sl, #5
	blt _022E5260
_022E533C:
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1c]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strh r1, [r0, #0x1a]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	ldr r1, _022E53B4 ; =DWCi_QR2PublicAddrCallback
	bl qr2_register_publicaddress_callback
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	ldr r1, _022E53B8 ; =DWCi_QR2NatnegCallback
	bl qr2_register_natneg_callback
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	ldr r1, _022E53BC ; =DWCi_QR2ClientMsgCallback
	bl qr2_register_clientmessage_callback
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	bl qr2_send_statechanged
	mov r0, r6
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022E539C: .word DWCi_QR2ServerKeyCallback
_022E53A0: .word DWCi_QR2PlayerKeyCallback
_022E53A4: .word DWCi_QR2TeamKeyCallback
_022E53A8: .word DWCi_QR2KeyListCallback
_022E53AC: .word DWCi_QR2CountCallback
_022E53B0: .word DWCi_QR2AddErrorCallback
_022E53B4: .word DWCi_QR2PublicAddrCallback
_022E53B8: .word DWCi_QR2NatnegCallback
_022E53BC: .word DWCi_QR2ClientMsgCallback
	arm_func_end DWCi_QR2Startup

	arm_func_start DWCi_SendStateChanged
DWCi_SendStateChanged: ; 0x022E53C0
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldmeqia sp!, {r4, pc}
	bl qr2_think
	ldr r0, [r4, #0xb4]
	cmp r0, #0
	ldmneia sp!, {r4, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	cmpne r0, #1
	beq _022E53FC
	cmp r0, #2
	beq _022E5450
	ldmia sp!, {r4, pc}
_022E53FC:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xb
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r4, pc}
_022E5410: ; jump table
	ldmia sp!, {r4, pc} ; case 0
	b _022E5440 ; case 1
	b _022E5440 ; case 2
	b _022E5440 ; case 3
	b _022E5440 ; case 4
	ldmia sp!, {r4, pc} ; case 5
	b _022E5440 ; case 6
	ldmia sp!, {r4, pc} ; case 7
	ldmia sp!, {r4, pc} ; case 8
	ldmia sp!, {r4, pc} ; case 9
	ldmia sp!, {r4, pc} ; case 10
	b _022E5440 ; case 11
_022E5440:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	bl qr2_send_statechanged
	ldmia sp!, {r4, pc}
_022E5450:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xb
	ldmneia sp!, {r4, pc}
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	bl qr2_send_statechanged
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_SendStateChanged

	arm_func_start DWCi_MatchProcess
DWCi_MatchProcess: ; 0x022E5470
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	mov r4, r0
	bl DWCi_GetMatchCnt
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_IsError
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r4, #0
	bne _022E54EC
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	cmp r0, #0
	beq _022E54C0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	bl qr2_think
_022E54C0:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2Think
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E54EC:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xd
	addls pc, pc, r0, lsl #2
	b _022E5C18
_022E5514: ; jump table
	b _022E5C18 ; case 0
	b _022E5B20 ; case 1
	b _022E56C8 ; case 2
	b _022E56C8 ; case 3
	b _022E554C ; case 4
	b _022E56C8 ; case 5
	b _022E5C18 ; case 6
	b _022E5788 ; case 7
	b _022E5C18 ; case 8
	b _022E5C18 ; case 9
	b _022E5C18 ; case 10
	b _022E590C ; case 11
	b _022E5C18 ; case 12
	b _022E5A00 ; case 13
_022E554C:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1c8]
	cmp r0, #0
	beq _022E5638
	bl OS_GetTick
	mov r6, r0
	mov r7, r1
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	mov r4, r0
	ldr r1, [r5, #0x1cc]
	ldr r0, [r5, #0x1d0]
	subs r2, r6, r1
	sbc r0, r7, r0
	mov r1, r0, lsl #6
	orr r1, r1, r2, lsr #26
	mov r0, r2, lsl #6
	ldr r2, _022E5EE0 ; =0x000082EA
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	ldr r1, [r4, #0x1c8]
	cmpeq r0, r1
	bls _022E5638
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1c8]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	bne _022E5624
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x1aa]
	add r1, r1, #1
	strb r1, [r0, #0x1aa]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1aa]
	cmp r0, #5
	bls _022E5600
	ldr r1, _022E5EE4 ; =0xFFFEC5D2
	mov r0, #6
	bl DWCi_StopMatching
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E5600:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	mov r1, #0
	bl Dwci_SendResvCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	beq _022E5638
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E5624:
	mov r0, #0
	bl DWCi_RetryReserving
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022E5638:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1bc]
	cmp r0, #0
	beq _022E5C18
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0xd]
	ldr r0, _022E5EE8 ; =0x00000BB8
	mul r0, r1, r0
	add r0, r0, #0x3b8
	add r5, r0, #0x800
	bl OS_GetTick
	mov r4, r0
	mov r6, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x1c0]
	ldr r0, [r0, #0x1c4]
	subs r2, r4, r1
	sbc r0, r6, r0
	mov r1, r0, lsl #6
	orr r1, r1, r2, lsr #26
	mov r0, r2, lsl #6
	ldr r2, _022E5EE0 ; =0x000082EA
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	cmpeq r0, r5
	blo _022E5C18
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	mov r1, #0
	bl Dwci_SendResvCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	beq _022E5C18
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E56C8:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe8]
	cmp r0, #0
	ble _022E5C18
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #3
	bne _022E5704
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0xd]
	ldr r0, _022E5EE8 ; =0x00000BB8
	mul r0, r1, r0
	add r0, r0, #0x3b8
	add r5, r0, #0x800
	b _022E5718
_022E5704:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe8]
	cmp r0, #1
	moveq r5, #0x3e8
	ldrne r5, _022E5EE8 ; =0x00000BB8
_022E5718:
	bl OS_GetTick
	mov r4, r0
	mov r6, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0xec]
	ldr r0, [r0, #0xf0]
	subs r3, r4, r1
	sbc r0, r6, r0
	mov r1, r0, lsl #6
	ldr r2, _022E5EE0 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	cmpeq r0, r5
	bls _022E5C18
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x204]
	bl DWCi_SBUpdateAsync
	bl DWCi_HandleSBError
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0xe8]
	b _022E5C18
_022E5788:
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x190]
	ldr r0, [r0, #0x18c]
	cmp r1, #0
	cmpeq r0, #0
	beq _022E5814
	bl OS_GetTick
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x18c]
	ldr r0, [r0, #0x190]
	subs r3, r4, r1
	sbc r0, r5, r0
	mov r1, r0, lsl #6
	ldr r2, _022E5EE0 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldr r2, _022E5EEC ; =0x000061A8
	cmp r1, #0
	cmpeq r0, r2
	bls _022E5C18
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x18c]
	str r1, [r0, #0x190]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	bl DWCi_CancelPreConnectedClientProcess
	cmp r0, #0
	bne _022E5C18
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E5814:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x3cc]
	cmp r0, #6
	bne _022E5C18
	bl OS_GetTick
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x45c]
	ldr r0, [r0, #0x460]
	subs r3, r4, r1
	sbc r0, r5, r0
	mov r1, r0, lsl #6
	ldr r2, _022E5EE0 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldr r2, _022E5EF0 ; =0x00001770
	cmp r1, #0
	cmpeq r0, r2
	bls _022E5C18
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x3cd]
	add r1, r1, #1
	strb r1, [r0, #0x3cd]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x3cd]
	cmp r0, #5
	bls _022E58AC
	bl DWCi_StopResendingMatchCommand
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	bl DWCi_CancelPreConnectedClientProcess
	cmp r0, #0
	bne _022E5C18
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E58AC:
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	add r1, r4, #0x3d4
	str r1, [sp]
	add r3, r5, #0x300
	ldr r1, [r0, #0x458]
	mov r0, #6
	str r1, [sp, #4]
	ldr r1, [r7, #0x454]
	ldr r2, [r6, #0x3d0]
	ldrh r3, [r3, #0xce]
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	beq _022E5C18
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E590C:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x3cc]
	cmp r0, #2
	bne _022E5C18
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022E5974
	bl OS_GetTick
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x45c]
	ldr r0, [r0, #0x460]
	subs r3, r4, r1
	sbc r0, r5, r0
	mov r1, r0, lsl #6
	ldr r2, _022E5EE0 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldr r2, _022E5EF0 ; =0x00001770
	cmp r1, #0
	cmpeq r0, r2
	bhi _022E59CC
_022E5974:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	beq _022E5C18
	bl OS_GetTick
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x45c]
	ldr r0, [r0, #0x460]
	subs r3, r4, r1
	sbc r0, r5, r0
	mov r1, r0, lsl #6
	ldr r2, _022E5EE0 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldr r2, _022E5EF4 ; =0x00004A38
	cmp r1, #0
	cmpeq r0, r2
	bls _022E5C18
_022E59CC:
	bl DWCi_StopResendingMatchCommand
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r0, #1
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #0xf4]
	bl DWCi_CancelPreConnectedServerProcess
	cmp r0, #0
	bne _022E5C18
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E5A00:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x3cc]
	cmp r0, #8
	bne _022E5C18
	bl OS_GetTick
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x45c]
	ldr r0, [r0, #0x460]
	subs r3, r4, r1
	sbc r0, r5, r0
	mov r1, r0, lsl #6
	ldr r2, _022E5EE0 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldr r2, _022E5EF8 ; =0x00007530
	cmp r1, #0
	cmpeq r0, r2
	bls _022E5C18
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x3cd]
	add r1, r1, #1
	strb r1, [r0, #0x3cd]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x3cd]
	cmp r0, #0
	beq _022E5AC0
	bl DWCi_StopResendingMatchCommand
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	bne _022E5AB8
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #0xf4]
	bl DWCi_CancelPreConnectedServerProcess
	cmp r0, #0
	bne _022E5C18
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E5AB8:
	bl DWCi_RestartFromTimeout
	b _022E5C18
_022E5AC0:
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	add r1, r4, #0x3d4
	str r1, [sp]
	add r3, r5, #0x300
	ldr r1, [r0, #0x458]
	mov r0, #8
	str r1, [sp, #4]
	ldr r1, [r7, #0x454]
	ldr r2, [r6, #0x3d0]
	ldrh r3, [r3, #0xce]
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	beq _022E5C18
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E5B20:
	bl Dwc_GetState
	cmp r0, #5
	bne _022E5C18
	bl OS_GetTick
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x1f8]
	ldr r0, [r0, #0x1fc]
	subs r3, r4, r1
	sbc r0, r5, r0
	mov r1, r0, lsl #6
	ldr r2, _022E5EE0 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldr r2, _022E5EF8 ; =0x00007530
	cmp r1, #0
	cmpeq r0, r2
	bls _022E5C18
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1ad]
	cmp r0, #5
	blo _022E5BA0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	bl DWCi_CancelPreConnectedClientProcess
	cmp r0, #0
	bne _022E5C18
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E5BA0:
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [sp]
	str r1, [sp, #4]
	ldrh r3, [r0, #0xa4]
	ldr r1, [r5, #0xf4]
	ldr r2, [r4, #0x24]
	mov r0, #0x40
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x1ad]
	add r1, r1, #1
	strb r1, [r0, #0x1ad]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	ldr r2, _022E5EFC ; =0xFF403B3A
	mvn r3, #0
	adds r0, r0, r2
	str r0, [r4, #0x1f8]
	adc r0, r1, r3
	str r0, [r4, #0x1fc]
_022E5C18:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xb
	beq _022E5C38
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #6
	bne _022E5CB0
_022E5C38:
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x188]
	ldr r0, [r0, #0x184]
	cmp r1, #0
	cmpeq r0, #0
	beq _022E5CB0
	bl OS_GetTick
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x184]
	ldr r0, [r0, #0x188]
	subs r3, r4, r1
	sbc r0, r5, r0
	mov r1, r0, lsl #6
	ldr r2, _022E5EE0 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldr r2, _022E5F00 ; =0x00002710
	cmp r1, #0
	cmpeq r0, r2
	bls _022E5CB0
	bl DWCi_GetMatchCnt
	mov r1, #0
	add r3, r0, #0x194
	mov r2, r1
	mov r0, #1
	bl Dwci_NnCompletedCallback
_022E5CB0:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	cmp r0, #0
	beq _022E5D70
	ldr r0, _022E5F04 ; =ov00_02326F48
	mov r1, #0
	str r1, [r0, #0x18]
	str r1, [r0, #0x14]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	bl ServerBrowserThink
	ldr r0, _022E5F04 ; =ov00_02326F48
	ldr r0, [r0, #0x14]
	cmp r0, #0
	beq _022E5D04
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	bl ServerBrowserFree
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0xe4]
_022E5D04:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	cmp r0, #0
	beq _022E5D70
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	bl ServerBrowserState
	cmp r0, #0
	beq _022E5D70
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x178]
	ldr r0, [r0, #0x174]
	cmp r1, #0
	cmpeq r0, #0
	beq _022E5D70
	bl OS_GetTick
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x178]
	ldr r0, [r0, #0x174]
	cmp r5, r1
	cmpeq r4, r0
	bls _022E5D70
	ldr r1, _022E5F08 ; =0xFFFEB3EE
	mov r0, #6
	bl DWCi_StopMatching
_022E5D70:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	bl DWCi_SendStateChanged
	ldr r0, _022E5F04 ; =ov00_02326F48
	mov r1, #0
	str r1, [r0, #0xc]
	mov r1, #1
	str r1, [r0, #0x10]
	bl NnThink
	ldr r0, _022E5F04 ; =ov00_02326F48
	mov r2, #0
	str r2, [r0, #0x10]
	ldr r1, [r0, #0xc]
	cmp r1, #1
	bne _022E5DB4
	str r2, [r0, #0xc]
	bl NnFreeNegotiateList
_022E5DB4:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _022E5DD4
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2Think
_022E5DD4:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0x12
	bne _022E5E3C
	bl OS_GetTick
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x1f0]
	ldr r0, [r0, #0x1f4]
	subs r3, r4, r1
	sbc r0, r5, r0
	mov r1, r0, lsl #6
	ldr r2, _022E5EE0 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldr r2, _022E5EE8 ; =0x00000BB8
	cmp r1, #0
	cmpeq r0, r2
	bls _022E5E3C
	bl DWCi_ResumeMatching
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
_022E5E3C:
	bl DWCi_ProcessMatchSynTimeout
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_ProcessCancelMatchSynTimeout
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_ProcessOptMinComp
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1ae]
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xa
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	strb r0, [r4, #0x16]
	bl DWCi_GPSetServerStatus
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1ae]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x47c]
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x480]
	ldr r1, [r4, #0x47c]
	blx r1
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022E5EE0: .word 0x000082EA
_022E5EE4: .word 0xFFFEC5D2
_022E5EE8: .word 0x00000BB8
_022E5EEC: .word 0x000061A8
_022E5EF0: .word 0x00001770
_022E5EF4: .word 0x00004A38
_022E5EF8: .word 0x00007530
_022E5EFC: .word 0xFF403B3A
_022E5F00: .word 0x00002710
_022E5F04: .word ov00_02326F48
_022E5F08: .word 0xFFFEB3EE
	arm_func_end DWCi_MatchProcess

	arm_func_start Dwci_GT2UnrecognizedMessageCallback
Dwci_GT2UnrecognizedMessageCallback: ; 0x022E5F0C
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	ldr r0, [sp, #0x18]
	mov r4, r3
	cmp r0, #0
	cmpne r4, #0
	mov r5, r1
	mov r6, r2
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	add r1, sp, #0
	mov r0, #0
	mov r2, #8
	bl MIi_CpuClear32
	mov r1, r6, asr #8
	mov r0, r6, lsl #8
	mov r2, #2
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strb r2, [sp, #1]
	strh r0, [sp, #2]
	str r5, [sp, #4]
	ldrb r5, [r4]
	cmp r5, #0xfe
	ldreqb r0, [r4, #1]
	cmpeq r0, #0xfd
	beq _022E5F88
	cmp r5, #0x5c
	bne _022E5FB4
_022E5F88:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	cmp r0, #0
	beq _022E5FF0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	ldr r2, [sp, #0x18]
	add r3, sp, #0
	mov r1, r4
	bl qr2_parse_querya
	b _022E5FF0
_022E5FB4:
	ldr r1, _022E5FFC ; =ov00_0231BF24
	mov r0, r4
	mov r2, #6
	bl memcmp
	cmp r0, #0
	bne _022E5FE0
	ldr r1, [sp, #0x18]
	add r2, sp, #0
	mov r0, r4
	bl NnProcessData
	b _022E5FF0
_022E5FE0:
	add sp, sp, #8
	cmp r5, #0xfe
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022E5FF0:
	mov r0, #1
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E5FFC: .word ov00_0231BF24
	arm_func_end Dwci_GT2UnrecognizedMessageCallback

	arm_func_start DWCi_GT2ConnectAttemptCallback
DWCi_GT2ConnectAttemptCallback: ; 0x022E6000
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r8, r1
	mov r7, r2
	mov r6, r3
	bl DWCi_GetMatchCnt
	cmp r0, #0
	beq _022E603C
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #7
	bne _022E603C
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a9]
	cmp r0, #0
	beq _022E6050
_022E603C:
	ldr r1, _022E6230 ; =ov00_0231A1D0
	mov r0, r8
	mvn r2, #0
	bl gt2Reject
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022E6050:
	bl Dwci_GT2GetConnectionListIdx
	mov r5, r0
	mvn r2, #0
	cmp r5, r2
	bne _022E6080
	ldr r1, _022E6234 ; =ov00_0231A1DC
	mov r0, r8
	bl gt2Reject
	ldr r1, _022E6238 ; =0xFFFEABC4
	mov r0, #6
	bl DWCi_StopMatching
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022E6080:
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #0x210]
	cmp r7, r0
	bne _022E60C4
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r4, r0, lsl #1
	add r0, r0, #0x200
	ldrh r0, [r0, #0x90]
	cmp r6, r0
	beq _022E6150
_022E60C4:
	ldr r0, [sp, #0x24]
	ldrb r1, [r0]
	cmp r1, #0
	beq _022E613C
	mov r1, #0
	mov r2, #0xa
	bl strtoul
	mov r4, r0
	bl DWCi_GetMatchCnt
	mov sb, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, sb, r0, lsl #2
	ldr r0, [r0, #0xf4]
	cmp r4, r0
	bne _022E613C
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r4, r0, lsl #2
	str r7, [r0, #0x210]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r4, r0, lsl #1
	add r0, r0, #0x200
	strh r6, [r0, #0x90]
	b _022E6150
_022E613C:
	ldr r1, _022E623C ; =ov00_0231A1E8
	mov r0, r8
	mvn r2, #0
	bl gt2Reject
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022E6150:
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x18c]
	str r1, [r0, #0x190]
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #8]
	mov r0, r8
	bl gt2Accept
	cmp r0, #0
	bne _022E6188
	ldr r1, _022E6240 ; =0xFFFEC5E6
	mov r0, #6
	bl DWCi_StopMatching
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022E6188:
	bl DWCi_StopResendingMatchCommand
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #0
	bne _022E61BC
	ldr r1, [sp, #0x20]
	ldr r0, _022E6244 ; =0x0000FFFF
	mov r4, r1, asr #1
	cmp r0, r1, asr #1
	movle r4, r0
	bl DWCi_GetMatchCnt
	add r0, r0, #0x100
	strh r4, [r0, #0xb0]
_022E61BC:
	mov r0, r5
	bl Dwci_GetGT2ConnectionByIdx
	mov r4, r0
	mov r0, r5
	bl Dwci_GetConnectionInfoByIdx
	str r8, [r4]
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0xd]
	add r1, r1, #1
	strb r1, [r0, #0xd]
	strb r5, [r4]
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0xd]
	mov r0, r8
	mov r2, #0
	sub r1, r1, #1
	add r1, r5, r1
	ldrb r3, [r1, #0x2d0]
	mov r1, r4
	strb r3, [r4, #1]
	strh r2, [r4, #2]
	str r2, [r4, #4]
	bl Gt2SetConnectionData
	mov r0, #2
	bl Dwci_PostProcessConnection
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022E6230: .word ov00_0231A1D0
_022E6234: .word ov00_0231A1DC
_022E6238: .word 0xFFFEABC4
_022E623C: .word ov00_0231A1E8
_022E6240: .word 0xFFFEC5E6
_022E6244: .word 0x0000FFFF
	arm_func_end DWCi_GT2ConnectAttemptCallback

	arm_func_start DWCi_GT2ConnectedCallback
DWCi_GT2ConnectedCallback: ; 0x022E6248
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x1c
	mov r6, r0
	mov r4, r1
	bl DWCi_GetMatchCnt
	cmp r0, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #7
	beq _022E628C
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xc
	addne sp, sp, #0x1c
	ldmneia sp!, {r4, r5, r6, r7, pc}
_022E628C:
	cmp r4, #0
	beq _022E6408
	cmp r4, #5
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	cmp r4, #6
	bne _022E63DC
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0xc]
	add r1, r1, #1
	strb r1, [r0, #0xc]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xc]
	cmp r0, #5
	bls _022E62F8
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0xc]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #0xf4]
	bl DWCi_CancelPreConnectedServerProcess
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, pc}
_022E62F8:
	bl DWCi_GetMatchCnt
	ldr r3, [r0, #0x200]
	ldr r2, _022E64C0 ; =ov00_0231A1C0
	add r0, sp, #0x10
	mov r1, #0xc
	bl OS_SNPrintf
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldrb r2, [r6, #0x14]
	ldrb r1, [r0, #0x14]
	add r0, r7, r2, lsl #2
	add r1, r5, r1, lsl #1
	add r1, r1, #0x200
	ldrh r1, [r1, #0x90]
	ldr r0, [r0, #0x210]
	mov r2, #0
	bl Gt2AddressToString
	mov r5, r0
	bl DWCi_GetMatchCnt
	mvn r1, #0
	str r1, [sp]
	ldr r3, _022E64C4 ; =0x00001388
	mov r1, #0
	str r3, [sp, #4]
	ldr r0, [r0, #8]
	mov r2, r5
	str r0, [sp, #8]
	str r1, [sp, #0xc]
	ldr r0, [r4, #4]
	add r3, sp, #0x10
	ldr r0, [r0]
	bl gt2Connect
	cmp r0, #1
	bne _022E63A8
	bl DWCi_HandleGT2Error
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, pc}
_022E63A8:
	cmp r0, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #0xf4]
	bl DWCi_CancelPreConnectedServerProcess
	add sp, sp, #0x1c
	cmp r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_022E63DC:
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r0, #1
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #0xf4]
	bl DWCi_CancelPreConnectedServerProcess
	add sp, sp, #0x1c
	cmp r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_022E6408:
	bl Dwci_GT2GetConnectionListIdx
	mov r5, r0
	mvn r1, #0
	cmp r5, r1
	bne _022E6430
	ldr r1, _022E64C8 ; =0xFFFEABC4
	mov r0, #6
	bl DWCi_StopMatching
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, pc}
_022E6430:
	bl Dwci_GetGT2ConnectionByIdx
	mov r4, r0
	mov r0, r5
	bl Dwci_GetConnectionInfoByIdx
	str r6, [r4]
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r2, [r0, #0xd]
	mov r1, #0
	add r2, r2, #1
	strb r2, [r0, #0xd]
	strb r5, [r4]
	strh r1, [r4, #2]
	str r1, [r4, #4]
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldrb r2, [r0, #0xd]
	mov r0, r6
	mov r1, r4
	add r2, r5, r2
	ldrb r2, [r2, #0x2d0]
	strb r2, [r4, #1]
	bl Gt2SetConnectionData
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xc
	bne _022E64B0
	mov r0, #0
	bl Dwci_PostProcessConnection
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, pc}
_022E64B0:
	mov r0, #1
	bl Dwci_PostProcessConnection
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_022E64C0: .word ov00_0231A1C0
_022E64C4: .word 0x00001388
_022E64C8: .word 0xFFFEABC4
	arm_func_end DWCi_GT2ConnectedCallback

	arm_func_start DWCi_MatchGPRecvBuddyMsgCallback
DWCi_MatchGPRecvBuddyMsgCallback: ; 0x022E64CC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x218
	mov sb, #0
	mov fp, r1
	mov sl, r2
	add r8, sp, #8
	mov r7, sb
	mov r6, #0xa
	add r5, sp, #0x18
	mvn r4, #0
_022E64F4:
	mov r0, r8
	mov r2, sb
	add r1, sl, #1
	bl DWCi_GetGPBuddyAdditionalMsg
	cmp r0, r4
	beq _022E652C
	mov r0, r8
	mov r1, r7
	mov r2, r6
	bl strtoul
	str r0, [r5, sb, lsl #2]
	add sb, sb, #1
	cmp sb, #0x80
	blt _022E64F4
_022E652C:
	add r0, sp, #0x18
	stmia sp, {r0, sb}
	mov r2, #0
	ldrb r0, [sl]
	mov r1, fp
	mov r3, r2
	bl DWCi_ProcessRecvMatchCommand
	add sp, sp, #0x218
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end DWCi_MatchGPRecvBuddyMsgCallback

	arm_func_start DWCi_StopResendingMatchCommand
DWCi_StopResendingMatchCommand: ; 0x022E6550
	stmdb sp!, {r3, lr}
	bl DWCi_GetMatchCnt
	mov r1, #0xff
	strb r1, [r0, #0x3cc]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x3cd]
	ldmia sp!, {r3, pc}
	arm_func_end DWCi_StopResendingMatchCommand

	arm_func_start DWCi_StopMatching
DWCi_StopMatching: ; 0x022E6570
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	cmp r0, #0
	cmpne r4, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	bl DWCi_CloseAllConnectionsByTimeout
	mov r0, r4
	mov r1, r5
	bl DWCi_SetError
	ldr r1, _022E6628 ; =ov00_0231A1BC
	mov r0, #1
	mov r2, #0
	bl Dwci_SetGpStatus
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	moveq r7, #1
	movne r7, #0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20c]
	cmp r0, #0
	moveq r8, #1
	movne r8, #0
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20c]
	bl Dwci_GetFriendListIndex
	mov r5, r0
	bl DWCi_GetMatchCnt
	str r5, [sp]
	ldr r1, [r0, #0x468]
	mov r0, r4
	str r1, [sp, #4]
	ldr r4, [r6, #0x464]
	mov r2, r8
	mov r3, r7
	mov r1, #0
	blx r4
	bl DWCi_CloseMatching
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022E6628: .word ov00_0231A1BC
	arm_func_end DWCi_StopMatching

	arm_func_start DWCi_ClearQR2Key
DWCi_ClearQR2Key: ; 0x022E662C
	stmdb sp!, {r3, lr}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	ldmeqia sp!, {r3, pc}
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x14]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x16]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	bl qr2_send_statechanged
	ldmia sp!, {r3, pc}
	arm_func_end DWCi_ClearQR2Key

	arm_func_start DWCi_ProcessMatchSynPacket
DWCi_ProcessMatchSynPacket: ; 0x022E6668
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	mov r4, r2
	cmp r1, #2
	beq _022E6690
	cmp r1, #3
	beq _022E673C
	cmp r1, #4
	beq _022E6804
	ldmia sp!, {r4, r5, r6, pc}
_022E6690:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #1
	bne _022E672C
	ldrb r0, [r4]
	cmp r0, #1
	bne _022E66B8
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x20c]
_022E66B8:
	ldrb r6, [r4, #1]
	bl DWCi_GetMatchCnt
	ldrb r1, [r4, #2]
	add r0, r0, r6
	strb r1, [r0, #0x2d0]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x200]
	add r0, r4, r6, lsl #2
	str r1, [r0, #0xf4]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	beq _022E6704
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E6718
_022E6704:
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	strb r0, [r4, #0x16]
_022E6718:
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1ad]
	mov r0, #9
	bl DWCi_SetMatchStatus
_022E672C:
	mov r0, r5
	mov r1, #3
	bl DWCi_SendMatchSynPacket
	ldmia sp!, {r4, r5, r6, pc}
_022E673C:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0x10
	bne _022E67F4
	bl DWCi_GetMatchCnt
	ldr r2, [r0, #0x1d4]
	mov r1, #1
	orr r1, r2, r1, lsl r5
	str r1, [r0, #0x1d4]
	ldrb r1, [r4]
	ldrb r0, [r4, #1]
	orr r4, r1, r0, lsl #8
	bl DWCi_GetMatchCnt
	add r0, r0, #0x100
	ldrh r0, [r0, #0xb0]
	cmp r4, r0
	ble _022E678C
	bl DWCi_GetMatchCnt
	add r0, r0, #0x100
	strh r4, [r0, #0xb0]
_022E678C:
	mov r0, #0
	bl DWCi_GetAIDBitmask
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1d4]
	cmp r4, r0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r5, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022E67E8
	mov r4, #4
_022E67C0:
	bl DWCi_GetMatchCnt
	add r0, r0, r5
	ldrb r0, [r0, #0x2d0]
	mov r1, r4
	bl DWCi_SendMatchSynPacket
	add r5, r5, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r5, r0
	ble _022E67C0
_022E67E8:
	mov r0, #0x11
	bl DWCi_SetMatchStatus
	ldmia sp!, {r4, r5, r6, pc}
_022E67F4:
	mov r0, r5
	mov r1, #4
	bl DWCi_SendMatchSynPacket
	ldmia sp!, {r4, r5, r6, pc}
_022E6804:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #9
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, #4
	bl Dwci_PostProcessConnection
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWCi_ProcessMatchSynPacket

	arm_func_start DWCi_ProcessMatchClosing
DWCi_ProcessMatchClosing: ; 0x022E6820
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl Dwc_GetState
	cmp r0, #5
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r5, #0
	beq _022E6870
	ldr r1, _022E6994 ; =0xFFFEC780
	mov r0, r5
	add r1, r4, r1
	bl DWCi_StopMatching
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
_022E6870:
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x2d0]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a9]
	cmp r0, #1
	beq _022E68AC
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a8]
	cmp r0, #1
	beq _022E68AC
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a8]
	cmp r0, #2
	bne _022E68B4
_022E68AC:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
_022E68B4:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x19c]
	cmp r0, #0
	beq _022E68DC
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x19c]
	bl NNCancel
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x19c]
_022E68DC:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #0
	beq _022E691C
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a8]
	cmp r0, #0
	bne _022E698C
	bl DWCi_GetMatchCnt
	mov r1, #3
	strb r1, [r0, #0x1a8]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2CloseAllConnectionsHard
	b _022E698C
_022E691C:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	bne _022E693C
	ldr r1, _022E6998 ; =0xFFFEC5D2
	mov r0, #6
	bl DWCi_StopMatching
	b _022E698C
_022E693C:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x208]
	cmp r0, #0
	beq _022E6954
	bl DWCi_ResumeMatching
	b _022E698C
_022E6954:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #1
	bne _022E6984
	mov r0, #0x12
	bl DWCi_SetMatchStatus
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0x1f0]
	str r1, [r4, #0x1f4]
	b _022E698C
_022E6984:
	mov r0, #1
	bl DWCi_RestartFromCancel
_022E698C:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E6994: .word 0xFFFEC780
_022E6998: .word 0xFFFEC5D2
	arm_func_end DWCi_ProcessMatchClosing

	arm_func_start DWCi_ProcessMatchSCClosing
DWCi_ProcessMatchSCClosing: ; 0x022E699C
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a8]
	cmp r0, #2
	ldmeqia sp!, {r4, pc}
	mov r0, r4
	bl DWCi_CancelPreConnectedServerProcess
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_ProcessMatchSCClosing

	arm_func_start DWCi_DeleteHostByProfileID
DWCi_DeleteHostByProfileID: ; 0x022E69C0
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	cmp r5, #0
	mov r4, #0
	ble _022E6A1C
_022E69E8:
	bl DWCi_GetMatchCnt
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #0xf4]
	cmp r6, r0
	bne _022E6A10
	mov r0, r4
	mov r1, r5
	bl DWCi_DeleteHostByIndex
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022E6A10:
	add r4, r4, #1
	cmp r4, r5
	blt _022E69E8
_022E6A1C:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWCi_DeleteHostByProfileID

	arm_func_start DWCi_DeleteHostByIndex
DWCi_DeleteHostByIndex: ; 0x022E6A24
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sb, r0
	mov r8, r1
	bl DWCi_GetMatchCnt
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	bl DWCi_GetMatchCnt
	add r0, r0, sb, lsl #2
	ldr fp, [r0, #0xf4]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	add r0, r0, sb
	ldrb r0, [r0, #0x2d0]
	mov r1, #1
	ldr r2, [r4, #0x2f0]
	mvn r0, r1, lsl r0
	and r0, r2, r0
	str r0, [r4, #0x2f0]
	bl DWCi_SetNumValidConnection
	sub r0, r8, #1
	cmp sb, r0
	bge _022E6B64
	sub r0, r8, sb
	sub r5, r0, #1
	cmp r5, #0
	mov r4, #0
	ble _022E6B64
_022E6A98:
	add r7, sb, r4
	add r6, r7, #1
	bl DWCi_GetMatchCnt
	mov sl, r0
	bl DWCi_GetMatchCnt
	add r0, r0, r6, lsl #2
	ldr r1, [r0, #0x24]
	add r0, sl, r7, lsl #2
	str r1, [r0, #0x24]
	bl DWCi_GetMatchCnt
	mov sl, r0
	bl DWCi_GetMatchCnt
	add r0, r0, r6, lsl #1
	ldrh r1, [r0, #0xa4]
	add r0, sl, r7, lsl #1
	strh r1, [r0, #0xa4]
	bl DWCi_GetMatchCnt
	mov sl, r0
	bl DWCi_GetMatchCnt
	add r1, sl, r7, lsl #2
	add r0, r0, r6, lsl #2
	ldr r0, [r0, #0xf4]
	str r0, [r1, #0xf4]
	bl DWCi_GetMatchCnt
	mov sl, r0
	bl DWCi_GetMatchCnt
	add r1, sl, r7, lsl #2
	add r0, r0, r6, lsl #2
	ldr r0, [r0, #0x210]
	str r0, [r1, #0x210]
	bl DWCi_GetMatchCnt
	mov sl, r0
	bl DWCi_GetMatchCnt
	add r1, sl, r7, lsl #1
	add r0, r0, r6, lsl #1
	add r0, r0, #0x200
	ldrh r2, [r0, #0x90]
	add r0, r1, #0x200
	strh r2, [r0, #0x90]
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	add r0, sb, r0
	add r0, r4, r0
	ldrb r1, [r0, #0x2d1]
	add r0, sb, r6
	add r0, r4, r0
	strb r1, [r0, #0x2d0]
	add r4, r4, #1
	cmp r4, r5
	blt _022E6A98
_022E6B64:
	cmp r8, #0
	ble _022E6BD4
	sub r4, r8, #1
	bl DWCi_GetMatchCnt
	add r0, r0, r4, lsl #2
	mov r1, #0
	str r1, [r0, #0x24]
	bl DWCi_GetMatchCnt
	add r0, r0, r4, lsl #1
	mov r1, #0
	strh r1, [r0, #0xa4]
	bl DWCi_GetMatchCnt
	add r0, r0, r4, lsl #2
	mov r1, #0
	str r1, [r0, #0xf4]
	bl DWCi_GetMatchCnt
	add r0, r0, r4, lsl #2
	mov r1, #0
	str r1, [r0, #0x210]
	bl DWCi_GetMatchCnt
	add r0, r0, r4, lsl #1
	add r0, r0, #0x200
	mov r1, #0
	strh r1, [r0, #0x90]
	bl DWCi_GetMatchCnt
	add r0, r0, r4
	mov r1, #0
	strb r1, [r0, #0x2d0]
_022E6BD4:
	mov r0, fp
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end DWCi_DeleteHostByIndex

	arm_func_start DWCi_SetNumValidConnection
DWCi_SetNumValidConnection: ; 0x022E6BDC
	stmdb sp!, {r4, r5, r6, lr}
	mvn r5, #0
	mov r6, #0
	mov r4, #1
_022E6BEC:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x2f0]
	tst r0, r4, lsl r6
	add r6, r6, #1
	addne r5, r5, #1
	cmp r6, #0x20
	blt _022E6BEC
	mvn r0, #0
	cmp r5, r0
	bne _022E6C24
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0xe]
	ldmia sp!, {r4, r5, r6, pc}
_022E6C24:
	bl DWCi_GetMatchCnt
	strb r5, [r0, #0xe]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWCi_SetNumValidConnection

	arm_func_start DWCi_GetAllAIDList
DWCi_GetAllAIDList: ; 0x022E6C30
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl DWCi_GetMatchCnt
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	bl DWCi_GetMatchCnt
	add r0, r0, #0x2d0
	str r0, [r4]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_GetAllAIDList

	arm_func_start DWCi_GetValidAIDList
DWCi_GetValidAIDList: ; 0x022E6C64
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r0
	bl DWCi_GetMatchCnt
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, _022E6D04 ; =ov00_02326F68
	mov r1, #0
	mov r2, #0x20
	bl MI_CpuFill8
	mov r5, #0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xe]
	cmp r0, #0
	blt _022E6CEC
	ldr r6, _022E6D04 ; =ov00_02326F68
	mov r4, #1
_022E6CA8:
	bl DWCi_GetMatchCnt
	mov r8, r0
	bl DWCi_GetMatchCnt
	add r0, r0, r5
	ldrb r0, [r0, #0x2d0]
	ldr r1, [r8, #0x2f0]
	tst r1, r4, lsl r0
	beq _022E6CEC
	bl DWCi_GetMatchCnt
	add r0, r0, r5
	ldrb r0, [r0, #0x2d0]
	add r5, r5, #1
	strb r0, [r6], #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xe]
	cmp r5, r0
	ble _022E6CA8
_022E6CEC:
	ldr r0, _022E6D04 ; =ov00_02326F68
	str r0, [r7]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xe]
	add r0, r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022E6D04: .word ov00_02326F68
	arm_func_end DWCi_GetValidAIDList

	arm_func_start DWCi_GPSetServerStatus
DWCi_GPSetServerStatus: ; 0x022E6D08
	stmdb sp!, {lr}
	sub sp, sp, #0x2c
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	addne sp, sp, #0x2c
	movne r0, #0
	ldmneia sp!, {pc}
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x16]
	ldr r2, _022E6DC8 ; =ov00_0231A1C0
	add r0, sp, #0x20
	add r3, r1, #1
	mov r1, #0xc
	bl OS_SNPrintf
	ldr r0, _022E6DCC ; =ov00_0231A200
	add r1, sp, #0x20
	add r2, sp, #0
	mov r3, #0x2f
	bl DWC_SetCommonKeyValueString
	bl DWCi_GetMatchCnt
	ldrb r2, [r0, #0xd]
	add r0, sp, #0x20
	mov r1, #0xc
	add r3, r2, #1
	ldr r2, _022E6DC8 ; =ov00_0231A1C0
	bl OS_SNPrintf
	ldr r0, _022E6DD0 ; =ov00_0231A204
	add r1, sp, #0x20
	add r2, sp, #0
	mov r3, #0x2f
	bl DWC_AddCommonKeyValueString
	ldr r2, _022E6DC8 ; =ov00_0231A1C0
	add r0, sp, #0x20
	mov r1, #0xc
	mov r3, #3
	bl OS_SNPrintf
	ldr r0, _022E6DD4 ; =ov00_0231A1CC
	add r1, sp, #0x20
	add r2, sp, #0
	mov r3, #0x2f
	bl DWC_AddCommonKeyValueString
	mov r0, #6
	add r1, sp, #0
	mov r2, #0
	bl Dwci_SetGpStatus
	add sp, sp, #0x2c
	ldmia sp!, {pc}
	.align 2, 0
_022E6DC8: .word ov00_0231A1C0
_022E6DCC: .word ov00_0231A200
_022E6DD0: .word ov00_0231A204
_022E6DD4: .word ov00_0231A1CC
	arm_func_end DWCi_GPSetServerStatus

	arm_func_start DWCi_ShutdownMatch
DWCi_ShutdownMatch: ; 0x022E6DD8
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_SetMatchCnt
	ldr r0, _022E6E4C ; =ov00_02326F48
	ldr r1, [r0, #8]
	cmp r1, #0
	beq _022E6E0C
	mov r0, #4
	mov r2, #0
	bl DWC_Free
	ldr r0, _022E6E4C ; =ov00_02326F48
	mov r1, #0
	str r1, [r0, #8]
_022E6E0C:
	bl DWCi_ClearGameMatchKeys
	ldr r0, _022E6E4C ; =ov00_02326F48
	ldr r1, [r0]
	cmp r1, #0
	beq _022E6E38
	mov r0, #4
	mov r2, #0
	bl DWC_Free
	ldr r0, _022E6E4C ; =ov00_02326F48
	mov r1, #0
	str r1, [r0]
_022E6E38:
	ldr r0, _022E6E4C ; =ov00_02326F48
	mov r1, #0
	strb r1, [r0, #0x1c]
	strb r1, [r0, #0x1d]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E6E4C: .word ov00_02326F48
	arm_func_end DWCi_ShutdownMatch

	arm_func_start DWCi_IsShutdownMatch
DWCi_IsShutdownMatch: ; 0x022E6E50
	stmdb sp!, {r3, lr}
	bl DWCi_GetMatchCnt
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end DWCi_IsShutdownMatch

	arm_func_start Dwci_ResetMatchParam
Dwci_ResetMatchParam: ; 0x022E6E68
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0xc]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x17c]
	bl DWCi_GetMatchCnt
	mov r5, r0
	mov r0, #0x10000
	bl Dwci_GetMathRand32
	add r1, r5, #0x100
	strh r0, [r1, #0x7e]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x180]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x184]
	str r1, [r0, #0x188]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x18c]
	str r1, [r0, #0x190]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a4]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a9]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1aa]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1ab]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1ac]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a7]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a8]
	bl DWCi_GetMatchCnt
	mov r1, #0
	add r0, r0, #0x100
	strh r1, [r0, #0xb2]
	bl DWCi_GetMatchCnt
	mov r1, #0
	add r0, r0, #0x100
	strh r1, [r0, #0xb4]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1b8]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1e0]
	str r1, [r0, #0x1e4]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1f0]
	str r1, [r0, #0x1f4]
	bl DWCi_GetMatchCnt
	add r1, r0, #0x3cc
	mov r0, #0
	mov r2, #0x98
	bl MIi_CpuClear32
	cmp r4, #2
	bne _022E6FD4
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	strb r0, [r4, #0x14]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	bne _022E6FB8
	mov r0, #1
	bl DWCi_SetMatchStatus
	ldmia sp!, {r3, r4, r5, pc}
_022E6FB8:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, #0xa
	bl DWCi_SetMatchStatus
	ldmia sp!, {r3, r4, r5, pc}
_022E6FD4:
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0xd]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0xe]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x14]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x17]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x20]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0xe8]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a5]
	bl DWCi_GetMatchCnt
	mov r1, #0
	add r0, r0, #0x100
	strh r1, [r0, #0xb0]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1bc]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1c0]
	str r1, [r0, #0x1c4]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1c8]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1cc]
	str r1, [r0, #0x1d0]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1d4]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x204]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x208]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x2f0]
	bl Dwci_ResetMyAid
	bl DWCi_GetMatchCnt
	add r1, r0, #0x24
	mov r0, #0
	mov r2, #0x80
	bl MIi_CpuClear32
	bl DWCi_GetMatchCnt
	add r1, r0, #0xa4
	mov r0, #0
	mov r2, #0x40
	bl MIi_CpuClear16
	bl DWCi_GetMatchCnt
	add r1, r0, #0xf4
	mov r0, #0
	mov r2, #0x80
	bl MIi_CpuClear32
	bl DWCi_GetMatchCnt
	add r1, r0, #0x194
	mov r0, #0
	mov r2, #0xc
	bl MIi_CpuClear32
	bl DWCi_GetMatchCnt
	add r1, r0, #0x210
	mov r0, #0
	mov r2, #0x80
	bl MIi_CpuClear32
	bl DWCi_GetMatchCnt
	add r1, r0, #0x290
	mov r0, #0
	mov r2, #0x40
	bl MIi_CpuClear16
	bl DWCi_GetMatchCnt
	add r0, r0, #0x2d0
	mov r1, #0
	mov r2, #0x20
	bl MI_CpuFill8
	bl DWCi_GetMatchCnt
	add r1, r0, #0x348
	mov r0, #0
	mov r2, #0x84
	bl MIi_CpuClear32
	cmp r4, #1
	bne _022E7184
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022E7168
	mov r0, #3
	bl DWCi_SetMatchStatus
	ldmia sp!, {r3, r4, r5, pc}
_022E7168:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, #4
	bl DWCi_SetMatchStatus
	ldmia sp!, {r3, r4, r5, pc}
_022E7184:
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x15]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x16]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x18]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x20c]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a6]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1ae]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1ad]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1f8]
	str r1, [r0, #0x1fc]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x46c]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x470]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwci_ResetMatchParam

	arm_func_start DWCi_CloseMatching
DWCi_CloseMatching: ; 0x022E7204
	stmdb sp!, {r3, lr}
	bl DWCi_GetMatchCnt
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	cmp r0, #0
	beq _022E7254
	ldr r0, _022E729C ; =ov00_02326F48
	ldr r1, [r0, #0x18]
	cmp r1, #0
	movne r1, #1
	strne r1, [r0, #0x14]
	bne _022E7254
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	bl ServerBrowserFree
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0xe4]
_022E7254:
	bl DWCi_NNFreeNegotiateList
	mov r0, #0
	bl DWCi_SetMatchStatus
	ldr r0, _022E729C ; =ov00_02326F48
	ldr r1, [r0, #8]
	cmp r1, #0
	beq _022E7288
	mov r0, #4
	mov r2, #0
	bl DWC_Free
	ldr r0, _022E729C ; =ov00_02326F48
	mov r1, #0
	str r1, [r0, #8]
_022E7288:
	bl DWCi_ClearGameMatchKeys
	bl DWCi_GetMatchCnt
	mov r1, #1
	strb r1, [r0, #0x18]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E729C: .word ov00_02326F48
	arm_func_end DWCi_CloseMatching

	arm_func_start DWCi_SBUpdateAsync
DWCi_SBUpdateAsync: ; 0x022E72A0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x1b0
	mov r7, #8
	mov r6, #0xa
	mov r5, #0x32
	mov r4, #0x33
	mov r3, #0x34
	mov r2, #0x35
	mov r1, #0x36
	strb r7, [sp, #0xc]
	strb r6, [sp, #0xd]
	strb r5, [sp, #0xe]
	strb r4, [sp, #0xf]
	strb r3, [sp, #0x10]
	strb r2, [sp, #0x11]
	strb r1, [sp, #0x12]
	mov r4, r0
	mov r8, #7
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	beq _022E7308
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E7334
_022E7308:
	ldr r2, _022E7484 ; =ov00_02326F88
	add r3, sp, #0x13
	mov r1, #0
_022E7314:
	ldrb r0, [r2]
	add r1, r1, #1
	add r2, r2, #0xc
	cmp r0, #0
	strneb r0, [r3], #1
	addne r8, r8, #1
	cmp r1, #0x9a
	blt _022E7314
_022E7334:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #5
	addls pc, pc, r0, lsl #2
	b _022E73EC
_022E7348: ; jump table
	b _022E73EC ; case 0
	b _022E73EC ; case 1
	b _022E73CC ; case 2
	b _022E7360 ; case 3
	b _022E73CC ; case 4
	b _022E73CC ; case 5
_022E7360:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x208]
	cmp r0, #0
	bne _022E73C4
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r1, [r5, #0x200]
	ldrb r2, [r4, #0x16]
	ldrb r3, [r0, #0x15]
	add r0, sp, #0xad
	bl DWCi_GetDefaultMatchFilter
	mov r1, r0
	ldr r0, _022E7488 ; =ov00_02326F48
	ldr r3, [r0, #8]
	cmp r3, #0
	beq _022E73EC
	add r0, sp, #0xad
	add r0, r0, r1
	ldr r2, _022E748C ; =ov00_0231A234
	rsb r1, r1, #0x100
	bl OS_SNPrintf
	b _022E73EC
_022E73C4:
	bl DWCi_GetMatchCnt
	ldr r4, [r0, #0x208]
_022E73CC:
	ldr r2, _022E7490 ; =ov00_0231A240
	ldr r3, _022E7494 ; =ov00_0231A208
	add r0, sp, #0xad
	mov r1, #0x100
	str r4, [sp]
	bl OS_SNPrintf
	bl DWCi_GetMatchCnt
	str r4, [r0, #0x204]
_022E73EC:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	bl ServerBrowserClear
	mov sl, #0
	add r7, sp, #0xad
	mov r6, #6
	mov r5, #1
	mov r4, sl
	add fp, sp, #0xc
_022E7410:
	bl DWCi_GetMatchCnt
	str r8, [sp]
	str r7, [sp, #4]
	str r6, [sp, #8]
	ldr r0, [r0, #0xe4]
	mov r1, r5
	mov r2, r4
	mov r3, fp
	bl ServerBrowserLimitUpdateA
	movs sb, r0
	beq _022E7450
	cmp sb, #2
	bne _022E7450
	add sl, sl, #1
	cmp sl, #5
	blt _022E7410
_022E7450:
	cmp sb, #0
	bne _022E7478
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	ldr r2, _022E7498 ; =0x00EFB5F7
	adds r0, r0, r2
	str r0, [r4, #0x174]
	adc r0, r1, #0
	str r0, [r4, #0x178]
_022E7478:
	mov r0, sb
	add sp, sp, #0x1b0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022E7484: .word ov00_02326F88
_022E7488: .word ov00_02326F48
_022E748C: .word ov00_0231A234
_022E7490: .word ov00_0231A240
_022E7494: .word ov00_0231A208
_022E7498: .word 0x00EFB5F7
	arm_func_end DWCi_SBUpdateAsync

	arm_func_start DWCi_GetDefaultMatchFilter
DWCi_GetDefaultMatchFilter: ; 0x022E749C
	stmdb sp!, {lr}
	sub sp, sp, #0x24
	mov lr, #3
	ldr ip, _022E74F0 ; =ov00_0231A208
	str lr, [sp]
	str ip, [sp, #4]
	str r1, [sp, #8]
	str r2, [sp, #0xc]
	str r2, [sp, #0x10]
	ldr r2, _022E74F4 ; =ov00_0231A210
	ldr r1, _022E74F8 ; =ov00_0231A21C
	str r2, [sp, #0x14]
	str r3, [sp, #0x18]
	str r1, [sp, #0x1c]
	ldr r2, _022E74FC ; =ov00_0231A248
	ldr r3, _022E7500 ; =ov00_0231A228
	mov r1, #0x100
	str ip, [sp, #0x20]
	bl OS_SNPrintf
	add sp, sp, #0x24
	ldmia sp!, {pc}
	.align 2, 0
_022E74F0: .word ov00_0231A208
_022E74F4: .word ov00_0231A210
_022E74F8: .word ov00_0231A21C
_022E74FC: .word ov00_0231A248
_022E7500: .word ov00_0231A228
	arm_func_end DWCi_GetDefaultMatchFilter

	arm_func_start DWCi_NNStartupAsync
DWCi_NNStartupAsync: ; 0x022E7504
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x10
	mov r4, r0
	mov r8, r1
	mov r7, r2
	bl DWCi_GetMatchCnt
	cmp r4, #0
	ldrb r4, [r0, #0x14]
	mov r6, #0
	bne _022E7748
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	add r0, r0, #0x100
	ldrh r2, [r0, #0x7e]
	ldr r1, [r5, #0x200]
	mov r0, r7
	mov r1, r1, lsl #0x10
	mov r2, r2, lsl #0x10
	orr r8, r2, r1, lsr #16
	bl SBServerHasPrivateAddress
	cmp r0, #0
	beq _022E75C0
	mov r0, r7
	bl SBServerGetPublicInetAddress
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	bl ServerBrowserGetMyPublicIpAddr
	cmp r5, r0
	movne r5, #1
	bne _022E7648
	bl DWCi_GetMatchCnt
	mov r5, r0
	mov r0, r7
	bl SBServerGetPrivateInetAddress
	add r1, r5, r4, lsl #2
	str r0, [r1, #0x210]
	bl DWCi_GetMatchCnt
	mov r5, r0
	mov r0, r7
	bl SBServerGetPrivateQueryPort
	add r1, r5, r4, lsl #1
	add r1, r1, #0x200
	strh r0, [r1, #0x90]
	mov r5, r6
	b _022E7648
_022E75C0:
	bl SOC_GetHostID
	mov r0, r0, lsl #0x10
	mov r2, r0, lsr #0x10
	mov r0, r2, lsl #0x10
	ldr r1, _022E77EC ; =0x0000A8C0
	mov r0, r0, lsr #0x10
	cmp r0, r1
	beq _022E7608
	and r1, r2, #0xff
	cmp r1, #0xac
	bne _022E7600
	and r0, r2, #0xff00
	cmp r0, #0x1000
	blo _022E7600
	cmp r0, #0x1f00
	bls _022E7608
_022E7600:
	cmp r1, #0xa
	bne _022E7610
_022E7608:
	mov r5, #1
	b _022E7648
_022E7610:
	bl DWCi_GetMatchCnt
	mov r5, r0
	mov r0, r7
	bl SBServerGetPublicInetAddress
	add r1, r5, r4, lsl #2
	str r0, [r1, #0x210]
	bl DWCi_GetMatchCnt
	mov r5, r0
	mov r0, r7
	bl SBServerGetPublicQueryPort
	add r1, r5, r4, lsl #1
	add r1, r1, #0x200
	strh r0, [r1, #0x90]
	mov r5, #0
_022E7648:
	cmp r5, #0
	beq _022E7674
	bl DWCi_GetMatchCnt
	mov r4, r0
	mov r0, #0x10000
	bl Dwci_GetMathRand32
	add r1, r4, #0x100
	strh r0, [r1, #0x7e]
	bl DWCi_GetMatchCnt
	str r8, [r0, #0x19c]
	b _022E7700
_022E7674:
	bl SOC_GetHostID
	str r0, [sp, #8]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2GetLocalPort
	str r0, [sp, #0xc]
	bl DWCi_GetMatchCnt
	mov sb, r0
	mov r0, r7
	bl SBServerGetPublicInetAddress
	mov r8, r0
	mov r0, r7
	bl SBServerGetPublicQueryPort
	add r1, sb, r4, lsl #2
	add r4, sp, #8
	mov r3, r0
	mov r0, #2
	str r4, [sp]
	str r0, [sp, #4]
	ldr r1, [r1, #0xf4]
	mov r2, r8
	mov r0, #6
	bl DWCi_SendMatchCommand
	mov r4, r0
	bl DWCi_GetMatchCnt
	mov r1, #0
	cmp r4, #0
	strb r1, [r0, #0x3cd]
	addne sp, sp, #0x10
	movne r0, #2
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x19c]
_022E7700:
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x194]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x195]
	bl DWCi_GetMatchCnt
	mov r4, r0
	mov r0, r7
	bl SBServerGetPublicQueryPort
	add r1, r4, #0x100
	strh r0, [r1, #0x96]
	bl DWCi_GetMatchCnt
	mov r4, r0
	mov r0, r7
	bl SBServerGetPublicInetAddress
	str r0, [r4, #0x198]
	b _022E7788
_022E7748:
	bl DWCi_GetMatchCnt
	mov r1, #1
	strb r1, [r0, #0x194]
	bl DWCi_GetMatchCnt
	mov r1, r6
	strb r1, [r0, #0x195]
	bl DWCi_GetMatchCnt
	add r0, r0, #0x100
	mov r1, r6
	strh r1, [r0, #0x96]
	bl DWCi_GetMatchCnt
	mov r1, r6
	str r1, [r0, #0x198]
	bl DWCi_GetMatchCnt
	str r8, [r0, #0x19c]
	mov r5, #1
_022E7788:
	cmp r5, #0
	beq _022E77A4
	bl DWCi_GetMatchCnt
	add r0, r0, #0x194
	bl DWCi_DoNatNegotiationAsync
	mov r6, r0
	b _022E77E0
_022E77A4:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2GetSocketSOCKET
	mov r4, r0
	bl DWCi_GetMatchCnt
	add r3, r0, #0x194
	mov r0, #0
	mov r1, r4
	mov r2, r0
	bl Dwci_NnCompletedCallback
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x18c]
	str r1, [r0, #0x190]
_022E77E0:
	mov r0, r6
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022E77EC: .word 0x0000A8C0
	arm_func_end DWCi_NNStartupAsync

	arm_func_start DWCi_DoNatNegotiationAsync
DWCi_DoNatNegotiationAsync: ; 0x022E77F0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	mov r7, r0
	ldrb r0, [r7]
	cmp r0, #0
	bne _022E7848
	bl DWCi_GetMatchCnt
	mov r4, r0
	mov r1, #0
	ldr r0, [r7, #4]
	mov r2, r1
	bl Gt2AddressToString
	mov r1, r0
	ldrh r2, [r7, #2]
	ldr r0, [r4, #0xe4]
	ldr r3, [r7, #8]
	bl ServerBrowserSendNatNegotiateCookieToServerA
	bl DWCi_HandleSBError
	cmp r0, #0
	addne sp, sp, #8
	movne r0, #2
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
_022E7848:
	ldr r5, _022E78A4 ; =Dwci_NnCompletedCallback
	ldr r4, _022E78A8 ; =DWCi_NNProgressCallback
	mov r6, #0
_022E7854:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2GetSocketSOCKET
	stmia sp, {r5, r7}
	ldrb r2, [r7]
	ldr r1, [r7, #8]
	mov r3, r4
	bl NnBeginNegotiationWithSocket
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r0, #3
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	add r6, r6, #1
	cmp r6, #5
	blt _022E7854
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022E78A4: .word Dwci_NnCompletedCallback
_022E78A8: .word DWCi_NNProgressCallback
	arm_func_end DWCi_DoNatNegotiationAsync

	arm_func_start DWCi_SendMatchCommand
DWCi_SendMatchCommand: ; 0x022E78AC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x220
	str r3, [sp, #0xc]
	mov sl, r0
	str r1, [sp, #4]
	str r2, [sp, #8]
	ldr sb, [sp, #0x248]
	ldr r8, [sp, #0x24c]
	mov r6, #0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	beq _022E7908
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	beq _022E7900
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a6]
	cmp r0, #0
	beq _022E7928
_022E7900:
	cmp sl, #6
	bne _022E7928
_022E7908:
	ldr r2, [sp, #0xc]
	ldr r1, [sp, #8]
	mov r0, sl
	mov r3, sb
	str r8, [sp]
	bl Dwci_SendSbMsgCommand
	mov r4, r0
	b _022E79D0
_022E7928:
	cmp sb, #0
	cmpne r8, #0
	beq _022E79A8
	ldr r3, [sb]
	ldr r2, _022E7A68 ; =ov00_0231A1C0
	add r0, sp, #0x20
	mov r1, #0x200
	bl OS_SNPrintf
	mov r6, r0
	cmp r8, #1
	mov r7, #1
	ble _022E79A8
	add r5, sp, #0x10
	add fp, sp, #0x20
_022E7960:
	ldr r3, [sb, r7, lsl #2]
	ldr r2, _022E7A6C ; =ov00_0231A2A0
	mov r0, r5
	mov r1, #0x10
	bl OS_SNPrintf
	mov r4, r0
	add r0, r6, r4
	add r0, r0, #1
	cmp r0, #0x200
	bhi _022E79A8
	mov r0, r5
	add r1, fp, r6
	mov r2, r4
	bl MI_CpuCopy8
	add r7, r7, #1
	add r6, r6, r4
	cmp r7, r8
	blt _022E7960
_022E79A8:
	add r0, sp, #0x20
	mov r1, #0
	strb r1, [r0, r6]
	bl DWCi_GetMatchCnt
	ldr r0, [r0]
	ldr r2, [sp, #4]
	add r3, sp, #0x20
	mov r1, sl
	bl DWCi_SendGPBuddyMsgCommand
	mov r4, r0
_022E79D0:
	cmp sl, #2
	cmpne sl, #6
	beq _022E79EC
	add r0, sl, #0xf8
	and r0, r0, #0xff
	cmp r0, #1
	bhi _022E7A5C
_022E79EC:
	bl DWCi_GetMatchCnt
	strb sl, [r0, #0x3cc]
	bl DWCi_GetMatchCnt
	add r1, r0, #0x300
	ldr r0, [sp, #0xc]
	strh r0, [r1, #0xce]
	bl DWCi_GetMatchCnt
	ldr r1, [sp, #8]
	str r1, [r0, #0x3d0]
	bl DWCi_GetMatchCnt
	ldr r1, [sp, #4]
	str r1, [r0, #0x454]
	bl DWCi_GetMatchCnt
	str r8, [r0, #0x458]
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl OS_GetTick
	str r0, [r5, #0x45c]
	cmp sb, #0
	str r1, [r5, #0x460]
	cmpne r8, #0
	beq _022E7A5C
	bl DWCi_GetMatchCnt
	mov r1, r0
	mov r0, sb
	add r1, r1, #0x3d4
	mov r2, r8, lsl #2
	bl MIi_CpuCopy32
_022E7A5C:
	mov r0, r4
	add sp, sp, #0x220
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022E7A68: .word ov00_0231A1C0
_022E7A6C: .word ov00_0231A2A0
	arm_func_end DWCi_SendMatchCommand

	arm_func_start Dwci_SendSbMsgCommand
Dwci_SendSbMsgCommand: ; 0x022E7A70
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x98
	ldr r5, [sp, #0xb8]
	mov r4, r0
	cmp r5, #0x20
	movhi r5, #0x20
	cmp r3, #0
	cmpne r5, #0
	mov r8, r1
	mov r7, r2
	moveq r5, #0
	beq _022E7AB0
	add r1, sp, #0x18
	mov r0, r3
	mov r2, r5, lsl #2
	bl MIi_CpuCopy32
_022E7AB0:
	ldr r2, _022E7B84 ; =ov00_0231A2A4
	mov r0, r5, lsl #2
	ldrb r1, [r2, #4]
	ldrb r6, [r2]
	add sb, sp, #4
	ldrb r5, [r2, #1]
	ldrb r3, [r2, #2]
	ldrb r2, [r2, #3]
	strb r1, [sb, #4]
	mov r1, #3
	strb r6, [sb]
	strb r5, [sb, #1]
	strb r3, [sb, #2]
	strb r2, [sb, #3]
	str r1, [sp, #8]
	strb r4, [sp, #0xc]
	strb r0, [sp, #0xd]
	bl DWCi_GetMatchCnt
	ldrh r0, [r0, #0x1a]
	strh r0, [sp, #0xe]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1c]
	str r0, [sp, #0x10]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x200]
	mov r6, #0
	str r0, [sp, #0x14]
	mov r4, r6
_022E7B20:
	bl DWCi_GetMatchCnt
	mov r5, r0
	mov r0, r8
	mov r1, r4
	mov r2, r4
	bl Gt2AddressToString
	mov r1, r0
	ldrb r0, [sp, #0xd]
	mov r2, r7
	mov r3, sb
	add r0, r0, #0x14
	str r0, [sp]
	ldr r0, [r5, #0xe4]
	bl ServerBrowserSendMessageToServerA
	cmp r0, #0
	addeq sp, sp, #0x98
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	cmp r0, #2
	addne sp, sp, #0x98
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r6, r6, #1
	cmp r6, #5
	blt _022E7B20
	add sp, sp, #0x98
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022E7B84: .word ov00_0231A2A4
	arm_func_end Dwci_SendSbMsgCommand

	arm_func_start DWCi_SendGPBuddyMsgCommand
DWCi_SendGPBuddyMsgCommand: ; 0x022E7B88
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x208
	mov sb, r0
	mov r8, r2
	mov r7, r3
	mov r0, #3
	mov r5, r1
	str r0, [sp]
	ldr r4, _022E7C3C ; =ov00_0231A2BC
	ldr r2, _022E7C40 ; =ov00_0231A2AC
	ldr r3, _022E7C44 ; =ov00_0231A2B4
	add r0, sp, #8
	mov r1, #0x200
	str r4, [sp, #4]
	bl OS_SNPrintf
	mov r4, r0
	add r2, sp, #8
	add r1, sp, #9
	strb r5, [r2, r4]
	mov r0, #0
	strb r0, [r1, r4]
	cmp r7, #0
	add r6, r1, r4
	beq _022E7C24
	mov r0, r7
	bl strlen
	mov r5, r0
	add r0, r4, #2
	add r0, r0, r5
	cmp r0, #0x200
	ldrhi r0, _022E7C48 ; =0x000001FF
	addhi r1, r4, #1
	subhi r5, r0, r1
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl MI_CpuCopy8
	mov r0, #0
	strb r0, [r6, r5]
_022E7C24:
	add r2, sp, #8
	mov r0, sb
	mov r1, r8
	bl GpSendBuddyMessageA
	add sp, sp, #0x208
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022E7C3C: .word ov00_0231A2BC
_022E7C40: .word ov00_0231A2AC
_022E7C44: .word ov00_0231A2B4
_022E7C48: .word 0x000001FF
	arm_func_end DWCi_SendGPBuddyMsgCommand

	arm_func_start DWCi_GetGPBuddyAdditionalMsg
DWCi_GetGPBuddyAdditionalMsg: ; 0x022E7C4C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov sb, r1
	mov r4, r0
	mov r8, r2
	mov r0, sb
	mov r1, #0
	bl strchr
	mov r6, r0
	cmp r8, #0
	mov r7, #0
	ble _022E7CA4
	mov r5, #0x2f
_022E7C7C:
	mov r0, sb
	mov r1, r5
	bl strchr
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r7, r7, #1
	cmp r7, r8
	add sb, r0, #1
	blt _022E7C7C
_022E7CA4:
	mov r0, sb
	mov r1, #0x2f
	bl strchr
	cmp r0, #0
	moveq r0, r6
	cmp sb, r0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	sub r5, r0, sb
	mov r0, sb
	mov r1, r4
	mov r2, r5
	bl MI_CpuCopy8
	mov r1, #0
	mov r0, r5
	strb r1, [r4, r5]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end DWCi_GetGPBuddyAdditionalMsg

	arm_func_start DWCi_ProcessRecvMatchCommand
DWCi_ProcessRecvMatchCommand: ; 0x022E7CE8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x118
	mov sb, r0
	mov r8, r1
	mov r7, r2
	mov sl, r3
	ldr r6, [sp, #0x138]
	ldr r5, [sp, #0x13c]
	mov r4, #0
	bl DWCi_GetMatchCnt
	cmp r0, #0
	beq _022E7D28
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0
	bne _022E7D34
_022E7D28:
	add sp, sp, #0x118
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E7D34:
	bl Dwc_GetState
	cmp r0, #5
	bne _022E7D64
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #1
	bne _022E7D64
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	cmp r8, r0
	bne _022E7D64
	bl DWCi_InitClWaitTimeout
_022E7D64:
	cmp sb, #0x40
	bgt _022E7E00
	bge _022E8B44
	cmp sb, #0x20
	addls pc, pc, sb, lsl #2
	b _022E8BB8
_022E7D7C: ; jump table
	b _022E8BB8 ; case 0
	b _022E7E08 ; case 1
	b _022E7FD8 ; case 2
	b _022E81AC ; case 3
	b _022E820C ; case 4
	b _022E832C ; case 5
	b _022E83A8 ; case 6
	b _022E84B8 ; case 7
	b _022E85D0 ; case 8
	b _022E8750 ; case 9
	b _022E87A4 ; case 10
	b _022E7E08 ; case 11
	b _022E884C ; case 12
	b _022E88C0 ; case 13
	b _022E88C0 ; case 14
	b _022E88C0 ; case 15
	b _022E88E4 ; case 16
	b _022E8934 ; case 17
	b _022E89D4 ; case 18
	b _022E8A30 ; case 19
	b _022E8BB8 ; case 20
	b _022E8BB8 ; case 21
	b _022E8BB8 ; case 22
	b _022E8BB8 ; case 23
	b _022E8BB8 ; case 24
	b _022E8BB8 ; case 25
	b _022E8BB8 ; case 26
	b _022E8BB8 ; case 27
	b _022E8BB8 ; case 28
	b _022E8BB8 ; case 29
	b _022E8BB8 ; case 30
	b _022E8BB8 ; case 31
	b _022E8A48 ; case 32
_022E7E00:
	cmp sb, #0x41
	b _022E8BB8
_022E7E08:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	beq _022E7E28
	ldr r0, [r6, #8]
	ldr r7, [r6, #4]
	mov r0, r0, lsl #0x10
	mov sl, r0, lsr #0x10
_022E7E28:
	cmp sb, #0xb
	moveq r0, #1
	movne r0, #0
	str r0, [sp]
	ldr r3, [r6]
	mov r0, r8
	mov r1, r7
	mov r2, sl
	bl Dwci_CheckResvCommand
	mov r5, r0
	cmp r5, #2
	bne _022E7F4C
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1dc]
	mov r0, r8
	mov r1, r7
	mov r2, sl
	bl DWCi_ProcessResvOK
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	addne sp, sp, #0x118
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	bne _022E7ED0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x46c]
	cmp r0, #0
	beq _022E7ED0
	bl DWCi_GetMatchCnt
	mov r6, r0
	mov r0, r8
	bl Dwci_GetFriendListIndex
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x470]
	ldr r2, [r6, #0x46c]
	mov r0, r4
	blx r2
_022E7ED0:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	mov r4, #1
	str r0, [sp, #0x14]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	cmp r0, #1
	blt _022E7F18
	add r6, sp, #0x14
_022E7EF4:
	bl DWCi_GetMatchCnt
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #0xf4]
	str r0, [r6, r4, lsl #2]
	add r4, r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	cmp r4, r0
	ble _022E7EF4
_022E7F18:
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x1c]
	add r0, sp, #0x14
	str r1, [r0, r4, lsl #2]
	bl DWCi_GetMatchCnt
	ldrh r2, [r0, #0x1a]
	add r3, r4, #1
	add r1, sp, #0x14
	mov r0, #0xb
	str r2, [r1, r3, lsl #2]
	add r4, r4, #2
	bl DWCi_SetMatchStatus
	b _022E7F98
_022E7F4C:
	cmp r5, #3
	bne _022E7F98
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x16]
	cmp r0, #0
	beq _022E7F98
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldrb r1, [r6, #0x14]
	ldrb r0, [r0, #0x16]
	cmp r1, r0
	bne _022E7F98
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	moveq r0, #0x10
	streq r0, [sp, #0x14]
	moveq r4, #1
_022E7F98:
	cmp r5, #0xff
	beq _022E8BB8
	add r1, sp, #0x14
	str r1, [sp]
	mov r0, r5
	mov r1, r8
	mov r2, r7
	mov r3, sl
	str r4, [sp, #4]
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	beq _022E8BB8
	add sp, sp, #0x118
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E7FD8:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #4
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x204]
	cmp r8, r0
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x208]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a7]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1c8]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1bc]
	bl DWCi_GetMatchCnt
	ldr r1, [r6]
	add r1, r6, r1, lsl #2
	ldr r1, [r1, #4]
	str r1, [r0, #0x24]
	bl DWCi_GetMatchCnt
	ldr r1, [r6]
	add r1, r6, r1, lsl #2
	ldr r1, [r1, #8]
	strh r1, [r0, #0xa4]
	bl DWCi_GetMatchCnt
	ldr r1, [r6]
	add r1, r6, r1, lsl #2
	ldr r1, [r1, #4]
	str r1, [r0, #0x1b8]
	bl DWCi_GetMatchCnt
	ldr r1, [r6]
	add r0, r0, #0x100
	add r1, r6, r1, lsl #2
	ldr r1, [r1, #8]
	strh r1, [r0, #0xb4]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E8100
	ldr r1, [r6]
	add r0, r6, #4
	bl DWCi_AreAllBuddies
	cmp r0, #0
	beq _022E80C0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #0
	beq _022E8100
	mov r0, r8
	mov r1, r6
	bl DWCi_MakeBackupServerData
	b _022E8100
_022E80C0:
	mov r0, r8
	bl DWCi_CancelReservation
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	addne sp, sp, #0x118
	mov r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	mov r1, r0
	mov r2, r8
	bl Dwci_SendResvCommandToFriend
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	beq _022E8BB8
	add sp, sp, #0x118
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E8100:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022E8184
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #0
	beq _022E8144
	mov r0, r8
	mov r1, r6
	bl DWCi_MakeBackupServerData
	bl DWCi_ChangeToClient
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	addne sp, sp, #0x118
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E8144:
	mov r0, #6
	bl DWCi_SetMatchStatus
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	mov r1, #0
	bl ServerBrowserGetServer
	mov r2, r0
	mov r0, #0
	mov r1, r0
	bl DWCi_NNStartupAsync
	bl DWCi_HandleNNError
	cmp r0, #0
	beq _022E8BB8
	add sp, sp, #0x118
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E8184:
	mov r0, #5
	bl DWCi_SetMatchStatus
	mov r0, r8
	bl DWCi_SBUpdateAsync
	bl DWCi_HandleSBError
	cmp r0, #0
	beq _022E8BB8
	add sp, sp, #0x118
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E81AC:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #4
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x204]
	cmp r8, r0
	bne _022E8BB8
	cmp r5, #0
	ble _022E81F8
	ldr r0, [r6]
	cmp r0, #0x10
	bne _022E81F8
	mov r0, #0xd
	mov r1, #0
	bl DWCi_StopMatching
	add sp, sp, #0x118
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E81F8:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x204]
	bl DWCi_RetryReserving
	add sp, sp, #0x118
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E820C:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #4
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x204]
	cmp r8, r0
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0x1cc]
	str r1, [r4, #0x1d0]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x208]
	cmp r0, #0
	beq _022E8260
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a7]
	cmp r0, #0x10
	blo _022E8270
_022E8260:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	bne _022E82B4
_022E8270:
	bl DWCi_GetMatchCnt
	mov r1, #1
	str r1, [r0, #0x1bc]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0x1c0]
	str r1, [r4, #0x1c4]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	beq _022E8BB8
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x1a7]
	add r1, r1, #1
	strb r1, [r0, #0x1a7]
	b _022E8BB8
_022E82B4:
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x208]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a7]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022E8308
	mov r0, #3
	bl DWCi_SetMatchStatus
	bl DWCi_GetMatchCnt
	mov r1, #1
	str r1, [r0, #0xe8]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0xec]
	str r1, [r4, #0xf0]
	b _022E8BB8
_022E8308:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E8BB8
	mov r1, #0
	mov r2, r1
	mov r0, #1
	bl Dwci_SendResvCommandToFriend
	b _022E8BB8
_022E832C:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x17]
	cmp r0, #0
	beq _022E8BB8
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20]
	cmp r8, r0
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	bne _022E838C
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	bne _022E838C
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf8]
	cmp r8, r0
	bne _022E838C
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2CloseAllConnectionsHard
_022E838C:
	mov r0, r8
	bl DWCi_CancelPreConnectedServerProcess
	cmp r0, #0
	bne _022E8BB8
	add sp, sp, #0x118
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E83A8:
	ldr r0, [r6, #4]
	ldr r5, [r6]
	mov r0, r0, lsl #0x10
	mov r4, r0, lsr #0x10
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #1
	bne _022E83D4
	mov r0, #6
	bl DWCi_SetMatchStatus
	b _022E8404
_022E83D4:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #6
	beq _022E83F4
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xb
	bne _022E8BB8
_022E83F4:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20]
	cmp r8, r0
	bne _022E8BB8
_022E8404:
	bl DWCi_GetMatchCnt
	mov r1, #0xff
	strb r1, [r0, #0x3cc]
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r0, #1
	add r0, r6, r0, lsl #2
	ldr r0, [r0, #0xf4]
	cmp r8, r0
	beq _022E8450
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r0, #1
	add r0, r6, r0, lsl #2
	str r8, [r0, #0xf4]
_022E8450:
	mov r1, r4, asr #8
	mov r0, r4, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	str r5, [sp, #0xc]
	strh r0, [sp, #0xa]
	bl DWCi_GetMatchCnt
	mov r1, #1
	strb r1, [r0, #0x194]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2GetSocketSOCKET
	mov r4, r0
	bl DWCi_GetMatchCnt
	add r3, r0, #0x194
	mov r1, r4
	mov r0, #0
	add r2, sp, #8
	bl Dwci_NnCompletedCallback
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x18c]
	str r1, [r0, #0x190]
	b _022E8BB8
_022E84B8:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #1
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	cmp r8, r0
	bne _022E8BB8
	ldr r0, [r6]
	str r0, [sp, #0x10]
	ldr r0, [r6, #4]
	and r4, r0, #0xff
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E854C
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a6]
	cmp r0, #0
	bne _022E854C
	ldr r0, [sp, #0x10]
	bl DWCi_IsFriendByIdxList
	str r0, [sp, #0x14]
	add r0, sp, #0x14
	str r0, [sp]
	mov r5, #1
	mov r1, r8
	mov r2, r7
	mov r3, sl
	mov r0, #0x20
	str r5, [sp, #4]
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	addne sp, sp, #0x118
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E854C:
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	ldr r1, [sp, #0x10]
	add r0, r0, #1
	add r0, r5, r0, lsl #2
	str r1, [r0, #0xf4]
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	add r0, r0, #1
	add r0, r5, r0
	strb r4, [r0, #0x2d0]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	bl qr2_send_statechanged
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x46c]
	cmp r0, #0
	beq _022E8BB8
	bl DWCi_GetMatchCnt
	mov r5, r0
	ldr r0, [sp, #0x10]
	bl Dwci_GetFriendListIndex
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x470]
	ldr r2, [r5, #0x46c]
	mov r0, r4
	blx r2
	b _022E8BB8
_022E85D0:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #1
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	cmp r8, r0
	bne _022E8BB8
	ldr r0, [r6]
	str r0, [sp, #0x10]
	cmp r0, #0
	bne _022E8638
	ldr r5, [r6, #4]
	ldr r4, [r6, #8]
	bl DWCi_GetMatchCnt
	add r0, r5, r0
	strb r4, [r0, #0x2d0]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r2, [r0, #0x200]
	add r1, r4, r5, lsl #2
	mov r0, #3
	str r2, [r1, #0xf4]
	bl Dwci_PostProcessConnection
	b _022E8BB8
_022E8638:
	ldr r0, [r6, #8]
	ldr r5, [r6, #4]
	and r4, r0, #0xff
	bl DWCi_GetMatchCnt
	add r0, r0, r5, lsl #2
	ldr r1, [sp, #0x10]
	ldr r0, [r0, #0xf4]
	cmp r1, r0
	bne _022E86B8
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	sub r0, r0, #1
	cmp r5, r0
	bne _022E86B8
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	add r1, sp, #0x10
	str r1, [sp]
	mov r1, #1
	str r1, [sp, #4]
	ldrh r3, [r0, #0xa4]
	ldr r2, [r4, #0x24]
	mov r1, r8
	mov r0, #9
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	beq _022E8BB8
	add sp, sp, #0x118
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E86B8:
	bl DWCi_GetMatchCnt
	ldr r1, [sp, #0x10]
	add r0, r0, r5, lsl #2
	str r1, [r0, #0xf4]
	bl DWCi_GetMatchCnt
	add r0, r5, r0
	strb r4, [r0, #0x2d0]
	bl DWCi_GetMatchCnt
	ldr r1, [r6, #0xc]
	add r0, r0, r5, lsl #2
	str r1, [r0, #0x24]
	bl DWCi_GetMatchCnt
	ldr r1, [r6, #0x10]
	add r0, r0, r5, lsl #1
	strh r1, [r0, #0xa4]
	bl DWCi_GetMatchCnt
	ldr r1, [r6, #0xc]
	str r1, [r0, #0x1b8]
	bl DWCi_GetMatchCnt
	add r1, r0, #0x100
	ldr r2, [r6, #0x10]
	mov r0, #5
	strh r2, [r1, #0xb4]
	bl DWCi_SetMatchStatus
	ldr r0, [sp, #0x10]
	bl DWCi_SBUpdateAsync
	bl DWCi_HandleSBError
	cmp r0, #0
	addne sp, sp, #0x118
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1c8]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1bc]
	b _022E8BB8
_022E8750:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xd
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a4]
	ldr r1, [r6]
	add r0, r0, #1
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #0xf4]
	cmp r1, r0
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x1a4]
	add r1, r1, #1
	strb r1, [r0, #0x1a4]
	mov r0, #0
	bl Dwci_PostProcessConnection
	b _022E8BB8
_022E87A4:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #1
	beq _022E87C4
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0x12
	bne _022E8BB8
_022E87C4:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	beq _022E87E8
	ldr r1, [r6]
	add r0, r6, #4
	bl DWCi_AreAllBuddies
	cmp r0, #0
	beq _022E8804
_022E87E8:
	bl DWCi_GetMatchCnt
	ldr r1, [r6, #4]
	str r1, [r0, #0x208]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a7]
	b _022E8810
_022E8804:
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x208]
_022E8810:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #0
	beq _022E8834
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2CloseAllConnectionsHard
	b _022E8BB8
_022E8834:
	bl DWCi_ResumeMatching
	cmp r0, #0
	beq _022E8BB8
	add sp, sp, #0x118
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E884C:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	cmp r8, r0
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	beq _022E887C
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E8898
_022E887C:
	mov r0, r8
	bl DWCi_CancelPreConnectedClientProcess
	cmp r0, #0
	bne _022E8BB8
	add sp, sp, #0x118
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E8898:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	str r8, [r0, #0x20c]
	bl DWCi_CloseAllConnectionsByTimeout
	mov r0, #0
	bl DWCi_RestartFromCancel
	b _022E8BB8
_022E88C0:
	ldr r2, [r6]
	mov r0, r8
	mov r1, sb
	bl DWCi_ProcessCancelMatchSynCommand
	cmp r0, #0
	bne _022E8BB8
	add sp, sp, #0x118
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E88E4:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	cmp r8, r0
	addne sp, sp, #0x118
	movne r0, #1
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	cmp r5, #0
	mov r7, #0
	ble _022E8BB8
	mov r4, r7
_022E890C:
	ldr r0, [r6, r7, lsl #2]
	mov r1, r4
	bl DWCi_GetAIDFromProfileID
	cmp r0, #0xff
	beq _022E8924
	bl Dwc_CloseConnectionHard
_022E8924:
	add r7, r7, #1
	cmp r7, r5
	blt _022E890C
	b _022E8BB8
_022E8934:
	ldr r0, _022E8BC4 ; =ov00_02326F48
	ldr r4, [r0]
	cmp r4, #0
	ldrneb r0, [r4]
	cmpne r0, #0
	beq _022E8990
	bl OS_GetTick
	ldr r3, [r4, #0x10]
	ldr r2, [r4, #0x14]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022E8BC8 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldr r2, [r4, #4]
	cmp r1, #0
	cmpeq r0, r2
	movhs r0, #1
	strhs r0, [sp, #0x14]
	bhs _022E8998
_022E8990:
	mov r0, #0
	str r0, [sp, #0x14]
_022E8998:
	add r0, sp, #0x14
	str r0, [sp]
	mov r4, #1
	mov r1, r8
	mov r2, r7
	mov r3, sl
	mov r0, #0x12
	str r4, [sp, #4]
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	beq _022E8BB8
	add sp, sp, #0x118
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E89D4:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0x13
	bne _022E8BB8
	mov r0, r8
	mov r1, #0
	bl DWCi_GetAIDFromProfileID
	cmp r0, #0xff
	beq _022E8BB8
	ldr r1, _022E8BC4 ; =ov00_02326F48
	mov r4, #1
	ldr r3, [r1]
	ldr r2, [r3, #8]
	orr r2, r2, r4, lsl r0
	str r2, [r3, #8]
	ldr r2, [r6]
	cmp r2, #0
	beq _022E8BB8
	ldr r2, [r1]
	ldr r1, [r2, #0xc]
	orr r0, r1, r4, lsl r0
	str r0, [r2, #0xc]
	b _022E8BB8
_022E8A30:
	mov r0, #0xc
	mov r1, #0
	bl DWCi_StopMatching
	add sp, sp, #0x118
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E8A48:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E8BB8
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a6]
	cmp r0, #0
	bne _022E8BB8
	mov r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022E8BB8
_022E8A7C:
	bl DWCi_GetMatchCnt
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #0xf4]
	cmp r8, r0
	bne _022E8B2C
	ldr r0, [r6]
	cmp r0, #0
	bne _022E8B04
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xb
	beq _022E8ABC
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xc
	bne _022E8AD4
_022E8ABC:
	bl DWCi_InvalidateReservation
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	addne sp, sp, #0x118
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E8AD4:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x19c]
	cmp r0, #0
	beq _022E8AFC
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x19c]
	bl NNCancel
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x19c]
_022E8AFC:
	bl DWCi_RestartFromTimeout
	b _022E8BB8
_022E8B04:
	bl DWCi_GetMatchCnt
	mov r4, r0
	mov r0, r8
	mov r1, #0
	bl DWCi_GetAIDFromProfileID
	ldr r2, [r4, #0x1dc]
	mov r1, #1
	orr r0, r2, r1, lsl r0
	str r0, [r4, #0x1dc]
	b _022E8BB8
_022E8B2C:
	add r4, r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r4, r0
	ble _022E8A7C
	b _022E8BB8
_022E8B44:
	mov r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022E8BB8
_022E8B58:
	bl DWCi_GetMatchCnt
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #0xf4]
	cmp r8, r0
	bne _022E8BA4
	mov r4, #0
	str r4, [sp]
	mov r1, r8
	mov r2, r7
	mov r3, sl
	mov r0, #0x41
	str r4, [sp, #4]
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	beq _022E8BB8
	add sp, sp, #0x118
	mov r0, r4
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022E8BA4:
	add r4, r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r4, r0
	ble _022E8B58
_022E8BB8:
	mov r0, #1
	add sp, sp, #0x118
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022E8BC4: .word ov00_02326F48
_022E8BC8: .word 0x000082EA
	arm_func_end DWCi_ProcessRecvMatchCommand

	arm_func_start Dwci_CheckResvCommand
Dwci_CheckResvCommand: ; 0x022E8BCC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	beq _022E8C4C
	cmp r0, #1
	beq _022E8C04
	cmp r0, #2
	beq _022E8E28
	b _022E8EEC
_022E8C04:
	bl DWCi_GetMatchCnt
	ldr r0, [r0]
	mov r1, r8
	bl GpIsBuddy
	cmp r0, #0
	beq _022E8C30
	mov r0, r8
	bl Dwci_GetFriendListIndex
	mvn r1, #0
	cmp r0, r1
	bne _022E8C38
_022E8C30:
	mov r4, #0xff
	b _022E8EEC
_022E8C38:
	mov r0, r8
	bl DWCi_IsFriendByIdxList
	cmp r0, #0
	moveq r4, #3
	beq _022E8EEC
_022E8C4C:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r5, r0
	bne _022E8CB4
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a9]
	cmp r0, #0
	bne _022E8CB4
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r1, [r4, #0x14]
	ldrb r0, [r0, #0x16]
	cmp r1, r0
	beq _022E8CB4
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x17]
	cmp r0, #0
	beq _022E8D18
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r1, [r4, #0x20]
	ldr r0, [r0, #0x200]
	cmp r1, r0
	bne _022E8D18
_022E8CB4:
	mov r4, #3
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022E8EEC
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	ldr r0, [r0, #0xb4]
	cmp r0, #0
	bne _022E8EEC
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x17]
	cmp r0, #0
	beq _022E8EEC
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldr r1, [r5, #0x20]
	ldr r0, [r0, #0x200]
	cmp r1, r0
	bne _022E8EEC
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	bl qr2_send_statechanged
	b _022E8EEC
_022E8D18:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #3
	beq _022E8D38
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #4
	bne _022E8D64
_022E8D38:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1c]
	cmp r0, #0
	bne _022E8D58
	bl DWCi_GetMatchCnt
	ldrh r0, [r0, #0x1a]
	cmp r0, #0
	beq _022E8D64
_022E8D58:
	cmp r7, #0
	cmpeq r6, #0
	bne _022E8D6C
_022E8D64:
	mov r4, #4
	b _022E8EEC
_022E8D6C:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x204]
	cmp r0, #0
	beq _022E8E20
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x204]
	cmp r8, r0
	bne _022E8DC8
	ldr r0, [sp, #0x18]
	cmp r0, #0
	bne _022E8DB8
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x200]
	cmp r0, r8
	bge _022E8DC0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x208]
	cmp r8, r0
	beq _022E8DC0
_022E8DB8:
	mov r4, #2
	b _022E8EEC
_022E8DC0:
	mov r4, #0xff
	b _022E8EEC
_022E8DC8:
	ldr r0, [sp, #0x18]
	cmp r0, #0
	bne _022E8DF4
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x200]
	cmp r0, r8
	bge _022E8E18
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x208]
	cmp r0, #0
	bne _022E8E18
_022E8DF4:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x204]
	bl DWCi_CancelReservation
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	movne r0, #0xff
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	mov r4, #2
	b _022E8EEC
_022E8E18:
	mov r4, #3
	b _022E8EEC
_022E8E20:
	mov r4, #2
	b _022E8EEC
_022E8E28:
	bl DWCi_GetMatchCnt
	ldr r0, [r0]
	mov r1, r8
	bl GpIsBuddy
	cmp r0, #0
	beq _022E8E54
	mov r0, r8
	bl Dwci_GetFriendListIndex
	mvn r1, #0
	cmp r0, r1
	bne _022E8E5C
_022E8E54:
	mov r4, #0xff
	b _022E8EEC
_022E8E5C:
	cmp r5, #3
	bne _022E8E80
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r1, [r4, #0x14]
	ldrb r0, [r0, #0x16]
	cmp r1, r0
	bne _022E8E88
_022E8E80:
	mov r4, #3
	b _022E8EEC
_022E8E88:
	ldr r0, _022E8EF4 ; =ov00_02326F48
	ldrb r1, [r0, #0x1c]
	cmp r1, #1
	ldreqb r0, [r0, #0x1d]
	cmpeq r0, #1
	moveq r4, #0x13
	beq _022E8EEC
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xa
	bne _022E8EE0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1c]
	cmp r0, #0
	bne _022E8ED4
	bl DWCi_GetMatchCnt
	ldrh r0, [r0, #0x1a]
	cmp r0, #0
	beq _022E8EE0
_022E8ED4:
	cmp r7, #0
	cmpeq r6, #0
	bne _022E8EE8
_022E8EE0:
	mov r4, #4
	b _022E8EEC
_022E8EE8:
	mov r4, #2
_022E8EEC:
	mov r0, r4
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022E8EF4: .word ov00_02326F48
	arm_func_end Dwci_CheckResvCommand

	arm_func_start DWCi_ProcessResvOK
DWCi_ProcessResvOK: ; 0x022E8EF8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x10
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x17]
	cmp r0, #0
	beq _022E8F34
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20]
	cmp r6, r0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022E8F34:
	bl DWCi_GetMatchCnt
	mov r1, #1
	strb r1, [r0, #0x17]
	bl DWCi_GetMatchCnt
	str r6, [r0, #0x20]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1bc]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1c8]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	bl qr2_send_statechanged
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x204]
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	add r0, r0, #1
	add r0, r7, r0, lsl #2
	str r6, [r0, #0xf4]
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	add r0, r0, #1
	add r0, r7, r0, lsl #2
	str r5, [r0, #0x24]
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	add r0, r0, #1
	add r0, r7, r0, lsl #1
	strh r4, [r0, #0xa4]
	bl DWCi_GetMatchCnt
	str r5, [r0, #0x1b8]
	bl DWCi_GetMatchCnt
	add r0, r0, #0x100
	strh r4, [r0, #0xb4]
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetAIDFromList
	ldrb r1, [r4, #0x14]
	add r1, r1, #1
	add r1, r5, r1
	strb r0, [r1, #0x2d0]
	str r6, [sp, #8]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	mov r7, #1
	add r0, r0, #1
	add r0, r4, r0
	ldrb r0, [r0, #0x2d0]
	str r0, [sp, #0xc]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	cmp r0, #1
	blt _022E90A4
	add r6, sp, #8
	mov r5, #2
	mov r4, #7
_022E9048:
	bl DWCi_GetMatchCnt
	mov sb, r0
	bl DWCi_GetMatchCnt
	mov r8, r0
	bl DWCi_GetMatchCnt
	str r6, [sp]
	str r5, [sp, #4]
	add r0, r0, r7, lsl #1
	add r1, sb, r7, lsl #2
	add r2, r8, r7, lsl #2
	ldrh r3, [r0, #0xa4]
	ldr r1, [r1, #0xf4]
	ldr r2, [r2, #0x24]
	mov r0, r4
	bl DWCi_SendMatchCommand
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r7, r7, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	cmp r7, r0
	ble _022E9048
_022E90A4:
	mov r0, #1
	bl DWCi_InitOptMinCompParam
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end DWCi_ProcessResvOK

	arm_func_start DWCi_MakeBackupServerData
DWCi_MakeBackupServerData: ; 0x022E90B8
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r1
	ldr r1, [r5]
	mov r6, r0
	add r4, r1, #2
	cmp r4, #2
	bls _022E90F0
	bl DWCi_GetMatchCnt
	mov r1, r0
	sub r2, r4, #2
	add r0, r5, #4
	add r1, r1, #0x350
	mov r2, r2, lsl #2
	bl MIi_CpuCopy32
_022E90F0:
	bl DWCi_GetMatchCnt
	sub r1, r4, #1
	str r1, [r0, #0x348]
	bl DWCi_GetMatchCnt
	str r6, [r0, #0x34c]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWCi_MakeBackupServerData

	arm_func_start DWCi_HandleMatchCommandError
DWCi_HandleMatchCommandError: ; 0x022E9108
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	mov r0, r4
	bne _022E912C
	bl DWCi_HandleSBError
	ldmia sp!, {r4, pc}
_022E912C:
	bl Dwci_HandleGpError_Match
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_HandleMatchCommandError

	arm_func_start Dwci_SendResvCommand
Dwci_SendResvCommand: ; 0x022E9134
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x14
	mov r5, r0
	cmp r1, #0
	bne _022E9168
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1c]
	cmp r0, #0
	bne _022E91A8
	bl DWCi_GetMatchCnt
	ldrh r0, [r0, #0x1a]
	cmp r0, #0
	bne _022E91A8
_022E9168:
	bl DWCi_GetMatchCnt
	mov r1, #1
	str r1, [r0, #0x1bc]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0x1c0]
	str r1, [r4, #0x1c4]
	bl DWCi_GetMatchCnt
	str r5, [r0, #0xf4]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x204]
	add sp, sp, #0x14
	mov r0, r1
	ldmia sp!, {r4, r5, r6, r7, pc}
_022E91A8:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022E922C
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	mov r1, #0
	bl ServerBrowserGetServer
	mov r6, r0
	bl DWCi_GetMatchCnt
	mov r4, r0
	ldr r1, _022E92E8 ; =ov00_0231A208
	mov r0, r6
	mov r2, #0
	bl SbServerGetIntValueA
	str r0, [r4, #0xf4]
	bl DWCi_GetMatchCnt
	mov r4, r0
	mov r0, r6
	bl SBServerGetPublicInetAddress
	str r0, [r4, #0x24]
	bl DWCi_GetMatchCnt
	mov r4, r0
	mov r0, r6
	bl SBServerGetPublicQueryPort
	strh r0, [r4, #0xa4]
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	mov r4, #1
	str r0, [r6, #0x204]
	b _022E9268
_022E922C:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E9244
	bl DWCi_GetMatchCnt
	str r5, [r0, #0xf4]
_022E9244:
	bl DWCi_GetMatchCnt
	str r5, [r0, #0x204]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1c]
	str r0, [sp, #0xc]
	bl DWCi_GetMatchCnt
	ldrh r0, [r0, #0x1a]
	mov r4, #3
	str r0, [sp, #0x10]
_022E9268:
	bl DWCi_GetMatchCnt
	ldr r1, _022E92EC ; =0x00001770
	str r1, [r0, #0x1c8]
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl OS_GetTick
	str r0, [r6, #0x1cc]
	str r1, [r6, #0x1d0]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1bc]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x208]
	cmp r0, #0
	movne r7, #0xb
	moveq r7, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	str r0, [sp, #8]
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	add r2, sp, #8
	stmia sp, {r2, r4}
	mov r3, r0
	ldrh r3, [r3, #0xa4]
	ldr r2, [r6, #0x24]
	mov r1, r5
	mov r0, r7
	bl DWCi_SendMatchCommand
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_022E92E8: .word ov00_0231A208
_022E92EC: .word 0x00001770
	arm_func_end Dwci_SendResvCommand

	arm_func_start Dwci_SendResvCommandToFriend
Dwci_SendResvCommandToFriend: ; 0x022E92F0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x22c
	movs r4, r1
	mov r8, r0
	mov fp, r2
	beq _022E9314
	bl DWCi_GetMatchCnt
	ldrb r6, [r0, #0x1a5]
	b _022E9344
_022E9314:
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x344]
	ldrb r1, [r5, #0x1a5]
	sub r0, r0, #1
	cmp r1, r0
	movge r6, #0
	bge _022E9344
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a5]
	add r6, r0, #1
_022E9344:
	cmp r4, #0
	mov r5, #0
	moveq r7, #1
	movne r7, r5
_022E9354:
	cmp r7, #0
	cmpeq r5, #0
	beq _022E9398
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x1a5]
	add r1, r1, #1
	strb r1, [r0, #0x1a5]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r1, [r4, #0x1a5]
	ldr r0, [r0, #0x344]
	cmp r1, r0
	blt _022E9398
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a5]
_022E9398:
	cmp r5, #0
	beq _022E93E8
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a5]
	cmp r6, r0
	bne _022E93E8
	bl DWCi_GetMatchCnt
	ldr r1, _022E95A8 ; =0x00000BB8
	str r1, [r0, #0x1c8]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0x1cc]
	str r1, [r4, #0x1d0]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1bc]
	add sp, sp, #0x22c
	mov r0, r1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022E93E8:
	mov r5, #1
	bl DWCi_GetUserData
	mov sl, r0
	bl DWCi_GetMatchCnt
	mov sb, r0
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	mov r1, r0
	ldrb r2, [r1, #0x1a5]
	ldr r3, [sb, #0x2fc]
	mov r1, #0xc
	add r2, r4, r2
	ldrb r2, [r2, #0x304]
	mov r0, sl
	mla r1, r2, r1, r3
	bl Dwc_GetGsProfileId
	movs r4, r0
	mvnne r0, #0
	cmpne r4, r0
	beq _022E9354
	bl DWCi_GetMatchCnt
	mov sl, r0
	bl DWCi_GetMatchCnt
	mov sb, r0
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x1a5]
	ldr r2, [sl, #0x2fc]
	mov r0, #0xc
	add r1, sb, r1
	ldrb r1, [r1, #0x304]
	mla r0, r1, r0, r2
	bl DWCi_Acc_IsValidFriendData
	cmp r0, #0
	beq _022E9354
	mov sb, r5
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022E94B0
_022E9488:
	bl DWCi_GetMatchCnt
	add r0, r0, sb, lsl #2
	ldr r0, [r0, #0xf4]
	cmp r4, r0
	beq _022E94B0
	add sb, sb, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp sb, r0
	ble _022E9488
_022E94B0:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp sb, r0
	ble _022E9354
	bl DWCi_GetMatchCnt
	ldr r0, [r0]
	add r2, sp, #4
	mov r1, r4
	bl GpGetBuddyIndex
	mov sb, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0]
	ldr r1, [sp, #4]
	add r2, sp, #0x18
	bl GpGetBuddyStatus
	orrs r0, sb, r0
	ldreq r0, [sp, #0x1c]
	cmpeq r0, #4
	bne _022E9354
	ldr r0, _022E95AC ; =ov00_0231A1CC
	add r1, sp, #0xc
	add r2, sp, #0x20
	mov r3, #0x2f
	bl Dwc_GetCommonValueString
	mov sl, r0
	ldr r0, _022E95B0 ; =ov00_0231A1C4
	add r1, sp, #8
	add r2, sp, #0x20
	mov r3, #0x2f
	bl Dwc_GetCommonValueString
	mov sb, r0
	ldr r0, _022E95B4 ; =ov00_0231A1C8
	add r1, sp, #0
	add r2, sp, #0x20
	mov r3, #0x2f
	bl Dwc_GetCommonValueString
	cmp sl, #0
	cmpgt sb, #0
	cmpgt r0, #0
	ble _022E9354
	add r0, sp, #0xc
	mov r1, #0
	mov r2, #0xa
	bl strtoul
	cmp r0, #3
	bne _022E9354
	add r0, sp, #8
	mov r1, #0
	mov r2, #0xa
	bl strtoul
	mov sb, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x16]
	cmp sb, r0
	bne _022E9354
	cmp r4, fp
	moveq r8, #1
	mov r0, r4
	mov r1, r8
	bl Dwci_SendResvCommand
	add sp, sp, #0x22c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022E95A8: .word 0x00000BB8
_022E95AC: .word ov00_0231A1CC
_022E95B0: .word ov00_0231A1C4
_022E95B4: .word ov00_0231A1C8
	arm_func_end Dwci_SendResvCommandToFriend

	arm_func_start DWCi_RetryReserving
DWCi_RetryReserving: ; 0x022E95B8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x208]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x204]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a7]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0x1cc]
	str r1, [r4, #0x1d0]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022E962C
	mov r0, #3
	bl DWCi_SetMatchStatus
	mov r0, #0
	bl DWCi_SBUpdateAsync
	bl DWCi_HandleSBError
	cmp r0, #0
	beq _022E9684
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022E962C:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E9660
	mov r0, #0
	mov r1, r0
	mov r2, r5
	bl Dwci_SendResvCommandToFriend
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	beq _022E9684
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022E9660:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	bne _022E9684
	ldr r1, _022E968C ; =0xFFFEC5E6
	mov r0, #6
	bl DWCi_StopMatching
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022E9684:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E968C: .word 0xFFFEC5E6
	arm_func_end DWCi_RetryReserving

	arm_func_start DWCi_CancelReservation
DWCi_CancelReservation: ; 0x022E9690
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r0
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [sp]
	str r1, [sp, #4]
	ldrh r3, [r0, #0xa4]
	ldr r2, [r4, #0x24]
	mov r1, r5
	mov r0, #5
	bl DWCi_SendMatchCommand
	mov r4, r0
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x204]
	mov r0, r4
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_CancelReservation

	arm_func_start DWCi_CancelPreConnectedServerProcess
DWCi_CancelPreConnectedServerProcess: ; 0x022E96E4
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x17]
	cmp r0, #0
	beq _022E971C
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r1, [r4, #0x20]
	ldr r0, [r0, #0x200]
	cmp r1, r0
	moveq r4, #0
	beq _022E9720
_022E971C:
	mov r4, #1
_022E9720:
	cmp r4, #0
	beq _022E974C
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x17]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x20]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	bl qr2_send_statechanged
_022E974C:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #0x1f
	bhs _022E977C
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	mov r1, #0
	add r0, r0, #1
	add r0, r6, r0, lsl #2
	str r1, [r0, #0xf4]
_022E977C:
	bl DWCi_GetMatchCnt
	mov r1, #0xff
	strb r1, [r0, #0x3cc]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x19c]
	cmp r0, #0
	beq _022E97B0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x19c]
	bl NNCancel
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x19c]
_022E97B0:
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	strb r0, [r6, #0x14]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x204]
	cmp r4, #0
	bne _022E97F0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	beq _022E98F8
	bl DWCi_RestartFromTimeout
	b _022E98F8
_022E97F0:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022E982C
	mov r0, #3
	bl DWCi_SetMatchStatus
	bl DWCi_GetMatchCnt
	mov r1, #2
	str r1, [r0, #0xe8]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0xec]
	str r1, [r4, #0xf0]
	b _022E98F8
_022E982C:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E9858
	mov r0, #4
	bl DWCi_SetMatchStatus
	mov r1, #0
	mov r2, r1
	mov r0, #1
	bl Dwci_SendResvCommandToFriend
	b _022E98F8
_022E9858:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	bne _022E98F8
	mov r0, #0xe
	bl DWCi_SetMatchStatus
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1d8]
	bl DWCi_GetMatchCnt
	add r1, r0, #0x100
	mov r2, #0
	mov r0, r5
	strh r2, [r1, #0xb2]
	bl DWCi_CloseCancelHostAsync
	mov r5, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022E98E0
	mov r4, #0xd
_022E98AC:
	bl DWCi_GetMatchCnt
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0xf4]
	mov r1, r4
	bl DWCi_SendCancelMatchSynCommand
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	add r5, r5, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r5, r0
	ble _022E98AC
_022E98E0:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #0
	bne _022E98F8
	mov r0, #2
	bl DWCi_RestartFromCancel
_022E98F8:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWCi_CancelPreConnectedServerProcess

	arm_func_start DWCi_CancelPreConnectedClientProcess
DWCi_CancelPreConnectedClientProcess: ; 0x022E9900
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	bne _022E9940
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #0
	beq _022E992C
	bl DWCi_CloseAllConnectionsByTimeout
_022E992C:
	ldr r1, _022E99BC ; =0xFFFEC5D2
	mov r0, #6
	bl DWCi_StopMatching
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022E9940:
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	strb r0, [r5, #0x14]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x208]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x19c]
	cmp r0, #0
	beq _022E9988
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x19c]
	bl NNCancel
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x19c]
_022E9988:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #0
	beq _022E99A0
	bl DWCi_RestartFromTimeout
	b _022E99B4
_022E99A0:
	mov r0, #4
	bl DWCi_SetMatchStatus
	mov r0, #0
	bl DWCi_RetryReserving
	mov r4, r0
_022E99B4:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E99BC: .word 0xFFFEC5D2
	arm_func_end DWCi_CancelPreConnectedClientProcess

	arm_func_start DWCi_ChangeToClient
DWCi_ChangeToClient: ; 0x022E99C0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	mov r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022E9A58
	mov r5, #0xa
_022E99E0:
	bl DWCi_GetMatchCnt
	mov sb, r0
	bl DWCi_GetMatchCnt
	mov r8, r0
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	add r1, r6, #0x348
	str r1, [sp]
	ldr ip, [r0, #0x348]
	add r3, r7, r4, lsl #1
	add ip, ip, #1
	str ip, [sp, #4]
	add r1, sb, r4, lsl #2
	add r2, r8, r4, lsl #2
	ldrh r3, [r3, #0xa4]
	ldr r1, [r1, #0xf4]
	ldr r2, [r2, #0x24]
	mov r0, r5
	bl DWCi_SendMatchCommand
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r4, r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r4, r0
	ble _022E99E0
_022E9A58:
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x17]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x20]
	bl DWCi_GetMatchCnt
	mov r1, #1
	strb r1, [r0, #0x1a8]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2CloseAllConnectionsHard
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a8]
	mov r0, r1
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end DWCi_ChangeToClient

	arm_func_start Dwci_PostProcessConnection
Dwci_PostProcessConnection: ; 0x022E9AA4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x1c
	cmp r0, #4
	mov r4, #3
	mov r5, #0
	addls pc, pc, r0, lsl #2
	b _022EA12C
_022E9AC0: ; jump table
	b _022E9AD4 ; case 0
	b _022E9E74 ; case 1
	b _022E9EB8 ; case 2
	b _022E9F7C ; case 3
	b _022E9F9C ; case 4
_022E9AD4:
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	ldrb r1, [r6, #0x1a4]
	sub r0, r0, #1
	cmp r1, r0
	bge _022E9B94
	mov r0, #0xd
	bl DWCi_SetMatchStatus
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a4]
	add r0, r0, #1
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #0xf4]
	str r0, [sp, #8]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a4]
	add r0, r0, #1
	str r0, [sp, #0xc]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a4]
	add r0, r0, #1
	add r0, r4, r0
	ldrb r0, [r0, #0x2d0]
	str r0, [sp, #0x10]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a4]
	add r0, r0, #1
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #0x24]
	str r0, [sp, #0x14]
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a4]
	mov r4, #5
	add r0, r0, #1
	add r0, r6, r0, lsl #1
	ldrh r0, [r0, #0xa4]
	str r0, [sp, #0x18]
	b _022E9DE0
_022E9B94:
	bl DWCi_GetMatchCnt
	mov r1, r5
	strb r1, [r0, #0x17]
	bl DWCi_GetMatchCnt
	mov r1, r5
	str r1, [r0, #0x20]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x10]
	bl qr2_send_statechanged
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022E9BD4
	mov r0, r4
	bl DWCi_SetMatchStatus
	b _022E9BF8
_022E9BD4:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E9BF0
	mov r0, #4
	bl DWCi_SetMatchStatus
	b _022E9BF8
_022E9BF0:
	mov r0, #0xa
	bl DWCi_SetMatchStatus
_022E9BF8:
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a4]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	beq _022E9C30
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldrb r1, [r6, #0xd]
	ldrb r0, [r0, #0x16]
	cmp r1, r0
	bne _022E9CE0
_022E9C30:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	bne _022E9C68
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r6, r0, lsl #2
	ldr r0, [r0, #0xf4]
	str r0, [r7, #0x20c]
	b _022E9C88
_022E9C68:
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x20c]
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x200]
	str r0, [r6, #0xf4]
_022E9C88:
	mov r0, #0x10
	bl DWCi_SetMatchStatus
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x1d4]
	mov r7, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022E9DD0
	mov r6, #2
_022E9CB4:
	bl DWCi_GetMatchCnt
	add r0, r0, r7
	ldrb r0, [r0, #0x2d0]
	mov r1, r6
	bl DWCi_SendMatchSynPacket
	add r7, r7, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r7, r0
	ble _022E9CB4
	b _022E9DD0
_022E9CE0:
	mov r0, #0
	str r0, [sp, #8]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	str r0, [sp, #0xc]
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r6, r0
	ldrb r0, [r0, #0x2d0]
	str r0, [sp, #0x10]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022E9D44
	bl DWCi_GetMatchCnt
	mov r1, #2
	str r1, [r0, #0xe8]
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl OS_GetTick
	str r0, [r6, #0xec]
	str r1, [r6, #0xf0]
	b _022E9DD0
_022E9D44:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E9DD0
	mov r1, #0
	mov r2, r1
	mov r0, #1
	bl Dwci_SendResvCommandToFriend
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a6]
	cmp r0, #0
	bne _022E9DD0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #2
	blo _022E9DD0
	bl DWCi_GetMatchCnt
	mov r8, r0
	mov r0, #0
	bl DWCi_GetAIDBitmask
	mov r6, r0
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	mov r1, #1
	ldr r2, [r8, #0x1dc]
	add r0, r7, r0
	ldrb r0, [r0, #0x2d0]
	mvn r0, r1, lsl r0
	and r0, r6, r0
	cmp r2, r0
	beq _022E9DD0
	bl DWCi_RestartFromTimeout
	b _022EA12C
_022E9DD0:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	movne r5, #1
_022E9DE0:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0x10
	beq _022EA12C
	bl DWCi_GetMatchCnt
	mov sl, r0
	bl DWCi_GetMatchCnt
	mov sb, r0
	bl DWCi_GetMatchCnt
	mov r8, r0
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	add r1, sp, #8
	stmia sp, {r1, r4}
	mov ip, r0
	ldrb r3, [sb, #0xd]
	ldrb r2, [r7, #0xd]
	ldrb r1, [ip, #0xd]
	add r4, sl, r3, lsl #2
	add r2, r8, r2, lsl #2
	add r3, r6, r1, lsl #1
	ldrh r3, [r3, #0xa4]
	ldr r1, [r4, #0xf4]
	ldr r2, [r2, #0x24]
	mov r0, #8
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x3cd]
	b _022EA12C
_022E9E74:
	mov r0, #1
	bl DWCi_SetMatchStatus
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	bne _022E9EB0
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #0xf4]
	str r0, [r5, #0x20c]
_022E9EB0:
	mov r5, #1
	b _022EA12C
_022E9EB8:
	mov r0, #1
	bl DWCi_SetMatchStatus
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	beq _022E9EE0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022E9F00
_022E9EE0:
	bl DWCi_GetMatchCnt
	mov r1, #1
	strb r1, [r0, #0x17]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x200]
	str r0, [r4, #0x20]
_022E9F00:
	bl DWCi_InitClWaitTimeout
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	bls _022EA12C
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	mov r8, r0
	bl DWCi_GetMatchCnt
	add r3, r8, #0xf4
	ldrb r2, [r0, #0xd]
	mov r1, #1
	mov r0, #9
	sub r2, r2, #1
	add r2, r3, r2, lsl #2
	str r2, [sp]
	str r1, [sp, #4]
	ldr r1, [r7, #0xf4]
	ldr r2, [r6, #0x24]
	ldrh r3, [r4, #0xa4]
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	beq _022EA12C
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022E9F7C:
	mov r0, #1
	bl DWCi_SetMatchStatus
	bl DWCi_InitClWaitTimeout
	bl DWCi_GetMatchCnt
	mov r1, r5
	str r1, [r0, #0x20c]
	mov r5, #1
	b _022EA12C
_022E9F9C:
	mov r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	ble _022EA000
_022E9FB0:
	bl DWCi_GetMatchCnt
	add r0, r0, r4
	ldrb r0, [r0, #0x2d0]
	cmp r0, #0
	beq _022E9FD8
	bl DWCi_GetMatchCnt
	add r0, r0, r4
	ldrb r0, [r0, #0x2d0]
	cmp r0, #0x20
	blo _022E9FEC
_022E9FD8:
	ldr r1, _022EA160 ; =0xFFFEA2A0
	mov r0, #0x15
	bl DWCi_StopMatching
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022E9FEC:
	add r4, r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r4, r0
	blt _022E9FB0
_022EA000:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	beq _022EA020
	ldr r1, _022EA164 ; =ov00_0231A1BC
	mov r0, #2
	mov r2, #0
	bl Dwci_SetGpStatus
_022EA020:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20c]
	cmp r0, #0
	moveq r7, #1
	movne r7, #0
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20c]
	bl Dwci_GetFriendListIndex
	mov r4, r0
	bl DWCi_GetMatchCnt
	str r4, [sp]
	ldr r1, [r0, #0x468]
	mov r0, #0
	str r1, [sp, #4]
	ldr r4, [r6, #0x464]
	mov r2, r7
	mov r1, r0
	mov r3, r0
	blx r4
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	beq _022EA094
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022EA09C
_022EA094:
	bl DWCi_CloseMatching
	b _022EA120
_022EA09C:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	cmp r0, #0
	beq _022EA0C4
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	bl ServerBrowserFree
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0xe4]
_022EA0C4:
	bl DWCi_NNFreeNegotiateList
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	bne _022EA10C
	bl DWCi_GPSetServerStatus
	bl Dwci_HandleGpError_Match
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, _022EA168 ; =ov00_02326F48
	ldrb r1, [r0, #0x1c]
	cmp r1, #1
	moveq r1, #1
	streqb r1, [r0, #0x1d]
	mov r0, #0xa
	bl DWCi_SetMatchStatus
	b _022EA114
_022EA10C:
	mov r0, #1
	bl DWCi_SetMatchStatus
_022EA114:
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x20c]
_022EA120:
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a9]
_022EA12C:
	cmp r5, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xe4]
	bl ServerBrowserClear
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022EA160: .word 0xFFFEA2A0
_022EA164: .word ov00_0231A1BC
_022EA168: .word ov00_02326F48
	arm_func_end Dwci_PostProcessConnection

	arm_func_start DWCi_AreAllBuddies
DWCi_AreAllBuddies: ; 0x022EA16C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a6]
	cmp r0, #0
	beq _022EA19C
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #4
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, pc}
_022EA19C:
	cmp r5, #0
	mov r4, #0
	bls _022EA1EC
_022EA1A8:
	ldr r0, [r6, r4, lsl #2]
	bl DWCi_IsFriendByIdxList
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1a6]
	cmp r0, #0
	beq _022EA1E0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #1
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, pc}
_022EA1E0:
	add r4, r4, #1
	cmp r4, r5
	blo _022EA1A8
_022EA1EC:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWCi_AreAllBuddies

	arm_func_start DWCi_FinishCancelMatching
DWCi_FinishCancelMatching: ; 0x022EA1F4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r1, _022EA2B0 ; =ov00_0231A1BC
	mov r0, #1
	mov r2, #0
	bl Dwci_SetGpStatus
	bl Dwci_HandleGpError_Match
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_CloseMatching
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20c]
	cmp r0, #0
	movne r6, #1
	bne _022EA248
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	moveq r6, #1
	movne r6, #0
_022EA248:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20c]
	cmp r0, #0
	moveq r7, #1
	movne r7, #0
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20c]
	bl Dwci_GetFriendListIndex
	mov r4, r0
	bl DWCi_GetMatchCnt
	str r4, [sp]
	ldr r1, [r0, #0x468]
	mov r2, r7
	str r1, [sp, #4]
	ldr ip, [r5, #0x464]
	mov r3, r6
	mov r0, #0
	mov r1, #1
	blx ip
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a9]
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EA2B0: .word ov00_0231A1BC
	arm_func_end DWCi_FinishCancelMatching

	arm_func_start DWCi_InvalidateReservation
DWCi_InvalidateReservation: ; 0x022EA2B4
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0xc
	mov r4, #0
	str r4, [sp, #8]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x17]
	cmp r0, #0
	beq _022EA37C
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20]
	cmp r0, #0
	beq _022EA37C
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldr r1, [r5, #0x20]
	ldr r0, [r0, #0x200]
	cmp r1, r0
	beq _022EA37C
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	add r2, sp, #8
	mov r1, #1
	str r2, [sp]
	str r1, [sp, #4]
	ldrb r3, [r0, #0xd]
	ldrb r2, [r6, #0xd]
	ldr r1, [r7, #0x20]
	add r3, r3, #1
	add r2, r2, #1
	add r3, r4, r3, lsl #1
	add r2, r5, r2, lsl #2
	ldrh r3, [r3, #0xa4]
	ldr r2, [r2, #0x24]
	mov r0, #0xc
	bl DWCi_SendMatchCommand
	mov r4, r0
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x17]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x20]
_022EA37C:
	mov r0, r4
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, pc}
	arm_func_end DWCi_InvalidateReservation

	arm_func_start DWCi_RestartFromCancel
DWCi_RestartFromCancel: ; 0x022EA388
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	movs r4, r0
	bne _022EA3A4
	bl DWCi_FinishCancelMatching
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
_022EA3A4:
	bl Dwci_ResetMatchParam
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	beq _022EA3C8
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	bne _022EA424
_022EA3C8:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20c]
	cmp r0, #0
	moveq r6, #1
	movne r6, #0
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20c]
	bl Dwci_GetFriendListIndex
	mov r4, r0
	bl DWCi_GetMatchCnt
	str r4, [sp]
	ldr r1, [r0, #0x468]
	mov r0, #0
	str r1, [sp, #4]
	ldr ip, [r5, #0x464]
	mov r2, r6
	mov r1, #1
	mov r3, r0
	blx ip
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
_022EA424:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022EA458
	cmp r4, #1
	addne sp, sp, #8
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, #0
	bl DWCi_SBUpdateAsync
	bl DWCi_HandleSBError
	add sp, sp, #8
	cmp r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022EA458:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	cmpeq r4, #1
	addne sp, sp, #8
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, #0
	mov r1, r0
	mov r2, r0
	bl Dwci_SendResvCommandToFriend
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWCi_RestartFromCancel

	arm_func_start DWCi_RestartFromTimeout
DWCi_RestartFromTimeout: ; 0x022EA488
	stmdb sp!, {r3, lr}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	ldmeqia sp!, {r3, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	ldmeqia sp!, {r3, pc}
	bl DWCi_CloseAllConnectionsByTimeout
	mov r0, #1
	bl DWCi_RestartFromCancel
	ldmia sp!, {r3, pc}
	arm_func_end DWCi_RestartFromTimeout

	arm_func_start DWCi_ResumeMatching
DWCi_ResumeMatching: ; 0x022EA4BC
	stmdb sp!, {r4, lr}
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x17]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x20]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a8]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x208]
	cmp r0, #0
	beq _022EA56C
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022EA52C
	mov r0, #3
	bl DWCi_SetMatchStatus
	mov r0, #0
	bl DWCi_SBUpdateAsync
	mov r4, r0
	bl DWCi_HandleSBError
	cmp r0, #0
	beq _022EA574
	mov r0, r4
	ldmia sp!, {r4, pc}
_022EA52C:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022EA574
	mov r0, #4
	bl DWCi_SetMatchStatus
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x208]
	mov r1, #0
	bl Dwci_SendResvCommand
	mov r4, r0
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	beq _022EA574
	mov r0, r4
	ldmia sp!, {r4, pc}
_022EA56C:
	mov r0, #1
	bl DWCi_RestartFromCancel
_022EA574:
	mov r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_ResumeMatching

	arm_func_start DWCi_CloseCancelHostAsync
DWCi_CloseCancelHostAsync: ; 0x022EA57C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl DWCi_GetMatchCnt
	str r5, [r0, #0x20c]
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0xd]
	mov r0, r5
	add r1, r1, #1
	bl Dwci_GetGT2ConnectionByProfileID
	movs r4, r0
	beq _022EA5D0
	bl DWCi_GetMatchCnt
	mov r1, #2
	strb r1, [r0, #0x1a8]
	ldr r0, [r4]
	bl gt2CloseConnectionHard
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a8]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
_022EA5D0:
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0xd]
	mov r0, r5
	add r1, r1, #1
	bl DWCi_DeleteHostByProfileID
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_CloseCancelHostAsync

	arm_func_start DWCi_CloseAllConnectionsByTimeout
DWCi_CloseAllConnectionsByTimeout: ; 0x022EA5EC
	stmdb sp!, {r3, lr}
	bl DWCi_GetMatchCnt
	mov r1, #2
	strb r1, [r0, #0x1a8]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl gt2CloseAllConnectionsHard
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a8]
	ldmia sp!, {r3, pc}
	arm_func_end DWCi_CloseAllConnectionsByTimeout

	arm_func_start Dwci_CloseShutdownClientSC
Dwci_CloseShutdownClientSC: ; 0x022EA61C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x108
	mov r7, #0
	mov sl, r0
	arm_func_end Dwci_CloseShutdownClientSC

	arm_func_start ov00_022EA62C
ov00_022EA62C: ; 0x022EA62C
	mov r8, r7
	mov sb, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022EA6A4
	add r4, sp, #0x88
	add r5, sp, #8
	mov r6, sb
_022EA650:
	bl DWCi_GetMatchCnt
	add r0, r0, sb
	ldrb r0, [r0, #0x2d0]
	tst sl, r6, lsl r0
	beq _022EA67C
	bl DWCi_GetMatchCnt
	add r0, r0, sb, lsl #2
	ldr r0, [r0, #0xf4]
	str r0, [r5, r8, lsl #2]
	add r8, r8, #1
	b _022EA690
_022EA67C:
	bl DWCi_GetMatchCnt
	add r0, r0, sb, lsl #2
	ldr r0, [r0, #0xf4]
	str r0, [r4, r7, lsl #2]
	add r7, r7, #1
_022EA690:
	add sb, sb, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp sb, r0
	ble _022EA650
_022EA6A4:
	cmp r8, #0
	mov sl, #0
	ble _022EA6FC
	add sb, sp, #0x88
	mov r6, #0x10
	add r5, sp, #8
	mov r4, sl
_022EA6C0:
	ldr r1, [r5, sl, lsl #2]
	str sb, [sp]
	mov r0, r6
	mov r2, r4
	mov r3, r4
	str r7, [sp, #4]
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	addne sp, sp, #0x108
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add sl, sl, #1
	cmp sl, r8
	blt _022EA6C0
_022EA6FC:
	bl DWCi_GetMatchCnt
	mov r1, #2
	strb r1, [r0, #0x1a8]
	cmp r7, #0
	mov r6, #0
	ble _022EA740
	add r5, sp, #0x88
	mov r4, r6
_022EA71C:
	ldr r0, [r5, r6, lsl #2]
	mov r1, r4
	bl DWCi_GetAIDFromProfileID
	cmp r0, #0xff
	beq _022EA734
	bl Dwc_CloseConnectionHard
_022EA734:
	add r6, r6, #1
	cmp r6, r7
	blt _022EA71C
_022EA740:
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1a8]
	mov r0, #1
	add sp, sp, #0x108
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end ov00_022EA62C

	arm_func_start DWCi_SendMatchSynPacket
DWCi_SendMatchSynPacket: ; 0x022EA758
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r4, r1
	mov r5, r0
	cmp r4, #2
	beq _022EA77C
	cmp r4, #3
	beq _022EA7F4
	b _022EA818
_022EA77C:
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r6, r0
	ldrb r0, [r0, #0x2d0]
	mov r6, #1
	cmp r5, r0
	moveq r0, #1
	streqb r0, [sp]
	movne r0, #0
	strneb r0, [sp]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blo _022EA818
_022EA7BC:
	bl DWCi_GetMatchCnt
	add r0, r0, r6
	ldrb r0, [r0, #0x2d0]
	cmp r5, r0
	streqb r6, [sp, #1]
	streqb r5, [sp, #2]
	beq _022EA818
	add r0, r6, #1
	and r6, r0, #0xff
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r6, r0
	bls _022EA7BC
	b _022EA818
_022EA7F4:
	bl DWCi_GetMatchCnt
	add r0, r0, #0x100
	ldrh r0, [r0, #0xb0]
	strb r0, [sp]
	bl DWCi_GetMatchCnt
	add r0, r0, #0x100
	ldrh r0, [r0, #0xb0]
	mov r0, r0, asr #8
	strb r0, [sp, #1]
_022EA818:
	add r2, sp, #0
	mov r0, r4
	mov r1, r5
	mov r3, #4
	bl DWCi_SendReliable
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0x1e0]
	str r1, [r4, #0x1e4]
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end DWCi_SendMatchSynPacket

	arm_func_start DWCi_ProcessMatchSynTimeout
DWCi_ProcessMatchSynTimeout: ; 0x022EA848
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #9
	beq _022EA87C
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0x10
	beq _022EA87C
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0x11
	bne _022EA8C0
_022EA87C:
	bl OS_GetTick
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x1e0]
	ldr r0, [r0, #0x1e4]
	subs r3, r4, r1
	sbc r0, r5, r0
	mov r1, r0, lsl #6
	ldr r2, _022EAAB0 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	mov r4, r0
	mov r5, r1
	b _022EA8C8
_022EA8C0:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022EA8C8:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #9
	beq _022EA8EC
	cmp r0, #0x10
	beq _022EA958
	cmp r0, #0x11
	beq _022EAA88
	b _022EAAA8
_022EA8EC:
	ldr r0, _022EAAB4 ; =0x00001770
	cmp r5, #0
	cmpeq r4, r0
	bls _022EAAA8
	bl Dwc_GetState
	cmp r0, #5
	bne _022EA934
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1ad]
	cmp r0, #5
	blo _022EA934
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	bl DWCi_CancelPreConnectedClientProcess
	cmp r0, #0
	bne _022EAAA8
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022EA934:
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x1ad]
	add r1, r1, #1
	strb r1, [r0, #0x1ad]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x2d0]
	mov r1, #3
	bl DWCi_SendMatchSynPacket
	b _022EAAA8
_022EA958:
	ldr r0, _022EAAB4 ; =0x00001770
	cmp r5, #0
	cmpeq r4, r0
	bls _022EAAA8
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x1ab]
	add r1, r1, #1
	strb r1, [r0, #0x1ab]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1ab]
	cmp r0, #5
	bls _022EAA20
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	beq _022EA9A8
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #1
	bne _022EA9B8
_022EA9A8:
	bl DWCi_CloseAllConnectionsByTimeout
	mov r0, #1
	bl DWCi_RestartFromCancel
	b _022EAAA8
_022EA9B8:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1d4]
	bl Dwci_CloseShutdownClientSC
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #0
	beq _022EAA04
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1ab]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0x1e0]
	str r1, [r4, #0x1e4]
	b _022EAAA8
_022EAA04:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20c]
	bl DWCi_CancelPreConnectedServerProcess
	cmp r0, #0
	bne _022EAAA8
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022EAA20:
	mov r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022EAAA8
	mov r5, #2
	mov r6, r4
_022EAA3C:
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	add r0, r0, r4
	ldrb r0, [r0, #0x2d0]
	ldr r1, [r7, #0x1d4]
	tst r1, r6, lsl r0
	bne _022EAA70
	bl DWCi_GetMatchCnt
	add r0, r0, r4
	ldrb r0, [r0, #0x2d0]
	mov r1, r5
	bl DWCi_SendMatchSynPacket
_022EAA70:
	add r4, r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r4, r0
	ble _022EAA3C
	b _022EAAA8
_022EAA88:
	bl DWCi_GetMatchCnt
	add r0, r0, #0x100
	ldrh r0, [r0, #0xb0]
	cmp r5, r0, asr #31
	cmpeq r4, r0
	bls _022EAAA8
	mov r0, #4
	bl Dwci_PostProcessConnection
_022EAAA8:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EAAB0: .word 0x000082EA
_022EAAB4: .word 0x00001770
	arm_func_end DWCi_ProcessMatchSynTimeout

	arm_func_start DWCi_SendCancelMatchSynCommand
DWCi_SendCancelMatchSynCommand: ; 0x022EAAB8
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	mov r5, r1
	cmp r5, #0xd
	mov r6, r0
	movne r4, #0
	bne _022EAAE4
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x20c]
	mov r4, #1
	str r0, [sp, #8]
_022EAAE4:
	add r0, sp, #8
	str r0, [sp]
	mov r2, #0
	mov r0, r5
	mov r1, r6
	mov r3, r2
	str r4, [sp, #4]
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	addne sp, sp, #0xc
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, pc}
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0x1e8]
	str r1, [r4, #0x1ec]
	mov r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end DWCi_SendCancelMatchSynCommand

	arm_func_start DWCi_ProcessCancelMatchSynCommand
DWCi_ProcessCancelMatchSynCommand: ; 0x022EAB38
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl Dwc_GetState
	cmp r0, #6
	movne r0, #1
	ldmneia sp!, {r4, r5, r6, pc}
	cmp r5, #0xd
	beq _022EAB74
	cmp r5, #0xe
	beq _022EABB0
	cmp r5, #0xf
	beq _022EAD38
	b _022EAD50
_022EAB74:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #8
	beq _022EAB94
	mov r0, #8
	bl DWCi_SetMatchStatus
	mov r0, r4
	bl DWCi_CloseCancelHostAsync
_022EAB94:
	mov r0, r6
	mov r1, #0xe
	bl DWCi_SendCancelMatchSynCommand
	cmp r0, #0
	bne _022EAD50
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022EABB0:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xe
	bne _022EAD1C
	bl OS_GetTick
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x1e8]
	ldr r0, [r0, #0x1ec]
	subs r3, r4, r1
	sbc r0, r5, r0
	mov r1, r0, lsl #6
	ldr r2, _022EAD58 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	mov r2, r0, lsr #1
	mov r0, r1, lsr #1
	cmp r0, #0
	orr r2, r2, r1, lsl #31
	cmpeq r2, #0x12c
	bls _022EAC7C
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x1e8]
	ldr r0, [r0, #0x1ec]
	subs r3, r4, r1
	sbc r0, r5, r0
	mov r1, r0, lsl #6
	ldr r2, _022EAD58 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	mov r3, r0, lsr #1
	mov r0, #0x12c
	orr r3, r3, r1, lsl #31
	rsb r0, r0, #0
	mvn r2, #0
	adds r5, r3, r0
	adc r4, r2, r1, lsr #1
	bl DWCi_GetMatchCnt
	add r0, r0, #0x100
	ldrh r0, [r0, #0xb2]
	cmp r4, r0, asr #31
	cmpeq r5, r0
	bls _022EAC7C
	bl DWCi_GetMatchCnt
	add r0, r0, #0x100
	strh r5, [r0, #0xb2]
_022EAC7C:
	mov r0, r6
	mov r1, #0
	bl DWCi_GetAIDFromProfileID
	mov r4, r0
	cmp r4, #0xff
	beq _022EACA8
	bl DWCi_GetMatchCnt
	ldr r2, [r0, #0x1d8]
	mov r1, #1
	orr r1, r2, r1, lsl r4
	str r1, [r0, #0x1d8]
_022EACA8:
	mov r0, #1
	bl DWCi_GetAIDBitmask
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1d8]
	cmp r4, r0
	bne _022EAD50
	mov r5, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022EAD10
	mov r4, #0xf
_022EACDC:
	bl DWCi_GetMatchCnt
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0xf4]
	mov r1, r4
	bl DWCi_SendCancelMatchSynCommand
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	add r5, r5, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r5, r0
	ble _022EACDC
_022EAD10:
	mov r0, #0xf
	bl DWCi_SetMatchStatus
	b _022EAD50
_022EAD1C:
	mov r0, r6
	mov r1, #0xf
	bl DWCi_SendCancelMatchSynCommand
	cmp r0, #0
	bne _022EAD50
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022EAD38:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #8
	bne _022EAD50
	mov r0, #2
	bl DWCi_RestartFromCancel
_022EAD50:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022EAD58: .word 0x000082EA
	arm_func_end DWCi_ProcessCancelMatchSynCommand

	arm_func_start DWCi_ProcessCancelMatchSynTimeout
DWCi_ProcessCancelMatchSynTimeout: ; 0x022EAD5C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #8
	beq _022EAD90
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xe
	beq _022EAD90
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xf
	bne _022EADD4
_022EAD90:
	bl OS_GetTick
	mov r4, r0
	mov r5, r1
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x1e8]
	ldr r0, [r0, #0x1ec]
	subs r3, r4, r1
	sbc r0, r5, r0
	mov r1, r0, lsl #6
	ldr r2, _022EAF54 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	mov r4, r0
	mov r5, r1
	b _022EADDC
_022EADD4:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022EADDC:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #8
	beq _022EAE00
	cmp r0, #0xe
	beq _022EAE30
	cmp r0, #0xf
	beq _022EAF2C
	b _022EAF4C
_022EAE00:
	ldr r0, _022EAF58 ; =0x00001770
	cmp r5, #0
	cmpeq r4, r0
	bls _022EAF4C
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0xf4]
	mov r1, #0xe
	bl DWCi_SendCancelMatchSynCommand
	cmp r0, #0
	bne _022EAF4C
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022EAE30:
	ldr r0, _022EAF58 ; =0x00001770
	cmp r5, #0
	cmpeq r4, r0
	bls _022EAF4C
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x1ac]
	add r1, r1, #1
	strb r1, [r0, #0x1ac]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x1ac]
	cmp r0, #5
	bls _022EAEB8
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1d8]
	bl Dwci_CloseShutdownClientSC
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #0
	beq _022EAEAC
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1ac]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0x1e8]
	str r1, [r4, #0x1ec]
	b _022EAF4C
_022EAEAC:
	mov r0, #2
	bl DWCi_RestartFromCancel
	b _022EAF4C
_022EAEB8:
	mov r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022EAF4C
	mov r5, #0xd
	mov r6, r4
_022EAED4:
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	add r0, r0, r4
	ldrb r0, [r0, #0x2d0]
	ldr r1, [r7, #0x1d8]
	tst r1, r6, lsl r0
	bne _022EAF14
	bl DWCi_GetMatchCnt
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #0xf4]
	mov r1, r5
	bl DWCi_SendCancelMatchSynCommand
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022EAF14:
	add r4, r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r4, r0
	ble _022EAED4
	b _022EAF4C
_022EAF2C:
	bl DWCi_GetMatchCnt
	add r0, r0, #0x100
	ldrh r0, [r0, #0xb2]
	cmp r5, r0, asr #31
	cmpeq r4, r0
	bls _022EAF4C
	mov r0, #2
	bl DWCi_RestartFromCancel
_022EAF4C:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EAF54: .word 0x000082EA
_022EAF58: .word 0x00001770
	arm_func_end DWCi_ProcessCancelMatchSynTimeout

	arm_func_start DWCi_ClearGameMatchKeys
DWCi_ClearGameMatchKeys: ; 0x022EAF5C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, #0
	ldr r7, _022EAFAC ; =ov00_02326F88
	mov r5, #4
	mov r4, r6
_022EAF70:
	ldr r1, [r7, #4]
	cmp r1, #0
	beq _022EAF88
	mov r0, r5
	mov r2, r4
	bl DWC_Free
_022EAF88:
	add r6, r6, #1
	cmp r6, #0x9a
	add r7, r7, #0xc
	blt _022EAF70
	ldr r1, _022EAFAC ; =ov00_02326F88
	ldr r2, _022EAFB0 ; =0x00000738
	mov r0, #0
	bl MIi_CpuClear32
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EAFAC: .word ov00_02326F88
_022EAFB0: .word 0x00000738
	arm_func_end DWCi_ClearGameMatchKeys

	arm_func_start DWCi_GetAIDFromList
DWCi_GetAIDFromList: ; 0x022EAFB4
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, #0
	mov r4, r5
_022EAFC0:
	mov r6, r4
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	cmp r0, #0
	blt _022EAFFC
_022EAFD4:
	bl DWCi_GetMatchCnt
	add r0, r0, r6
	ldrb r0, [r0, #0x2d0]
	cmp r5, r0
	beq _022EAFFC
	add r6, r6, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	cmp r6, r0
	ble _022EAFD4
_022EAFFC:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x14]
	cmp r6, r0
	bgt _022EB01C
	add r0, r5, #1
	and r5, r0, #0xff
	cmp r5, #0x20
	blo _022EAFC0
_022EB01C:
	mov r0, r5
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWCi_GetAIDFromList

	arm_func_start DWCi_IsFriendByIdxList
DWCi_IsFriendByIdxList: ; 0x022EB024
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x2fc]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r4, #0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x344]
	cmp r0, #0
	ble _022EB08C
_022EB054:
	bl DWCi_GetMatchCnt
	add r0, r0, r4
	ldrb r0, [r0, #0x304]
	bl Dwci_GetProfileIdFromList
	cmp r0, #0
	ble _022EB078
	cmp r0, r5
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
_022EB078:
	add r4, r4, #1
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x344]
	cmp r4, r0
	blt _022EB054
_022EB08C:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_IsFriendByIdxList

	arm_func_start DWCi_GetAIDFromProfileID
DWCi_GetAIDFromProfileID: ; 0x022EB094
	stmdb sp!, {r3, r4, r5, lr}
	cmp r1, #0
	moveq r4, #1
	mov r5, r0
	movne r4, #0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r4, r0
	bgt _022EB0F0
_022EB0B8:
	bl DWCi_GetMatchCnt
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #0xf4]
	cmp r5, r0
	bne _022EB0DC
	bl DWCi_GetMatchCnt
	add r0, r0, r4
	ldrb r0, [r0, #0x2d0]
	ldmia sp!, {r3, r4, r5, pc}
_022EB0DC:
	add r4, r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r4, r0
	ble _022EB0B8
_022EB0F0:
	mov r0, #0xff
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_GetAIDFromProfileID

	arm_func_start DWCi_GetAIDBitmask
DWCi_GetAIDBitmask: ; 0x022EB0F8
	stmdb sp!, {r4, r5, r6, lr}
	cmp r0, #0
	mov r5, #0
	beq _022EB118
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x2f0]
	bic r0, r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022EB118:
	mov r6, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022EB154
	mov r4, r6
_022EB130:
	bl DWCi_GetMatchCnt
	add r0, r0, r6
	ldrb r0, [r0, #0x2d0]
	add r6, r6, #1
	orr r5, r5, r4, lsl r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r6, r0
	ble _022EB130
_022EB154:
	mov r0, r5
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWCi_GetAIDBitmask

	arm_func_start DWCi_InitClWaitTimeout
DWCi_InitClWaitTimeout: ; 0x022EB15C
	stmdb sp!, {r4, lr}
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x1ad]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0x1f8]
	str r1, [r4, #0x1fc]
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_InitClWaitTimeout

	arm_func_start DWCi_InitOptMinCompParam
DWCi_InitOptMinCompParam: ; 0x022EB184
	stmdb sp!, {r4, lr}
	ldr r1, _022EB1F0 ; =ov00_02326F48
	mov r4, r0
	ldr r3, [r1]
	cmp r3, #0
	ldrneb r0, [r3]
	cmpne r0, #0
	ldmeqia sp!, {r4, pc}
	mov r2, #0
	str r2, [r3, #8]
	ldr r0, [r1]
	str r2, [r0, #0xc]
	ldr r0, [r1]
	strb r2, [r0, #2]
	bl OS_GetTick
	ldr r2, _022EB1F0 ; =ov00_02326F48
	cmp r4, #0
	ldr r2, [r2]
	str r0, [r2, #0x18]
	str r1, [r2, #0x1c]
	ldmneia sp!, {r4, pc}
	bl OS_GetTick
	ldr r2, _022EB1F0 ; =ov00_02326F48
	ldr r2, [r2]
	str r0, [r2, #0x10]
	str r1, [r2, #0x14]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EB1F0: .word ov00_02326F48
	arm_func_end DWCi_InitOptMinCompParam

	arm_func_start DWCi_ProcessOptMinComp
DWCi_ProcessOptMinComp: ; 0x022EB1F4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #8
	ldr r0, _022EB614 ; =ov00_02326F48
	ldr r0, [r0]
	cmp r0, #0
	ldrneb r0, [r0]
	cmpne r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0x13
	bne _022EB450
	mov r0, #0
	bl DWCi_GetAIDBitmask
	ldr r1, _022EB614 ; =ov00_02326F48
	ldr r5, [r1]
	ldr r1, [r5, #8]
	cmp r1, r0
	bne _022EB328
	ldr r1, [r5, #0xc]
	cmp r1, r0
	bne _022EB2B4
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	strb r0, [r4, #0x16]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0xd]
	mov r0, #0
	sub r1, r1, #1
	strb r1, [r4, #0x1a4]
	bl Dwci_PostProcessConnection
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022EB2B4:
	bl OS_GetTick
	str r0, [r5, #0x18]
	str r1, [r5, #0x1c]
	mov r0, #0
	str r0, [r5, #8]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _022EB308
	mov r0, #3
	bl DWCi_SetMatchStatus
	bl DWCi_GetMatchCnt
	mov r1, #2
	str r1, [r0, #0xe8]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0xec]
	add sp, sp, #8
	str r1, [r4, #0xf0]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022EB308:
	mov r0, #4
	bl DWCi_SetMatchStatus
	mov r1, #0
	mov r2, r1
	mov r0, #1
	bl Dwci_SendResvCommandToFriend
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022EB328:
	ldrb r4, [r5, #2]
	bl OS_GetTick
	ldr r3, [r5, #0x18]
	ldr r2, [r5, #0x1c]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022EB618 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldr r2, _022EB61C ; =0x00001770
	mul r2, r4, r2
	cmp r1, r2, asr #31
	cmpeq r0, r2
	addlo sp, sp, #8
	ldmloia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	cmp r4, #5
	bls _022EB394
	mov r0, #1
	bl DWCi_InitOptMinCompParam
	bl DWCi_CloseAllConnectionsByTimeout
	mov r0, #1
	bl DWCi_RestartFromCancel
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022EB394:
	mov r7, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022EB434
	ldr r8, _022EB614 ; =ov00_02326F48
	mov r5, #0
	mov r4, #0x11
	mov r6, r7
_022EB3B8:
	bl DWCi_GetMatchCnt
	add r0, r0, r7
	ldr r1, [r8]
	ldrb r0, [r0, #0x2d0]
	ldr r1, [r1, #8]
	tst r1, r6, lsl r0
	bne _022EB420
	bl DWCi_GetMatchCnt
	mov sl, r0
	bl DWCi_GetMatchCnt
	mov sb, r0
	bl DWCi_GetMatchCnt
	str r5, [sp]
	str r5, [sp, #4]
	add r0, r0, r7, lsl #1
	add r1, sl, r7, lsl #2
	add r2, sb, r7, lsl #2
	ldrh r3, [r0, #0xa4]
	ldr r1, [r1, #0xf4]
	ldr r2, [r2, #0x24]
	mov r0, r4
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022EB420:
	add r7, r7, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r7, r0
	ble _022EB3B8
_022EB434:
	ldr r0, _022EB614 ; =ov00_02326F48
	add sp, sp, #8
	ldr r1, [r0]
	ldrb r0, [r1, #2]
	add r0, r0, #1
	strb r0, [r1, #2]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022EB450:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #4
	beq _022EB474
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #3
	addne sp, sp, #8
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022EB474:
	ldr r0, _022EB614 ; =ov00_02326F48
	ldr r4, [r0]
	bl DWCi_GetMatchCnt
	ldrb r1, [r4, #1]
	ldrb r2, [r0, #0xd]
	sub r0, r1, #1
	cmp r2, r0
	addlt sp, sp, #8
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldrb r0, [r4, #2]
	cmp r0, #0
	bne _022EB4E8
	ldr r0, _022EB614 ; =ov00_02326F48
	ldr r4, [r0]
	bl OS_GetTick
	ldr r3, [r4, #0x10]
	ldr r2, [r4, #0x14]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022EB618 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldr r2, [r4, #4]
	cmp r1, #0
	cmpeq r0, r2
	bhs _022EB540
_022EB4E8:
	ldrb r0, [r4, #2]
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, _022EB614 ; =ov00_02326F48
	ldr r4, [r0]
	bl OS_GetTick
	ldr r3, [r4, #0x18]
	ldr r2, [r4, #0x1c]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022EB618 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldr r2, [r4, #4]
	cmp r1, #0
	cmpeq r0, r2, lsr #2
	addlo sp, sp, #8
	ldmloia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022EB540:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x204]
	cmp r0, #0
	beq _022EB56C
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x204]
	bl DWCi_CancelReservation
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022EB56C:
	mov r0, #0x13
	bl DWCi_SetMatchStatus
	mov r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r0, #1
	blt _022EB5F0
	mov r6, #0
	mov r5, #0x11
_022EB590:
	bl DWCi_GetMatchCnt
	mov r8, r0
	bl DWCi_GetMatchCnt
	mov r7, r0
	bl DWCi_GetMatchCnt
	str r6, [sp]
	str r6, [sp, #4]
	add r0, r0, r4, lsl #1
	add r1, r8, r4, lsl #2
	add r2, r7, r4, lsl #2
	ldrh r3, [r0, #0xa4]
	ldr r1, [r1, #0xf4]
	ldr r2, [r2, #0x24]
	mov r0, r5
	bl DWCi_SendMatchCommand
	bl DWCi_HandleMatchCommandError
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add r4, r4, #1
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	cmp r4, r0
	ble _022EB590
_022EB5F0:
	ldr r0, _022EB614 ; =ov00_02326F48
	ldr r4, [r0]
	bl OS_GetTick
	str r0, [r4, #0x18]
	str r1, [r4, #0x1c]
	mov r0, #1
	strb r0, [r4, #2]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022EB614: .word ov00_02326F48
_022EB618: .word 0x000082EA
_022EB61C: .word 0x00001770
	arm_func_end DWCi_ProcessOptMinComp

	arm_func_start Dwci_HandleGpError_Match
Dwci_HandleGpError_Match: ; 0x022EB620
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r4, #4
	addls pc, pc, r4, lsl #2
	b _022EB67C
_022EB63C: ; jump table
	b _022EB67C ; case 0
	b _022EB650 ; case 1
	b _022EB65C ; case 2
	b _022EB668 ; case 3
	b _022EB674 ; case 4
_022EB650:
	mov r0, #9
	sub r2, r0, #0xa
	b _022EB67C
_022EB65C:
	mov r0, #9
	sub r2, r0, #0xb
	b _022EB67C
_022EB668:
	mov r0, #6
	sub r2, r0, #0x10
	b _022EB67C
_022EB674:
	mov r0, #6
	sub r2, r0, #0x1a
_022EB67C:
	ldr r1, _022EB690 ; =0xFFFEC398
	add r1, r2, r1
	bl DWCi_StopMatching
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EB690: .word 0xFFFEC398
	arm_func_end Dwci_HandleGpError_Match

	arm_func_start DWCi_HandleSBError
DWCi_HandleSBError: ; 0x022EB694
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r4, #6
	addls pc, pc, r4, lsl #2
	b _022EB710
_022EB6B0: ; jump table
	b _022EB710 ; case 0
	b _022EB6CC ; case 1
	b _022EB6D8 ; case 2
	b _022EB6E4 ; case 3
	b _022EB6F0 ; case 4
	b _022EB6FC ; case 5
	b _022EB708 ; case 6
_022EB6CC:
	mov r0, #6
	sub r2, r0, #0x38
	b _022EB710
_022EB6D8:
	mov r0, #6
	sub r2, r0, #0x24
	b _022EB710
_022EB6E4:
	mov r0, #6
	sub r2, r0, #0x1a
	b _022EB710
_022EB6F0:
	mov r0, #6
	sub r2, r0, #0x2e
	b _022EB710
_022EB6FC:
	mov r0, #9
	sub r2, r0, #0xa
	b _022EB710
_022EB708:
	mov r0, #9
	sub r2, r0, #0xb
_022EB710:
	ldr r1, _022EB724 ; =0xFFFEB3F8
	add r1, r2, r1
	bl DWCi_StopMatching
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EB724: .word 0xFFFEB3F8
	arm_func_end DWCi_HandleSBError

	arm_func_start DWCi_HandleQR2Error
DWCi_HandleQR2Error: ; 0x022EB728
	stmdb sp!, {r4, r5, r6, lr}
	movs r6, r0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	cmp r6, #5
	addls pc, pc, r6, lsl #2
	b _022EB794
_022EB744: ; jump table
	b _022EB794 ; case 0
	b _022EB75C ; case 1
	b _022EB768 ; case 2
	b _022EB774 ; case 3
	b _022EB780 ; case 4
	b _022EB78C ; case 5
_022EB75C:
	mov r5, #6
	sub r4, r5, #0x38
	b _022EB794
_022EB768:
	mov r5, #6
	sub r4, r5, #0x42
	b _022EB794
_022EB774:
	mov r5, #6
	sub r4, r5, #0x24
	b _022EB794
_022EB780:
	mov r5, #6
	sub r4, r5, #0x56
	b _022EB794
_022EB78C:
	mov r5, #6
	sub r4, r5, #0x1a
_022EB794:
	bl Dwc_GetState
	cmp r0, #2
	beq _022EB7B4
	cmp r0, #4
	beq _022EB7C4
	cmp r0, #5
	beq _022EB7D8
	b _022EB7EC
_022EB7B4:
	mov r0, r5
	sub r1, r4, #0xfa00
	bl DWCi_StopLogin
	b _022EB7FC
_022EB7C4:
	ldr r1, _022EB804 ; =0xFFFEDEF0
	mov r0, r5
	add r1, r4, r1
	bl Dwci_StopFriendProcess
	b _022EB7FC
_022EB7D8:
	ldr r1, _022EB808 ; =0xFFFEB7E0
	mov r0, r5
	add r1, r4, r1
	bl DWCi_StopMatching
	b _022EB7FC
_022EB7EC:
	ldr r1, _022EB80C ; =0xFFFE90D0
	mov r0, r5
	add r1, r4, r1
	bl DWCi_SetError
_022EB7FC:
	mov r0, r6
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022EB804: .word 0xFFFEDEF0
_022EB808: .word 0xFFFEB7E0
_022EB80C: .word 0xFFFE90D0
	arm_func_end DWCi_HandleQR2Error

	arm_func_start DWCi_HandleNNError
DWCi_HandleNNError: ; 0x022EB810
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r4, #1
	beq _022EB840
	cmp r4, #2
	beq _022EB84C
	cmp r4, #3
	moveq r0, #6
	subeq r2, r0, #0x24
	b _022EB854
_022EB840:
	mov r0, #9
	sub r2, r0, #0xa
	b _022EB854
_022EB84C:
	mov r0, #6
	sub r2, r0, #0x38
_022EB854:
	ldr r1, _022EB868 ; =0xFFFEB010
	add r1, r2, r1
	bl DWCi_StopMatching
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EB868: .word 0xFFFEB010
	arm_func_end DWCi_HandleNNError

	arm_func_start Dwci_HandleNnResult
Dwci_HandleNnResult: ; 0x022EB86C
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r4, #1
	beq _022EB898
	cmp r4, #2
	beq _022EB8A0
	cmp r4, #3
	beq _022EB8A8
	b _022EB8B0
_022EB898:
	mov r0, #1
	ldmia sp!, {r4, pc}
_022EB8A0:
	mov r0, #2
	ldmia sp!, {r4, pc}
_022EB8A8:
	mov r0, #3
	ldmia sp!, {r4, pc}
_022EB8B0:
	movs r0, #6
	beq _022EB8C0
	ldr r1, _022EB8C8 ; =0xFFFEB007
	bl DWCi_StopMatching
_022EB8C0:
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EB8C8: .word 0xFFFEB007
	arm_func_end Dwci_HandleNnResult

	arm_func_start DWCi_HandleGT2Error
DWCi_HandleGT2Error: ; 0x022EB8CC
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r4, #7
	addls pc, pc, r4, lsl #2
	b _022EB950
_022EB8E8: ; jump table
	b _022EB950 ; case 0
	b _022EB908 ; case 1
	b _022EB914 ; case 2
	b _022EB924 ; case 3
	b _022EB930 ; case 4
	b _022EB914 ; case 5
	b _022EB93C ; case 6
	b _022EB948 ; case 7
_022EB908:
	mov r0, #9
	sub r2, r0, #0xa
	b _022EB950
_022EB914:
	mov r0, #0
	mov r2, r0
	mov r4, r0
	b _022EB950
_022EB924:
	mov r0, #6
	sub r2, r0, #0x10
	b _022EB950
_022EB930:
	mov r0, #6
	sub r2, r0, #0x24
	b _022EB950
_022EB93C:
	mov r0, #6
	sub r2, r0, #0x4c
	b _022EB950
_022EB948:
	mov r0, #6
	sub r2, r0, #0x56
_022EB950:
	cmp r0, #0
	beq _022EB964
	ldr r1, _022EB96C ; =0xFFFEAC28
	add r1, r2, r1
	bl DWCi_StopMatching
_022EB964:
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EB96C: .word 0xFFFEAC28
	arm_func_end DWCi_HandleGT2Error

	arm_func_start DWCi_QR2ServerKeyCallback
DWCi_QR2ServerKeyCallback: ; 0x022EB970
	stmdb sp!, {r4, lr}
	mov r4, r1
	cmp r0, #0x32
	bgt _022EB9A4
	bge _022EB9EC
	cmp r0, #0xa
	bgt _022EBA48
	cmp r0, #8
	blt _022EBA48
	beq _022EB9C4
	cmp r0, #0xa
	beq _022EB9D8
	b _022EBA48
_022EB9A4:
	sub r1, r0, #0x33
	cmp r1, #3
	addls pc, pc, r1, lsl #2
	b _022EBA48
_022EB9B4: ; jump table
	b _022EBA00 ; case 0
	b _022EBA14 ; case 1
	b _022EBA28 ; case 2
	b _022EBA38 ; case 3
_022EB9C4:
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x14]
	mov r0, r4
	bl qr2_buffer_add_int
	ldmia sp!, {r4, pc}
_022EB9D8:
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x16]
	mov r0, r4
	bl qr2_buffer_add_int
	ldmia sp!, {r4, pc}
_022EB9EC:
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x200]
	mov r0, r4
	bl qr2_buffer_add_int
	ldmia sp!, {r4, pc}
_022EBA00:
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x15]
	mov r0, r4
	bl qr2_buffer_add_int
	ldmia sp!, {r4, pc}
_022EBA14:
	bl DWCi_GetMatchCnt
	ldr r1, [r0, #0x20]
	mov r0, r4
	bl qr2_buffer_add_int
	ldmia sp!, {r4, pc}
_022EBA28:
	mov r0, r4
	mov r1, #3
	bl qr2_buffer_add_int
	ldmia sp!, {r4, pc}
_022EBA38:
	mov r0, r4
	mov r1, #1
	bl qr2_buffer_add_int
	ldmia sp!, {r4, pc}
_022EBA48:
	subs r1, r0, #0x64
	ldmmiia sp!, {r4, pc}
	cmp r1, #0x9a
	ldmgeia sp!, {r4, pc}
	mov r0, #0xc
	mul r2, r1, r0
	ldr r0, _022EBAAC ; =ov00_02326F88
	ldrb r0, [r0, r2]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, _022EBAB0 ; =ov00_02326F89
	ldrb r0, [r0, r2]
	cmp r0, #0
	beq _022EBA94
	ldr r1, _022EBAB4 ; =ov00_02326F90
	mov r0, r4
	ldr r1, [r1, r2]
	bl Qr2_Buffer_AddA
	ldmia sp!, {r4, pc}
_022EBA94:
	ldr r1, _022EBAB4 ; =ov00_02326F90
	mov r0, r4
	ldr r1, [r1, r2]
	ldr r1, [r1]
	bl qr2_buffer_add_int
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EBAAC: .word ov00_02326F88
_022EBAB0: .word ov00_02326F89
_022EBAB4: .word ov00_02326F90
	arm_func_end DWCi_QR2ServerKeyCallback

	arm_func_start DWCi_QR2PlayerKeyCallback
DWCi_QR2PlayerKeyCallback: ; 0x022EBAB8
	bx lr
	arm_func_end DWCi_QR2PlayerKeyCallback

	arm_func_start DWCi_QR2TeamKeyCallback
DWCi_QR2TeamKeyCallback: ; 0x022EBABC
	bx lr
	arm_func_end DWCi_QR2TeamKeyCallback

	arm_func_start DWCi_QR2KeyListCallback
DWCi_QR2KeyListCallback: ; 0x022EBAC0
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	cmp r0, #0
	beq _022EBADC
	cmp r0, #1
	cmpne r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_022EBADC:
	mov r0, r6
	mov r1, #8
	bl qr2_keybuffer_add
	mov r0, r6
	mov r1, #0xa
	bl qr2_keybuffer_add
	mov r0, r6
	mov r1, #0x32
	bl qr2_keybuffer_add
	mov r0, r6
	mov r1, #0x33
	bl qr2_keybuffer_add
	mov r0, r6
	mov r1, #0x34
	bl qr2_keybuffer_add
	mov r0, r6
	mov r1, #0x35
	bl qr2_keybuffer_add
	mov r0, r6
	mov r1, #0x36
	bl qr2_keybuffer_add
	ldr r5, _022EBB60 ; =ov00_02326F88
	mov r4, #0
_022EBB38:
	ldrb r1, [r5]
	cmp r1, #0
	beq _022EBB4C
	mov r0, r6
	bl qr2_keybuffer_add
_022EBB4C:
	add r4, r4, #1
	cmp r4, #0x9a
	add r5, r5, #0xc
	blt _022EBB38
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022EBB60: .word ov00_02326F88
	arm_func_end DWCi_QR2KeyListCallback

	arm_func_start DWCi_QR2CountCallback
DWCi_QR2CountCallback: ; 0x022EBB64
	mov r0, #0
	bx lr
	arm_func_end DWCi_QR2CountCallback

	arm_func_start DWCi_QR2AddErrorCallback
DWCi_QR2AddErrorCallback: ; 0x022EBB6C
	ldr ip, _022EBB74 ; =DWCi_HandleQR2Error
	bx ip
	.align 2, 0
_022EBB74: .word DWCi_HandleQR2Error
	arm_func_end DWCi_QR2AddErrorCallback

	arm_func_start DWCi_QR2PublicAddrCallback
DWCi_QR2PublicAddrCallback: ; 0x022EBB78
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl DWCi_GetMatchCnt
	str r5, [r0, #0x1c]
	bl DWCi_GetMatchCnt
	strh r4, [r0, #0x1a]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_QR2PublicAddrCallback

	arm_func_start DWCi_QR2NatnegCallback
DWCi_QR2NatnegCallback: ; 0x022EBB98
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #1
	bne _022EBBBC
	mov r0, #6
	bl DWCi_SetMatchStatus
	b _022EBBDC
_022EBBBC:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #6
	beq _022EBBDC
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xb
	ldmneia sp!, {r4, pc}
_022EBBDC:
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x180]
	cmp r4, r0
	bne _022EBC00
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x17c]
	add r1, r1, #1
	strb r1, [r0, #0x17c]
	b _022EBC14
_022EBC00:
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x17c]
	bl DWCi_GetMatchCnt
	str r4, [r0, #0x180]
_022EBC14:
	bl DWCi_GetMatchCnt
	mov r2, #0
	str r2, [r0, #0x184]
	str r2, [r0, #0x188]
	mov r1, r4
	mov r0, #1
	bl DWCi_NNStartupAsync
	bl DWCi_HandleNNError
	cmp r0, #0
	ldmneia sp!, {r4, pc}
	bl DWCi_GetMatchCnt
	mov r1, #0xff
	strb r1, [r0, #0x3cc]
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_QR2NatnegCallback

	arm_func_start DWCi_QR2ClientMsgCallback
DWCi_QR2ClientMsgCallback: ; 0x022EBC4C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x9c
	mov sl, r0
	mov sb, r1
	mov r8, #0
	bl Dwc_GetState
	cmp r0, #5
	beq _022EBCA0
	bl Dwc_GetState
	cmp r0, #6
	addne sp, sp, #0x9c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	beq _022EBCA0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	addne sp, sp, #0x9c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022EBCA0:
	cmp sb, #0x14
	addlo sp, sp, #0x9c
	ldmloia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r5, _022EBD54 ; =ov00_0231A2A4
	add r4, sp, #0x1c
	add r7, sp, #8
	mov r6, #0x14
	mov fp, #4
_022EBCC0:
	mov r0, sl
	mov r1, r7
	mov r2, r6
	bl MI_CpuCopy8
	mov r0, r7
	mov r1, r5
	mov r2, fp
	bl strncmp
	cmp r0, #0
	ldreq r0, [sp, #0xc]
	cmpeq r0, #3
	addne sp, sp, #0x9c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r2, [sp, #0x11]
	mov r1, r4
	add r0, sl, #0x14
	bl MI_CpuCopy8
	str r4, [sp]
	ldrb r0, [sp, #0x11]
	mov r0, r0, asr #2
	str r0, [sp, #4]
	ldrb r0, [sp, #0x10]
	ldrh r3, [sp, #0x12]
	ldr r1, [sp, #0x18]
	ldr r2, [sp, #0x14]
	bl DWCi_ProcessRecvMatchCommand
	cmp r0, #0
	addeq sp, sp, #0x9c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r0, [sp, #0x11]
	add r0, r0, #0x14
	add r8, r8, r0
	add r0, r8, #0x14
	cmp r0, sb
	bls _022EBCC0
	add sp, sp, #0x9c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022EBD54: .word ov00_0231A2A4
	arm_func_end DWCi_QR2ClientMsgCallback

	arm_func_start DWCi_NNProgressCallback
DWCi_NNProgressCallback: ; 0x022EBD58
	bx lr
	arm_func_end DWCi_NNProgressCallback

	arm_func_start Dwci_NnCompletedCallback
Dwci_NnCompletedCallback: ; 0x022EBD5C
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x1c
	mov r5, r0
	mov r6, r2
	mov r4, r3
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #6
	beq _022EBD94
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xb
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, pc}
_022EBD94:
	cmp r4, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	cmp r5, #0
	bne _022EBF90
	mov r0, #0
	str r0, [r4, #8]
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x14]
	add r1, r1, #1
	strb r1, [r0, #0x14]
	bl DWCi_GetMatchCnt
	ldrb r1, [r4]
	ldrb r5, [r0, #0x14]
	cmp r1, #0
	beq _022EBF28
	bl DWCi_GetMatchCnt
	ldr r1, [r6, #4]
	add r0, r0, r5, lsl #2
	str r1, [r0, #0x210]
	ldrh r4, [r6, #2]
	bl DWCi_GetMatchCnt
	mov r2, r4, asr #8
	mov r1, r4, lsl #8
	add r0, r0, r5, lsl #1
	and r2, r2, #0xff
	and r1, r1, #0xff00
	orr r1, r2, r1
	add r0, r0, #0x200
	strh r1, [r0, #0x90]
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x17c]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x180]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x184]
	str r1, [r0, #0x188]
	bl DWCi_GetMatchCnt
	ldr r0, [r0, #0x1a0]
	cmp r0, #0xb
	bne _022EBE50
	mov r0, #0xc
	bl DWCi_SetMatchStatus
	b _022EBE58
_022EBE50:
	mov r0, #7
	bl DWCi_SetMatchStatus
_022EBE58:
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0xc]
	bl DWCi_GetMatchCnt
	ldr r3, [r0, #0x200]
	ldr r2, _022EC138 ; =ov00_0231A1C0
	add r0, sp, #0x10
	mov r1, #0xc
	bl OS_SNPrintf
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	mov r6, r0
	bl DWCi_GetMatchCnt
	add r1, r6, r5, lsl #2
	mov r2, r0
	ldr r0, [r1, #0x210]
	add r1, r2, r5, lsl #1
	add r1, r1, #0x200
	ldrh r1, [r1, #0x90]
	mov r2, #0
	bl Gt2AddressToString
	mov r6, r0
	bl DWCi_GetMatchCnt
	mvn r1, #0
	str r1, [sp]
	ldr r3, _022EC13C ; =0x00001388
	mov r1, #0
	str r3, [sp, #4]
	ldr r0, [r0, #8]
	mov r2, r6
	str r0, [sp, #8]
	str r1, [sp, #0xc]
	ldr r0, [r4, #4]
	add r3, sp, #0x10
	ldr r0, [r0]
	bl gt2Connect
	cmp r0, #1
	bne _022EBF00
	bl DWCi_HandleGT2Error
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, pc}
_022EBF00:
	cmp r0, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	bl DWCi_GetMatchCnt
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0xf4]
	bl DWCi_CancelPreConnectedServerProcess
	add sp, sp, #0x1c
	cmp r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_022EBF28:
	cmp r6, #0
	beq _022EBF6C
	sub r5, r5, #1
	bl DWCi_GetMatchCnt
	ldr r1, [r6, #4]
	add r0, r0, r5, lsl #2
	str r1, [r0, #0x210]
	ldrh r4, [r6, #2]
	bl DWCi_GetMatchCnt
	mov r2, r4, asr #8
	mov r1, r4, lsl #8
	add r0, r0, r5, lsl #1
	and r2, r2, #0xff
	and r1, r1, #0xff00
	orr r1, r2, r1
	add r0, r0, #0x200
	strh r1, [r0, #0x90]
_022EBF6C:
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0x18c]
	mov r0, #7
	str r1, [r4, #0x190]
	bl DWCi_SetMatchStatus
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, pc}
_022EBF90:
	ldr r0, [r4, #8]
	cmp r0, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	mov r0, r5
	bl Dwci_HandleNnResult
	mov r6, r0
	cmp r6, #2
	cmpne r6, #1
	cmpne r6, #3
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, pc}
	ldrb r0, [r4]
	cmp r0, #0
	bne _022EC050
	cmp r6, #1
	cmpne r6, #3
	beq _022EBFEC
	cmp r6, #2
	bne _022EC02C
	ldrb r0, [r4, #1]
	cmp r0, #1
	blo _022EC02C
_022EBFEC:
	mov r0, #0
	str r0, [r4, #8]
	bl DWCi_ProcessNNFailure
	cmp r0, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #0xf4]
	bl DWCi_CancelPreConnectedClientProcess
	add sp, sp, #0x1c
	cmp r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_022EC02C:
	ldrb r1, [r4, #1]
	mov r0, r4
	add r1, r1, #1
	strb r1, [r4, #1]
	bl DWCi_DoNatNegotiationAsync
	bl DWCi_HandleNNError
	add sp, sp, #0x1c
	cmp r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_022EC050:
	bl DWCi_GetMatchCnt
	mov r5, r0
	bl OS_GetTick
	str r0, [r5, #0x184]
	cmp r6, #1
	str r1, [r5, #0x188]
	cmpne r6, #3
	beq _022EC090
	cmp r6, #2
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x17c]
	cmp r0, #1
	addlo sp, sp, #0x1c
	ldmloia sp!, {r3, r4, r5, r6, pc}
_022EC090:
	mov r0, #0
	str r0, [r4, #8]
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	beq _022EC0B8
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #2
	bne _022EC0D0
_022EC0B8:
	mov r0, #1
	bl DWCi_ProcessNNFailure
	cmp r0, #0
	bne _022EC0E4
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, pc}
_022EC0D0:
	mov r0, #0
	bl DWCi_ProcessNNFailure
	cmp r0, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r3, r4, r5, r6, pc}
_022EC0E4:
	bl DWCi_GetMatchCnt
	mov r1, #0
	strb r1, [r0, #0x17c]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x180]
	bl DWCi_GetMatchCnt
	mov r1, #0
	str r1, [r0, #0x184]
	str r1, [r0, #0x188]
	bl DWCi_GetMatchCnt
	mov r4, r0
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0xd]
	add r0, r0, #1
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #0xf4]
	bl DWCi_CancelPreConnectedServerProcess
	cmp r0, #0
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022EC138: .word ov00_0231A1C0
_022EC13C: .word 0x00001388
	arm_func_end Dwci_NnCompletedCallback

	arm_func_start DWCi_ProcessNNFailure
DWCi_ProcessNNFailure: ; 0x022EC140
	stmdb sp!, {r3, lr}
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r3, pc}
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	beq _022EC170
	bl DWCi_GetMatchCnt
	ldrb r1, [r0, #0x17d]
	add r1, r1, #1
	strb r1, [r0, #0x17d]
_022EC170:
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x15]
	cmp r0, #3
	beq _022EC190
	bl DWCi_GetMatchCnt
	ldrb r0, [r0, #0x17d]
	cmp r0, #5
	blo _022EC1A4
_022EC190:
	ldr r1, _022EC1AC ; =0xFFFEAE6C
	mov r0, #6
	bl DWCi_StopMatching
	mov r0, #0
	ldmia sp!, {r3, pc}
_022EC1A4:
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EC1AC: .word 0xFFFEAE6C
	arm_func_end DWCi_ProcessNNFailure

	arm_func_start DWCi_SetMatchCnt
DWCi_SetMatchCnt: ; 0x022EC1B0
	ldr r1, _022EC1BC ; =ov00_02326F48
	str r0, [r1, #4]
	bx lr
	.align 2, 0
_022EC1BC: .word ov00_02326F48
	arm_func_end DWCi_SetMatchCnt

	arm_func_start DWCi_GetMatchCnt
DWCi_GetMatchCnt: ; 0x022EC1C0
	ldr r0, _022EC1CC ; =ov00_02326F48
	ldr r0, [r0, #4]
	bx lr
	.align 2, 0
_022EC1CC: .word ov00_02326F48
	arm_func_end DWCi_GetMatchCnt

	arm_func_start DWCi_SetMatchStatus
DWCi_SetMatchStatus: ; 0x022EC1D0
	ldr r1, _022EC1E0 ; =ov00_02326F48
	ldr r1, [r1, #4]
	str r0, [r1, #0x1a0]
	bx lr
	.align 2, 0
_022EC1E0: .word ov00_02326F48
	arm_func_end DWCi_SetMatchStatus

