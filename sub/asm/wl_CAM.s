	.include "asm/macros.inc"
	.include "asm/include/wl_CAM.inc"

	.text

	arm_func_start CAM_Search
CAM_Search: ; 0x027EB900
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	ldrh r0, [r8]
	tst r0, #1
	movne r0, #0
	bne _027EB99C
	ldr r4, _027EB9A4 ; =0x0380FFF4
	ldr r0, [r4]
	add r1, r0, #0x500
	ldrh r1, [r1, #0x2c]
	cmp r1, #1
	bls _027EB998
	ldr r1, [r0, #0x31c]
	mov r7, #0
	add r5, r1, #0x1c
	mov r6, #1
	b _027EB988
_027EB944:
	ldrh r1, [r5]
	cmp r1, #0
	beq _027EB980
	mov r1, r8
	add r0, r5, #4
	bl MatchMacAdrs
	cmp r0, #0
	movne r0, r6
	bne _027EB99C
	ldr r0, [r4]
	add r7, r7, #1
	add r1, r0, #0x500
	ldrh r1, [r1, #0x2c]
	cmp r7, r1
	bhs _027EB998
_027EB980:
	add r6, r6, #1
	add r5, r5, #0x1c
_027EB988:
	add r1, r0, #0x300
	ldrh r1, [r1, #0x22]
	cmp r6, r1
	blo _027EB944
_027EB998:
	mov r0, #0xff
_027EB99C:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_027EB9A4: .word 0x0380FFF4
	arm_func_end CAM_Search

	arm_func_start CAM_SearchAdd
CAM_SearchAdd: ; 0x027EB9A8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r5, _027EBAE4 ; =0x0380FFF4
	mov r4, r0
	ldr r0, [r5]
	ldrh r1, [r4]
	add r6, r0, #0x31c
	tst r1, #1
	movne r0, #0
	bne _027EBADC
	add r1, r0, #0x500
	ldrh r1, [r1, #0x2c]
	mov r8, #1
	cmp r1, #1
	bls _027EBA58
	ldr r1, [r6]
	mov sl, #0
	mov sb, sl
	add r7, r1, #0x1c
	b _027EBA44
_027EB9F4:
	ldrh r1, [r7]
	cmp r1, #0
	beq _027EBA34
	mov r1, r4
	add r0, r7, #4
	bl MatchMacAdrs
	cmp r0, #0
	movne r0, r8
	bne _027EBADC
	ldr r0, [r5]
	add sb, sb, #1
	add r1, r0, #0x500
	ldrh r1, [r1, #0x2c]
	cmp sb, r1
	bhs _027EBA50
	b _027EBA3C
_027EBA34:
	cmp sl, #0
	moveq sl, r8
_027EBA3C:
	add r8, r8, #1
	add r7, r7, #0x1c
_027EBA44:
	ldrh r1, [r6, #6]
	cmp r8, r1
	blo _027EB9F4
_027EBA50:
	cmp sl, #0
	movne r8, sl
_027EBA58:
	add r0, r0, #0x300
	ldrh r0, [r0, #0x22]
	cmp r8, r0
	blo _027EBACC
	ldr r7, [r6]
	ldrh r5, [r6, #6]
	mov r3, #0x10000
	mov r6, #1
	mov r8, #0
	mov r0, #0x1c
	b _027EBAB8
_027EBA84:
	mul r2, r6, r0
	ldrh r1, [r7, r2]
	add r2, r7, r2
	cmp r1, #0x30
	bhs _027EBAB4
	ldrh r1, [r2, #0x16]
	cmp r1, #0
	bne _027EBAB4
	ldrh r1, [r2, #0x18]
	cmp r3, r1
	movhi r3, r1
	movhi r8, r6
_027EBAB4:
	add r6, r6, #1
_027EBAB8:
	cmp r6, r5
	blo _027EBA84
	cmp r8, #0
	moveq r0, #0xff
	beq _027EBADC
_027EBACC:
	mov r0, r8
	mov r1, r4
	bl CAM_InitElement
	mov r0, r8
_027EBADC:
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_027EBAE4: .word 0x0380FFF4
	arm_func_end CAM_SearchAdd

	arm_func_start CAM_AddBcFrame
CAM_AddBcFrame: ; 0x027EBAE8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r2, _027EBB40 ; =0x0380FFF4
	mov r7, r0
	ldr r2, [r2]
	mov r0, #0x1000000
	add r4, r2, #0x1ac
	mov r6, r1
	bl OS_DisableIrqMask
	ldrh r1, [r4, #8]
	mov r5, r0
	cmp r1, #0
	bne _027EBB20
	mov r0, #0
	bl CAM_SetTIMElementBitmap
_027EBB20:
	mov r0, r7
	mov r1, r4
	mov r2, r6
	bl MoveHeapBuf
	mov r0, r5
	bl OS_EnableIrqMask
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027EBB40: .word 0x0380FFF4
	arm_func_end CAM_AddBcFrame

	arm_func_start CAM_IncFrameCount
CAM_IncFrameCount: ; 0x027EBB44
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _027EBBD0 ; =0x0380FFF4
	ldrh r5, [r0, #2]
	ldr r0, [r1]
	mov r1, #0x1c
	ldr r2, [r0, #0x31c]
	mov r0, #0x1000000
	mla r6, r5, r1, r2
	bl OS_DisableIrqMask
	ldr r1, _027EBBD0 ; =0x0380FFF4
	mov r4, r0
	ldr r0, [r1]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x50]
	cmp r0, #1
	ldreqh r0, [r6, #0x16]
	cmpeq r0, #0
	bne _027EBB94
	mov r0, r5
	bl CAM_SetTIMElementBitmap
_027EBB94:
	ldrh r1, [r6, #0x16]
	mov r0, r4
	add r1, r1, #1
	strh r1, [r6, #0x16]
	bl OS_EnableIrqMask
	ldr r0, _027EBBD0 ; =0x0380FFF4
	mov r1, #1
	ldr r0, [r0]
	add r0, r0, #0x500
	ldrh r0, [r0, #0x34]
	tst r0, r1, lsl r5
	ldreqh r0, [r6, #0x1a]
	streqh r0, [r6, #0x18]
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027EBBD0: .word 0x0380FFF4
	arm_func_end CAM_IncFrameCount

	arm_func_start CAM_DecFrameCount
CAM_DecFrameCount: ; 0x027EBBD4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _027EBC40 ; =0x0380FFF4
	ldrh r5, [r0, #2]
	ldr r0, [r1]
	mov r1, #0x1c
	ldr r2, [r0, #0x31c]
	mov r0, #0x1000000
	mla r6, r5, r1, r2
	bl OS_DisableIrqMask
	ldr r1, _027EBC40 ; =0x0380FFF4
	mov r4, r0
	ldr r0, [r1]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x50]
	cmp r0, #1
	ldreqh r0, [r6, #0x16]
	cmpeq r0, #1
	bne _027EBC24
	mov r0, r5
	bl CAM_ClrTIMElementBitmap
_027EBC24:
	ldrh r1, [r6, #0x16]
	mov r0, r4
	sub r1, r1, #1
	strh r1, [r6, #0x16]
	bl OS_EnableIrqMask
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027EBC40: .word 0x0380FFF4
	arm_func_end CAM_DecFrameCount

	arm_func_start CAM_SetStaState
CAM_SetStaState: ; 0x027EBC44
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #0x1000000
	mov r5, r1
	bl OS_DisableIrqMask
	ldr r3, _027EBD28 ; =0x0380FFF4
	mov r4, r0
	cmp r5, #0x40
	bhs _027EBCC4
	ldr r0, [r3]
	mov r2, #1
	add r0, r0, #0x500
	ldrh r1, [r0, #0x30]
	orr r1, r1, r2, lsl r6
	strh r1, [r0, #0x30]
	ldr r0, [r3]
	add r0, r0, #0x500
	ldrh r1, [r0, #0x32]
	orr r1, r1, r2, lsl r6
	strh r1, [r0, #0x32]
	ldr r0, [r3]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x50]
	cmp r0, #1
	bne _027EBD00
	mov r0, r6
	bl CAM_GetAID
	cmp r0, #0
	beq _027EBD00
	mov r0, r6
	bl CAM_ReleaseAID
	b _027EBD00
_027EBCC4:
	ldr r2, [r3]
	mov r0, #1
	mvn r1, r0, lsl r6
	add r0, r2, #0x500
	ldrh r2, [r0, #0x32]
	and r1, r2, r1
	strh r1, [r0, #0x32]
	ldr r0, [r3]
	add r0, r0, #0x500
	ldrh r0, [r0, #0x2e]
	mov r0, r0, asr r6
	tst r0, #1
	beq _027EBD00
	mov r0, r6
	bl CAM_SetDoze
_027EBD00:
	ldr r1, _027EBD28 ; =0x0380FFF4
	mov r0, #0x1c
	ldr r2, [r1]
	mul r1, r6, r0
	ldr r2, [r2, #0x31c]
	mov r0, r4
	strh r5, [r2, r1]
	bl OS_EnableIrqMask
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027EBD28: .word 0x0380FFF4
	arm_func_end CAM_SetStaState

	arm_func_start CAM_SetRSSI
CAM_SetRSSI: ; 0x027EBD2C
	ldr r3, _027EBD48 ; =0x0380FFF4
	mov r2, #0x1c
	ldr r3, [r3]
	ldr r3, [r3, #0x31c]
	mla r2, r0, r2, r3
	strh r1, [r2, #0xa]
	bx lr
	.align 2, 0
_027EBD48: .word 0x0380FFF4
	arm_func_end CAM_SetRSSI

	arm_func_start CAM_SetPowerMgtMode
CAM_SetPowerMgtMode: ; 0x027EBD4C
	ldr r3, _027EBD9C ; =0x0380FFF4
	mov r2, #1
	ldr ip, [r3]
	mvn r3, r2, lsl r0
	add r2, ip, #0x12c
	add ip, r2, #0x400
	ldrh r2, [ip, #2]
	and r2, r2, r3
	orr r0, r2, r1, lsl r0
	strh r0, [ip, #2]
	ldrh r0, [ip, #6]
	ldrh r1, [ip, #2]
	mvn r0, r0
	tst r1, r0
	ldrne r0, _027EBDA0 ; =0x048080AC
	mov r1, #8
	strneh r1, [r0]
	ldreq r0, _027EBDA4 ; =0x048080AE
	streqh r1, [r0]
	bx lr
	.align 2, 0
_027EBD9C: .word 0x0380FFF4
_027EBDA0: .word 0x048080AC
_027EBDA4: .word 0x048080AE
	arm_func_end CAM_SetPowerMgtMode

	arm_func_start CAM_SetDoze
CAM_SetDoze: ; 0x027EBDA8
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl CAM_GetStaState
	cmp r0, #0x40
	bne _027EBDDC
	ldr r1, _027EBDE4 ; =0x0380FFF4
	mov r0, #1
	ldr r2, [r1]
	mvn r1, r0, lsl r4
	add r0, r2, #0x500
	ldrh r2, [r0, #0x30]
	and r1, r2, r1
	strh r1, [r0, #0x30]
_027EBDDC:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EBDE4: .word 0x0380FFF4
	arm_func_end CAM_SetDoze

	arm_func_start CAM_SetAwake
CAM_SetAwake: ; 0x027EBDE8
	ldr r1, _027EBE08 ; =0x0380FFF4
	mov r2, #1
	ldr r1, [r1]
	add r1, r1, #0x500
	ldrh r3, [r1, #0x30]
	orr r0, r3, r2, lsl r0
	strh r0, [r1, #0x30]
	bx lr
	.align 2, 0
_027EBE08: .word 0x0380FFF4
	arm_func_end CAM_SetAwake

	arm_func_start CAM_SetCapaInfo
CAM_SetCapaInfo: ; 0x027EBE0C
	ldr r3, _027EBE28 ; =0x0380FFF4
	mov r2, #0x1c
	ldr r3, [r3]
	ldr r3, [r3, #0x31c]
	mla r2, r0, r2, r3
	strh r1, [r2, #0xc]
	bx lr
	.align 2, 0
_027EBE28: .word 0x0380FFF4
	arm_func_end CAM_SetCapaInfo

	arm_func_start CAM_SetSupRate
CAM_SetSupRate: ; 0x027EBE2C
	ldr r3, _027EBE48 ; =0x0380FFF4
	mov r2, #0x1c
	ldr r3, [r3]
	ldr r3, [r3, #0x31c]
	mla r2, r0, r2, r3
	strh r1, [r2, #0x10]
	bx lr
	.align 2, 0
_027EBE48: .word 0x0380FFF4
	arm_func_end CAM_SetSupRate

	arm_func_start CAM_SetLastSeqCtrl
CAM_SetLastSeqCtrl: ; 0x027EBE4C
	ldr r3, _027EBE68 ; =0x0380FFF4
	mov r2, #0x1c
	ldr r3, [r3]
	ldr r3, [r3, #0x31c]
	mla r2, r0, r2, r3
	strh r1, [r2, #0x14]
	bx lr
	.align 2, 0
_027EBE68: .word 0x0380FFF4
	arm_func_end CAM_SetLastSeqCtrl

	arm_func_start CAM_SetAuthSeed
CAM_SetAuthSeed: ; 0x027EBE6C
	ldr r3, _027EBE88 ; =0x0380FFF4
	mov r2, #0x1c
	ldr r3, [r3]
	ldr r3, [r3, #0x31c]
	mla r2, r0, r2, r3
	strh r1, [r2, #0xe]
	bx lr
	.align 2, 0
_027EBE88: .word 0x0380FFF4
	arm_func_end CAM_SetAuthSeed

	arm_func_start CAM_UpdateLifeTime
CAM_UpdateLifeTime: ; 0x027EBE8C
	ldr r2, _027EBEAC ; =0x0380FFF4
	mov r1, #0x1c
	ldr r2, [r2]
	ldr r2, [r2, #0x31c]
	mla r1, r0, r1, r2
	ldrh r0, [r1, #0x1a]
	strh r0, [r1, #0x18]
	bx lr
	.align 2, 0
_027EBEAC: .word 0x0380FFF4
	arm_func_end CAM_UpdateLifeTime

	arm_func_start CAM_AllocateAID
CAM_AllocateAID: ; 0x027EBEB0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _027EBF5C ; =0x0380FFF4
	mov r7, r0
	ldr r1, [r1]
	mov r0, #0x1000000
	add r1, r1, #0x12c
	add r4, r1, #0x400
	bl OS_DisableIrqMask
	mov r6, r0
	mov r5, #1
	mov r1, #2
	b _027EBF40
_027EBEE0:
	ldrh r0, [r4, #0xe]
	tst r0, r1
	bne _027EBF38
	orr r0, r0, r1
	strh r0, [r4, #0xe]
	ldrh r0, [r4, #0xc]
	add r0, r0, #1
	strh r0, [r4, #0xc]
	ldrh r0, [r4, #0xc]
	cmp r0, #1
	bne _027EBF10
	bl WEnableTmpttPowerSave
_027EBF10:
	ldr r0, _027EBF5C ; =0x0380FFF4
	mov r1, #0x1c
	ldr r2, [r0]
	mov r0, r6
	ldr r2, [r2, #0x31c]
	mla r1, r7, r1, r2
	strh r5, [r1, #2]
	bl OS_EnableIrqMask
	mov r0, r5
	b _027EBF54
_027EBF38:
	add r5, r5, #1
	mov r1, r1, lsl #1
_027EBF40:
	cmp r5, #0x10
	blo _027EBEE0
	mov r0, r6
	bl OS_EnableIrqMask
	mov r0, #0
_027EBF54:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027EBF5C: .word 0x0380FFF4
	arm_func_end CAM_AllocateAID

	arm_func_start CAM_ReleaseAID
CAM_ReleaseAID: ; 0x027EBF60
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _027EBFDC ; =0x0380FFF4
	mov r5, r0
	ldr r4, [r1]
	bl CAM_ClrTIMElementBitmap
	mov r0, r5
	bl CAM_GetAID
	cmp r0, #0
	beq _027EBFD4
	ldr r1, _027EBFDC ; =0x0380FFF4
	mov r2, #1
	ldr r3, [r1]
	mov r1, #0x1c
	ldr r3, [r3, #0x31c]
	mov ip, #0
	mla r1, r5, r1, r3
	strh ip, [r1, #2]
	add r1, r4, #0x500
	ldrh r3, [r1, #0x3a]
	mvn r0, r2, lsl r0
	and r0, r3, r0
	strh r0, [r1, #0x3a]
	ldrh r0, [r1, #0x38]
	sub r0, r0, #1
	strh r0, [r1, #0x38]
	ldrh r0, [r1, #0x38]
	cmp r0, #0
	bne _027EBFD4
	bl WDisableTmpttPowerSave
_027EBFD4:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027EBFDC: .word 0x0380FFF4
	arm_func_end CAM_ReleaseAID

	arm_func_start CAM_GetStaState
CAM_GetStaState: ; 0x027EBFE0
	ldr r2, _027EBFFC ; =0x0380FFF4
	mov r1, #0x1c
	ldr r2, [r2]
	mul r1, r0, r1
	ldr r0, [r2, #0x31c]
	ldrh r0, [r0, r1]
	bx lr
	.align 2, 0
_027EBFFC: .word 0x0380FFF4
	arm_func_end CAM_GetStaState

	arm_func_start CAM_IsActive
CAM_IsActive: ; 0x027EC000
	ldr r1, _027EC01C ; =0x0380FFF4
	ldr r1, [r1]
	add r1, r1, #0x500
	ldrh r1, [r1, #0x30]
	mov r0, r1, asr r0
	and r0, r0, #1
	bx lr
	.align 2, 0
_027EC01C: .word 0x0380FFF4
	arm_func_end CAM_IsActive

	arm_func_start CAM_GetPowerMgtMode
CAM_GetPowerMgtMode: ; 0x027EC020
	ldr r1, _027EC03C ; =0x0380FFF4
	ldr r1, [r1]
	add r1, r1, #0x500
	ldrh r1, [r1, #0x2e]
	mov r0, r1, asr r0
	and r0, r0, #1
	bx lr
	.align 2, 0
_027EC03C: .word 0x0380FFF4
	arm_func_end CAM_GetPowerMgtMode

	arm_func_start CAM_GetMacAdrs
CAM_GetMacAdrs: ; 0x027EC040
	ldr r2, _027EC05C ; =0x0380FFF4
	mov r1, #0x1c
	ldr r2, [r2]
	ldr r2, [r2, #0x31c]
	mla r1, r0, r1, r2
	add r0, r1, #4
	bx lr
	.align 2, 0
_027EC05C: .word 0x0380FFF4
	arm_func_end CAM_GetMacAdrs

	arm_func_start CAM_GetAuthSeed
CAM_GetAuthSeed: ; 0x027EC060
	ldr r2, _027EC07C ; =0x0380FFF4
	mov r1, #0x1c
	ldr r2, [r2]
	ldr r2, [r2, #0x31c]
	mla r1, r0, r1, r2
	ldrh r0, [r1, #0xe]
	bx lr
	.align 2, 0
_027EC07C: .word 0x0380FFF4
	arm_func_end CAM_GetAuthSeed

	arm_func_start CAM_GetLastSeqCtrl
CAM_GetLastSeqCtrl: ; 0x027EC080
	ldr r2, _027EC09C ; =0x0380FFF4
	mov r1, #0x1c
	ldr r2, [r2]
	ldr r2, [r2, #0x31c]
	mla r1, r0, r1, r2
	ldrh r0, [r1, #0x14]
	bx lr
	.align 2, 0
_027EC09C: .word 0x0380FFF4
	arm_func_end CAM_GetLastSeqCtrl

	arm_func_start CAM_GetTxRate
CAM_GetTxRate: ; 0x027EC0A0
	ldr r2, _027EC0C8 ; =0x0380FFF4
	mov r1, #0x1c
	ldr r2, [r2]
	ldr r2, [r2, #0x31c]
	mla r1, r0, r1, r2
	ldrh r0, [r1, #0x10]
	tst r0, #2
	movne r0, #0x14
	moveq r0, #0xa
	bx lr
	.align 2, 0
_027EC0C8: .word 0x0380FFF4
	arm_func_end CAM_GetTxRate

	arm_func_start CAM_GetAID
CAM_GetAID: ; 0x027EC0CC
	ldr r2, _027EC0E8 ; =0x0380FFF4
	mov r1, #0x1c
	ldr r2, [r2]
	ldr r2, [r2, #0x31c]
	mla r1, r0, r1, r2
	ldrh r0, [r1, #2]
	bx lr
	.align 2, 0
_027EC0E8: .word 0x0380FFF4
	arm_func_end CAM_GetAID

	arm_func_start CAM_GetFrameCount
CAM_GetFrameCount: ; 0x027EC0EC
	ldr r2, _027EC108 ; =0x0380FFF4
	mov r1, #0x1c
	ldr r2, [r2]
	ldr r2, [r2, #0x31c]
	mla r1, r0, r1, r2
	ldrh r0, [r1, #0x16]
	bx lr
	.align 2, 0
_027EC108: .word 0x0380FFF4
	arm_func_end CAM_GetFrameCount

	arm_func_start CAM_SetTIMElementBitmap
CAM_SetTIMElementBitmap: ; 0x027EC10C
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	bl CAM_GetStaState
	cmp r0, #0x40
	bne _027EC1B8
	ldr r0, _027EC1C0 ; =0x0380FFF4
	mov r1, #1
	ldr r2, [r0]
	add r0, r2, #0x500
	ldrh r0, [r0, #0x34]
	tst r0, r1, lsl r5
	bne _027EC1B8
	add r0, r2, #0x300
	ldrh r2, [r0, #0xd8]
	ldr r1, _027EC1C4 ; =0x0480425C
	mov r0, #0x1000000
	add r6, r2, r1
	bl OS_DisableIrqMask
	mov r4, r0
	cmp r5, #0
	bne _027EC17C
	add r0, r6, #4
	bl WL_ReadByte
	orr r1, r0, #1
	add r0, r6, #4
	and r1, r1, #0xff
	bl WL_WriteByte
	b _027EC1B0
_027EC17C:
	mov r0, r5
	bl CAM_GetAID
	mov r5, r0
	add r0, r6, #5
	add r6, r0, r5, lsr #3
	mov r0, r6
	bl WL_ReadByte
	and r1, r5, #7
	mov r2, #1
	orr r1, r0, r2, lsl r1
	mov r0, r6
	and r1, r1, #0xff
	bl WL_WriteByte
_027EC1B0:
	mov r0, r4
	bl OS_EnableIrqMask
_027EC1B8:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027EC1C0: .word 0x0380FFF4
_027EC1C4: .word 0x0480425C
	arm_func_end CAM_SetTIMElementBitmap

	arm_func_start CAM_ClrTIMElementBitmap
CAM_ClrTIMElementBitmap: ; 0x027EC1C8
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	bl CAM_GetStaState
	cmp r0, #0x40
	bne _027EC264
	ldr r0, _027EC26C ; =0x0380FFF4
	ldr r2, _027EC270 ; =0x0480425C
	ldr r1, [r0]
	mov r0, #0x1000000
	add r1, r1, #0x300
	ldrh r1, [r1, #0xd8]
	add r6, r1, r2
	bl OS_DisableIrqMask
	mov r4, r0
	cmp r5, #0
	bne _027EC224
	add r0, r6, #4
	bl WL_ReadByte
	and r1, r0, #0xfe
	add r0, r6, #4
	and r1, r1, #0xff
	bl WL_WriteByte
	b _027EC25C
_027EC224:
	mov r0, r5
	bl CAM_GetAID
	mov r5, r0
	add r0, r6, #5
	add r6, r0, r5, lsr #3
	mov r0, r6
	bl WL_ReadByte
	and r1, r5, #7
	mov r2, #1
	mvn r1, r2, lsl r1
	and r1, r1, r0
	mov r0, r6
	and r1, r1, #0xff
	bl WL_WriteByte
_027EC25C:
	mov r0, r4
	bl OS_EnableIrqMask
_027EC264:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027EC26C: .word 0x0380FFF4
_027EC270: .word 0x0480425C
	arm_func_end CAM_ClrTIMElementBitmap

	arm_func_start CAM_TimerTask
CAM_TimerTask: ; 0x027EC274
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr fp, _027EC424 ; =0x0380FFF4
	mov sb, #0
	ldr r2, [fp]
	mov r8, #1
	ldr r1, [r2, #0x31c]
	add r0, r2, #0x500
	ldrh sl, [r0, #0x2c]
	add r0, r2, #0x12c
	add r7, r1, #0x1c
	add r5, r0, #0x400
	add r4, r2, #0x300
	b _027EC410
_027EC2A8:
	ldrh r0, [r7]
	cmp r0, #0
	beq _027EC400
	ldrh r1, [r7, #0x18]
	cmp r1, #0
	ldrne r0, _027EC428 ; =0x0000FFFF
	cmpne r1, r0
	beq _027EC3FC
	sub r0, r1, #1
	strh r0, [r7, #0x18]
	ldrh r0, [r7, #0x18]
	cmp r0, #0
	bne _027EC3FC
	ldrh r0, [r7]
	cmp r0, #0x20
	blo _027EC3E8
	mov r0, r8
	bl CAM_GetStaState
	mov r6, r0
	mov r0, r8, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0x20
	bl CAM_SetStaState
	mov r0, r8
	bl DeleteTxFrames
	ldrh r0, [r4, #0x50]
	cmp r0, #1
	bne _027EC398
	cmp r6, #0x20
	bls _027EC3E8
	ldr r1, [fp]
	mov r0, r8, lsl #0x10
	add r3, r1, #0x500
	ldrh r6, [r3, #0x34]
	mov r2, #1
	orr r2, r6, r2, lsl r8
	strh r2, [r3, #0x34]
	mov r0, r0, lsr #0x10
	mov r1, #0
	bl CAM_SetPowerMgtMode
	ldr r1, [fp]
	add r0, r7, #4
	add r3, r1, #0x500
	mov r1, #1
	ldrh r6, [r3, #0x30]
	mov r2, r1
	orr r2, r6, r2, lsl r8
	strh r2, [r3, #0x30]
	mov r2, #0
	bl MakeDeAuthFrame
	cmp r0, #0
	mov r1, #1
	beq _027EC38C
	strh r1, [r0]
	bl TxManCtrlFrame
	add sb, sb, #1
	b _027EC408
_027EC38C:
	add r0, r7, #4
	bl MLME_IssueDeAuthIndication
	b _027EC3E8
_027EC398:
	ldrh r0, [r4, #0xcc]
	cmp r8, r0
	bne _027EC3E8
	add r0, r7, #4
	mov r1, #1
	mov r2, #0
	bl MakeDeAuthFrame
	cmp r0, #0
	beq _027EC3D0
	mov r1, #1
	strh r1, [r0]
	bl TxManCtrlFrame
	add sb, sb, #1
	b _027EC408
_027EC3D0:
	mov r0, #0x20
	bl WSetStaState
	bl WClearAids
	add r0, r7, #4
	mov r1, #1
	bl MLME_IssueDeAuthIndication
_027EC3E8:
	mov r0, #0
	strh r0, [r7]
	ldrh r0, [r5]
	sub r0, r0, #1
	strh r0, [r5]
_027EC3FC:
	add sb, sb, #1
_027EC400:
	cmp sb, sl
	bhs _027EC41C
_027EC408:
	add r8, r8, #1
	add r7, r7, #0x1c
_027EC410:
	ldrh r0, [r4, #0x22]
	cmp r8, r0
	blo _027EC2A8
_027EC41C:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027EC424: .word 0x0380FFF4
_027EC428: .word 0x0000FFFF
	arm_func_end CAM_TimerTask

	arm_func_start CAM_Delete
CAM_Delete: ; 0x027EC42C
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl DeleteTxFrames
	ldr r2, _027EC470 ; =0x0380FFF4
	mov r0, #0x1c
	ldr r1, [r2]
	mul r0, r4, r0
	ldr r1, [r1, #0x31c]
	mov r3, #0
	strh r3, [r1, r0]
	ldr r0, [r2]
	add r0, r0, #0x500
	ldrh r1, [r0, #0x2c]
	sub r1, r1, #1
	strh r1, [r0, #0x2c]
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EC470: .word 0x0380FFF4
	arm_func_end CAM_Delete

	arm_func_start InitializeCAM
InitializeCAM: ; 0x027EC474
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _027EC504 ; =0x0380FFF4
	mov r2, #0x1c
	ldr r3, [r0]
	mov r0, #0
	add r1, r3, #0x300
	ldrh r5, [r1, #0x22]
	ldr r4, [r3, #0x31c]
	mul r2, r5, r2
	mov r1, r4
	bl MIi_CpuClear16
	ldr r1, _027EC504 ; =0x0380FFF4
	mov r0, #0
	ldr r1, [r1]
	mov r2, #0x10
	add r1, r1, #0x12c
	add r1, r1, #0x400
	bl MIi_CpuClear16
	ldr r2, _027EC508 ; =0x0000FFFF
	mov r3, #1
	strh r2, [r4, #0x1a]
	mov r0, #0x1c
	b _027EC4DC
_027EC4D0:
	mla r1, r3, r0, r4
	strh r2, [r1, #0x1a]
	add r3, r3, #1
_027EC4DC:
	cmp r3, r5
	blo _027EC4D0
	ldr r1, _027EC50C ; =_027F74A4
	mov r0, #0
	bl CAM_InitElement
	mov r0, #0
	mov r1, #0x40
	bl CAM_SetStaState
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027EC504: .word 0x0380FFF4
_027EC508: .word 0x0000FFFF
_027EC50C: .word _027F74A4
	arm_func_end InitializeCAM

	arm_func_start InitCAM
InitCAM: ; 0x027EC510
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r0, _027EC590 ; =0x0380FFF4
	mov r6, #1
	ldr r2, [r0]
	mov sl, #0
	add r1, r2, #0x300
	add r0, r2, #0x12c
	ldr r4, [r2, #0x31c]
	ldrh r7, [r1, #0x22]
	add r5, r0, #0x400
	mov sb, #0x1a
	mov r8, #0x1c
	b _027EC558
_027EC544:
	mla r1, r6, r8, r4
	mov r0, sl
	mov r2, sb
	bl MIi_CpuClear16
	add r6, r6, #1
_027EC558:
	cmp r6, r7
	blo _027EC544
	mov r2, #1
	strh r2, [r5]
	mov r1, #0
	strh r1, [r5, #2]
	ldr r0, _027EC594 ; =0x0000FFFE
	strh r2, [r5, #4]
	strh r0, [r5, #6]
	strh r1, [r5, #0xc]
	strh r1, [r5, #8]
	strh r2, [r5, #0xe]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_027EC590: .word 0x0380FFF4
_027EC594: .word 0x0000FFFE
	arm_func_end InitCAM

	arm_func_start CAM_InitElement
CAM_InitElement: ; 0x027EC598
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r2, _027EC674 ; =0x0380FFF4
	mov r7, r0
	ldr r4, [r2]
	mov r0, #0x1c
	mul r2, r7, r0
	ldr r3, [r4, #0x31c]
	mov r6, r1
	ldrh r0, [r3, r2]
	add r5, r3, r2
	cmp r0, #0
	addeq r0, r4, #0x500
	ldreqh r1, [r0, #0x2c]
	mov r2, #0x1a
	addeq r1, r1, #1
	streqh r1, [r0, #0x2c]
	mov r1, r5
	mov r0, #0
	bl MIi_CpuClear16
	ldr r0, _027EC674 ; =0x0380FFF4
	mov r4, #1
	ldr r1, [r0]
	mov r0, r7, lsl #0x10
	add r2, r1, #0x500
	ldrh r3, [r2, #0x34]
	mvn r1, r4, lsl r7
	and r3, r3, r1
	mov r0, r0, lsr #0x10
	mov r1, #0
	strh r3, [r2, #0x34]
	bl CAM_SetPowerMgtMode
	ldr r0, _027EC674 ; =0x0380FFF4
	mov r1, r6
	ldr r2, [r0]
	add r0, r5, #4
	add r2, r2, #0x500
	ldrh r3, [r2, #0x30]
	orr r3, r3, r4, lsl r7
	strh r3, [r2, #0x30]
	bl sub_027EA0E0
	ldr r2, _027EC678 ; =0x0000FFFF
	mov r0, r7, lsl #0x10
	ldr r1, _027EC674 ; =0x0380FFF4
	strh r2, [r5, #0x14]
	ldr r1, [r1]
	mov r0, r0, lsr #0x10
	add r1, r1, #0x300
	ldrh r2, [r1, #0xa6]
	mov r1, #0x20
	strh r2, [r5, #0x10]
	ldrh r2, [r5, #0x1a]
	strh r2, [r5, #0x18]
	bl CAM_SetStaState
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027EC674: .word 0x0380FFF4
_027EC678: .word 0x0000FFFF
	arm_func_end CAM_InitElement
