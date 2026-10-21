	.include "asm/macros.inc"
	.include "include/overlay_00_022DB2F8.inc"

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

	arm_func_start Dwc_Acc_CreateFriendKey
Dwc_Acc_CreateFriendKey: ; 0x022DB358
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
	arm_func_end Dwc_Acc_CreateFriendKey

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
	bl Dwc_Acc_CreateFriendKey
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
	bl Dwc_Acc_CreateFriendKey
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
	bl Dwc_IsBuddyFriendData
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

	arm_func_start DWC_Auth_SetCustomNas
DWC_Auth_SetCustomNas: ; 0x022DBC84
	ldr r1, _022DBC90 ; =ov00_02318BC8
	str r0, [r1]
	bx lr
	.align 2, 0
_022DBC90: .word ov00_02318BC8
	arm_func_end DWC_Auth_SetCustomNas

	arm_func_start Dwc_Auth_GetCustomNas
Dwc_Auth_GetCustomNas: ; 0x022DBC94
	ldr r0, _022DBCA0 ; =ov00_02318BC8
	ldr r0, [r0]
	bx lr
	.align 2, 0
_022DBCA0: .word ov00_02318BC8
	arm_func_end Dwc_Auth_GetCustomNas

	arm_func_start DWC_Auth_Create
DWC_Auth_Create: ; 0x022DBCA4
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _022DBDB8 ; =ov00_02326CB4
	mov r5, r0
	ldr r0, [r2, #8]
	mov r4, r1
	cmp r0, #0
	ldr r2, [r5, #0x40]
	movne r0, #2
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, _022DBDBC ; =ov00_02318C0C
	ldr r1, _022DBDC0 ; =0x000013F4
	blx r2
	ldr r1, _022DBDB8 ; =ov00_02326CB4
	cmp r0, #0
	str r0, [r1, #8]
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r2, _022DBDC0 ; =0x000013F4
	mov r1, #0
	bl MI_CpuFill8
	ldr r3, _022DBDB8 ; =ov00_02326CB4
	mov r1, #0
	ldr r0, [r3, #8]
	mov r2, #0x1c4
	add r0, r0, #0x1000
	str r4, [r0, #0x314]
	str r1, [r3]
	ldr r0, [r3, #8]
	add r0, r0, #8
	add r0, r0, #0x1000
	bl MI_CpuFill8
	ldr r1, _022DBDB8 ; =ov00_02326CB4
	ldr r2, _022DBDC4 ; =0x00004E84
	ldr r0, [r1, #8]
	mov r4, #4
	add r0, r0, #0x1000
	str r2, [r0, #8]
	ldr lr, [r1, #8]
	add r0, lr, #0x1cc
	add ip, r0, #0x1000
_022DBD44:
	ldmia r5!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	subs r4, r4, #1
	bne _022DBD44
	ldmia r5, {r0, r1}
	stmia ip, {r0, r1}
	add r0, lr, #0x1100
	mov r2, #0
	strh r2, [r0, #0xfe]
	ldr r1, _022DBDB8 ; =ov00_02326CB4
	mov r0, #1
	ldr r1, [r1, #8]
	add r1, r1, #0x1000
	strb r2, [r1, #0x20b]
	bl DWCi_Auth_Start
	ldr r2, _022DBDB8 ; =ov00_02326CB4
	ldr r1, [r2, #8]
	add r1, r1, #0x1000
	str r0, [r1, #4]
	ldr r0, [r2, #8]
	add r0, r0, #0x1000
	ldr r0, [r0, #4]
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, #0
	str r0, [r2, #4]
	bl DWCi_Auth_StartThread
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DBDB8: .word ov00_02326CB4
_022DBDBC: .word ov00_02318C0C
_022DBDC0: .word 0x000013F4
_022DBDC4: .word 0x00004E84
	arm_func_end DWC_Auth_Create

	arm_func_start DWCi_Auth_StartThread
DWCi_Auth_StartThread: ; 0x022DBDC8
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r0, _022DBE70 ; =ov00_02326CB4
	ldr r0, [r0, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_InitMutex
	ldr r1, _022DBE70 ; =ov00_02326CB4
	mov r2, #0
	ldr r0, [r1, #8]
	add r0, r0, #0x1000
	str r2, [r0, #0x3f0]
	ldr r1, [r1, #8]
	add r0, r1, #0x1000
	ldr r0, [r0, #0x384]
	cmp r0, #0
	beq _022DBE24
	add r0, r1, #0x318
	add r0, r0, #0x1000
	bl OS_IsThreadTerminated
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, pc}
_022DBE24:
	ldr r0, _022DBE70 ; =ov00_02326CB4
	mov r3, #0x1000
	ldr lr, [r0, #8]
	ldr r1, _022DBE74 ; =DWCi_Auth_Thread
	add r0, lr, #0x318
	ldr r2, _022DBE78 ; =ov00_02326CBC
	str r3, [sp]
	mov ip, #0x10
	add r0, r0, #0x1000
	add r3, lr, #0x1000
	str ip, [sp, #4]
	bl OS_CreateThread
	ldr r0, _022DBE70 ; =ov00_02326CB4
	ldr r0, [r0, #8]
	add r0, r0, #0x318
	add r0, r0, #0x1000
	bl OS_WakeupThreadDirect
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DBE70: .word ov00_02326CB4
_022DBE74: .word DWCi_Auth_Thread
_022DBE78: .word ov00_02326CBC
	arm_func_end DWCi_Auth_StartThread

	arm_func_start DWC_Auth_Abort
DWC_Auth_Abort: ; 0x022DBE7C
	stmdb sp!, {r3, lr}
	ldr r0, _022DBF04 ; =ov00_02326CB4
	ldr r0, [r0, #8]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r1, _022DBF04 ; =ov00_02326CB4
	mov r2, #1
	ldr r0, [r1, #8]
	add r0, r0, #0x1000
	str r2, [r0, #0x3f0]
	ldr r0, [r1, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	ldr r0, _022DBF04 ; =ov00_02326CB4
	ldr r0, [r0, #8]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x314]
	cmp r0, #0
	beq _022DBEDC
	bl DWC_Http_Abort
_022DBEDC:
	ldr r0, _022DBF04 ; =ov00_02326CB4
	ldr r1, [r0, #8]
	add r0, r1, #0x1000
	ldr r0, [r0, #0x384]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	add r0, r1, #0x318
	add r0, r0, #0x1000
	bl OS_JoinThread
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DBF04: .word ov00_02326CB4
	arm_func_end DWC_Auth_Abort

	arm_func_start DWC_Auth_Destroy
DWC_Auth_Destroy: ; 0x022DBF08
	stmdb sp!, {r4, lr}
	ldr r0, _022DBF58 ; =ov00_02326CB4
	ldr r0, [r0, #8]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	add r1, r0, #0x1000
	ldr r0, [r1, #0x314]
	ldr r4, [r1, #0x210]
	cmp r0, #0
	beq _022DBF34
	bl DWC_Http_Destroy
_022DBF34:
	ldr r1, _022DBF58 ; =ov00_02326CB4
	ldr r0, _022DBF5C ; =ov00_02318C1C
	ldr r1, [r1, #8]
	mov r2, #0
	blx r4
	ldr r0, _022DBF58 ; =ov00_02326CB4
	mov r1, #0
	str r1, [r0, #8]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DBF58: .word ov00_02326CB4
_022DBF5C: .word ov00_02318C1C
	arm_func_end DWC_Auth_Destroy

	arm_func_start DWC_Auth_Join
DWC_Auth_Join: ; 0x022DBF60
	stmdb sp!, {r3, lr}
	ldr r0, _022DBF8C ; =ov00_02326CB4
	ldr r1, [r0, #8]
	add r0, r1, #0x1000
	ldr r0, [r0, #0x384]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	add r0, r1, #0x318
	add r0, r0, #0x1000
	bl OS_JoinThread
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DBF8C: .word ov00_02326CB4
	arm_func_end DWC_Auth_Join

	arm_func_start DWC_Auth_GetError
DWC_Auth_GetError: ; 0x022DBF90
	stmdb sp!, {r4, lr}
	ldr r0, _022DBFD8 ; =ov00_02326CB4
	ldr r0, [r0, #8]
	cmp r0, #0
	moveq r0, #0x16
	ldmeqia sp!, {r4, pc}
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r0, _022DBFD8 ; =ov00_02326CB4
	ldr r1, [r0, #8]
	add r0, r1, #0x3d8
	add r1, r1, #0x1000
	add r0, r0, #0x1000
	ldr r4, [r1, #4]
	bl OS_UnlockMutex
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DBFD8: .word ov00_02326CB4
	arm_func_end DWC_Auth_GetError

	arm_func_start DWC_Auth_GetResult
DWC_Auth_GetResult: ; 0x022DBFDC
	stmdb sp!, {r4, lr}
	ldr r1, _022DC058 ; =ov00_02326CB4
	mov r4, r0
	ldr r1, [r1, #8]
	cmp r1, #0
	bne _022DC000
	mov r1, #0
	mov r2, #0x1c4
	bl MI_CpuFill8
_022DC000:
	ldr r0, _022DC058 ; =ov00_02326CB4
	mov r1, r4
	ldr r0, [r0, #8]
	mov r2, #0x1c4
	add r0, r0, #8
	add r0, r0, #0x1000
	bl MI_CpuCopy8
	ldr r1, [r4]
	ldr r0, _022DC05C ; =0x00004E20
	cmp r1, r0
	blt _022DC038
	ldr r0, _022DC060 ; =0x00007530
	cmp r1, r0
	blt _022DC040
_022DC038:
	ldr r0, _022DC064 ; =0x00005206
	str r0, [r4]
_022DC040:
	ldr r1, [r4]
	ldr r0, _022DC068 ; =0x00004E84
	cmp r1, r0
	rsbge r0, r1, #0
	strge r0, [r4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DC058: .word ov00_02326CB4
_022DC05C: .word 0x00004E20
_022DC060: .word 0x00007530
_022DC064: .word 0x00005206
_022DC068: .word 0x00004E84
	arm_func_end DWC_Auth_GetResult

	arm_func_start DWCi_Auth_Start
DWCi_Auth_Start: ; 0x022DC06C
	stmdb sp!, {r4, lr}
	ldr r1, _022DC164 ; =ov00_02318BC8
	mov r4, r0
	ldr r0, [r1]
	ldr r1, _022DC168 ; =ov00_02318C2C
	bl strcmp
	cmp r0, #0
	ldrne r0, _022DC164 ; =ov00_02318BC8
	movne r1, #1
	strne r1, [r0, #0x14]
	ldr r0, _022DC16C ; =ov00_02326CB4
	ldr r2, _022DC164 ; =ov00_02318BC8
	ldr r0, [r0, #8]
	ldr r1, _022DC170 ; =ov00_02318BC8
	add r0, r0, #0x1000
	ldr r3, [r0, #0x20c]
	str r3, [r2, #0xc]
	ldr r3, [r0, #0x210]
	str r3, [r2, #0x10]
	ldr r0, [r0, #0x314]
	bl DWC_Http_Create
	cmp r0, #0
	movne r0, #4
	ldmneia sp!, {r4, pc}
	cmp r4, #1
	bne _022DC0DC
	ldr r0, _022DC174 ; =ov00_02326CC0
	bl DWCi_BM_GetWiFiInfo
_022DC0DC:
	ldr r0, _022DC16C ; =ov00_02326CB4
	ldr r1, [r0, #8]
	add r0, r1, #0x1000
	add r2, r1, #0x1cc
	ldr r0, [r0, #0x314]
	add r1, r1, #0x1200
	add r2, r2, #0x1000
	bl DWCi_Auth_Prepare_FirstPost
	ldr r2, _022DC16C ; =ov00_02326CB4
	ldr r1, [r2, #8]
	add r1, r1, #0x1000
	str r0, [r1, #4]
	ldr r0, [r2, #8]
	add r0, r0, #0x1000
	ldr r1, [r0, #4]
	cmp r1, #0
	movne r0, #4
	ldmneia sp!, {r4, pc}
	ldr r0, [r0, #0x314]
	bl DWC_Http_FinishHeader
	cmp r0, #0
	movne r0, #4
	ldmneia sp!, {r4, pc}
	ldr r0, _022DC178 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	bl OS_GetThreadPriority
	ldr r1, _022DC16C ; =ov00_02326CB4
	ldr r2, [r1, #8]
	sub r1, r0, #1
	add r0, r2, #0x1000
	ldr r0, [r0, #0x314]
	bl DWC_Http_StartThread
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DC164: .word ov00_02318BC8
_022DC168: .word ov00_02318C2C
_022DC16C: .word ov00_02326CB4
_022DC170: .word ov00_02318BC8
_022DC174: .word ov00_02326CC0
_022DC178: .word OSi_ThreadInfo
	arm_func_end DWCi_Auth_Start

	arm_func_start DWCi_Auth_Thread
DWCi_Auth_Thread: ; 0x022DC17C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r8, #0
_022DC184:
	ldr r0, _022DC420 ; =ov00_02326CB4
	ldr r0, [r0, #8]
	add r0, r0, #0x1000
	ldr r1, [r0, #0x314]
	add r0, r1, #0x1000
	ldr r0, [r0, #0xba4]
	cmp r0, #0
	beq _022DC1B0
	add r0, r1, #0x338
	add r0, r0, #0x1800
	bl OS_JoinThread
_022DC1B0:
	ldr r2, _022DC420 ; =ov00_02326CB4
	ldr r0, [r2, #8]
	add r0, r0, #0x1000
	ldr r1, [r0, #0x314]
	add r1, r1, #0x1000
	ldr r1, [r1, #0x20]
	cmp r1, #8
	beq _022DC24C
	ldr r1, _022DC424 ; =0x00004E84
	str r1, [r0, #8]
	ldr r0, [r2, #8]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x314]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x20]
	cmp r0, #7
	bne _022DC200
	mov r0, #0x14
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC200:
	cmp r8, #2
	ble _022DC23C
	cmp r0, #2
	bne _022DC21C
	mov r0, #9
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC21C:
	cmp r0, #3
	bne _022DC230
	mov r0, #0xb
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC230:
	mov r0, #0xd
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC23C:
	mov r0, #1
	add r8, r8, #1
	str r0, [sp]
	b _022DC2BC
_022DC24C:
	bl DWCi_Auth_ParseHttp
	cmp r0, #0x10
	beq _022DC274
	cmp r0, #0x11
	beq _022DC298
	cmp r0, #0x15
	bne _022DC2A0
	mov r0, #0x15
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC274:
	cmp r8, #2
	ble _022DC288
	mov r0, #0x10
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC288:
	mov r0, #0
	add r8, r8, #1
	str r0, [sp]
	b _022DC2BC
_022DC298:
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC2A0:
	cmp r8, #2
	blt _022DC2B0
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC2B0:
	mov r0, #1
	add r8, r8, #1
	str r0, [sp]
_022DC2BC:
	bl OS_GetTick
	mov sb, r0
	mov sl, r1
	bl OS_GetTick
	subs r2, r0, sb
	sbc r0, r1, sl
	mov r1, r0, lsl #6
	orr r1, r1, r2, lsr #26
	mov r0, r2, lsl #6
	ldr r2, _022DC428 ; =0x000082EA
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	ldr r7, _022DC42C ; =0x00001388
	cmpeq r0, r7
	bhs _022DC39C
	mov fp, #0
	ldr r6, _022DC428 ; =0x000082EA
	ldr r5, _022DC420 ; =ov00_02326CB4
	mov r4, fp
_022DC30C:
	ldr r0, [r5, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r2, [r5, #8]
	add r0, r2, #0x1000
	ldr r1, [r0, #0x3f0]
	cmp r1, #1
	bne _022DC358
	ldr r2, _022DC424 ; =0x00004E84
	ldr r1, _022DC420 ; =ov00_02326CB4
	str r2, [r0, #8]
	ldr r0, [r1, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	mov r0, #0x14
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC358:
	add r0, r2, #0x3d8
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	mov r0, r7
	bl OS_Sleep
	bl OS_GetTick
	subs r2, r0, sb
	sbc r0, r1, sl
	mov r1, r0, lsl #6
	orr r1, r1, r2, lsr #26
	mov r0, r2, lsl #6
	mov r2, r6
	mov r3, fp
	bl _ll_udiv
	cmp r1, r4
	cmpeq r0, r7
	blo _022DC30C
_022DC39C:
	ldr r0, _022DC420 ; =ov00_02326CB4
	ldr r0, [r0, #8]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x314]
	bl DWC_Http_Destroy
	ldr r0, _022DC420 ; =ov00_02326CB4
	ldr r0, [r0, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r0, [sp]
	bl DWCi_Auth_Start
	ldr r2, _022DC420 ; =ov00_02326CB4
	ldr r1, [r2, #8]
	add r1, r1, #0x1000
	str r0, [r1, #4]
	ldr r3, [r2, #8]
	add r0, r3, #0x1000
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _022DC40C
	ldr r1, _022DC424 ; =0x00004E84
	str r1, [r0, #8]
	ldr r0, [r2, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC40C:
	add r0, r3, #0x3d8
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	b _022DC184
_022DC41C:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022DC420: .word ov00_02326CB4
_022DC424: .word 0x00004E84
_022DC428: .word 0x000082EA
_022DC42C: .word 0x00001388
	arm_func_end DWCi_Auth_Thread

	arm_func_start DWCi_Auth_ParseHttp
DWCi_Auth_ParseHttp: ; 0x022DC430
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022DC5E8 ; =ov00_02326CB4
	mov r1, #0
	ldr r0, [r0, #8]
	add r2, r0, #0x1000
	ldr r0, [r2, #0x314]
	ldr r4, [r2, #0x20c]
	ldr r5, [r2, #0x210]
	bl DWC_Http_ParseResult
	cmp r0, #1
	beq _022DC478
	ldr r0, _022DC5E8 ; =ov00_02326CB4
	ldr r2, _022DC5EC ; =0x00004E84
	ldr r1, [r0, #8]
	mov r0, #0xe
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC478:
	bl DWCi_Auth_FillResult
	cmp r0, #0
	movne r0, #0xe
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, _022DC5E8 ; =ov00_02326CB4
	ldr r1, _022DC5EC ; =0x00004E84
	ldr r0, [r0, #8]
	add r0, r0, #0x1000
	ldr r2, [r0, #8]
	cmp r2, r1
	bge _022DC538
	sub r0, r1, #0x62
	cmp r2, r0
	bne _022DC530
	ldr r0, _022DC5F0 ; =ov00_02318C4C
	ldr r1, _022DC5F4 ; =0x0000071F
	blx r4
	movs r4, r0
	bne _022DC4E0
	ldr r0, _022DC5E8 ; =ov00_02326CB4
	ldr r2, _022DC5EC ; =0x00004E84
	ldr r1, [r0, #8]
	mov r0, #2
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC4E0:
	add r1, r4, #0x1f
	ldr r0, _022DC5F8 ; =ov00_02326CC0
	bic r1, r1, #0x1f
	bl DWCi_AUTH_UpDateWiFiID
	cmp r0, #1
	mov r2, #0
	beq _022DC524
	ldr r0, _022DC5FC ; =ov00_02318C5C
	mov r1, r4
	blx r5
	ldr r0, _022DC5E8 ; =ov00_02326CB4
	ldr r2, _022DC5EC ; =0x00004E84
	ldr r1, [r0, #8]
	mov r0, #0xf
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC524:
	ldr r0, _022DC5FC ; =ov00_02318C5C
	mov r1, r4
	blx r5
_022DC530:
	mov r0, #0x15
	ldmia sp!, {r3, r4, r5, pc}
_022DC538:
	add r0, r1, #4
	cmp r2, r0
	beq _022DC554
	add r0, r1, #8
	cmp r2, r0
	beq _022DC578
	b _022DC5E0
_022DC554:
	ldr r0, _022DC5F8 ; =ov00_02326CC0
	bl Dwci_Auth_RemakeWiFiID
	ldr r0, _022DC5E8 ; =ov00_02326CB4
	ldr r2, _022DC600 ; =0x00004E88
	ldr r1, [r0, #8]
	mov r0, #0x10
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC578:
	ldr r0, _022DC5F0 ; =ov00_02318C4C
	mov r1, #0x700
	blx r4
	movs r4, r0
	bne _022DC5A8
	ldr r0, _022DC5E8 ; =ov00_02326CB4
	ldr r2, _022DC604 ; =0x00004E8C
	ldr r1, [r0, #8]
	mov r0, #0x11
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC5A8:
	add r0, r4, #0x1f
	bic r0, r0, #0x1f
	bl DWCi_AUTH_MakeWiFiID
	ldr r0, _022DC5FC ; =ov00_02318C5C
	mov r1, r4
	mov r2, #0
	blx r5
	ldr r0, _022DC5E8 ; =ov00_02326CB4
	ldr r2, _022DC604 ; =0x00004E8C
	ldr r1, [r0, #8]
	mov r0, #0x11
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC5E0:
	mov r0, #0x12
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DC5E8: .word ov00_02326CB4
_022DC5EC: .word 0x00004E84
_022DC5F0: .word ov00_02318C4C
_022DC5F4: .word 0x0000071F
_022DC5F8: .word ov00_02326CC0
_022DC5FC: .word ov00_02318C5C
_022DC600: .word 0x00004E88
_022DC604: .word 0x00004E8C
	arm_func_end DWCi_Auth_ParseHttp

	arm_func_start DWCi_Auth_FillResult
DWCi_Auth_FillResult: ; 0x022DC608
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022DC8A0 ; =ov00_02326CB4
	mov r1, #0
	ldr r0, [r0, #8]
	str r1, [sp]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x314]
	ldr r1, _022DC8A4 ; =ov00_02318C68
	bl DWC_Http_GetResult
	str r0, [sp]
	cmp r0, #0
	beq _022DC63C
	bl DWC_Auth_SetNasTimeDiff
_022DC63C:
	ldr r0, _022DC8A0 ; =ov00_02326CB4
	mov r2, #0
	ldr r1, [r0, #8]
	ldr r0, _022DC8A8 ; =_022BCA70
	str r2, [sp]
	str r2, [r0]
	add r0, r1, #0x1000
	ldr r0, [r0, #0x314]
	ldr r1, _022DC8AC ; =ov00_02318C70
	bl DWC_Http_GetResult
	bl atoi
	ldr r1, _022DC8A8 ; =_022BCA70
	ldr r1, [r1]
	cmp r1, #0x22
	bne _022DC694
	ldr r0, _022DC8A0 ; =ov00_02326CB4
	ldr r2, _022DC8B0 ; =0x00004E85
	ldr r1, [r0, #8]
	mov r0, #0xc
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC694:
	cmp r0, #0xc8
	beq _022DC6BC
	ldr r1, _022DC8A0 ; =ov00_02326CB4
	add r0, r0, #0x1d8
	ldr r1, [r1, #8]
	add r2, r0, #0x5800
	add r0, r1, #0x1000
	str r2, [r0, #8]
	mov r0, #0x12
	ldmia sp!, {r3, r4, r5, pc}
_022DC6BC:
	ldr r0, _022DC8A0 ; =ov00_02326CB4
	ldr r1, _022DC8B4 ; =ov00_02318C7C
	ldr r2, [r0, #8]
	mov r3, #4
	add r0, r2, #0x1000
	add r2, r2, #0xc
	ldr r0, [r0, #0x314]
	add r2, r2, #0x1000
	bl DWC_Http_GetBase64DecodedResult
	cmp r0, #0
	bgt _022DC704
	ldr r0, _022DC8A0 ; =ov00_02326CB4
	ldr r2, _022DC8B0 ; =0x00004E85
	ldr r1, [r0, #8]
	mov r0, #0xe
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC704:
	ldr r0, _022DC8A0 ; =ov00_02326CB4
	add r1, sp, #0
	ldr r0, [r0, #8]
	mov r2, #0xa
	add r0, r0, #0xc
	add r0, r0, #0x1000
	bl strtol
	ldr r1, _022DC8A0 ; =ov00_02326CB4
	mov r4, r0
	ldr r5, [r1, #8]
	add r0, r5, #0xc
	add r0, r0, #0x1000
	bl strlen
	add r1, r5, #0xc
	add r1, r1, #0x1000
	ldr r2, [sp]
	add r0, r1, r0
	cmp r2, r0
	beq _022DC764
	ldr r1, _022DC8B0 ; =0x00004E85
	add r0, r5, #0x1000
	str r1, [r0, #8]
	mov r0, #0xc
	ldmia sp!, {r3, r4, r5, pc}
_022DC764:
	add r0, r4, #0xe20
	add r1, r0, #0x4000
	add r0, r5, #0x1000
	str r1, [r0, #8]
	cmp r4, #0x64
	bge _022DC898
	ldr r5, _022DC8A0 ; =ov00_02326CB4
	mov r0, #0
	ldr r2, [r5, #8]
	ldr r1, _022DC8B8 ; =ov00_02318C88
	add r2, r2, #0x1000
	strb r0, [r2, #0x52]
	ldr r2, [r5, #8]
	ldr r3, _022DC8BC ; =0x0000012D
	add r2, r2, #0x1000
	strb r0, [r2, #0x1f]
	ldr r2, [r5, #8]
	add r2, r2, #0x1000
	strb r0, [r2, #0x17f]
	ldr r2, [r5, #8]
	add r2, r2, #0x1000
	strb r0, [r2, #0x10]
	ldr r2, [r5, #8]
	add r2, r2, #0x1000
	strb r0, [r2, #0x188]
	ldr r2, [r5, #8]
	add r0, r2, #0x1000
	add r2, r2, #0x52
	ldr r0, [r0, #0x314]
	add r2, r2, #0x1000
	bl DWC_Http_GetBase64DecodedResult
	mov r0, r5
	ldr r2, [r0, #8]
	ldr r1, _022DC8C0 ; =ov00_02318C90
	add r0, r2, #0x1000
	add r2, r2, #0x1f
	ldr r0, [r0, #0x314]
	mov r3, #0x33
	add r2, r2, #0x1000
	bl DWC_Http_GetBase64DecodedResult
	mov r0, r5
	ldr r2, [r0, #8]
	ldr r1, _022DC8C4 ; =ov00_02318C98
	add r0, r2, #0x1000
	add r2, r2, #0x7f
	ldr r0, [r0, #0x314]
	mov r3, #9
	add r2, r2, #0x1100
	bl DWC_Http_GetBase64DecodedResult
	mov r0, r5
	ldr r2, [r0, #8]
	ldr r1, _022DC8C8 ; =ov00_02318CA4
	add r0, r2, #0x1000
	add r2, r2, #0x10
	ldr r0, [r0, #0x314]
	mov r3, #0xf
	add r2, r2, #0x1000
	bl DWC_Http_GetBase64DecodedResult
	mov r0, r5
	ldr r2, [r0, #8]
	ldr r1, _022DC8CC ; =ov00_02318CB0
	add r0, r2, #0x1000
	add r2, r2, #0x188
	ldr r0, [r0, #0x314]
	mov r3, #0x41
	add r2, r2, #0x1000
	bl DWC_Http_GetRawResult
	mov r1, r5
	ldr r0, [r1, #8]
	mov r2, #0
	add r0, r0, #0x1000
	cmp r4, #0x28
	strb r2, [r0, #0x1b3]
	movne r0, #1
	strne r0, [r1]
	moveq r0, #2
	streq r0, [r1]
_022DC898:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DC8A0: .word ov00_02326CB4
_022DC8A4: .word ov00_02318C68
_022DC8A8: .word _022BCA70
_022DC8AC: .word ov00_02318C70
_022DC8B0: .word 0x00004E85
_022DC8B4: .word ov00_02318C7C
_022DC8B8: .word ov00_02318C88
_022DC8BC: .word 0x0000012D
_022DC8C0: .word ov00_02318C90
_022DC8C4: .word ov00_02318C98
_022DC8C8: .word ov00_02318CA4
_022DC8CC: .word ov00_02318CB0
	arm_func_end DWCi_Auth_FillResult

	arm_func_start DWCi_Auth_Prepare_FirstPost
DWCi_Auth_Prepare_FirstPost: ; 0x022DC8D0
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x94
	ldr r3, _022DCA4C ; =ov00_02326CB4
	mov r4, r0
	ldr r0, [r3, #0x10]
	ldr r3, [r3, #0xc]
	cmp r0, #0
	mov r6, r1
	mov r5, r2
	cmpeq r3, #0
	bne _022DC92C
	ldr r0, _022DCA50 ; =ov00_02318CBC
	bl strlen
	mov r3, r0
	ldr r1, _022DCA54 ; =ov00_02318CC8
	ldr r2, _022DCA50 ; =ov00_02318CBC
	mov r0, r4
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	beq _022DC984
	add sp, sp, #0x94
	mov r0, #8
	ldmia sp!, {r3, r4, r5, r6, pc}
_022DC92C:
	ldr r0, _022DCA58 ; =ov00_02318CD0
	bl strlen
	mov r3, r0
	ldr r1, _022DCA54 ; =ov00_02318CC8
	ldr r2, _022DCA58 ; =ov00_02318CD0
	mov r0, r4
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x94
	movne r0, #8
	ldmneia sp!, {r3, r4, r5, r6, pc}
	mov r0, r6
	bl strlen
	mov r3, r0
	ldr r1, _022DCA5C ; =ov00_02318CD8
	mov r0, r4
	mov r2, r6
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x94
	movne r0, #8
	ldmneia sp!, {r3, r4, r5, r6, pc}
_022DC984:
	ldr r1, _022DCA60 ; =ov00_02326CC0
	add r0, sp, #0
	bl DWC_Auth_GetCalInfoFromWiFiInfo
	cmp r0, #0
	addeq sp, sp, #0x94
	moveq r0, #5
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, _022DCA64 ; =ov00_02326CDC
	add r1, sp, #0
	ldr r2, [r0]
	mov r0, r4
	bl Dwc_Auth_SetCalInfoToHttp
	cmp r0, #0
	addeq sp, sp, #0x94
	moveq r0, #8
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, _022DCA4C ; =ov00_02326CB4
	ldr r0, [r0, #4]
	cmp r0, #1
	bne _022DCA00
	ldr r0, _022DCA68 ; =ov00_02318CE0
	bl strlen
	mov r3, r0
	ldr r1, _022DCA6C ; =ov00_02318CE4
	ldr r2, _022DCA68 ; =ov00_02318CE0
	mov r0, r4
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x94
	movne r0, #8
	ldmneia sp!, {r3, r4, r5, r6, pc}
_022DCA00:
	mov r0, r5
	bl wcslen
	cmp r0, #0
	beq _022DCA40
	mov r0, r5
	bl wcslen
	mov r3, r0
	ldr r1, _022DCA70 ; =ov00_02318CEC
	mov r0, r4
	mov r2, r5
	mov r3, r3, lsl #1
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x94
	movne r0, #8
	ldmneia sp!, {r3, r4, r5, r6, pc}
_022DCA40:
	mov r0, #0
	add sp, sp, #0x94
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022DCA4C: .word ov00_02326CB4
_022DCA50: .word ov00_02318CBC
_022DCA54: .word ov00_02318CC8
_022DCA58: .word ov00_02318CD0
_022DCA5C: .word ov00_02318CD8
_022DCA60: .word ov00_02326CC0
_022DCA64: .word ov00_02326CDC
_022DCA68: .word ov00_02318CE0
_022DCA6C: .word ov00_02318CE4
_022DCA70: .word ov00_02318CEC
	arm_func_end DWCi_Auth_Prepare_FirstPost

	arm_func_start DWCi_Auth_SetError
DWCi_Auth_SetError: ; 0x022DCA74
	stmdb sp!, {r4, lr}
	ldr r1, _022DCAB4 ; =ov00_02326CB4
	mov r4, r0
	ldr r0, [r1, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r1, _022DCAB4 ; =ov00_02326CB4
	ldr r0, [r1, #8]
	add r0, r0, #0x1000
	str r4, [r0, #4]
	ldr r0, [r1, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DCAB4: .word ov00_02326CB4
	arm_func_end DWCi_Auth_SetError

	arm_func_start DWC_Auth_GetCalInfoFromNVRAM
DWC_Auth_GetCalInfoFromNVRAM: ; 0x022DCAB8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	mov r4, r0
	add r0, sp, #0
	bl DWCi_BM_GetWiFiInfo
	add r1, sp, #0
	mov r0, r4
	bl DWC_Auth_GetCalInfoFromWiFiInfo
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	arm_func_end DWC_Auth_GetCalInfoFromNVRAM

	arm_func_start DWC_Auth_GetCalInfoFromWiFiInfo
DWC_Auth_GetCalInfoFromWiFiInfo: ; 0x022DCAE0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x8c
	mov r6, r1
	mov r1, #0
	mov r2, #0x94
	mov r4, r0
	bl MI_CpuFill8
	ldmia r6, {r3, r5}
	cmp r5, #0
	cmpeq r3, #0
	mov r1, #0xe
	beq _022DCB24
	ldr r2, _022DCD70 ; =ov00_02318CF8
	mov r0, r4
	str r5, [sp]
	bl OS_SNPrintf
	b _022DCB3C
_022DCB24:
	ldr r3, [r6, #8]
	ldr r5, [r6, #0xc]
	ldr r2, _022DCD70 ; =ov00_02318CF8
	mov r0, r4
	str r5, [sp]
	bl OS_SNPrintf
_022DCB3C:
	ldrh r3, [r6, #0x10]
	ldr r2, _022DCD74 ; =ov00_02318D00
	add r0, r4, #0xe
	mov r1, #7
	bl OS_SNPrintf
	ldr r0, _022DCD78 ; =0x027FFE0C
	ldrb r0, [r0]
	cmp r0, #0
	bne _022DCB64
	bl OS_Terminate
_022DCB64:
	ldr r0, _022DCD78 ; =0x027FFE0C
	add r1, r4, #0x15
	mov r2, #4
	bl MI_CpuCopy8
	ldr r0, _022DCD7C ; =0x027FFE10
	ldrb r0, [r0]
	cmp r0, #0
	bne _022DCB88
	bl OS_Terminate
_022DCB88:
	ldr r0, _022DCD7C ; =0x027FFE10
	add r1, r4, #0x1a
	mov r2, #2
	bl MI_CpuCopy8
	mov r1, #0x30
	add r0, sp, #0x16
	strb r1, [r4, #0x1d]
	bl OS_GetMacAddress
	ldr r5, _022DCD80 ; =ov00_02318D08
	add r7, sp, #0x16
	add r8, r4, #0x1f
	mov r6, #0
_022DCBB8:
	ldrb r2, [r7], #1
	mov r0, r8
	mov r1, r5
	bl OS_SPrintf
	add r6, r6, #1
	cmp r6, #6
	add r8, r8, #2
	blt _022DCBB8
	add r0, sp, #0x38
	bl OS_GetOwnerInfo
	ldrb r0, [sp, #0x38]
	ldr r2, _022DCD80 ; =ov00_02318D08
	mov r1, #3
	cmp r0, #8
	movhs r0, #1
	strhsb r0, [sp, #0x38]
	ldrb r3, [sp, #0x38]
	add r0, r4, #0x2c
	bl OS_SNPrintf
	add r0, sp, #0x3c
	add r1, r4, #0x7e
	mov r2, #0x14
	bl MI_CpuCopy8
	ldrb r1, [sp, #0x3b]
	ldr r2, _022DCD84 ; =ov00_02318D10
	add r0, r4, #0x2f
	str r1, [sp]
	ldrb r3, [sp, #0x3a]
	mov r1, #5
	bl OS_SNPrintf
	add r0, sp, #0x28
	add r1, sp, #0x1c
	bl RTC_GetDateTime
	cmp r0, #0
	addne sp, sp, #0x8c
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r0, [sp, #0x2c]
	ldr r2, _022DCD88 ; =ov00_02318D1C
	str r0, [sp]
	ldr r1, [sp, #0x30]
	add r0, r4, #0x34
	str r1, [sp, #4]
	ldr r3, [sp, #0x1c]
	mov r1, #0xd
	str r3, [sp, #8]
	ldr r3, [sp, #0x20]
	str r3, [sp, #0xc]
	ldr r3, [sp, #0x24]
	str r3, [sp, #0x10]
	ldr r3, [sp, #0x28]
	bl OS_SNPrintf
	bl OS_DisableInterrupts
	mov r6, r0
	bl WCM_GetApMacAddress
	mov r7, r0
	mov r1, #6
	bl DC_InvalidateRange
	cmp r7, #0
	bne _022DCCBC
	mov r0, r6
	bl OS_RestoreInterrupts
	add sp, sp, #0x8c
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_022DCCBC:
	ldr r5, _022DCD80 ; =ov00_02318D08
	add r8, r4, #0x41
	mov sb, #0
_022DCCC8:
	ldrb r2, [r7, sb]
	mov r0, r8
	mov r1, r5
	bl OS_SPrintf
	add sb, sb, #1
	cmp sb, #6
	add r8, r8, #2
	blt _022DCCC8
	bl DWC_AC_GetApType
	mov r3, r0
	cmp r3, #0xff
	beq _022DCD00
	cmp r3, #0x63
	bls _022DCD04
_022DCD00:
	mov r3, #0x63
_022DCD04:
	ldr r2, _022DCD8C ; =ov00_02318D38
	add r0, r4, #0x6f
	mov r1, #0xe
	bl OS_SNPrintf
	add r0, sp, #0x14
	bl WCM_GetApEssid
	mov r5, r0
	mov r1, #0x20
	bl DC_InvalidateRange
	cmp r5, #0
	bne _022DCD44
	mov r0, r6
	bl OS_RestoreInterrupts
	add sp, sp, #0x8c
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_022DCD44:
	mov r0, r5
	add r1, r4, #0x4e
	mov r2, #0x20
	bl MI_CpuCopy8
	add r0, r4, #0x72
	bl DWC_AC_GetApSpotInfo
	mov r0, r6
	bl OS_RestoreInterrupts
	mov r0, #1
	add sp, sp, #0x8c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022DCD70: .word ov00_02318CF8
_022DCD74: .word ov00_02318D00
_022DCD78: .word 0x027FFE0C
_022DCD7C: .word 0x027FFE10
_022DCD80: .word ov00_02318D08
_022DCD84: .word ov00_02318D10
_022DCD88: .word ov00_02318D1C
_022DCD8C: .word ov00_02318D38
	arm_func_end DWC_Auth_GetCalInfoFromWiFiInfo

	arm_func_start Dwc_Auth_SetCalInfoToHttp
Dwc_Auth_SetCalInfoToHttp: ; 0x022DCD90
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x28
	mov r4, r2
	mov r6, r0
	mov r5, r1
	mov ip, #1
	ldr r2, _022DD094 ; =ov00_02318D48
	add r0, sp, #4
	mov r1, #0x21
	mov r3, #3
	str ip, [sp]
	bl OS_SNPrintf
	add r0, sp, #4
	bl strlen
	mov r3, r0
	ldr r1, _022DD098 ; =ov00_02318D54
	mov r0, r6
	add r2, sp, #4
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, r5
	bl strlen
	mov r3, r0
	ldr r1, _022DD09C ; =ov00_02318D5C
	mov r0, r6
	mov r2, r5
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0xe
	bl strlen
	mov r3, r0
	ldr r1, _022DD0A0 ; =ov00_02318D64
	mov r0, r6
	add r2, r5, #0xe
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x41
	bl strlen
	mov r3, r0
	ldr r1, _022DD0A4 ; =ov00_02318D6C
	mov r0, r6
	add r2, r5, #0x41
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x6f
	bl strlen
	mov r3, r0
	ldr r1, _022DD0A8 ; =ov00_02318D74
	mov r0, r6
	add r2, r5, #0x6f
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x15
	bl strlen
	mov r3, r0
	ldr r1, _022DD0AC ; =ov00_02318D7C
	mov r0, r6
	add r2, r5, #0x15
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x1a
	bl strlen
	mov r3, r0
	ldr r1, _022DD0B0 ; =ov00_02318D84
	mov r0, r6
	add r2, r5, #0x1a
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x1d
	bl strlen
	mov r3, r0
	ldr r1, _022DD0B4 ; =ov00_02318D8C
	mov r0, r6
	add r2, r5, #0x1d
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x1f
	bl strlen
	mov r3, r0
	ldr r1, _022DD0B8 ; =ov00_02318D94
	mov r0, r6
	add r2, r5, #0x1f
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x2c
	bl strlen
	mov r3, r0
	ldr r1, _022DD0BC ; =ov00_02318D9C
	mov r0, r6
	add r2, r5, #0x2c
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x2f
	bl strlen
	mov r3, r0
	ldr r1, _022DD0C0 ; =ov00_02318DA4
	mov r0, r6
	add r2, r5, #0x2f
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x34
	bl strlen
	mov r3, r0
	ldr r1, _022DD0C4 ; =ov00_02318DAC
	mov r0, r6
	add r2, r5, #0x34
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x7e
	bl wcslen
	mov r3, r0
	ldr r1, _022DD0C8 ; =ov00_02318DB4
	mov r0, r6
	add r2, r5, #0x7e
	mov r3, r3, lsl #1
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	cmp r4, #1
	bne _022DD034
	add r0, r5, #0x4e
	bl strlen
	mov r3, r0
	ldr r1, _022DD0CC ; =ov00_02318DBC
	mov r0, r6
	add r2, r5, #0x4e
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
_022DD034:
	ldr r2, _022DD0D0 ; =ov00_02318DC4
	mov ip, #1
	add r0, sp, #4
	mov r1, #0x21
	mov r3, #3
	str ip, [sp]
	bl OS_SNPrintf
	ldr r1, _022DD0D4 ; =ov00_02318DDC
	add r2, sp, #4
	mov r0, r6
	bl DWC_Http_Add_HeaderItem
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r1, _022DD0D8 ; =ov00_02318DE8
	mov r0, r6
	add r2, r5, #0x15
	bl DWC_Http_Add_HeaderItem
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	add sp, sp, #0x28
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022DD094: .word ov00_02318D48
_022DD098: .word ov00_02318D54
_022DD09C: .word ov00_02318D5C
_022DD0A0: .word ov00_02318D64
_022DD0A4: .word ov00_02318D6C
_022DD0A8: .word ov00_02318D74
_022DD0AC: .word ov00_02318D7C
_022DD0B0: .word ov00_02318D84
_022DD0B4: .word ov00_02318D8C
_022DD0B8: .word ov00_02318D94
_022DD0BC: .word ov00_02318D9C
_022DD0C0: .word ov00_02318DA4
_022DD0C4: .word ov00_02318DAC
_022DD0C8: .word ov00_02318DB4
_022DD0CC: .word ov00_02318DBC
_022DD0D0: .word ov00_02318DC4
_022DD0D4: .word ov00_02318DDC
_022DD0D8: .word ov00_02318DE8
	arm_func_end Dwc_Auth_SetCalInfoToHttp

