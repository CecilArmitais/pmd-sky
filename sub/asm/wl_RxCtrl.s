	.include "asm/macros.inc"
	.include "asm/include/wl_RxCtrl.inc"

	.text

	arm_func_start RxDataFrameTask
RxDataFrameTask: ; 0x027F2174
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r1, _027F2440 ; =0x0380FFF4
	mvn r0, #0
	ldr r4, [r1]
	add r7, r4, #0x17c
	ldr r5, [r7, #0x48]
	add r6, r4, #0x344
	cmp r5, r0
	beq _027F2438
	ldrh r0, [r6, #8]
	cmp r0, #0x40
	beq _027F21B4
	mov r1, r5
	add r0, r7, #0x48
	bl ReleaseHeapBuf
	b _027F2438
_027F21B4:
	ldrh r0, [r5, #0x24]
	mov r0, r0, lsl #0x17
	movs r0, r0, lsr #0x1f
	beq _027F21CC
	ldrh r0, [r5, #0x34]
	b _027F21D0
_027F21CC:
	ldrh r0, [r5, #0x28]
_027F21D0:
	tst r0, #1
	ldrne r0, [r4, #0x568]
	mov sb, #1
	addne r0, r0, #1
	strne r0, [r4, #0x568]
	ldreq r0, [r4, #0x564]
	addeq r0, r0, #1
	streq r0, [r4, #0x564]
	ldrh r0, [r5, #0x18]
	ldr r2, [r4, #0x560]
	and r1, r0, #0xf0
	mov r0, r1, asr #3
	add r0, r1, r0, lsr #28
	mov r0, r0, asr #4
	sub r0, r0, #1
	add r0, r2, r0
	str r0, [r4, #0x560]
	ldrh r2, [r6, #0xc]
	cmp r2, #1
	beq _027F2230
	cmp r2, #2
	cmpne r2, #3
	beq _027F230C
	b _027F23AC
_027F2230:
	ldrh r0, [r5, #0x24]
	tst r0, #1
	bne _027F23AC
	add r0, r5, #0x2e
	bl CAM_Search
	mov r8, r0
	cmp r8, #0xff
	beq _027F225C
	bl CAM_GetStaState
	cmp r0, #0x40
	beq _027F22C0
_027F225C:
	mov r0, r8
	bl CAM_GetStaState
	cmp r0, #0x30
	add r0, r5, #0x2e
	bne _027F2290
	mov r1, #0xa0
	bl IsExistManFrame
	cmp r0, #0
	bne _027F23AC
	add r0, r5, #0x2e
	mov r1, #7
	bl MakeDisAssFrame
	b _027F22B0
_027F2290:
	mov r1, #0xc0
	bl IsExistManFrame
	cmp r0, #0
	bne _027F23AC
	add r0, r5, #0x2e
	mov r1, #7
	mov r2, #1
	bl MakeDeAuthFrame
_027F22B0:
	cmp r0, #0
	beq _027F23AC
	bl TxManCtrlFrame
	b _027F23AC
_027F22C0:
	ldrh r1, [r5, #0x24]
	mov r0, r8, lsl #0x10
	mov r1, r1, lsl #0x13
	mov r0, r0, lsr #0x10
	mov r1, r1, lsr #0x1f
	bl CAM_SetPowerMgtMode
	mov r0, r8
	bl CAM_GetLastSeqCtrl
	ldrh r1, [r5, #0x3a]
	cmp r1, r0
	ldreq r0, [r4, #0x578]
	addeq r0, r0, #1
	streq r0, [r4, #0x578]
	beq _027F23AC
	add r0, r5, #0x28
	add r1, r5, #0x34
	bl WSetMacAdrs1
	mov sb, #0
	b _027F23AC
_027F230C:
	ldrh r1, [r5, #0x24]
	tst r1, #1
	bne _027F23AC
	ldrh r0, [r6, #0xe]
	cmp r0, #0
	beq _027F2378
	tst r1, #0x2000
	bne _027F2378
	ldrh r0, [r5, #0x28]
	tst r0, #1
	ldrneh r0, [r6, #0x8e]
	bicne r0, r0, #1
	strneh r0, [r6, #0x8e]
	bne _027F2354
	cmp r2, #3
	ldrneh r0, [r6, #0x8e]
	bicne r0, r0, #2
	strneh r0, [r6, #0x8e]
_027F2354:
	ldrh r0, [r6, #0x8e]
	cmp r0, #0
	ldreqh r0, [r7, #0x20]
	cmpeq r0, #0
	ldreqh r0, [r7, #0x2c]
	cmpeq r0, #0
	bne _027F2378
	mov r0, #1
	bl WSetPowerState
_027F2378:
	ldrh r8, [r6, #0x88]
	mov r0, r8
	bl CAM_GetLastSeqCtrl
	ldrh r1, [r5, #0x3a]
	cmp r1, r0
	ldreq r0, [r4, #0x578]
	addeq r0, r0, #1
	streq r0, [r4, #0x578]
	beq _027F23AC
	add r0, r5, #0x2e
	add r1, r5, #0x34
	bl WSetMacAdrs1
	mov sb, #0
_027F23AC:
	cmp sb, #0
	bne _027F2414
	mov r0, r8, lsl #0x10
	mov r0, r0, lsr #0x10
	strh r0, [r5, #0x12]
	ldrh r1, [r5, #0x22]
	and r1, r1, #0xff
	bl CAM_SetRSSI
	ldrh r1, [r5, #0x3a]
	mov r0, r8
	bl CAM_SetLastSeqCtrl
	mov r0, r8
	bl CAM_UpdateLifeTime
	ldrh r1, [r5, #0x20]
	mov r0, #0x180
	sub r1, r1, #0x18
	strh r1, [r5, #0x16]
	strh r0, [r5, #0xc]
	ldrh r0, [r5, #0x16]
	mov r1, r5
	add r0, r0, #0x2d
	mov r2, r0, lsr #1
	add r0, r7, #0x48
	strh r2, [r5, #0xe]
	bl SendMessageToWmDirect
	b _027F2420
_027F2414:
	mov r1, r5
	add r0, r7, #0x48
	bl ReleaseHeapBuf
_027F2420:
	ldrh r0, [r7, #0x50]
	cmp r0, #0
	beq _027F2438
	mov r0, #2
	mov r1, #6
	bl AddTask
_027F2438:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_027F2440: .word 0x0380FFF4
	arm_func_end RxDataFrameTask

	arm_func_start RxMpFrame
RxMpFrame: ; 0x027F2444
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _027F25B0 ; =0x0380FFF4
	mov r6, r0
	ldr r0, [r1]
	add r4, r0, #0x344
	ldrh r1, [r4, #8]
	add r0, r0, #0xdc
	cmp r1, #0x40
	add r5, r0, #0x400
	movne r0, #1
	bne _027F25A8
	add r0, r6, #0x1e
	add r1, r4, #0x64
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F2498
	add r0, r6, #0x24
	add r1, r4, #0x82
	bl MatchMacAdrs
	cmp r0, #0
	bne _027F24A0
_027F2498:
	mov r0, #1
	b _027F25A8
_027F24A0:
	ldrh r0, [r4, #0x6a]
	mov r1, #1
	mov r0, r1, lsl r0
	ldrh r1, [r6, #0x2e]
	mov r0, r0, lsl #0x10
	tst r1, r0, lsr #16
	moveq r0, #0
	movne r0, #0x2000
	strh r0, [r5, #6]
	ldr r0, _027F25B4 ; =0x04808098
	ldrh r0, [r0]
	tst r0, #0x8000
	beq _027F24F8
	mov r0, r0, lsl #0x11
	mov r0, r0, lsr #0x10
	add r0, r0, #0x4800000
	add r0, r0, #0x4000
	ldrh r0, [r0, #4]
	cmp r0, #0
	ldrneh r0, [r5, #6]
	orrne r0, r0, #0x4000
	strneh r0, [r5, #6]
_027F24F8:
	ldrh r0, [r4, #0x88]
	bl CAM_UpdateLifeTime
	ldrh r1, [r6, #0x10]
	ldr r0, _027F25B8 ; =0x00000182
	sub r1, r1, #0x1c
	strh r1, [r6, #6]
	sub r1, r6, #0x10
	strh r0, [r1, #0xc]
	ldrh r2, [r6, #6]
	mov r0, #0
	add r2, r2, #0x31
	mov r2, r2, lsr #1
	strh r2, [r1, #0xe]
	ldrh r2, [r1, #0x3e]
	b _027F2544
_027F2534:
	tst r2, #1
	mov r2, r2, lsl #0xf
	addne r0, r0, #1
	mov r2, r2, lsr #0x10
_027F2544:
	cmp r2, #0
	bne _027F2534
	ldr r2, _027F25BC ; =0x04808094
	ldrh r3, [r5, #6]
	ldrh r4, [r2]
	ldrh r2, [r2, #4]
	ldrh r5, [r1, #0x18]
	and r2, r2, #0x8000
	and r4, r4, #0x8000
	orr r2, r3, r2, asr #4
	orr r2, r2, r4, asr #3
	orr r2, r5, r2
	strh r2, [r1, #0x18]
	ldrh r2, [r1, #0x3c]
	ldrh r3, [r1, #0x1c]
	add r2, r2, #0xa
	mul r2, r0, r2
	add r0, r2, #0xfc
	add r2, r3, r0, lsr #4
	ldr r0, _027F25B0 ; =0x0380FFF4
	strh r2, [r1, #0x1a]
	ldr r0, [r0]
	add r0, r0, #0x188
	bl SendMessageToWmDirect
	mov r0, #0
_027F25A8:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027F25B0: .word 0x0380FFF4
_027F25B4: .word 0x04808098
_027F25B8: .word 0x00000182
_027F25BC: .word 0x04808094
	arm_func_end RxMpFrame

	arm_func_start RxKeyDataFrame
RxKeyDataFrame: ; 0x027F25C0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _027F2768 ; =0x0380FFF4
	mov r7, r0
	ldr r1, [r1]
	add r0, r1, #0x2c
	add r5, r0, #0x400
	ldrh r0, [r5, #0x3c]
	ldr r4, [r5, #0x90]
	cmp r0, #0
	beq _027F2760
	add r0, r7, #0x18
	add r1, r1, #0x3a8
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F2760
	ldrh r1, [r7, #0x10]
	ldrh r0, [r4, #0x16]
	sub r1, r1, #0x18
	sub r0, r0, #8
	cmp r1, r0
	bgt _027F2760
	add r0, r7, #0x1e
	bl CAM_Search
	mov r6, r0
	cmp r6, #0xff
	beq _027F263C
	cmp r6, #0
	beq _027F2678
	bl CAM_GetStaState
	cmp r0, #0x40
	beq _027F2678
_027F263C:
	add r0, r7, #0x1e
	mov r1, #0xc0
	bl IsExistManFrame
	cmp r0, #0
	bne _027F2760
	add r0, r7, #0x1e
	mov r1, #7
	mov r2, #0
	bl MakeDeAuthFrame
	cmp r0, #0
	beq _027F2760
	mov r1, #2
	strh r1, [r0]
	bl TxManCtrlFrame
	b _027F2760
_027F2678:
	cmp r6, #0
	beq _027F2760
	ldrh r1, [r7, #0x14]
	mov r0, r6, lsl #0x10
	mov r1, r1, lsl #0x13
	mov r0, r0, lsr #0x10
	mov r1, r1, lsr #0x1f
	bl CAM_SetPowerMgtMode
	mov r0, r6
	bl CAM_UpdateLifeTime
	mov r0, r6
	bl CAM_GetAID
	mov r1, #1
	mov r0, r1, lsl r0
	mov r0, r0, lsl #0x10
	ldrh r1, [r5, #0x9a]
	mov r2, r0, lsr #0x10
	tst r2, r1
	bne _027F2760
	ldrh r0, [r5, #0x98]
	tst r2, r0
	beq _027F2760
	orr r0, r1, r2
	strh r0, [r5, #0x9a]
	ldrh r1, [r4, #0x10]
	mvn r0, r2
	and r1, r1, r0
	mov r0, r2, lsl #0xf
	strh r1, [r4, #0x10]
	add r6, r4, #0x1a
	mov r1, r0, lsr #0x10
	b _027F2710
_027F26F8:
	ldrh r0, [r5, #0x98]
	tst r1, r0
	ldrneh r0, [r4, #0x16]
	addne r6, r6, r0
	mov r0, r1, lsl #0xf
	mov r1, r0, lsr #0x10
_027F2710:
	cmp r1, #1
	bne _027F26F8
	ldrh r1, [r7, #0x10]
	add r0, r6, #3
	sub r1, r1, #0x18
	strh r1, [r6]
	ldrh r1, [r7, #0x12]
	and r1, r1, #0xff
	bl WL_WriteByte
	ldrh r1, [r7, #0xe]
	add r0, r6, #2
	and r1, r1, #0xff
	bl WL_WriteByte
	ldrh r2, [r6]
	cmp r2, #0
	beq _027F2760
	add r0, r7, #0x2c
	add r1, r6, #8
	add r2, r2, #1
	bl MIi_CpuCopy16
_027F2760:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027F2768: .word 0x0380FFF4
	arm_func_end RxKeyDataFrame

	arm_func_start RxMpAckFrame
RxMpAckFrame: ; 0x027F276C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _027F2834 ; =0x0380FFF4
	mov r4, r0
	ldr r1, [r1]
	add r0, r1, #0x300
	ldrh r0, [r0, #0x4c]
	add r5, r1, #0x344
	cmp r0, #0x40
	movne r0, #1
	bne _027F282C
	add r0, r4, #0x1e
	add r1, r5, #0x64
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F27BC
	add r0, r4, #0x24
	add r1, r5, #0x82
	bl MatchMacAdrs
	cmp r0, #0
	bne _027F27C4
_027F27BC:
	mov r0, #1
	b _027F282C
_027F27C4:
	ldrh r1, [r4, #0x10]
	ldr r0, _027F2838 ; =0x00000185
	sub r1, r1, #0x1c
	strh r1, [r4, #6]
	sub r1, r4, #0x10
	strh r0, [r1, #0xc]
	mov r0, #0x18
	strh r0, [r1, #0xe]
	ldr r4, _027F2834 ; =0x0380FFF4
	ldr r2, _027F283C ; =0x04808094
	ldr r0, [r4]
	ldrh ip, [r2]
	add r0, r0, #0x400
	ldrh r2, [r2, #4]
	ldrh r3, [r0, #0xe2]
	and r0, r2, #0x8000
	ldrh lr, [r1, #0x18]
	and r2, ip, #0x8000
	orr r0, r3, r0, asr #4
	orr r0, r0, r2, asr #3
	orr r0, lr, r0
	strh r0, [r1, #0x18]
	ldr r0, [r4]
	add r0, r0, #0x188
	bl SendMessageToWmDirect
	mov r0, #0
_027F282C:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F2834: .word 0x0380FFF4
_027F2838: .word 0x00000185
_027F283C: .word 0x04808094
	arm_func_end RxMpAckFrame

	arm_func_start RxBeaconFrame
RxBeaconFrame: ; 0x027F2840
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x44
	ldr r1, _027F2E68 ; =0x0380FFF4
	mov sl, r0
	ldr r3, [r1]
	add r0, sl, #0x1e
	ldr r2, [r3, #0x570]
	add r1, r3, #4
	add r2, r2, #1
	str r2, [r3, #0x570]
	add r4, r3, #0x344
	add r5, r1, #0x400
	add r6, r3, #0x31c
	add r7, r3, #0x17c
	bl CAM_SearchAdd
	mov r8, r0
	mov r0, r8, lsl #0x10
	mov r0, r0, lsr #0x10
	strh r0, [sl, #2]
	cmp r8, #0xff
	beq _027F2E5C
	ldrh r1, [sl, #0x12]
	bl CAM_SetRSSI
	ldrh sb, [sl, #6]
	cmp sb, #0xc
	bls _027F2E5C
	add r1, sp, #0x18
	mov r0, #0
	mov r2, #0x2c
	bl MIi_CpuClear32
	add r2, sl, #0x38
	sub r1, sb, #0xc
	mov r0, #2
	str r2, [sp, #0x18]
	strh r1, [sp, #0x20]
	strh r0, [sp, #0x22]
	ldrh r0, [r4, #0x1e]
	cmp r0, #0
	ldreqh r0, [sp, #0x22]
	orreq r0, r0, #1
	streqh r0, [sp, #0x22]
	mov r0, #0x38
	strh r0, [sp, #0x24]
	ldrh r1, [sl, #8]
	add r0, sp, #0x18
	strh r1, [sp, #0x1c]
	ldrh r1, [sl, #0x36]
	strh r1, [sp, #0x1e]
	bl ElementChecker
	ldr sb, [sp, #0x38]
	cmp sb, #0
	beq _027F293C
	ldrh r0, [sl, #0x16]
	tst r0, #0x8000
	beq _027F293C
	add r0, sb, #6
	bl WL_ReadByte
	mov fp, r0
	add r0, sb, #7
	bl WL_ReadByte
	ldr r1, _027F2E6C ; =0x0480810C
	add r0, fp, r0, lsl #8
	strh r0, [r1]
_027F293C:
	ldrh r1, [r5]
	cmp r1, #0x13
	ldreq r0, [r5, #0x18]
	ldreqh r0, [r0, #0x38]
	cmpeq r0, #1
	bne _027F2974
	ldrh r0, [sp, #0x22]
	and r0, r0, #9
	cmp r0, #9
	bne _027F2E44
	add r1, sp, #0x18
	mov r0, sl
	bl RxProbeResFrame
	b _027F2E44
_027F2974:
	ldrh r0, [sp, #0x22]
	tst r0, #8
	beq _027F2E44
	cmp r1, #0x21
	bne _027F2AFC
	bl ClearTimeOut
	ldrh r0, [sp, #0x22]
	and r0, r0, #0x30
	cmp r0, #0x30
	movne r0, #0xc
	strneh r0, [r5, #4]
	movne r0, #0xa
	strneh r0, [r5, #6]
	bne _027F2AD8
	ldrh r0, [sl, #0x34]
	cmp r0, #0x3e8
	movhi r0, #0xc
	strhih r0, [r5, #4]
	movhi r0, #1
	strhih r0, [r5, #6]
	bhi _027F2AD8
	mov r1, #0
	strh r1, [r5, #4]
	ldrh r0, [sp, #0x24]
	tst r0, #2
	beq _027F29F0
	ldrh r0, [sp, #0x22]
	tst r0, #2
	bne _027F29F0
	ldrh r0, [sp, #0x2a]
	bl WSetChannel
_027F29F0:
	ldrh r1, [sp, #0x2e]
	mov r0, r8
	bl CAM_SetSupRate
	ldrh r0, [r4, #0xc]
	cmp r0, #2
	bne _027F2A80
	ldr sb, [sp, #0x40]
	cmp sb, #0
	beq _027F2A68
	add r0, sb, #6
	bl WL_ReadByte
	mov fp, r0
	add r0, sb, #7
	bl WL_ReadByte
	add r0, fp, r0, lsl #8
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #1
	bl WSetActiveZoneTime
	ldr r0, [sp, #0x40]
	add r0, r0, #8
	bl WL_ReadByte
	ldr r1, [sp, #0x40]
	mov sb, r0
	add r0, r1, #9
	bl WL_ReadByte
	add r1, sb, r0, lsl #8
	ldr r0, _027F2E70 ; =0x0380FFF0
	strh r1, [r0]
	b _027F2A80
_027F2A68:
	ldr r0, _027F2E74 ; =0x0000FFFF
	mov r1, #1
	bl WSetActiveZoneTime
	ldr r0, _027F2E70 ; =0x0380FFF0
	mov r1, #0
	strh r1, [r0]
_027F2A80:
	ldr r0, [sp, #0x3c]
	add r0, r0, #3
	bl WL_ReadByte
	bl WSetDTIMPeriod
	ldr r0, [sp, #0x3c]
	add r0, r0, #2
	bl WL_ReadByte
	strh r0, [r4, #0x76]
	ldrh r0, [sl, #0x34]
	bl WSetBeaconPeriod
	mov r0, #1
	strh r0, [r4, #0x12]
	strh r0, [r4, #0x1a]
	ldrh r0, [r4, #0xc]
	cmp r0, #2
	ldreq r0, _027F2E78 ; =0x04808048
	moveq r1, #3
	streqh r1, [r0]
	ldr r1, _027F2E7C ; =0x04808038
	ldrh r0, [r1]
	orr r0, r0, #1
	strh r0, [r1]
_027F2AD8:
	ldr r0, [r5, #0x1c]
	add r1, sl, #0x1e
	add r0, r0, #8
	bl WSetMacAdrs1
	mov r2, #0x25
	mov r0, #2
	mov r1, #1
	strh r2, [r5]
	bl AddTask
_027F2AFC:
	ldrh r0, [r4, #0xc]
	cmp r0, #2
	beq _027F2B14
	cmp r0, #3
	beq _027F2BCC
	b _027F2E2C
_027F2B14:
	ldr sb, [sp, #0x40]
	cmp sb, #0
	beq _027F2BCC
	add r0, sb, #6
	bl WL_ReadByte
	mov r5, r0
	add r0, sb, #7
	bl WL_ReadByte
	add r0, r5, r0, lsl #8
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0
	bl WSetActiveZoneTime
	ldr r0, [sp, #0x40]
	add r0, r0, #8
	bl WL_ReadByte
	ldr r1, [sp, #0x40]
	mov r5, r0
	add r0, r1, #9
	bl WL_ReadByte
	ldr r1, _027F2E70 ; =0x0380FFF0
	add r0, r5, r0, lsl #8
	strh r0, [r1]
	ldr r0, [sp, #0x40]
	add r0, r0, #1
	bl WL_ReadByte
	sub r0, r0, #8
	strh r0, [r4, #0xa0]
	ldrh r2, [r4, #0xa0]
	cmp r2, #0
	beq _027F2BCC
	ldr r0, [sp, #0x40]
	ldr r1, [r4, #0x9c]
	tst r0, #1
	beq _027F2BB8
	add r0, r0, #9
	add r2, r2, #2
	bl MIi_CpuCopy16
	mov r0, #1
	strh r0, [r4, #0xa2]
	b _027F2BCC
_027F2BB8:
	add r0, r0, #0xa
	add r2, r2, #1
	bl MIi_CpuCopy16
	mov r0, #0
	strh r0, [r4, #0xa2]
_027F2BCC:
	mov r1, #0
	mov r0, r8
	strh r1, [r4, #0x80]
	bl CAM_UpdateLifeTime
	add r1, sl, #0x2c
	add r0, sp, #0x10
	ldmia r1, {r2, r3}
	stmia r0, {r2, r3}
	ldrh r0, [r4, #0x6e]
	mov r5, #0
	mov r8, r0, lsl #0xa
	ldr r0, [sp, #0x10]
	ldr r1, [sp, #0x14]
	mov r2, r8
	mov r3, r5
	bl sub_03806B80
	adds fp, r0, #1
	umull r3, r0, fp, r8
	adc sb, r1, #0
	mla r0, fp, r5, r0
	mla r0, sb, r8, r0
	add r2, sp, #0x10
	str r0, [sp, #0x14]
	ldr r1, _027F2E80 ; =0x048080F6
	ldrh r0, [r2, #6]
	str r3, [sp, #0x10]
	strh r0, [r1]
	ldrh r0, [r2, #4]
	strh r0, [r1, #-2]
	ldrh r0, [r2, #2]
	strh r0, [r1, #-4]
	ldrh r0, [r2]
	orr r0, r0, #1
	strh r0, [r1, #-6]
	ldrh r0, [r4, #0xc]
	cmp r0, #2
	bne _027F2D34
	ldrh r0, [r4, #0x1a]
	cmp r0, #0
	beq _027F2D34
	ldr r1, [sp, #0x10]
	ldr r0, [sp, #0x14]
	subs r1, r1, r8
	sbc r0, r0, r5
	str r1, [sp, #0x10]
	str r0, [sp, #0x14]
	bl OS_DisableInterrupts
	ldr r1, _027F2E84 ; =0x048080F8
	ldrh ip, [r1]
	ldrh fp, [r1, #2]
	ldrh sb, [r1, #4]
	ldrh r8, [r1, #6]
	ldrh r5, [r1]
	ldrh r3, [r1, #2]
	ldrh r2, [r1, #4]
	ldrh r1, [r1, #6]
	strh ip, [sp, #8]
	strh r5, [sp]
	strh fp, [sp, #0xa]
	strh sb, [sp, #0xc]
	strh r8, [sp, #0xe]
	strh r3, [sp, #2]
	strh r2, [sp, #4]
	strh r1, [sp, #6]
	bl OS_RestoreInterrupts
	ldrh r1, [sp, #8]
	ldrh r0, [sp]
	cmp r1, r0
	bhs _027F2CF8
	ldr r2, [sp, #8]
	ldr r0, [sp, #0x10]
	ldr r1, [sp, #0xc]
	subs r2, r2, r0
	ldr r0, [sp, #0x14]
	b _027F2D0C
_027F2CF8:
	ldr r2, [sp]
	ldr r0, [sp, #0x10]
	ldr r1, [sp, #4]
	subs r2, r2, r0
	ldr r0, [sp, #0x14]
_027F2D0C:
	sbc r0, r1, r0
	mov r2, r2, lsr #0xa
	orr r2, r2, r0, lsl #22
	ldrh r1, [r6, #0x20]
	ldr r0, _027F2E88 ; =0x04808134
	cmp r2, r1
	sublo r1, r1, r2
	strloh r1, [r0]
	movhs r1, #0
	strhsh r1, [r0]
_027F2D34:
	ldrh r0, [r4, #8]
	cmp r0, #0x40
	bne _027F2E2C
	ldr r1, [sp, #0x3c]
	cmp r1, #0
	beq _027F2E2C
	ldrh r0, [r4, #0xe]
	cmp r0, #1
	bne _027F2E2C
	add r0, r1, #2
	bl WL_ReadByte
	ldrh r1, [r4, #0x76]
	cmp r1, r0
	strneh r0, [r4, #0x76]
	mov r1, #0
	strh r1, [r4, #0x8e]
	cmp r0, #0
	bne _027F2D98
	ldr r0, [sp, #0x3c]
	add r0, r0, #4
	bl WL_ReadByte
	tst r0, #1
	ldrneh r0, [r4, #0x8e]
	orrne r0, r0, #1
	strneh r0, [r4, #0x8e]
_027F2D98:
	ldr r0, [sp, #0x3c]
	add r0, r0, #4
	bl WL_ReadByte
	ldr r1, [sp, #0x3c]
	and r8, r0, #0xfe
	add r0, r1, #1
	mov r5, r8, lsl #3
	bl WL_ReadByte
	ldrh r1, [r4, #0x6a]
	add r0, r8, r0
	cmp r1, r8, lsl #3
	sub r0, r0, #3
	blo _027F2E08
	cmp r1, r0, lsl #3
	bhi _027F2E08
	ldr r0, [sp, #0x3c]
	sub r5, r1, r5
	add r0, r0, #5
	add r0, r0, r5, lsr #3
	bl WL_ReadByte
	and r1, r5, #7
	mov r2, #1
	tst r0, r2, lsl r1
	beq _027F2E08
	ldrh r0, [r4, #0x8e]
	orr r0, r0, #2
	strh r0, [r4, #0x8e]
	bl TxPsPollFrame
_027F2E08:
	ldrh r0, [r7, #0x20]
	cmp r0, #0
	ldreqh r0, [r7, #0x2c]
	cmpeq r0, #0
	ldreqh r0, [r4, #0x8e]
	cmpeq r0, #0
	bne _027F2E2C
	mov r0, #1
	bl WSetPowerState
_027F2E2C:
	ldrh r0, [r6, #0x1e]
	mov r0, r0, lsl #0x19
	movs r0, r0, lsr #0x1f
	beq _027F2E44
	mov r0, sl
	bl MLME_IssueBeaconRecvIndication
_027F2E44:
	ldr r2, [sp, #0x34]
	cmp r2, #0
	beq _027F2E5C
	ldrh r0, [sp, #0x2a]
	mov r1, sl
	bl UpdateApList
_027F2E5C:
	add sp, sp, #0x44
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027F2E68: .word 0x0380FFF4
_027F2E6C: .word 0x0480810C
_027F2E70: .word 0x0380FFF0
_027F2E74: .word 0x0000FFFF
_027F2E78: .word 0x04808048
_027F2E7C: .word 0x04808038
_027F2E80: .word 0x048080F6
_027F2E84: .word 0x048080F8
_027F2E88: .word 0x04808134
	arm_func_end RxBeaconFrame

	arm_func_start RxDisAssFrame
RxDisAssFrame: ; 0x027F2E8C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _027F2F68 ; =0x0380FFF4
	mov r4, r0
	ldr r0, [r1]
	ldrh r5, [r4, #2]
	add r1, r0, #0x344
	ldrh r0, [r1, #0xc]
	cmp r0, #1
	beq _027F2EC0
	cmp r0, #2
	cmpne r0, #3
	beq _027F2F28
	b _027F2F60
_027F2EC0:
	mov r0, r5
	bl CAM_GetStaState
	cmp r0, #0x40
	bne _027F2EF8
	mov r0, r5, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0x30
	bl CAM_SetStaState
	ldrh r1, [r4, #0x2c]
	add r0, r4, #0x1e
	bl MLME_IssueDisAssIndication
	mov r0, r5
	bl DeleteTxFrames
	b _027F2F60
_027F2EF8:
	cmp r0, #0x30
	add r0, r4, #0x1e
	mov r1, #7
	bne _027F2F10
	bl MakeDisAssFrame
	b _027F2F18
_027F2F10:
	mov r2, #1
	bl MakeDeAuthFrame
_027F2F18:
	cmp r0, #0
	beq _027F2F60
	bl TxManCtrlFrame
	b _027F2F60
_027F2F28:
	ldrh r0, [r1, #8]
	cmp r0, #0x40
	bne _027F2F60
	add r0, r4, #0x1e
	add r1, r1, #0x82
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F2F60
	mov r0, #0x30
	bl WSetStaState
	bl WClearAids
	ldrh r1, [r4, #0x2c]
	add r0, r4, #0x1e
	bl MLME_IssueDisAssIndication
_027F2F60:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F2F68: .word 0x0380FFF4
	arm_func_end RxDisAssFrame

	arm_func_start RxAssReqFrame
RxAssReqFrame: ; 0x027F2F6C
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x2c
	ldr r1, _027F3134 ; =0x0380FFF4
	mov r7, r0
	ldr r0, [r1]
	ldrh r5, [r7, #6]
	add r4, r0, #0x31c
	cmp r5, #4
	bls _027F3128
	add r0, r0, #0x300
	ldrh r0, [r0, #0x50]
	cmp r0, #1
	bne _027F3128
	add r0, r7, #0x1e
	mov r1, #0x10
	bl IsExistManFrame
	cmp r0, #0
	bne _027F3128
	ldrh r6, [r7, #2]
	cmp r6, #0
	beq _027F2FD0
	mov r0, r6
	bl CAM_GetStaState
	cmp r0, #0x30
	bhs _027F3004
_027F2FD0:
	add r0, r7, #0x1e
	mov r1, #0xc0
	bl IsExistManFrame
	cmp r0, #0
	bne _027F3128
	add r0, r7, #0x1e
	mov r1, #6
	mov r2, #1
	bl MakeDeAuthFrame
	cmp r0, #0
	beq _027F3128
	bl TxManCtrlFrame
	b _027F3128
_027F3004:
	mov r0, r6
	bl CAM_GetStaState
	cmp r0, #0x40
	mov r0, r6
	bne _027F3030
	mov r1, #0x30
	bl CAM_SetStaState
	add r0, r7, #0x1e
	mov r1, #1
	bl MLME_IssueDisAssIndication
	b _027F303C
_027F3030:
	bl CAM_GetAID
	cmp r0, #0
	bne _027F3128
_027F303C:
	add r1, sp, #0
	mov r0, #0
	mov r2, #0x2c
	bl MIi_CpuClear32
	add r2, r7, #0x30
	sub r1, r5, #4
	str r2, [sp]
	strh r1, [sp, #8]
	add r0, sp, #0
	bl ElementChecker
	ldrh r1, [r7, #0x2c]
	ldr r0, _027F3138 ; =0x0000FFC2
	tst r1, r0
	bne _027F30D4
	mov r0, r1, lsl #0x1f
	movs r0, r0, lsr #0x1f
	beq _027F30D4
	ldrh r2, [r4, #0x18]
	cmp r2, #0
	moveq r0, r1, lsl #0x1b
	moveq r0, r0, lsr #0x1f
	cmpeq r0, #1
	beq _027F30D4
	cmp r2, #0
	beq _027F30B0
	ldrh r0, [r7, #0x2c]
	mov r0, r0, lsl #0x1b
	movs r0, r0, lsr #0x1f
	beq _027F30D4
_027F30B0:
	ldrh r0, [r4, #0x1e]
	mov r0, r0, lsl #0x1d
	mov r0, r0, lsr #0x1f
	cmp r0, #1
	bne _027F30DC
	ldrh r0, [r7, #0x2c]
	mov r0, r0, lsl #0x1a
	movs r0, r0, lsr #0x1f
	bne _027F30DC
_027F30D4:
	mov r1, #0xa
	b _027F3110
_027F30DC:
	mov r0, r6
	bl CAM_SetCapaInfo
	ldrh r0, [sp, #0xa]
	tst r0, #1
	moveq r1, #1
	beq _027F3110
	tst r0, #4
	moveq r1, #0x12
	beq _027F3110
	ldrh r1, [sp, #0x16]
	mov r0, r6
	bl CAM_SetSupRate
	mov r1, #0
_027F3110:
	ldr r2, [sp, #0x1c]
	mov r0, r6
	bl MakeAssResFrame
	cmp r0, #0
	beq _027F3128
	bl TxManCtrlFrame
_027F3128:
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027F3134: .word 0x0380FFF4
_027F3138: .word 0x0000FFC2
	arm_func_end RxAssReqFrame

	arm_func_start RxProbeReqFrame
RxProbeReqFrame: ; 0x027F313C
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x2c
	mov r4, r0
	add r0, r4, #0x1e
	mov r1, #0x50
	bl IsExistManFrame
	cmp r0, #0
	bne _027F31E0
	ldrh r0, [r4, #0x24]
	tst r0, #1
	bne _027F3174
	ldrh r0, [r4, #8]
	tst r0, #0x8000
	beq _027F31E0
_027F3174:
	add r1, sp, #0
	mov r0, #0
	mov r2, #0x2c
	bl MIi_CpuClear32
	add r0, r4, #0x2c
	str r0, [sp]
	ldrh r1, [r4, #6]
	ldr r0, _027F31EC ; =0x0380FFF4
	strh r1, [sp, #8]
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x3a]
	mov r0, r0, lsl #0x1e
	movs r0, r0, lsr #0x1f
	moveq r0, #0x800
	streqh r0, [sp, #0xc]
	add r0, sp, #0
	bl ElementChecker
	ldrh r0, [sp, #0xa]
	and r0, r0, #1
	cmp r0, #1
	bne _027F31E0
	add r0, r4, #0x1e
	bl MakeProbeResFrame
	cmp r0, #0
	beq _027F31E0
	bl TxManCtrlFrame
_027F31E0:
	add sp, sp, #0x2c
	ldmia sp!, {r3, r4, lr}
	bx lr
	.align 2, 0
_027F31EC: .word 0x0380FFF4
	arm_func_end RxProbeReqFrame

	arm_func_start RxProbeResFrame
RxProbeResFrame: ; 0x027F31F0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x30
	ldr r2, _027F35B8 ; =0x0380FFF4
	mov r7, r0
	ldr r2, [r2]
	mov sl, r1
	add r0, r2, #0x400
	ldrh r1, [r0, #4]
	add r0, r2, #4
	cmp r1, #0x13
	add r4, r0, #0x400
	bne _027F35AC
	ldr r0, [r4, #0x18]
	ldr r5, [r4, #0x1c]
	add r8, r0, #0x4e
	mov r6, #0
	b _027F3260
_027F3234:
	mov r0, r8
	add r1, r7, #0x24
	bl MatchMacAdrs
	cmp r0, #0
	ldrneh r1, [r5, #6]
	movne r0, #1
	orrne r0, r1, r0, lsl r6
	strneh r0, [r5, #6]
	bne _027F35AC
	add r8, r8, #6
	add r6, r6, #1
_027F3260:
	ldr r0, [r4, #0x18]
	ldrh r0, [r0, #0x4c]
	cmp r6, r0
	blo _027F3234
	add r6, r5, #0xa
	mov r8, #0
	b _027F329C
_027F327C:
	add r0, r7, #0x24
	add r1, r6, #4
	bl MatchMacAdrs
	cmp r0, #0
	bne _027F35AC
	ldrh r0, [r6]
	add r8, r8, #1
	add r6, r6, r0, lsl #1
_027F329C:
	ldrh r0, [r5, #8]
	cmp r8, r0
	blo _027F327C
	mov r1, r6
	mov r0, #0
	mov r2, #0x40
	bl MIi_CpuClear16
	ldrh r8, [r7, #6]
	cmp r8, #0xc
	bls _027F35AC
	cmp sl, #0
	bne _027F3318
	add r1, sp, #4
	mov r0, #0
	mov r2, #0x2c
	bl MIi_CpuClear32
	add r3, r7, #0x38
	sub r2, r8, #0xc
	mov r0, #0x38
	strh r0, [sp, #0x10]
	mov r1, #3
	str r3, [sp, #4]
	strh r2, [sp, #0xc]
	strh r1, [sp, #0xe]
	ldrh r1, [r7, #8]
	add r0, sp, #4
	strh r1, [sp, #8]
	ldrh r1, [r7, #0x36]
	strh r1, [sp, #0xa]
	bl ElementChecker
	add sl, sp, #4
_027F3318:
	ldr r0, [sl, #0x28]
	cmp r0, #0
	ldreqh r0, [sl, #0x1a]
	beq _027F333C
	add r0, r0, #1
	bl WL_ReadByte
	sub r0, r0, #8
	strh r0, [r6, #0x3c]
	ldrh r0, [r6, #0x3c]
_027F333C:
	add r0, r0, #0x41
	mov r0, r0, lsr #1
	strh r0, [r6]
	ldrh r0, [sl, #0xa]
	and r0, r0, #1
	cmp r0, #1
	bne _027F35A0
	ldr r0, _027F35B8 ; =0x0380FFF4
	ldrh r1, [r6]
	ldr r0, [r0]
	add r0, r0, #0x400
	ldrh r0, [r0, #8]
	cmp r0, r1
	blo _027F35A0
	ldrh r1, [r7, #0x36]
	add r0, r6, #4
	strh r1, [r6, #0x2c]
	add r1, r7, #0x24
	bl WSetMacAdrs1
	ldrh r0, [r7, #0x34]
	strh r0, [r6, #0x32]
	ldrh r0, [r7, #0x12]
	and r0, r0, #0xff
	strh r0, [r6, #2]
	ldr r0, [sl, #0x28]
	cmp r0, #0
	beq _027F33E4
	mov r7, #0
	add r8, r6, #0x40
	b _027F33D4
_027F33B4:
	ldr r0, [sl, #0x28]
	add r0, r0, #0xa
	add r0, r0, r7
	bl WL_ReadByte
	mov r1, r0
	add r0, r8, r7
	bl WL_WriteByte
	add r7, r7, #1
_027F33D4:
	ldrh r0, [r6, #0x3c]
	cmp r7, r0
	blo _027F33B4
	b _027F3488
_027F33E4:
	ldrh r0, [sl, #0x18]
	strh r0, [r6, #0x3e]
	ldrh r0, [sl, #0x18]
	cmp r0, #0
	beq _027F3488
	add r7, r7, #0x38
	add fp, r6, #0x40
	mov r8, #0
	b _027F347C
_027F3408:
	mov r0, r7
	bl WL_ReadByte
	mov sb, r0
	add r0, r7, #1
	bl WL_ReadByte
	cmp sb, #6
	bls _027F3474
	ldr r1, [sl, #0x28]
	cmp r7, r1
	beq _027F3474
	add r0, r0, #2
	mov sb, #0
	str r0, [sp]
	b _027F3460
_027F3440:
	mov r0, r7
	bl WL_ReadByte
	mov r1, r0
	mov r0, fp
	bl WL_WriteByte
	add fp, fp, #1
	add r7, r7, #1
	add sb, sb, #1
_027F3460:
	ldr r0, [sp]
	cmp sb, r0
	blo _027F3440
	add r8, r8, #1
	b _027F347C
_027F3474:
	add r0, r0, #2
	add r7, r7, r0
_027F347C:
	ldrh r0, [sl, #0x18]
	cmp r8, r0
	blo _027F3408
_027F3488:
	ldr r0, [sl, #0x1c]
	cmp r0, #0
	beq _027F34DC
	add r0, r0, #1
	bl WL_ReadByte
	strh r0, [r6, #0xa]
	mov r7, #0
	add r8, r6, #0xc
	b _027F34CC
_027F34AC:
	ldr r0, [sl, #0x1c]
	add r0, r0, #2
	add r0, r0, r7
	bl WL_ReadByte
	mov r1, r0
	add r0, r8, r7
	bl WL_WriteByte
	add r7, r7, #1
_027F34CC:
	ldrh r0, [r6, #0xa]
	cmp r7, r0
	blo _027F34AC
	b _027F3504
_027F34DC:
	mov sb, #0
	strh sb, [r6, #0xa]
	add r8, r6, #0xc
	mov r7, sb
_027F34EC:
	mov r1, r7
	add r0, r8, sb
	bl WL_WriteByte
	add sb, sb, #1
	cmp sb, #0x20
	blo _027F34EC
_027F3504:
	ldrh r0, [sl, #0x14]
	strh r0, [r6, #0x2e]
	ldrh r0, [sl, #0x16]
	strh r0, [r6, #0x30]
	ldrh r0, [sl, #0x12]
	strh r0, [r6, #0x36]
	ldr r0, [sl, #0x20]
	cmp r0, #0
	beq _027F3534
	add r0, r0, #3
	bl WL_ReadByte
	strh r0, [r6, #0x38]
_027F3534:
	ldr r0, [sl, #0x24]
	cmp r0, #0
	beq _027F354C
	add r0, r0, #3
	bl WL_ReadByte
	strh r0, [r6, #0x34]
_027F354C:
	ldrh r1, [r5, #2]
	ldrh r0, [r6]
	add r0, r1, r0
	strh r0, [r5, #2]
	ldrh r0, [r5, #8]
	add r0, r0, #1
	strh r0, [r5, #8]
	ldrh r1, [r4, #4]
	ldrh r0, [r6]
	sub r0, r1, r0
	strh r0, [r4, #4]
	ldrh r0, [r4, #4]
	cmp r0, #0x20
	bhs _027F35AC
	bl ClearTimeOut
	mov r2, #0x15
	mov r0, #2
	mov r1, #0
	strh r2, [r4]
	bl AddTask
	b _027F35AC
_027F35A0:
	ldr r1, _027F35BC ; =NULL_ADRS
	add r0, r6, #4
	bl WSetMacAdrs1
_027F35AC:
	add sp, sp, #0x30
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027F35B8: .word 0x0380FFF4
_027F35BC: .word NULL_ADRS
	arm_func_end RxProbeResFrame

	arm_func_start RxAuthFrame
RxAuthFrame: ; 0x027F35C0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r1, _027F3B4C ; =0x0380FFF4
	mov sl, r0
	ldr r2, [r1]
	add r0, r2, #0x600
	ldrh r1, [r0, #0x90]
	add r0, r2, #4
	tst r1, #8
	add r4, r2, #0x344
	add sb, r0, #0x400
	beq _027F3660
	ldr r1, _027F3B50 ; =0x048080B0
	add r0, r2, #0x2c
	ldrh r2, [r1]
	add r1, r0, #0x400
	tst r2, #1
	ldrneh r0, [r1]
	cmpne r0, #0
	bne _027F3660
	tst r2, #4
	ldrneh r0, [r1, #0x14]
	cmpne r0, #0
	bne _027F3660
	tst r2, #8
	ldrneh r0, [r1, #0x28]
	cmpne r0, #0
	bne _027F3660
	ldr r0, _027F3B54 ; =0x0480819C
	ldrh r0, [r0]
	tst r0, #1
	bne _027F3660
	ldr r2, _027F3B58 ; =0x04808032
	mov r3, #0
	strh r3, [r2]
	mov r1, #0x8000
	ldr r0, _027F3B4C ; =0x0380FFF4
	strh r1, [r2]
	ldr r0, [r0]
	add r0, r0, #0x400
	strh r3, [r0, #0xde]
_027F3660:
	add r0, sl, #0x1e
	mov r1, #0xb0
	bl IsExistManFrame
	cmp r0, #0
	bne _027F3B44
	ldrh r0, [sl, #0x2e]
	ldrh r8, [sl, #2]
	add r0, r0, #1
	mov r0, r0, lsl #0x10
	cmp r8, #0
	mov r5, #0
	mov r6, r0, lsr #0x10
	moveq r7, #0x13
	moveq r5, #1
	beq _027F3B08
	ldrh r0, [r4, #0xc]
	cmp r0, #1
	bne _027F3710
	mov r0, r8
	bl CAM_GetStaState
	cmp r0, #0x20
	bls _027F36D4
	mov r0, r8, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0x20
	bl CAM_SetStaState
	add r0, sl, #0x1e
	mov r1, #1
	bl MLME_IssueDeAuthIndication
_027F36D4:
	ldrh r0, [sl, #8]
	tst r0, #0x400
	beq _027F3710
	mov r0, r8
	bl CAM_GetAuthSeed
	cmp r0, #0
	beq _027F3710
	mov r5, #1
	mov r0, r8
	mov r1, #0
	strh r5, [sl, #0x2c]
	mov r7, #0xf
	mov r6, #4
	bl CAM_SetAuthSeed
	b _027F3B08
_027F3710:
	ldrh r0, [sl, #0x2c]
	cmp r0, #0
	beq _027F3728
	cmp r0, #1
	beq _027F3804
	b _027F3AF8
_027F3728:
	ldrh r1, [r4, #0xc]
	cmp r1, #1
	ldreq r0, _027F3B4C ; =0x0380FFF4
	ldreq r0, [r0]
	addeq r0, r0, #0x300
	ldreqh r0, [r0, #0x32]
	cmpeq r0, #1
	moveq r7, #0xd
	moveq r5, #1
	beq _027F3B08
	cmp r1, #1
	bne _027F3774
	ldrh r0, [sl, #0x2e]
	mov r5, #1
	cmp r0, #1
	moveq r7, #0
	movne r7, #0xe
	movne r6, #2
	b _027F3B08
_027F3774:
	beq _027F3B08
	ldrh r0, [sl, #0x2e]
	cmp r0, #2
	ldreq r1, [sb, #0x18]
	ldreqh r0, [r1, #0x16]
	cmpeq r0, #0
	bne _027F3B08
	add r0, r1, #0x10
	add r1, sl, #0x1e
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F3B08
	ldrh r0, [sb]
	cmp r0, #0x31
	bne _027F3B08
	bl ClearTimeOut
	ldrh r0, [sl, #0x30]
	cmp r0, #0
	ldrne r0, [sb, #0x1c]
	movne r1, #0xc
	strneh r1, [r0, #4]
	ldrneh r1, [sl, #0x30]
	bne _027F37E4
	mov r0, #0x30
	bl WSetStaState
	ldr r0, [sb, #0x1c]
	mov r1, #0
	strh r1, [r0, #4]
_027F37E4:
	ldr r0, [sb, #0x1c]
	mov r2, #0x35
	strh r1, [r0, #6]
	mov r0, #2
	mov r1, r0
	strh r2, [sb]
	bl AddTask
	b _027F3B08
_027F3804:
	ldrh r0, [r4, #0xc]
	cmp r0, #1
	bne _027F39A4
	mov r0, r8, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0x20
	bl CAM_SetStaState
	ldrh r0, [sl, #0x2e]
	cmp r0, #1
	bne _027F38C0
	add r0, sl, #0x1e
	mov r1, #0x80
	mov r2, #1
	bl MakeAuthFrame
	movs r4, r0
	beq _027F3B08
	ldrh r1, [sl, #0x2c]
	ldr r0, _027F3B5C ; =0x04808044
	strh r1, [r4, #0x2c]
	strh r6, [r4, #0x2e]
	mov r1, #0
	strh r1, [r4, #0x30]
	ldrh r1, [r0]
	ldrh r0, [r0]
	add r0, r1, r0, lsl #8
	mov r0, r0, lsl #0x10
	movs sb, r0, lsr #0x10
	moveq sb, #1
	mov r0, sb
	bl RND_seed
	mov r0, r8
	mov r1, sb
	bl CAM_SetAuthSeed
	add r0, r4, #0x33
	add sb, r4, #0x34
	bl WL_ReadByte
	mov fp, r0
	mov r8, #0
	b _027F38AC
_027F38A0:
	bl RND_rand
	strh r0, [sb], #2
	add r8, r8, #2
_027F38AC:
	cmp r8, fp
	blo _027F38A0
	mov r0, r4
	bl TxManCtrlFrame
	b _027F3B08
_027F38C0:
	cmp r0, #3
	mov r0, r8
	bne _027F398C
	bl CAM_GetStaState
	cmp r0, #0x20
	bne _027F38E8
	mov r0, r8
	bl CAM_GetAuthSeed
	cmp r0, #0
	bne _027F38F4
_027F38E8:
	mov r7, #1
	mov r5, r7
	b _027F3B08
_027F38F4:
	ldrh r0, [sl, #2]
	bl CAM_GetAuthSeed
	bl RND_seed
	add r0, sl, #0x33
	add r7, sl, #0x34
	bl WL_ReadByte
	mov r4, r0
	mov r5, #0
	b _027F3930
_027F3918:
	bl RND_rand
	ldrh r1, [r7], #2
	cmp r1, r0
	movne r0, #0
	bne _027F3960
	add r5, r5, #1
_027F3930:
	cmp r5, r4, lsr #1
	blo _027F3918
	tst r4, #1
	beq _027F395C
	bl RND_rand
	ldrh r1, [r7]
	and r0, r0, #0xff
	and r1, r1, #0xff
	cmp r1, r0
	movne r0, #0
	bne _027F3960
_027F395C:
	mov r0, #1
_027F3960:
	cmp r0, #0
	mov r0, r8
	mov r1, #0
	mov r5, #1
	bne _027F3980
	mov r7, #0xf
	bl CAM_SetAuthSeed
	b _027F3B08
_027F3980:
	bl CAM_SetAuthSeed
	mov r7, #0
	b _027F3B08
_027F398C:
	mov r1, #0
	bl CAM_SetAuthSeed
	mov r7, #0xe
	mov r6, #2
	mov r5, #1
	b _027F3B08
_027F39A4:
	ldr r1, [sb, #0x18]
	ldrh r0, [r1, #0x16]
	cmp r0, #1
	bne _027F3B08
	add r0, r1, #0x10
	add r1, sl, #0x1e
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F3B08
	ldrh r0, [sl, #0x2e]
	cmp r0, #2
	bne _027F3A94
	ldrh r0, [sb]
	cmp r0, #0x31
	bne _027F3B08
	ldrh r0, [sl, #0x30]
	cmp r0, #0
	beq _027F3A28
	bl ClearTimeOut
	mov r0, #0x35
	strh r0, [sb]
	ldr r0, [sb, #0x1c]
	mov r1, #0xc
	strh r1, [r0, #4]
	mov r0, #2
	ldrh r3, [sl, #0x30]
	ldr r2, [sb, #0x1c]
	mov r1, r0
	strh r3, [r2, #6]
	bl AddTask
	mov r0, #0x20
	bl WSetStaState
	b _027F3B08
_027F3A28:
	mov r1, #0x33
	add r0, sl, #0x33
	strh r1, [sb]
	bl WL_ReadByte
	mov r1, r0
	add r0, sl, #0x1e
	mov r2, #1
	bl MakeAuthFrame
	movs r4, r0
	beq _027F3B08
	ldrh r1, [r4, #0x14]
	add r0, sl, #0x2c
	orr r1, r1, #0x4000
	strh r1, [r4, #0x14]
	ldrh r2, [sl, #6]
	add r1, r4, #0x2c
	add r2, r2, #1
	bl MIi_CpuCopy16
	ldrh r1, [sl, #0x2c]
	mov r0, #3
	strh r1, [r4, #0x2c]
	strh r0, [r4, #0x2e]
	mov r1, #0
	mov r0, r4
	strh r1, [r4, #0x30]
	bl TxManCtrlFrame
	b _027F3B08
_027F3A94:
	cmp r0, #4
	ldreqh r0, [sb]
	cmpeq r0, #0x33
	bne _027F3B08
	bl ClearTimeOut
	ldrh r0, [sl, #0x30]
	cmp r0, #0
	ldrne r0, [sb, #0x1c]
	movne r1, #0xc
	strneh r1, [r0, #4]
	ldrneh r1, [sl, #0x30]
	bne _027F3AD8
	mov r0, #0x30
	bl WSetStaState
	ldr r0, [sb, #0x1c]
	mov r1, #0
	strh r1, [r0, #4]
_027F3AD8:
	ldr r0, [sb, #0x1c]
	mov r2, #0x35
	strh r1, [r0, #6]
	mov r0, #2
	mov r1, r0
	strh r2, [sb]
	bl AddTask
	b _027F3B08
_027F3AF8:
	ldrh r0, [r4, #0xc]
	cmp r0, #1
	moveq r7, #0xd
	moveq r5, #1
_027F3B08:
	cmp r5, #0
	beq _027F3B44
	cmp r7, #0
	movne r2, #1
	moveq r2, #0
	add r0, sl, #0x1e
	mov r1, #0
	bl MakeAuthFrame
	cmp r0, #0
	beq _027F3B44
	ldrh r1, [sl, #0x2c]
	strh r1, [r0, #0x2c]
	strh r6, [r0, #0x2e]
	strh r7, [r0, #0x30]
	bl TxManCtrlFrame
_027F3B44:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027F3B4C: .word 0x0380FFF4
_027F3B50: .word 0x048080B0
_027F3B54: .word 0x0480819C
_027F3B58: .word 0x04808032
_027F3B5C: .word 0x04808044
	arm_func_end RxAuthFrame

	arm_func_start RxDeAuthFrame
RxDeAuthFrame: ; 0x027F3B60
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _027F3C0C ; =0x0380FFF4
	mov r4, r0
	ldr r0, [r1]
	ldrh r5, [r4, #2]
	add r1, r0, #0x344
	ldrh r0, [r1, #0xc]
	cmp r0, #1
	beq _027F3B94
	cmp r0, #2
	cmpne r0, #3
	beq _027F3BCC
	b _027F3C04
_027F3B94:
	mov r0, r5
	bl CAM_GetStaState
	cmp r0, #0x20
	bls _027F3C04
	mov r0, r5, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0x20
	bl CAM_SetStaState
	ldrh r1, [r4, #0x2c]
	add r0, r4, #0x1e
	bl MLME_IssueDeAuthIndication
	mov r0, r5
	bl DeleteTxFrames
	b _027F3C04
_027F3BCC:
	ldrh r0, [r1, #8]
	cmp r0, #0x20
	bls _027F3C04
	add r0, r4, #0x1e
	add r1, r1, #0x82
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F3C04
	mov r0, #0x20
	bl WSetStaState
	bl WClearAids
	ldrh r1, [r4, #0x2c]
	add r0, r4, #0x1e
	bl MLME_IssueDeAuthIndication
_027F3C04:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F3C0C: .word 0x0380FFF4
	arm_func_end RxDeAuthFrame

	arm_func_start ElementChecker
ElementChecker: ; 0x027F3C10
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r1, _027F3F30 ; =0x0380FFF4
	mov sb, r0
	ldr r0, [r1]
	ldr r5, [sb]
	add r4, r0, #0x344
	ldrh r0, [r4, #0x7a]
	ldr sl, _027F3F30 ; =0x0380FFF4
	strh r0, [sb, #0x12]
	ldrh r0, [sb, #0xc]
	tst r0, #0x800
	ldrneh r0, [sb, #0xa]
	orrne r0, r0, #1
	strneh r0, [sb, #0xa]
	ldrh r6, [sb, #8]
	b _027F3EA4
_027F3C50:
	mov r0, r5
	bl WL_ReadByte
	mov r8, r0
	add r0, r5, #1
	add r5, r5, #2
	bl WL_ReadByte
	mov r7, r0
	cmp r8, #6
	addls pc, pc, r8, lsl #2
	b _027F3C94
_027F3C78: ; jump table
	b _027F3CA0 ; case 0
	b _027F3D0C ; case 1
	b _027F3E98 ; case 2
	b _027F3D70 ; case 3
	b _027F3DDC ; case 4
	b _027F3DBC ; case 5
	b _027F3E98 ; case 6
_027F3C94:
	cmp r8, #0xdd
	beq _027F3DFC
	b _027F3E7C
_027F3CA0:
	cmp r7, #0x20
	bhi _027F3E98
	ldrh r1, [sb, #0xc]
	sub r0, r5, #2
	orr r1, r1, #1
	strh r1, [sb, #0xc]
	str r0, [sb, #0x1c]
	cmp r7, #0
	bne _027F3CDC
	ldrh r0, [sb, #0xc]
	tst r0, #0x800
	ldrneh r0, [sb, #0xa]
	orrne r0, r0, #1
	strneh r0, [sb, #0xa]
	bne _027F3E98
_027F3CDC:
	ldrh r1, [sb, #0xa]
	mov r0, r7, lsl #0x10
	bic r2, r1, #1
	strh r2, [sb, #0xa]
	mov r1, r5
	mov r0, r0, lsr #0x10
	bl WCheckSSID
	cmp r0, #0
	ldrneh r0, [sb, #0xa]
	orrne r0, r0, #1
	strneh r0, [sb, #0xa]
	b _027F3E98
_027F3D0C:
	cmp r7, #1
	blo _027F3E98
	ldrh r1, [sb, #0xc]
	sub r0, r5, #2
	orr r1, r1, #4
	strh r1, [sb, #0xc]
	add r1, sb, #0x14
	bl WElement2RateSet
	ldrh r0, [r4, #0x60]
	ldrh r1, [r4, #0x62]
	ldrh r2, [sb, #0x14]
	orr r1, r0, r1
	mvn r1, r1
	tst r2, r1
	ldreqh r1, [sb, #0x16]
	orreq r1, r2, r1
	andeq r1, r0, r1
	cmpeq r0, r1
	ldreqh r0, [sb, #0xa]
	orreq r0, r0, #4
	streqh r0, [sb, #0xa]
	ldrneh r0, [sb, #0xa]
	bicne r0, r0, #4
	strneh r0, [sb, #0xa]
	b _027F3E98
_027F3D70:
	cmp r7, #1
	blo _027F3E98
	ldrh r1, [sb, #0xc]
	mov r0, r5
	orr r1, r1, #2
	strh r1, [sb, #0xc]
	bl WL_ReadByte
	strh r0, [sb, #0x12]
	ldr r0, [sl]
	ldrh r1, [sb, #0x12]
	ldr r0, [r0, #0x41c]
	ldrh r0, [r0, #0x4a]
	cmp r1, r0
	ldrh r0, [sb, #0xa]
	orreq r0, r0, #2
	streqh r0, [sb, #0xa]
	bicne r0, r0, #2
	strneh r0, [sb, #0xa]
	b _027F3E98
_027F3DBC:
	cmp r7, #3
	blo _027F3E98
	ldrh r1, [sb, #0xc]
	sub r0, r5, #2
	orr r1, r1, #0x100
	strh r1, [sb, #0xc]
	str r0, [sb, #0x24]
	b _027F3E98
_027F3DDC:
	cmp r7, #6
	blo _027F3E98
	ldrh r1, [sb, #0xc]
	sub r0, r5, #2
	orr r1, r1, #0x200
	strh r1, [sb, #0xc]
	str r0, [sb, #0x20]
	b _027F3E98
_027F3DFC:
	cmp r7, #8
	blo _027F3E44
	mov r0, r5
	bl WL_ReadByte
	cmp r0, #0
	bne _027F3E44
	add r0, r5, #1
	bl WL_ReadByte
	cmp r0, #9
	bne _027F3E44
	add r0, r5, #2
	bl WL_ReadByte
	cmp r0, #0xbf
	bne _027F3E44
	add r0, r5, #3
	bl WL_ReadByte
	cmp r0, #0
	beq _027F3E64
_027F3E44:
	ldrh r1, [sb, #0x18]
	add r0, r7, #2
	add r1, r1, #1
	strh r1, [sb, #0x18]
	ldrh r1, [sb, #0x1a]
	add r0, r1, r0
	strh r0, [sb, #0x1a]
	b _027F3E98
_027F3E64:
	ldrh r1, [sb, #0xc]
	sub r0, r5, #2
	orr r1, r1, #0x400
	strh r1, [sb, #0xc]
	str r0, [sb, #0x28]
	b _027F3E98
_027F3E7C:
	ldrh r1, [sb, #0x18]
	add r0, r7, #2
	add r1, r1, #1
	strh r1, [sb, #0x18]
	ldrh r1, [sb, #0x1a]
	add r0, r1, r0
	strh r0, [sb, #0x1a]
_027F3E98:
	add r0, r7, #2
	add r5, r5, r7
	sub r6, r6, r0
_027F3EA4:
	cmp r6, #0
	bgt _027F3C50
	ldrh r0, [sb, #0xc]
	tst r0, #8
	beq _027F3EDC
	ldrh r0, [r4, #0x64]
	tst r0, #1
	bne _027F3ED0
	ldrh r0, [sb, #4]
	tst r0, #0x8000
	beq _027F3EDC
_027F3ED0:
	ldrh r0, [sb, #0xa]
	orr r0, r0, #8
	strh r0, [sb, #0xa]
_027F3EDC:
	ldrh r0, [sb, #0xc]
	tst r0, #0x30
	beq _027F3F28
	ldrh r1, [sb, #6]
	ldrh r0, [r4, #0x7c]
	and r1, r1, #3
	and r0, r0, #3
	cmp r1, r0
	ldreqh r0, [sb, #0xa]
	orreq r0, r0, #0x10
	streqh r0, [sb, #0xa]
	ldrh r1, [sb, #6]
	ldrh r0, [r4, #0x7c]
	and r1, r1, #0x10
	and r0, r0, #0x10
	cmp r1, r0
	ldreqh r0, [sb, #0xa]
	orreq r0, r0, #0x20
	streqh r0, [sb, #0xa]
_027F3F28:
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_027F3F30: .word 0x0380FFF4
	arm_func_end ElementChecker

	arm_func_start RxManCtrlTask
RxManCtrlTask: ; 0x027F3F34
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x2c
	ldr r0, _027F45DC ; =0x0380FFF4
	mvn r1, #0
	ldr r4, [r0]
	add sl, r4, #0x17c
	ldr r6, [sl, #0x60]
	add r0, r4, #0x300
	ldrh r5, [r0, #0x50]
	cmp r6, r1
	beq _027F45D0
	ldrh r0, [r6, #0x28]
	tst r0, #1
	ldrne r0, [r4, #0x568]
	addne r0, r0, #1
	strne r0, [r4, #0x568]
	ldreq r0, [r4, #0x564]
	addeq r0, r0, #1
	streq r0, [r4, #0x564]
	ldrh r0, [r6, #0x18]
	ldr r2, [r4, #0x560]
	and r1, r0, #0xf0
	mov r0, r1, asr #3
	add r0, r1, r0, lsr #28
	mov r0, r0, asr #4
	sub r0, r0, #1
	add r0, r2, r0
	str r0, [r4, #0x560]
	ldrh r1, [r6, #0x24]
	add r0, r6, #0x2e
	mov r2, r1, lsl #0x1c
	mov r1, r1, lsl #0x18
	mov r8, r2, lsr #0x1e
	mov sb, r1, lsr #0x1c
	bl CAM_SearchAdd
	mov r7, r0
	strh r7, [r6, #0x12]
	cmp r7, #0xff
	bne _027F4024
	mov r0, #0
	strh r0, [r6, #0x12]
	cmp r5, #1
	bne _027F45AC
	cmp r8, #0
	bne _027F45AC
	cmp sb, #0
	beq _027F4018
	cmp sb, #4
	beq _027F400C
	cmp sb, #0xb
	bne _027F45AC
	add r0, r6, #0x10
	bl RxAuthFrame
	b _027F45AC
_027F400C:
	add r0, r6, #0x10
	bl RxProbeReqFrame
	b _027F45AC
_027F4018:
	add r0, r6, #0x10
	bl RxAssReqFrame
	b _027F45AC
_027F4024:
	bl CAM_UpdateLifeTime
	ldrh r1, [r6, #0x22]
	mov r0, r7, lsl #0x10
	and r1, r1, #0xff
	mov r0, r0, lsr #0x10
	bl CAM_SetRSSI
	cmp r8, #0
	bne _027F4070
	ldrh fp, [r6, #0x3a]
	mov r0, r7
	bl CAM_GetLastSeqCtrl
	cmp fp, r0
	ldreq r0, [r4, #0x578]
	addeq r0, r0, #1
	streq r0, [r4, #0x578]
	beq _027F45AC
	mov r0, r7
	mov r1, fp
	bl CAM_SetLastSeqCtrl
_027F4070:
	cmp r5, #1
	beq _027F4088
	cmp r5, #2
	cmpne r5, #3
	beq _027F4328
	b _027F45AC
_027F4088:
	ldrh r1, [r6, #0x24]
	mov r0, r7, lsl #0x10
	mov r1, r1, lsl #0x13
	mov r0, r0, lsr #0x10
	mov r1, r1, lsr #0x1f
	bl CAM_SetPowerMgtMode
	cmp r8, #0
	bne _027F42C4
	cmp sb, #0xc
	addls pc, pc, sb, lsl #2
	b _027F45AC
_027F40B4: ; jump table
	b _027F40F4 ; case 0
	b _027F45AC ; case 1
	b _027F4100 ; case 2
	b _027F45AC ; case 3
	b _027F4284 ; case 4
	b _027F4290 ; case 5
	b _027F45AC ; case 6
	b _027F45AC ; case 7
	b _027F40E8 ; case 8
	b _027F45AC ; case 9
	b _027F42A0 ; case 10
	b _027F42AC ; case 11
	b _027F42B8 ; case 12
_027F40E8:
	add r0, r6, #0x10
	bl RxBeaconFrame
	b _027F45AC
_027F40F4:
	add r0, r6, #0x10
	bl RxAssReqFrame
	b _027F45AC
_027F4100:
	ldr r0, _027F45DC ; =0x0380FFF4
	ldrh r4, [r6, #0x16]
	ldr r5, [r0]
	cmp r4, #0xa
	bls _027F45AC
	add r0, r5, #0x300
	ldrh r0, [r0, #0x50]
	cmp r0, #1
	bne _027F45AC
	add r0, r6, #0x2e
	mov r1, #0x30
	bl IsExistManFrame
	cmp r0, #0
	bne _027F45AC
	ldrh r7, [r6, #0x12]
	mov r0, r7
	bl CAM_GetStaState
	cmp r0, #0x30
	bhs _027F4180
	add r0, r6, #0x2e
	mov r1, #0xc0
	bl IsExistManFrame
	cmp r0, #0
	bne _027F45AC
	add r0, r6, #0x2e
	mov r1, #6
	mov r2, #1
	bl MakeDeAuthFrame
	cmp r0, #0
	beq _027F45AC
	bl TxManCtrlFrame
	b _027F45AC
_027F4180:
	mov r0, r7
	bl CAM_GetStaState
	cmp r0, #0x40
	mov r0, r7
	bne _027F41AC
	mov r1, #0x30
	bl CAM_SetStaState
	add r0, r6, #0x2e
	mov r1, #1
	bl MLME_IssueDisAssIndication
	b _027F41B8
_027F41AC:
	bl CAM_GetAID
	cmp r0, #0
	bne _027F45AC
_027F41B8:
	add r1, sp, #0
	mov r0, #0
	mov r2, #0x2c
	bl MIi_CpuClear32
	add r3, r6, #0x46
	sub r2, r4, #0xa
	mov r1, #0x800
	str r3, [sp]
	strh r2, [sp, #8]
	strh r1, [sp, #0xc]
	add r0, sp, #0
	bl ElementChecker
	ldrh r1, [r6, #0x3c]
	ldr r0, _027F45E0 ; =0x0000FFC2
	tst r1, r0
	bne _027F422C
	add r0, r5, #0x300
	ldrh r2, [r0, #0x34]
	cmp r2, #0
	moveq r0, r1, lsl #0x1b
	moveq r0, r0, lsr #0x1f
	cmpeq r0, #1
	beq _027F422C
	cmp r2, #0
	beq _027F4234
	ldrh r0, [r6, #0x3c]
	mov r0, r0, lsl #0x1b
	movs r0, r0, lsr #0x1f
	bne _027F4234
_027F422C:
	mov r1, #0xa
	b _027F4268
_027F4234:
	mov r0, r7
	bl CAM_SetCapaInfo
	ldrh r0, [sp, #0xa]
	tst r0, #1
	moveq r1, #1
	beq _027F4268
	tst r0, #4
	moveq r1, #0x12
	beq _027F4268
	ldrh r1, [sp, #0x16]
	mov r0, r7
	bl CAM_SetSupRate
	mov r1, #0
_027F4268:
	ldr r2, [sp, #0x1c]
	mov r0, r7
	bl MakeReAssResFrame
	cmp r0, #0
	beq _027F45AC
	bl TxManCtrlFrame
	b _027F45AC
_027F4284:
	add r0, r6, #0x10
	bl RxProbeReqFrame
	b _027F45AC
_027F4290:
	add r0, r6, #0x10
	mov r1, #0
	bl RxProbeResFrame
	b _027F45AC
_027F42A0:
	add r0, r6, #0x10
	bl RxDisAssFrame
	b _027F45AC
_027F42AC:
	add r0, r6, #0x10
	bl RxAuthFrame
	b _027F45AC
_027F42B8:
	add r0, r6, #0x10
	bl RxDeAuthFrame
	b _027F45AC
_027F42C4:
	cmp r8, #1
	bne _027F45AC
	cmp sb, #0xa
	bne _027F45AC
	ldr r0, _027F45DC ; =0x0380FFF4
	ldrh r4, [r6, #0x12]
	ldr r1, [r0]
	mov r0, r4
	add r5, r1, #0x17c
	bl CAM_GetStaState
	cmp r0, #0x40
	bne _027F45AC
	mov r0, r4
	bl CAM_SetAwake
	ldrh r0, [r5, #0x2c]
	cmp r0, #0
	beq _027F4310
	mov r0, #1
	bl TxqPri
_027F4310:
	ldrh r0, [r5, #0x20]
	cmp r0, #0
	beq _027F45AC
	mov r0, #0
	bl TxqPri
	b _027F45AC
_027F4328:
	cmp r8, #0
	bne _027F45AC
	cmp sb, #0xc
	addls pc, pc, sb, lsl #2
	b _027F45AC
_027F433C: ; jump table
	b _027F45AC ; case 0
	b _027F437C ; case 1
	b _027F45AC ; case 2
	b _027F4478 ; case 3
	b _027F45AC ; case 4
	b _027F457C ; case 5
	b _027F45AC ; case 6
	b _027F45AC ; case 7
	b _027F4370 ; case 8
	b _027F45AC ; case 9
	b _027F458C ; case 10
	b _027F4598 ; case 11
	b _027F45A4 ; case 12
_027F4370:
	add r0, r6, #0x10
	bl RxBeaconFrame
	b _027F45AC
_027F437C:
	ldr r0, _027F45DC ; =0x0380FFF4
	ldr r0, [r0]
	add r5, r0, #0x344
	ldrh r1, [r5, #0xc]
	add r0, r0, #4
	cmp r1, #2
	add r4, r0, #0x400
	cmpne r1, #3
	bne _027F45AC
	ldrh r0, [r4]
	cmp r0, #0x51
	bne _027F45AC
	ldr r0, [r4, #0x18]
	add r1, r6, #0x2e
	add r0, r0, #0x10
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F45AC
	bl ClearTimeOut
	ldrh r0, [r6, #0x3e]
	cmp r0, #0
	bne _027F4418
	ldrh r1, [r6, #0x40]
	ldr r0, _027F45E4 ; =0x00000FFF
	and r0, r1, r0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl WSetAids
	ldrh r0, [r5, #0x6a]
	bl MakePsPollFrame
	add r0, r5, #0x82
	add r1, r6, #0x2e
	bl WSetMacAdrs1
	add r0, r6, #0x2e
	bl CAM_Search
	strh r0, [r5, #0x88]
	ldrh r0, [r5, #0x88]
	mov r1, #0x40
	bl CAM_SetStaState
_027F4418:
	ldrh r0, [r6, #0x3e]
	cmp r0, #0
	ldr r0, [r4, #0x1c]
	movne r1, #0xc
	strneh r1, [r0, #4]
	ldrneh r1, [r6, #0x3e]
	ldrne r0, [r4, #0x1c]
	strneh r1, [r0, #6]
	bne _027F4454
	mov r2, #0
	strh r2, [r0, #4]
	ldr r1, [r4, #0x1c]
	mov r0, #0x40
	strh r2, [r1, #6]
	bl WSetStaState
_027F4454:
	ldrh r1, [r5, #0x6a]
	ldr r0, [r4, #0x1c]
	mov r2, #0x53
	strh r1, [r0, #8]
	mov r0, #2
	mov r1, #3
	strh r2, [r4]
	bl AddTask
	b _027F45AC
_027F4478:
	ldr r0, _027F45DC ; =0x0380FFF4
	ldr r0, [r0]
	add r5, r0, #0x344
	ldrh r1, [r5, #0xc]
	add r0, r0, #4
	cmp r1, #2
	add r4, r0, #0x400
	cmpne r1, #3
	bne _027F45AC
	ldrh r0, [r4]
	cmp r0, #0x61
	bne _027F45AC
	ldr r0, [r4, #0x18]
	add r1, r6, #0x2e
	add r0, r0, #0x10
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F45AC
	bl ClearTimeOut
	ldrh r0, [r6, #0x3e]
	cmp r0, #0
	bne _027F451C
	ldrh r1, [r6, #0x40]
	ldr r0, _027F45E4 ; =0x00000FFF
	and r0, r1, r0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl WSetAids
	ldrh r0, [r5, #0x6a]
	bl MakePsPollFrame
	add r0, r5, #0x82
	add r1, r6, #0x2e
	bl WSetMacAdrs1
	add r0, r6, #0x2e
	bl CAM_Search
	strh r0, [r5, #0x88]
	ldrh r0, [r5, #0x88]
	mov r1, #0x40
	bl CAM_SetStaState
	mov r0, #0x40
	bl WSetStaState
_027F451C:
	ldrh r0, [r6, #0x3e]
	cmp r0, #0
	ldr r0, [r4, #0x1c]
	movne r1, #0xc
	strneh r1, [r0, #4]
	ldrneh r1, [r6, #0x3e]
	ldrne r0, [r4, #0x1c]
	strneh r1, [r0, #6]
	bne _027F4558
	mov r2, #0
	strh r2, [r0, #4]
	ldr r1, [r4, #0x1c]
	mov r0, #0x40
	strh r2, [r1, #6]
	bl WSetStaState
_027F4558:
	ldrh r1, [r5, #0x6a]
	ldr r0, [r4, #0x1c]
	mov r2, #0x63
	strh r1, [r0, #8]
	mov r0, #2
	mov r1, #4
	strh r2, [r4]
	bl AddTask
	b _027F45AC
_027F457C:
	add r0, r6, #0x10
	mov r1, #0
	bl RxProbeResFrame
	b _027F45AC
_027F458C:
	add r0, r6, #0x10
	bl RxDisAssFrame
	b _027F45AC
_027F4598:
	add r0, r6, #0x10
	bl RxAuthFrame
	b _027F45AC
_027F45A4:
	add r0, r6, #0x10
	bl RxDeAuthFrame
_027F45AC:
	mov r1, r6
	add r0, sl, #0x60
	bl ReleaseHeapBuf
	ldrh r0, [sl, #0x68]
	cmp r0, #0
	beq _027F45D0
	mov r0, #1
	mov r1, #7
	bl AddTask
_027F45D0:
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027F45DC: .word 0x0380FFF4
_027F45E0: .word 0x0000FFC2
_027F45E4: .word 0x00000FFF
	arm_func_end RxManCtrlTask

	arm_func_start DefragTask
DefragTask: ; 0x027F45E8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	ldr r0, _027F4B00 ; =0x0380FFF4
	mvn r1, #0
	ldr r2, [r0]
	add r0, r2, #0x17c
	ldr r5, [r0, #0x6c]
	str r0, [sp, #4]
	cmp r5, r1
	beq _027F4AF4
	add r0, r2, #0x300
	ldrh r0, [r0, #0x4c]
	cmp r0, #0x40
	bne _027F4AC8
	ldrh r1, [r5, #0x20]
	ldr r0, _027F4B04 ; =0x000005FC
	cmp r1, r0
	bhi _027F4AC8
	ldrh r4, [r5, #0x24]
	add r0, sp, #8
	tst r4, #0x100
	beq _027F4660
	add r1, r5, #0x34
	bl WSetMacAdrs1
	tst r4, #0x200
	bne _027F4AC8
	add r0, sp, #0xe
	add r1, r5, #0x2e
	bl WSetMacAdrs1
	b _027F4688
_027F4660:
	add r1, r5, #0x28
	bl WSetMacAdrs1
	tst r4, #0x200
	add r0, sp, #0xe
	beq _027F4680
	add r1, r5, #0x34
	bl WSetMacAdrs1
	b _027F4688
_027F4680:
	add r1, r5, #0x2e
	bl WSetMacAdrs1
_027F4688:
	ldrh r0, [r5, #0x3a]
	tst r4, #0x400
	strh r0, [sp, #0x14]
	beq _027F48C0
	ldrh r0, [r5, #0x3a]
	mov r0, r0, lsl #0x1c
	movs r0, r0, lsr #0x1c
	bne _027F48C0
	ldr r0, _027F4B00 ; =0x0380FFF4
	mvn r6, #0
	ldr r0, [r0]
	mov r7, #0
	add r0, r0, #0xe4
	add r8, r0, #0x400
	add fp, sp, #8
	mov r4, #0x18
	b _027F47D0
_027F46CC:
	mul sb, r7, r4
	ldrh r0, [r8, sb]
	add sl, r8, sb
	cmp r0, #0
	beq _027F47C8
	mov r1, fp
	add r0, sl, #4
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F47CC
	add r1, sp, #0xe
	add r0, sl, #0xa
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F47CC
	ldrh r0, [sp, #0x14]
	ldrh r1, [sl, #0x10]
	mov r0, r0, lsl #0x10
	mov r2, r0, lsr #0x14
	mov r0, r1, lsl #0x10
	cmp r2, r0, lsr #20
	bne _027F47CC
	ldrh r0, [r5, #0x18]
	mov r1, r1, lsl #0x1c
	and r2, r0, #0xf0
	mov r0, r2, asr #3
	add r0, r2, r0, lsr #28
	mov r7, r0, asr #4
	subs r0, r7, r1, lsr #28
	beq _027F4AC8
	tst r0, #0x80000000
	bne _027F4AC8
	mov r0, sl
	ldr r4, [r0, #0x14]
	ldrh r0, [r5, #0x20]
	ldrh r3, [r4, #0x20]
	sub r0, r0, r3
	subs r6, r0, #0x18
	beq _027F4AC8
	tst r6, #0x80000000
	bne _027F4AC8
	add r0, r5, #0x3c
	add r1, r4, #0x3c
	mov r2, r6
	add r0, r0, r3
	add r1, r1, r3
	bl MIi_CpuCopy16
	ldrh r1, [r4, #0x20]
	mov r0, r7, lsl #0x10
	add r1, r1, r6
	strh r1, [r4, #0x20]
	ldrh r1, [sl, #0x10]
	mov r0, r0, lsr #0x10
	bic r1, r1, #0xf
	and r0, r0, #0xf
	orr r1, r1, r0
	ldr r0, _027F4B00 ; =0x0380FFF4
	strh r1, [sl, #0x10]
	ldr r1, [r0]
	ldr r0, [r1, #0x560]
	add r0, r0, r7
	str r0, [r1, #0x560]
	b _027F4AC8
_027F47C8:
	mov r6, r7
_027F47CC:
	add r7, r7, #1
_027F47D0:
	cmp r7, #3
	blo _027F46CC
	mvn r0, #0
	cmp r6, r0
	beq _027F4AC8
	ldr r0, _027F4B00 ; =0x0380FFF4
	ldr r1, _027F4B08 ; =0x00000622
	ldr r0, [r0]
	add r0, r0, #0x188
	bl AllocateHeapBuf
	movs r4, r0
	beq _027F48B4
	mov r0, #0x18
	mul r7, r6, r0
	add r6, r8, r7
	add r0, sp, #8
	add r1, r6, #4
	mov r2, #0x10
	bl MIi_CpuCopy16
	mov r0, #5
	strh r0, [r8, r7]
	mov r0, r6
	str r4, [r0, #0x14]
	ldrh r2, [r5, #0x20]
	add r0, r5, #0x18
	add r1, r4, #0x18
	add r2, r2, #0xc
	bl MIi_CpuCopy16
	ldr r0, _027F4B00 ; =0x0380FFF4
	ldr r0, [r0]
	ldr r0, [r0, #0x30c]
	bl MI_WaitDma
	ldrh r1, [r4, #0x18]
	ldrh r0, [r6, #0x10]
	and r1, r1, #0xf0
	bic r3, r0, #0xf
	mov r0, r1, asr #3
	add r0, r1, r0, lsr #28
	mov r1, r0, asr #4
	mov r2, r1, lsl #0x10
	mov r2, r2, lsr #0x10
	and r2, r2, #0xf
	orr r2, r3, r2
	strh r2, [r6, #0x10]
	ldr r2, _027F4B00 ; =0x0380FFF4
	ldr r3, [r2]
	ldr r2, [r3, #0x560]
	add r0, r2, r0, asr #4
	str r0, [r3, #0x560]
	ldrh r0, [r5, #0x20]
	sub r0, r0, #0x18
	strh r0, [r4, #0x20]
	ldrh r0, [r4, #0x20]
	bl _u32_div_f
	mov r1, r6
	strh r0, [r1, #2]
	b _027F4AC8
_027F48B4:
	mov r0, #4
	bl SetFatalErr
	b _027F4AC8
_027F48C0:
	ldr r1, _027F4B00 ; =0x0380FFF4
	ldrh r0, [r5, #0x20]
	ldr r4, [r1]
	sub r1, r0, #0x18
	add r0, r4, #0xe4
	strh r1, [r5, #0x20]
	add r8, r0, #0x400
	mov r7, #0
	b _027F497C
_027F48E4:
	mov r0, #0x18
	mul sb, r7, r0
	ldrh r0, [r8, sb]
	add sl, r8, sb
	cmp r0, #0
	beq _027F4978
	add r1, sp, #8
	add r0, sl, #4
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F4978
	add r1, sp, #0xe
	add r0, sl, #0xa
	bl MatchMacAdrs
	cmp r0, #0
	beq _027F4978
	ldrh r2, [sp, #0x14]
	ldrh r0, [sl, #0x10]
	mov r1, r2, lsl #0x10
	mov r1, r1, lsr #0x14
	mov r0, r0, lsl #0x10
	cmp r1, r0, lsr #20
	bne _027F4978
	mov r1, sl
	ldrh r0, [r1, #0x10]
	sub fp, r0, r2
	tst fp, #0x80000000
	bne _027F4AC8
	ldrh r0, [r1, #2]
	ldrh r1, [r5, #0x20]
	mul r0, fp, r0
	str r0, [sp]
	subs r6, r1, r0
	beq _027F4AC8
	tst r6, #0x80000000
	beq _027F4984
	b _027F4AC8
_027F4978:
	add r7, r7, #1
_027F497C:
	cmp r7, #3
	blo _027F48E4
_027F4984:
	cmp r7, #3
	beq _027F4AC8
	mov r0, #0x18
	mul sb, r7, r0
	add r0, r8, sb
	ldr r1, [r0, #0x14]
	ldr r0, _027F4B0C ; =0x000005E4
	add r7, r1, #0x10
	ldrh r1, [r7, #0x10]
	add sl, r1, r6
	cmp sl, r0
	bls _027F49CC
	add r0, r4, #0x188
	sub r1, r7, #0x10
	bl ReleaseHeapBuf
	mov r0, #0
	strh r0, [r8, sb]
	b _027F4AC8
_027F49CC:
	ldr r0, [sp]
	add r3, r5, #0x3c
	add r2, r7, #0x2c
	add r1, r2, r1
	add r0, r3, r0
	add r2, r6, #1
	bl MIi_CpuCopy16
	strh sl, [r7, #0x10]
	ldrh r1, [r5, #0x18]
	add r0, r8, sb
	ldrh r6, [r0, #0x10]
	and r2, r1, #0xf0
	mov r1, r2, asr #3
	add r1, r2, r1, lsr #28
	mov r3, r6, lsl #0x1c
	rsb r2, fp, r1, asr #4
	add r2, r2, r3, lsr #28
	mov r2, r2, lsl #0x10
	mov r2, r2, lsr #0x10
	bic r3, r6, #0xf
	and r2, r2, #0xf
	orr r3, r3, r2
	ldr r2, _027F4B00 ; =0x0380FFF4
	strh r3, [r0, #0x10]
	ldr r3, [r2]
	ldr r2, [r3, #0x560]
	add r1, r2, r1, asr #4
	str r1, [r3, #0x560]
	ldrh r1, [r5, #0x18]
	tst r1, #0x100
	bne _027F4AC8
	mov r1, #0
	strh r1, [r0]
	ldrh r0, [r7, #8]
	bic r0, r0, #0xf0
	add r0, r0, #0x10
	strh r0, [r7, #8]
	ldrh r0, [r7, #0x10]
	add r0, r0, #0x18
	strh r0, [r7, #0x10]
	ldrh r0, [r7, #8]
	ands r0, r0, #0xf
	beq _027F4AA0
	cmp r0, #8
	add r0, r4, #0x188
	bne _027F4AC0
	add r1, r4, #0x1c4
	sub r2, r7, #0x10
	bl MoveHeapBuf
	mov r0, #2
	mov r1, #6
	bl AddTask
	b _027F4AC8
_027F4AA0:
	add r0, r4, #0x188
	add r1, r4, #0x1dc
	sub r2, r7, #0x10
	bl MoveHeapBuf
	mov r0, #1
	mov r1, #7
	bl AddTask
	b _027F4AC8
_027F4AC0:
	sub r1, r7, #0x10
	bl ReleaseHeapBuf
_027F4AC8:
	ldr r0, [sp, #4]
	mov r1, r5
	add r0, r0, #0x6c
	bl ReleaseHeapBuf
	ldr r0, [sp, #4]
	ldrh r0, [r0, #0x74]
	cmp r0, #0
	beq _027F4AF4
	mov r0, #2
	mov r1, #9
	bl AddTask
_027F4AF4:
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027F4B00: .word 0x0380FFF4
_027F4B04: .word 0x000005FC
_027F4B08: .word 0x00000622
_027F4B0C: .word 0x000005E4
	arm_func_end DefragTask

	arm_func_start DefragTimerTask
DefragTimerTask: ; 0x027F4B10
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r4, _027F4B78 ; =0x0380FFF4
	mov r6, #0
	ldr r0, [r4]
	mov r7, #0x18
	add r0, r0, #0xe4
	add r5, r0, #0x400
_027F4B2C:
	mul r1, r6, r7
	ldrh r0, [r5, r1]
	add r1, r5, r1
	cmp r0, #0
	beq _027F4B64
	sub r0, r0, #1
	strh r0, [r1]
	ldrh r0, [r1]
	cmp r0, #0
	bne _027F4B64
	ldr r0, [r4]
	ldr r1, [r1, #0x14]
	add r0, r0, #0x188
	bl ReleaseHeapBuf
_027F4B64:
	add r6, r6, #1
	cmp r6, #3
	blo _027F4B2C
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027F4B78: .word 0x0380FFF4
	arm_func_end DefragTimerTask
