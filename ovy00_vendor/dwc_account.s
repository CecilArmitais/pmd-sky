	.include "asm/macros.inc"
	.include "include/dwc_account.inc"

	.text

	arm_func_start Dwci_SetExpIsBuddyFriendFlag
Dwci_SetExpIsBuddyFriendFlag: ; 0x022DB2F8
	stmdb sp!, {r4, lr}
	mov r4, r0
	cmp r1, #0
	beq _022DB314
	bl DWCi_Acc_GetFlags
	orr r1, r0, #0x10
	b _022DB31C
_022DB314:
	bl DWCi_Acc_GetFlags
	bic r1, r0, #0x10
_022DB31C:
	mov r0, r4
	bl DWCi_Acc_SetFlags
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_SetExpIsBuddyFriendFlag

	arm_func_start Dwci_SetSentBuddyReqFlag
Dwci_SetSentBuddyReqFlag: ; 0x022DB328
	stmdb sp!, {r4, lr}
	mov r4, r0
	cmp r1, #0
	beq _022DB344
	bl DWCi_Acc_GetFlags
	orr r1, r0, #0x20
	b _022DB34C
_022DB344:
	bl DWCi_Acc_GetFlags
	bic r1, r0, #0x20
_022DB34C:
	mov r0, r4
	bl DWCi_Acc_SetFlags
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_SetSentBuddyReqFlag

	arm_func_start DWC_Acc_CreateFriendKey
DWC_Acc_CreateFriendKey: ; 0x022DB358
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x170
	mov r4, r0
	str r4, [sp]
	str r1, [sp, #4]
	cmp r2, #0
	beq _022DB37C
	cmp r2, #1
	b _022DB3A0
_022DB37C:
	add r0, sp, #0x70
	mov r1, #7
	bl MATHi_CRC8InitTable
	add r0, sp, #0x70
	add r1, sp, #0
	mov r2, #8
	bl MATH_CalcCRC8
	and r0, r0, #0x7f
	b _022DB3D0
_022DB3A0:
	add r0, sp, #0x18
	bl DGT_Hash1Reset
	add r0, sp, #0x18
	add r1, sp, #0
	mov r2, #8
	bl DGT_Hash1SetSource
	add r0, sp, #8
	add r1, sp, #0x18
	bl DGT_Hash1GetDigest_R
	ldrb r0, [sp, #8]
	mov r0, r0, asr #1
	and r0, r0, #0x7f
_022DB3D0:
	orr r1, r0, #0
	orr r0, r4, #0
	add sp, sp, #0x170
	ldmia sp!, {r4, pc}
	arm_func_end DWC_Acc_CreateFriendKey

	arm_func_start Dwc_CheckFriendKey
Dwc_CheckFriendKey: ; 0x022DB3E0
	ldr ip, _022DB3FC ; =Dwc_Acc_CheckFriendKey
	mov r3, r0
	mov r0, r1
	mov r1, r2
	ldr r2, [r3, #0x24]
	mov r3, #0
	bx ip
	.align 2, 0
_022DB3FC: .word Dwc_Acc_CheckFriendKey
	arm_func_end Dwc_CheckFriendKey

	arm_func_start Dwc_Acc_CheckFriendKey
Dwc_Acc_CheckFriendKey: ; 0x022DB400
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #0
	sub ip, r0, #1
	and ip, r5, ip
	mov r4, r1
	cmp ip, #0
	ldmleia sp!, {r3, r4, r5, pc}
	mov r1, r2
	mov r0, ip
	mov r2, r3
	bl DWC_Acc_CreateFriendKey
	cmp r4, r1
	cmpeq r5, r0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwc_Acc_CheckFriendKey

	arm_func_start Dwc_Acc_FriendKeyToGsProfileId
Dwc_Acc_FriendKeyToGsProfileId: ; 0x022DB444
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	mov r4, #0
_022DB458:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl Dwc_Acc_CheckFriendKey
	cmp r0, #0
	beq _022DB484
	mov r0, #0
	sub r0, r0, #1
	and r0, r7, r0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022DB484:
	add r4, r4, #1
	cmp r4, #2
	blt _022DB458
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end Dwc_Acc_FriendKeyToGsProfileId

	arm_func_start DWC_FriendKeyToString
DWC_FriendKeyToString: ; 0x022DB498
	stmdb sp!, {r3, lr}
	str r2, [sp]
	mov r3, r1
	ldr r2, _022DB4B4 ; =ov00_02318B8C
	mov r1, #0xd
	bl OS_SNPrintf
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DB4B4: .word ov00_02318B8C
	arm_func_end DWC_FriendKeyToString

	arm_func_start DWCi_Acc_U64ToString32
DWCi_Acc_U64ToString32: ; 0x022DB4B8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr lr, _022DB520 ; =0x66666667
	add r4, r2, #4
	smull ip, r2, lr, r4
	mov ip, r4, lsr #0x1f
	add r2, ip, r2, asr #1
	cmp r2, #0
	ldr r7, _022DB524 ; =ov00_02318B94
	mov r6, #0
	ble _022DB514
	add r4, r3, r2
	sub r4, r4, #1
	mov ip, #0x1f
_022DB4EC:
	and r5, r0, ip
	ldrsb r5, [r7, r5]
	mov r0, r0, lsr #5
	mov lr, r1, lsr #5
	strb r5, [r4, -r6]
	add r6, r6, #1
	orr r0, r0, r1, lsl #27
	mov r1, lr
	cmp r6, r2
	blt _022DB4EC
_022DB514:
	mov r0, #0
	strb r0, [r3, r2]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022DB520: .word 0x66666667
_022DB524: .word ov00_02318B94
	arm_func_end DWCi_Acc_U64ToString32

	arm_func_start DWCi_Acc_LoginIdToUserName
DWCi_Acc_LoginIdToUserName: ; 0x022DB528
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x40
	mov r6, r0
	mov r4, r1
	mov r5, r2
	bl DWCi_Acc_GetUserId
	add r3, sp, #0x29
	mov r2, #0x2b
	bl DWCi_Acc_U64ToString32
	mov r0, r6
	bl DWCi_Acc_GetPlayerId
	mov r1, #0
	mov r2, #0x20
	add r3, sp, #0x14
	bl DWCi_Acc_U64ToString32
	mov r1, r4, lsr #0x18
	and r1, r1, #0xff
	str r1, [sp]
	mov r1, r4, lsr #0x10
	and r1, r1, #0xff
	str r1, [sp, #4]
	mov r1, r4, lsr #8
	and r1, r1, #0xff
	str r1, [sp, #8]
	and r1, r4, #0xff
	str r1, [sp, #0xc]
	add r2, sp, #0x14
	str r2, [sp, #0x10]
	ldr r2, _022DB5B4 ; =ov00_02318BB8
	mov r0, r5
	mov r1, #0x15
	add r3, sp, #0x29
	bl OS_SNPrintf
	add sp, sp, #0x40
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022DB5B4: .word ov00_02318BB8
	arm_func_end DWCi_Acc_LoginIdToUserName

	arm_func_start DWCi_Acc_CreateUserData
DWCi_Acc_CreateUserData: ; 0x022DB5B8
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x400
	mov r4, r1
	mov r1, #0
	mov r2, #0x40
	mov r5, r0
	bl MI_CpuFill8
	mov r0, #0x40
	str r0, [r5]
	mov r0, #0
	str r0, [r5, #0x1c]
	add r0, r5, #4
	str r4, [r5, #0x24]
	bl DWCi_Acc_CreateTempLoginId
	add r0, r5, #0x10
	mov r1, #0
	bl DWCi_Acc_SetFlag_DataType
	ldr r1, _022DB630 ; =0xEDB88320
	add r0, sp, #0
	bl MATHi_CRC32InitTableRev
	add r0, sp, #0
	mov r1, r5
	mov r2, #0x3c
	bl MATH_CalcCRC32
	str r0, [r5, #0x3c]
	ldr r0, [r5, #0x20]
	orr r0, r0, #1
	str r0, [r5, #0x20]
	add sp, sp, #0x400
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DB630: .word 0xEDB88320
	arm_func_end DWCi_Acc_CreateUserData

	arm_func_start DWCi_Acc_CreateTempLoginId
DWCi_Acc_CreateTempLoginId: ; 0x022DB634
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x34
	mov r6, r0
	add r0, sp, #0
	bl OS_GetLowEntropyData
	mov r3, #1
	add r2, sp, #0
_022DB650:
	add r0, r2, r3, lsl #2
	ldr r1, [r2, r3, lsl #2]
	ldr r0, [r0, #-4]
	eor r0, r1, r0
	str r0, [r2, r3, lsl #2]
	add r3, r3, #1
	cmp r3, #8
	blo _022DB650
	add r0, sp, #0x20
	ldr r5, [sp, #0x1c]
	mov r4, #0
	bl DWC_Auth_GetId
	ldr r0, [sp, #0x30]
	cmp r0, #0
	beq _022DB6A0
	ldr r1, [sp, #0x20]
	ldr r2, [sp, #0x24]
	mov r0, r6
	bl DWCi_Acc_SetUserId
	b _022DB6B0
_022DB6A0:
	ldr r1, [sp, #0x28]
	ldr r2, [sp, #0x2c]
	mov r0, r6
	bl DWCi_Acc_SetUserId
_022DB6B0:
	ldr r0, _022DB6EC ; =0x6C078965
	ldr r1, _022DB6F0 ; =0x5D588B65
	umull r3, r2, r5, r0
	mla r2, r5, r1, r2
	ldr r1, _022DB6F4 ; =0x00269EC3
	mla r2, r4, r0, r2
	adds r0, r3, r1
	mov r0, r6
	adc r1, r2, #0
	bl DWCi_Acc_SetPlayerId
	mov r0, r6
	mov r1, #1
	bl DWCi_Acc_SetFlag_DataType
	add sp, sp, #0x34
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022DB6EC: .word 0x6C078965
_022DB6F0: .word 0x5D588B65
_022DB6F4: .word 0x00269EC3
	arm_func_end DWCi_Acc_CreateTempLoginId

	arm_func_start DWCi_Acc_CheckConsoleUserId
DWCi_Acc_CheckConsoleUserId: ; 0x022DB6F8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	mov r4, r0
	add r0, sp, #0
	bl DWC_Auth_GetId
	ldr r0, [sp, #0x10]
	cmp r0, #0
	mov r0, r4
	beq _022DB740
	bl DWCi_Acc_GetUserId
	ldr r2, [sp, #4]
	ldr r3, [sp]
	cmp r2, r1
	cmpeq r3, r0
	moveq r0, #1
	add sp, sp, #0x14
	movne r0, #0
	ldmia sp!, {r3, r4, pc}
_022DB740:
	bl DWCi_Acc_GetUserId
	ldr r2, [sp, #0xc]
	ldr r3, [sp, #8]
	cmp r2, r1
	cmpeq r3, r0
	moveq r0, #1
	movne r0, #0
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	arm_func_end DWCi_Acc_CheckConsoleUserId

	arm_func_start DWCi_Acc_IsValidLoginId
DWCi_Acc_IsValidLoginId: ; 0x022DB764
	stmdb sp!, {r3, lr}
	bl DWCi_Acc_GetFlag_DataType
	cmp r0, #1
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end DWCi_Acc_IsValidLoginId

	arm_func_start DWCi_Acc_IsAuthentic
DWCi_Acc_IsAuthentic: ; 0x022DB77C
	ldr ip, _022DB788 ; =DWCi_Acc_IsValidLoginId
	add r0, r0, #0x10
	bx ip
	.align 2, 0
_022DB788: .word DWCi_Acc_IsValidLoginId
	arm_func_end DWCi_Acc_IsAuthentic

	arm_func_start DWC_IsValidFriendData
DWC_IsValidFriendData: ; 0x022DB78C
	stmdb sp!, {r3, lr}
	bl DWCi_Acc_GetFlag_DataType
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end DWC_IsValidFriendData

	arm_func_start DWCi_Acc_IsValidFriendData
DWCi_Acc_IsValidFriendData: ; 0x022DB7A4
	ldr ip, _022DB7AC ; =DWC_IsValidFriendData
	bx ip
	.align 2, 0
_022DB7AC: .word DWC_IsValidFriendData
	arm_func_end DWCi_Acc_IsValidFriendData

	arm_func_start DWC_CreateUserData
DWC_CreateUserData: ; 0x022DB7B0
	ldr ip, _022DB7B8 ; =DWCi_Acc_CreateUserData
	bx ip
	.align 2, 0
_022DB7B8: .word DWCi_Acc_CreateUserData
	arm_func_end DWC_CreateUserData

	arm_func_start DWC_CheckUserData
DWC_CheckUserData: ; 0x022DB7BC
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x400
	ldr r1, _022DB7FC ; =0xEDB88320
	mov r4, r0
	add r0, sp, #0
	bl MATHi_CRC32InitTableRev
	add r0, sp, #0
	mov r1, r4
	mov r2, #0x3c
	bl MATH_CalcCRC32
	ldr r1, [r4, #0x3c]
	cmp r0, r1
	moveq r0, #1
	movne r0, #0
	add sp, sp, #0x400
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DB7FC: .word 0xEDB88320
	arm_func_end DWC_CheckUserData

	arm_func_start DWC_CheckHasProfile
DWC_CheckHasProfile: ; 0x022DB800
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #0x10
	bl DWCi_Acc_IsValidLoginId
	cmp r0, #0
	beq _022DB828
	ldr r0, [r4, #0x1c]
	cmp r0, #0
	movgt r0, #1
	ldmgtia sp!, {r4, pc}
_022DB828:
	mov r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end DWC_CheckHasProfile

	arm_func_start DWC_CheckValidConsole
DWC_CheckValidConsole: ; 0x022DB830
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	mov r4, r0
	add r0, r4, #0x10
	bl DWCi_Acc_GetFlag_DataType
	cmp r0, #0
	addeq sp, sp, #0x14
	moveq r0, #1
	ldmeqia sp!, {r3, r4, pc}
	add r0, sp, #0
	bl DWC_Auth_GetId
	ldr r0, [sp, #0x10]
	cmp r0, #0
	addeq sp, sp, #0x14
	moveq r0, #0
	ldmeqia sp!, {r3, r4, pc}
	add r0, r4, #0x10
	bl DWCi_Acc_GetUserId
	ldr r2, [sp, #4]
	ldr r3, [sp]
	cmp r2, r1
	cmpeq r3, r0
	moveq r0, #1
	movne r0, #0
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	arm_func_end DWC_CheckValidConsole

	arm_func_start DWCi_Acc_SetLoginIdToUserData
DWCi_Acc_SetLoginIdToUserData: ; 0x022DB898
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x400
	mov r4, r0
	add r3, r4, #0x10
	mov ip, r2
	ldmia r1, {r0, r1, r2}
	stmia r3, {r0, r1, r2}
	ldr r1, _022DB8EC ; =0xEDB88320
	add r0, sp, #0
	str ip, [r4, #0x1c]
	bl MATHi_CRC32InitTableRev
	add r0, sp, #0
	mov r1, r4
	mov r2, #0x3c
	bl MATH_CalcCRC32
	str r0, [r4, #0x3c]
	ldr r0, [r4, #0x20]
	orr r0, r0, #1
	str r0, [r4, #0x20]
	add sp, sp, #0x400
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DB8EC: .word 0xEDB88320
	arm_func_end DWCi_Acc_SetLoginIdToUserData

	arm_func_start DWC_CheckDirtyFlag
DWC_CheckDirtyFlag: ; 0x022DB8F0
	ldr ip, _022DB8F8 ; =DWCi_Acc_IsDirty
	bx ip
	.align 2, 0
_022DB8F8: .word DWCi_Acc_IsDirty
	arm_func_end DWC_CheckDirtyFlag

	arm_func_start DWCi_Acc_IsDirty
DWCi_Acc_IsDirty: ; 0x022DB8FC
	ldr r0, [r0, #0x20]
	and r0, r0, #1
	cmp r0, #1
	moveq r0, #1
	movne r0, #0
	bx lr
	arm_func_end DWCi_Acc_IsDirty

	arm_func_start DWC_ClearDirtyFlag
DWC_ClearDirtyFlag: ; 0x022DB914
	ldr ip, _022DB91C ; =DWCi_Acc_ClearDirty
	bx ip
	.align 2, 0
_022DB91C: .word DWCi_Acc_ClearDirty
	arm_func_end DWC_ClearDirtyFlag

	arm_func_start DWCi_Acc_ClearDirty
DWCi_Acc_ClearDirty: ; 0x022DB920
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x400
	mov r4, r0
	ldr r1, [r4, #0x20]
	add r0, sp, #0
	bic r2, r1, #1
	ldr r1, _022DB960 ; =0xEDB88320
	str r2, [r4, #0x20]
	bl MATHi_CRC32InitTableRev
	add r0, sp, #0
	mov r1, r4
	mov r2, #0x3c
	bl MATH_CalcCRC32
	str r0, [r4, #0x3c]
	add sp, sp, #0x400
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DB960: .word 0xEDB88320
	arm_func_end DWCi_Acc_ClearDirty

	arm_func_start DWC_GetFriendKey
DWC_GetFriendKey: ; 0x022DB964
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl DWCi_Acc_GetFlag_DataType
	cmp r0, #2
	movne r0, #0
	movne r1, r0
	ldmneia sp!, {r4, pc}
	mov r0, r4
	bl DWCi_Acc_GetFriendKey
	ldmia sp!, {r4, pc}
	arm_func_end DWC_GetFriendKey

	arm_func_start Dwc_GetGsProfileId
Dwc_GetGsProfileId: ; 0x022DB98C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	mov r0, r4
	bl DWCi_Acc_GetFlag_DataType
	cmp r0, #1
	beq _022DB9DC
	cmp r0, #2
	beq _022DB9BC
	cmp r0, #3
	beq _022DB9D0
	b _022DB9E4
_022DB9BC:
	mov r0, r4
	bl DWCi_Acc_GetFriendKey
	ldr r2, [r5, #0x24]
	bl Dwc_Acc_FriendKeyToGsProfileId
	ldmia sp!, {r3, r4, r5, pc}
_022DB9D0:
	mov r0, r4
	bl DWCi_Acc_GetGsProfileId
	ldmia sp!, {r3, r4, r5, pc}
_022DB9DC:
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022DB9E4:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwc_GetGsProfileId

	arm_func_start DWC_CreateFriendKey
DWC_CreateFriendKey: ; 0x022DB9EC
	stmdb sp!, {r3, lr}
	mov r3, r0
	ldr r0, [r3, #0x1c]
	mov r2, #0
	mov r1, r2
	cmp r0, #0
	beq _022DBA14
	ldr r1, [r3, #0x24]
	bl DWC_Acc_CreateFriendKey
	mov r2, r0
_022DBA14:
	mov r0, r2
	ldmia sp!, {r3, pc}
	arm_func_end DWC_CreateFriendKey

	arm_func_start DWC_CreateFriendKeyToken
DWC_CreateFriendKeyToken: ; 0x022DBA1C
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r1
	mov r4, r2
	mov r6, r0
	mov r1, #0
	mov r2, #0xc
	bl MI_CpuFill8
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl DWCi_Acc_SetFriendKey
	mov r0, r6
	mov r1, #2
	bl DWCi_Acc_SetFlag_DataType
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWC_CreateFriendKeyToken

	arm_func_start DWC_CreateExchangeToken
DWC_CreateExchangeToken: ; 0x022DBA58
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	mov r0, r4
	mov r1, #0
	mov r2, #0xc
	bl MI_CpuFill8
	mov r0, r5
	bl DWCi_Acc_IsAuthentic
	cmp r0, #0
	addeq r0, r5, #4
	ldmeqia r0, {r0, r1, r2}
	stmeqia r4, {r0, r1, r2}
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r5, #0x1c]
	mov r0, r4
	bl DWCi_Acc_SetGsProfileId
	mov r0, r4
	mov r1, #3
	bl DWCi_Acc_SetFlag_DataType
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWC_CreateExchangeToken

	arm_func_start DWC_SetGsProfileId
DWC_SetGsProfileId: ; 0x022DBAAC
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	mov r1, #0
	mov r2, #0xc
	bl MI_CpuFill8
	mov r0, r5
	mov r1, r4
	bl DWCi_Acc_SetGsProfileId
	mov r0, r5
	mov r1, #3
	bl DWCi_Acc_SetFlag_DataType
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWC_SetGsProfileId

	arm_func_start DWC_LoginIdToUserName
DWC_LoginIdToUserName: ; 0x022DBAE0
	ldr ip, _022DBAF4 ; =DWCi_Acc_LoginIdToUserName
	mov r3, r0
	mov r0, r1
	ldr r1, [r3, #0x24]
	bx ip
	.align 2, 0
_022DBAF4: .word DWCi_Acc_LoginIdToUserName
	arm_func_end DWC_LoginIdToUserName

	arm_func_start DWC_IsEqualFriendData
DWC_IsEqualFriendData: ; 0x022DBAF8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r1
	mov r7, r0
	bl DWCi_Acc_GetFlag_DataType
	mov r5, r0
	mov r0, r4
	bl DWCi_Acc_GetFlag_DataType
	cmp r5, r0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r5, #3
	bne _022DBB4C
	mov r0, r7
	bl DWCi_Acc_GetGsProfileId
	mov r5, r0
	mov r0, r4
	bl DWCi_Acc_GetGsProfileId
	cmp r5, r0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022DBB4C:
	cmp r5, #1
	bne _022DBBA0
	mov r0, r7
	bl DWCi_Acc_GetUserId
	mov r5, r0
	mov r6, r1
	mov r0, r4
	bl DWCi_Acc_GetUserId
	cmp r6, r1
	cmpeq r5, r0
	bne _022DBB98
	mov r0, r7
	bl DWCi_Acc_GetPlayerId
	mov r5, r0
	mov r0, r4
	bl DWCi_Acc_GetPlayerId
	cmp r5, r0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022DBB98:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022DBBA0:
	cmp r5, #2
	bne _022DBBD4
	mov r0, r7
	bl DWCi_Acc_GetFriendKey
	mov r5, r0
	mov r6, r1
	mov r0, r4
	bl DWCi_Acc_GetFriendKey
	cmp r6, r1
	cmpeq r5, r0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022DBBD4:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end DWC_IsEqualFriendData

	arm_func_start DWC_ReportFriendData
DWC_ReportFriendData: ; 0x022DBBDC
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x24
	mov r4, r1
	mov r5, r0
	mov r0, r4
	bl DWCi_Acc_GetFlag_DataType
	cmp r0, #3
	mov r0, r4
	bne _022DBC0C
	bl DWC_IsBuddyFriendData
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, pc}
_022DBC0C:
	bl DWCi_Acc_GetFlag_DataType
	cmp r0, #2
	mov r0, r4
	bne _022DBC3C
	bl DWCi_Acc_GetFriendKey
	mov r3, r0
	mov r2, r1
	add r0, sp, #0x15
	mov r1, r3
	bl DWC_FriendKeyToString
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, pc}
_022DBC3C:
	bl DWCi_Acc_GetFlag_DataType
	cmp r0, #1
	addne sp, sp, #0x24
	ldmneia sp!, {r4, r5, pc}
	ldr r1, [r5, #0x24]
	add r2, sp, #0
	mov r0, r4
	bl DWCi_Acc_LoginIdToUserName
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, pc}
	arm_func_end DWC_ReportFriendData

	arm_func_start DWC_ReportUserData
DWC_ReportUserData: ; 0x022DBC64
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r1, r4, #4
	bl DWC_ReportFriendData
	mov r0, r4
	add r1, r4, #0x10
	bl DWC_ReportFriendData
	ldmia sp!, {r4, pc}
	arm_func_end DWC_ReportUserData

