	.include "asm/macros.inc"
	.include "asm/include/wl_ParamCmd.inc"

	.text

	arm_func_start PARAMSET_AllReqCmd
PARAMSET_AllReqCmd: ; 0x027EE0D8
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _027EE1C0 ; =0x0380FFF4
	mov r5, r0
	mov r0, #1
	strh r0, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x4c]
	cmp r1, #0x10
	bne _027EE1B8
	add r0, r5, #0x10
	bl WSetMacAdrs
	mov r4, r0
	ldrh r0, [r5, #0x16]
	bl WSetRetryLimit
	orr r4, r4, r0
	ldrh r0, [r5, #0x18]
	bl WSetEnableChannel
	orr r4, r4, r0
	ldrh r0, [r5, #0x1c]
	bl WSetMode
	orr r4, r4, r0
	ldrh r0, [r5, #0x1e]
	bl WSetRate
	orr r4, r4, r0
	ldrh r0, [r5, #0x20]
	bl WSetWepMode
	orr r4, r4, r0
	ldrh r0, [r5, #0x22]
	bl WSetWepKeyId
	orr r4, r4, r0
	add r0, r5, #0x24
	bl WSetWepKey
	orr r4, r4, r0
	ldrh r0, [r5, #0x74]
	bl WSetBeaconType
	orr r4, r4, r0
	ldrh r0, [r5, #0x76]
	bl WSetBcSsidResponse
	orr r4, r4, r0
	ldrh r0, [r5, #0x78]
	bl WSetBeaconLostThreshold
	orr r4, r4, r0
	ldrh r0, [r5, #0x7a]
	mov r1, #0
	bl WSetActiveZoneTime
	orr r4, r4, r0
	add r0, r5, #0x7c
	bl WSetSsidMask
	orr r4, r4, r0
	ldrh r0, [r5, #0x9c]
	bl WSetPreambleType
	orr r4, r4, r0
	ldrh r0, [r5, #0x9e]
	bl WSetAuthAlgo
	orr r0, r4, r0
_027EE1B8:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027EE1C0: .word 0x0380FFF4
	arm_func_end PARAMSET_AllReqCmd

	arm_func_start PARAMSET_MacAdrsReqCmd
PARAMSET_MacAdrsReqCmd: ; 0x027EE1C4
	stmdb sp!, {r3, lr}
	ldr r2, _027EE200 ; =0x0380FFF4
	mov r3, #1
	strh r3, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x4c]
	cmp r1, #0x10
	bne _027EE1F4
	add r0, r0, #0x10
	bl WSetMacAdrs
	mov r3, r0
_027EE1F4:
	mov r0, r3
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE200: .word 0x0380FFF4
	arm_func_end PARAMSET_MacAdrsReqCmd

	arm_func_start PARAMSET_RetryReqCmd
PARAMSET_RetryReqCmd: ; 0x027EE204
	mov r2, #1
	strh r2, [r1, #2]
	ldr ip, _027EE218 ; =WSetRetryLimit
	ldrh r0, [r0, #0x10]
	bx ip
	.align 2, 0
_027EE218: .word WSetRetryLimit
	arm_func_end PARAMSET_RetryReqCmd

	arm_func_start PARAMSET_EnableChannelReqCmd
PARAMSET_EnableChannelReqCmd: ; 0x027EE21C
	stmdb sp!, {r3, lr}
	ldr r2, _027EE258 ; =0x0380FFF4
	mov r3, #1
	strh r3, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x4c]
	cmp r1, #0x10
	bne _027EE24C
	ldrh r0, [r0, #0x10]
	bl WSetEnableChannel
	mov r3, r0
_027EE24C:
	mov r0, r3
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE258: .word 0x0380FFF4
	arm_func_end PARAMSET_EnableChannelReqCmd

	arm_func_start PARAMSET_ModeReqCmd
PARAMSET_ModeReqCmd: ; 0x027EE25C
	stmdb sp!, {r3, lr}
	ldr r2, _027EE2A8 ; =0x0380FFF4
	mov r3, #1
	strh r3, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r2, [r1, #0x4c]
	cmp r2, #0x20
	movhi r0, r3
	bhi _027EE2A0
	bne _027EE298
	ldrh r1, [r1, #0x56]
	cmp r1, #0
	movne r0, r3
	bne _027EE2A0
_027EE298:
	ldrh r0, [r0, #0x10]
	bl WSetMode
_027EE2A0:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE2A8: .word 0x0380FFF4
	arm_func_end PARAMSET_ModeReqCmd

	arm_func_start PARAMSET_RateReqCmd
PARAMSET_RateReqCmd: ; 0x027EE2AC
	mov r2, #1
	strh r2, [r1, #2]
	ldr ip, _027EE2C0 ; =WSetRate
	ldrh r0, [r0, #0x10]
	bx ip
	.align 2, 0
_027EE2C0: .word WSetRate
	arm_func_end PARAMSET_RateReqCmd

	arm_func_start PARAMSET_WepModeReqCmd
PARAMSET_WepModeReqCmd: ; 0x027EE2C4
	mov r2, #1
	strh r2, [r1, #2]
	ldr ip, _027EE2D8 ; =WSetWepMode
	ldrh r0, [r0, #0x10]
	bx ip
	.align 2, 0
_027EE2D8: .word WSetWepMode
	arm_func_end PARAMSET_WepModeReqCmd

	arm_func_start PARAMSET_WepKeyIdReqCmd
PARAMSET_WepKeyIdReqCmd: ; 0x027EE2DC
	mov r2, #1
	strh r2, [r1, #2]
	ldr ip, _027EE2F0 ; =WSetWepKeyId
	ldrh r0, [r0, #0x10]
	bx ip
	.align 2, 0
_027EE2F0: .word WSetWepKeyId
	arm_func_end PARAMSET_WepKeyIdReqCmd

	arm_func_start PARAMSET_WepKeyReqCmd
PARAMSET_WepKeyReqCmd: ; 0x027EE2F4
	ldr ip, _027EE308 ; =WSetWepKey
	mov r2, #1
	add r0, r0, #0x10
	strh r2, [r1, #2]
	bx ip
	.align 2, 0
_027EE308: .word WSetWepKey
	arm_func_end PARAMSET_WepKeyReqCmd

	arm_func_start PARAMSET_BeaconTypeReqCmd
PARAMSET_BeaconTypeReqCmd: ; 0x027EE30C
	stmdb sp!, {r3, lr}
	ldr r2, _027EE348 ; =0x0380FFF4
	mov r3, #1
	strh r3, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x4c]
	cmp r1, #0x20
	bhi _027EE33C
	ldrh r0, [r0, #0x10]
	bl WSetBeaconType
	mov r3, r0
_027EE33C:
	mov r0, r3
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE348: .word 0x0380FFF4
	arm_func_end PARAMSET_BeaconTypeReqCmd

	arm_func_start PARAMSET_ResBcSsidReqCmd
PARAMSET_ResBcSsidReqCmd: ; 0x027EE34C
	mov r2, #1
	strh r2, [r1, #2]
	ldr ip, _027EE360 ; =WSetBcSsidResponse
	ldrh r0, [r0, #0x10]
	bx ip
	.align 2, 0
_027EE360: .word WSetBcSsidResponse
	arm_func_end PARAMSET_ResBcSsidReqCmd

	arm_func_start PARAMSET_BeaconLostThReqCmd
PARAMSET_BeaconLostThReqCmd: ; 0x027EE364
	mov r2, #1
	strh r2, [r1, #2]
	ldr ip, _027EE378 ; =WSetBeaconLostThreshold
	ldrh r0, [r0, #0x10]
	bx ip
	.align 2, 0
_027EE378: .word WSetBeaconLostThreshold
	arm_func_end PARAMSET_BeaconLostThReqCmd

	arm_func_start PARAMSET_ActiveZoneReqCmd
PARAMSET_ActiveZoneReqCmd: ; 0x027EE37C
	mov r2, #1
	strh r2, [r1, #2]
	ldr ip, _027EE394 ; =WSetActiveZoneTime
	ldrh r0, [r0, #0x10]
	mov r1, #0
	bx ip
	.align 2, 0
_027EE394: .word WSetActiveZoneTime
	arm_func_end PARAMSET_ActiveZoneReqCmd

	arm_func_start PARAMSET_SSIDMaskReqCmd
PARAMSET_SSIDMaskReqCmd: ; 0x027EE398
	ldr ip, _027EE3AC ; =WSetSsidMask
	mov r2, #1
	add r0, r0, #0x10
	strh r2, [r1, #2]
	bx ip
	.align 2, 0
_027EE3AC: .word WSetSsidMask
	arm_func_end PARAMSET_SSIDMaskReqCmd

	arm_func_start PARAMSET_PreambleTypeReqCmd
PARAMSET_PreambleTypeReqCmd: ; 0x027EE3B0
	mov r2, #1
	strh r2, [r1, #2]
	ldr ip, _027EE3C4 ; =WSetPreambleType
	ldrh r0, [r0, #0x10]
	bx ip
	.align 2, 0
_027EE3C4: .word WSetPreambleType
	arm_func_end PARAMSET_PreambleTypeReqCmd

	arm_func_start PARAMSET_AuthAlgoReqCmd
PARAMSET_AuthAlgoReqCmd: ; 0x027EE3C8
	mov r2, #1
	strh r2, [r1, #2]
	ldr ip, _027EE3DC ; =WSetAuthAlgo
	ldrh r0, [r0, #0x10]
	bx ip
	.align 2, 0
_027EE3DC: .word WSetAuthAlgo
	arm_func_end PARAMSET_AuthAlgoReqCmd

	arm_func_start PARAMSET_CCAModeEDThReqCmd
PARAMSET_CCAModeEDThReqCmd: ; 0x027EE3E0
	stmdb sp!, {r3, r4, r5, lr}
	mov r2, #1
	strh r2, [r1, #2]
	mov r5, r0
	ldrh r0, [r5, #0x14]
	cmp r0, #0x3f
	movhi r0, #5
	bhi _027EE424
	ldrh r0, [r5, #0x10]
	ldrh r1, [r5, #0x12]
	bl WSetCCA_ED
	movs r4, r0
	bne _027EE420
	ldrh r1, [r5, #0x14]
	mov r0, #0x2e
	bl BBP_Write
_027EE420:
	mov r0, r4
_027EE424:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end PARAMSET_CCAModeEDThReqCmd

	arm_func_start PARAMSET_LifeTimeReqCmd
PARAMSET_LifeTimeReqCmd: ; 0x027EE42C
	stmdb sp!, {r4, lr}
	ldr ip, _027EE52C ; =0x0380FFF4
	mov r3, #1
	ldr r2, [ip]
	ldr r2, [r2, #0x31c]
	strh r3, [r1, #2]
	ldr r1, [ip]
	ldrh r4, [r0, #0x10]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x22]
	cmp r4, r1
	blo _027EE46C
	rsb r1, r3, #0x10000
	cmp r4, r1
	movne r0, #5
	bne _027EE524
_027EE46C:
	ldrh r3, [r0, #0x14]
	cmp r3, #0x3f
	bls _027EE488
	ldr r1, _027EE530 ; =0x0000FFFF
	cmp r3, r1
	movne r0, #5
	bne _027EE524
_027EE488:
	ldr r1, _027EE530 ; =0x0000FFFF
	cmp r4, r1
	bne _027EE4DC
	ldr ip, _027EE52C ; =0x0380FFF4
	mov r4, #1
	mov r3, #0x1c
	b _027EE4C4
_027EE4A4:
	mla lr, r4, r3, r2
	ldrh r1, [r0, #0x12]
	add r4, r4, #1
	strh r1, [lr, #0x1a]
	ldrh r1, [lr, #0x18]
	cmp r1, #0
	ldrneh r1, [r0, #0x12]
	strneh r1, [lr, #0x18]
_027EE4C4:
	ldr r1, [ip]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x22]
	cmp r4, r1
	blo _027EE4A4
	b _027EE510
_027EE4DC:
	cmp r4, #0
	beq _027EE510
	mov r1, #0x1c
	mla r3, r4, r1, r2
	ldrh lr, [r0, #0x12]
	add ip, r2, #0x18
	strh lr, [r3, #0x1a]
	ldrh r2, [r0, #0x10]
	mul r3, r2, r1
	ldrh r1, [ip, r3]
	cmp r1, #0
	ldrneh r1, [r0, #0x12]
	strneh r1, [ip, r3]
_027EE510:
	ldrh r0, [r0, #0x14]
	cmp r0, #0
	beq _027EE520
	bl WSetFrameLifeTime
_027EE520:
	mov r0, #0
_027EE524:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EE52C: .word 0x0380FFF4
_027EE530: .word 0x0000FFFF
	arm_func_end PARAMSET_LifeTimeReqCmd

	arm_func_start PARAMSET_MaxConnReqCmd
PARAMSET_MaxConnReqCmd: ; 0x027EE534
	ldr r2, _027EE588 ; =0x0380FFF4
	mov r3, #1
	strh r3, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x4c]
	cmp r1, #0x20
	movhi r0, r3
	bxhi lr
	ldrh r1, [r0, #0x10]
	add r1, r1, #1
	strh r1, [r0, #0x10]
	ldr r1, [r2]
	ldrh r2, [r0, #0x10]
	add r0, r1, #0x300
	ldrh r1, [r0, #0x20]
	cmp r2, r1
	movhi r0, #5
	strlsh r2, [r0, #0x22]
	movls r0, #0
	bx lr
	.align 2, 0
_027EE588: .word 0x0380FFF4
	arm_func_end PARAMSET_MaxConnReqCmd

	arm_func_start PARAMSET_MainAntennaReqCmd
PARAMSET_MainAntennaReqCmd: ; 0x027EE58C
	stmdb sp!, {r3, lr}
	ldr r2, _027EE5C8 ; =0x0380FFF4
	mov r3, #1
	strh r3, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x4c]
	cmp r1, #0x10
	blo _027EE5BC
	ldrh r0, [r0, #0x10]
	bl WSetMainAntenna
	mov r3, r0
_027EE5BC:
	mov r0, r3
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE5C8: .word 0x0380FFF4
	arm_func_end PARAMSET_MainAntennaReqCmd

	arm_func_start PARAMSET_DiversityReqCmd
PARAMSET_DiversityReqCmd: ; 0x027EE5CC
	stmdb sp!, {r3, lr}
	ldr r2, _027EE608 ; =0x0380FFF4
	mov r3, r0
	mov r0, #1
	strh r0, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x4c]
	cmp r1, #0x10
	blo _027EE600
	ldrh r0, [r3, #0x10]
	ldrh r1, [r3, #0x12]
	bl WSetDiversity
_027EE600:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE608: .word 0x0380FFF4
	arm_func_end PARAMSET_DiversityReqCmd

	arm_func_start PARAMSET_BcnSendRecvIndReqCmd
PARAMSET_BcnSendRecvIndReqCmd: ; 0x027EE60C
	stmdb sp!, {r3, lr}
	ldr r2, _027EE648 ; =0x0380FFF4
	mov r3, #1
	strh r3, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x4c]
	cmp r1, #0x10
	blo _027EE63C
	ldrh r0, [r0, #0x10]
	bl WSetBeaconSendRecvIndicate
	mov r3, r0
_027EE63C:
	mov r0, r3
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE648: .word 0x0380FFF4
	arm_func_end PARAMSET_BcnSendRecvIndReqCmd

	arm_func_start PARAMSET_NullKeyModeReqCmd
PARAMSET_NullKeyModeReqCmd: ; 0x027EE64C
	stmdb sp!, {r3, lr}
	ldr r2, _027EE688 ; =0x0380FFF4
	mov r3, #1
	strh r3, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x4c]
	cmp r1, #0x10
	blo _027EE67C
	ldrh r0, [r0, #0x10]
	bl WSetNullKeyMode
	mov r3, r0
_027EE67C:
	mov r0, r3
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE688: .word 0x0380FFF4
	arm_func_end PARAMSET_NullKeyModeReqCmd

	arm_func_start PARAMSET_BSSIDReqCmd
PARAMSET_BSSIDReqCmd: ; 0x027EE68C
	ldr ip, _027EE6A0 ; =WSetBssid
	mov r2, #1
	add r0, r0, #0x10
	strh r2, [r1, #2]
	bx ip
	.align 2, 0
_027EE6A0: .word WSetBssid
	arm_func_end PARAMSET_BSSIDReqCmd

	arm_func_start PARAMSET_SSIDReqCmd
PARAMSET_SSIDReqCmd: ; 0x027EE6A4
	mov r2, #1
	strh r2, [r1, #2]
	mov r1, r0
	ldrh r0, [r1, #0x10]
	ldr ip, _027EE6C0 ; =WSetSsid
	add r1, r1, #0x12
	bx ip
	.align 2, 0
_027EE6C0: .word WSetSsid
	arm_func_end PARAMSET_SSIDReqCmd

	arm_func_start PARAMSET_BeaconPeriodReqCmd
PARAMSET_BeaconPeriodReqCmd: ; 0x027EE6C4
	stmdb sp!, {r3, lr}
	ldr r2, _027EE6FC ; =0x0380FFF4
	mov r3, #1
	strh r3, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x2e]
	cmp r1, #1
	movne r0, #0xb
	bne _027EE6F4
	ldrh r0, [r0, #0x10]
	bl WSetBeaconPeriod
_027EE6F4:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE6FC: .word 0x0380FFF4
	arm_func_end PARAMSET_BeaconPeriodReqCmd

	arm_func_start PARAMSET_DTIMPeriodReqCmd
PARAMSET_DTIMPeriodReqCmd: ; 0x027EE700
	stmdb sp!, {r3, lr}
	ldr r2, _027EE738 ; =0x0380FFF4
	mov r3, #1
	strh r3, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x2e]
	cmp r1, #1
	movne r0, #0xb
	bne _027EE730
	ldrh r0, [r0, #0x10]
	bl WSetDTIMPeriod
_027EE730:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE738: .word 0x0380FFF4
	arm_func_end PARAMSET_DTIMPeriodReqCmd

	arm_func_start PARAMSET_ListenIntervalReqCmd
PARAMSET_ListenIntervalReqCmd: ; 0x027EE73C
	stmdb sp!, {r3, lr}
	ldr r2, _027EE778 ; =0x0380FFF4
	mov r3, #1
	strh r3, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x2e]
	cmp r1, #2
	cmpne r1, #3
	movne r0, #0xb
	bne _027EE770
	ldrh r0, [r0, #0x10]
	bl WSetListenInterval
_027EE770:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE778: .word 0x0380FFF4
	arm_func_end PARAMSET_ListenIntervalReqCmd

	arm_func_start PARAMSET_GameInfoReqCmd
PARAMSET_GameInfoReqCmd: ; 0x027EE77C
	stmdb sp!, {r3, lr}
	ldr r2, _027EE7DC ; =0x0380FFF4
	mov r3, #1
	strh r3, [r1, #2]
	ldr r1, [r2]
	mov r3, r0
	add r0, r1, #0x300
	ldrh r0, [r0, #0x2e]
	cmp r0, #1
	movne r0, #0xb
	bne _027EE7D4
	ldrh r0, [r3, #0x10]
	ldrh r2, [r3, #0xe]
	add r1, r0, #1
	add r1, r1, r1, lsr #31
	mov r1, r1, asr #1
	add r1, r1, #1
	cmp r2, r1
	movlt r0, #4
	blt _027EE7D4
	add r1, r3, #0x12
	bl WSetGameInfo
_027EE7D4:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE7DC: .word 0x0380FFF4
	arm_func_end PARAMSET_GameInfoReqCmd

	arm_func_start PARAMGET_AllReqCmd
PARAMGET_AllReqCmd: ; 0x027EE7E0
	stmdb sp!, {r4, lr}
	ldr r0, _027EE914 ; =0x0380FFF4
	mov r4, r1
	mov r1, #0x21
	strh r1, [r4, #2]
	ldr r1, [r0]
	add r0, r4, #6
	add r1, r1, #0x324
	bl sub_027EA0E0
	ldr r0, _027EE914 ; =0x0380FFF4
	add r1, r4, #0x22
	ldr r3, [r0]
	mov r2, #0x20
	add r3, r3, #0x300
	ldrh r3, [r3, #0x2a]
	strh r3, [r4, #0xc]
	ldr r3, [r0]
	add r3, r3, #0x300
	ldrh r3, [r3, #0x2c]
	strh r3, [r4, #0xe]
	ldr r3, [r0]
	add r3, r3, #0x300
	ldrh r3, [r3, #0xbe]
	strh r3, [r4, #0x10]
	ldr r3, [r0]
	add r3, r3, #0x300
	ldrh r3, [r3, #0x2e]
	strh r3, [r4, #0x12]
	ldr r3, [r0]
	add r3, r3, #0x300
	ldrh r3, [r3, #0x30]
	strh r3, [r4, #0x14]
	ldr r3, [r0]
	add r3, r3, #0x300
	ldrh r3, [r3, #0x34]
	strh r3, [r4, #0x16]
	ldr r3, [r0]
	add r3, r3, #0x300
	ldrh r3, [r3, #0x36]
	strh r3, [r4, #0x18]
	ldr r3, [r0]
	add r3, r3, #0x300
	ldrh r3, [r3, #0x3a]
	mov r3, r3, lsl #0x1f
	mov r3, r3, lsr #0x1f
	strh r3, [r4, #0x1a]
	ldr r3, [r0]
	add r3, r3, #0x300
	ldrh r3, [r3, #0x3a]
	mov r3, r3, lsl #0x1e
	mov r3, r3, lsr #0x1f
	strh r3, [r4, #0x1c]
	ldr r3, [r0]
	add r3, r3, #0x300
	ldrh r3, [r3, #0xc2]
	strh r3, [r4, #0x1e]
	ldr r3, [r0]
	add r3, r3, #0x300
	ldrh r3, [r3, #0x3c]
	strh r3, [r4, #0x20]
	ldr r0, [r0]
	add r0, r0, #0x384
	bl MIi_CpuCopy16
	ldr r2, _027EE914 ; =0x0380FFF4
	mov r0, #0
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x3a]
	mov r1, r1, lsl #0x1d
	mov r1, r1, lsr #0x1f
	strh r1, [r4, #0x42]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x32]
	strh r1, [r4, #0x44]
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EE914: .word 0x0380FFF4
	arm_func_end PARAMGET_AllReqCmd

	arm_func_start PARAMGET_MacAdrsReqCmd
PARAMGET_MacAdrsReqCmd: ; 0x027EE918
	stmdb sp!, {r3, lr}
	ldr r0, _027EE944 ; =0x0380FFF4
	mov r2, #4
	strh r2, [r1, #2]
	ldr r2, [r0]
	add r0, r1, #6
	add r1, r2, #0x324
	bl sub_027EA0E0
	mov r0, #0
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EE944: .word 0x0380FFF4
	arm_func_end PARAMGET_MacAdrsReqCmd

	arm_func_start PARAMGET_RetryReqCmd
PARAMGET_RetryReqCmd: ; 0x027EE948
	ldr r0, _027EE96C ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x2a]
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EE96C: .word 0x0380FFF4
	arm_func_end PARAMGET_RetryReqCmd

	arm_func_start PARAMGET_EnableChannelReqCmd
PARAMGET_EnableChannelReqCmd: ; 0x027EE970
	ldr r3, _027EE9A4 ; =0x0380FFF4
	mov r0, #3
	strh r0, [r1, #2]
	ldr r2, [r3]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x2c]
	strh r2, [r1, #6]
	ldr r2, [r3]
	add r2, r2, #0x300
	ldrh r2, [r2, #0xbe]
	strh r2, [r1, #8]
	bx lr
	.align 2, 0
_027EE9A4: .word 0x0380FFF4
	arm_func_end PARAMGET_EnableChannelReqCmd

	arm_func_start PARAMGET_ModeReqCmd
PARAMGET_ModeReqCmd: ; 0x027EE9A8
	ldr r0, _027EE9CC ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x2e]
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EE9CC: .word 0x0380FFF4
	arm_func_end PARAMGET_ModeReqCmd

	arm_func_start PARAMGET_RateReqCmd
PARAMGET_RateReqCmd: ; 0x027EE9D0
	ldr r0, _027EE9F4 ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x30]
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EE9F4: .word 0x0380FFF4
	arm_func_end PARAMGET_RateReqCmd

	arm_func_start PARAMGET_WepModeReqCmd
PARAMGET_WepModeReqCmd: ; 0x027EE9F8
	ldr r0, _027EEA1C ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x34]
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEA1C: .word 0x0380FFF4
	arm_func_end PARAMGET_WepModeReqCmd

	arm_func_start PARAMGET_WepKeyIdReqCmd
PARAMGET_WepKeyIdReqCmd: ; 0x027EEA20
	ldr r0, _027EEA44 ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x36]
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEA44: .word 0x0380FFF4
	arm_func_end PARAMGET_WepKeyIdReqCmd

	arm_func_start PARAMGET_BeaconTypeReqCmd
PARAMGET_BeaconTypeReqCmd: ; 0x027EEA48
	ldr r0, _027EEA74 ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x3a]
	mov r2, r2, lsl #0x1f
	mov r2, r2, lsr #0x1f
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEA74: .word 0x0380FFF4
	arm_func_end PARAMGET_BeaconTypeReqCmd

	arm_func_start PARAMGET_ResBcSsidReqCmd
PARAMGET_ResBcSsidReqCmd: ; 0x027EEA78
	ldr r0, _027EEAA4 ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x3a]
	mov r2, r2, lsl #0x1e
	mov r2, r2, lsr #0x1f
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEAA4: .word 0x0380FFF4
	arm_func_end PARAMGET_ResBcSsidReqCmd

	arm_func_start PARAMGET_BeaconLostThReqCmd
PARAMGET_BeaconLostThReqCmd: ; 0x027EEAA8
	ldr r0, _027EEACC ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0xc2]
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEACC: .word 0x0380FFF4
	arm_func_end PARAMGET_BeaconLostThReqCmd

	arm_func_start PARAMGET_ActiveZoneReqCmd
PARAMGET_ActiveZoneReqCmd: ; 0x027EEAD0
	ldr r0, _027EEAF4 ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x3c]
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEAF4: .word 0x0380FFF4
	arm_func_end PARAMGET_ActiveZoneReqCmd

	arm_func_start PARAMGET_SSIDMaskReqCmd
PARAMGET_SSIDMaskReqCmd: ; 0x027EEAF8
	ldr r0, _027EEB30 ; =0x0380FFF4
	mov r2, #0x11
	strh r2, [r1, #2]
	ldr r0, [r0]
	add r3, r1, #6
	add r2, r0, #0x384
	mov r1, #0
_027EEB14:
	ldrh r0, [r2], #2
	add r1, r1, #1
	cmp r1, #0x10
	strh r0, [r3], #2
	blo _027EEB14
	mov r0, #0
	bx lr
	.align 2, 0
_027EEB30: .word 0x0380FFF4
	arm_func_end PARAMGET_SSIDMaskReqCmd

	arm_func_start PARAMGET_PreambleTypeReqCmd
PARAMGET_PreambleTypeReqCmd: ; 0x027EEB34
	ldr r0, _027EEB60 ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x3a]
	mov r2, r2, lsl #0x1d
	mov r2, r2, lsr #0x1f
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEB60: .word 0x0380FFF4
	arm_func_end PARAMGET_PreambleTypeReqCmd

	arm_func_start PARAMGET_AuthAlgoReqCmd
PARAMGET_AuthAlgoReqCmd: ; 0x027EEB64
	ldr r0, _027EEB88 ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x32]
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEB88: .word 0x0380FFF4
	arm_func_end PARAMGET_AuthAlgoReqCmd

	arm_func_start PARAMGET_CCAModeEDThReqCmd
PARAMGET_CCAModeEDThReqCmd: ; 0x027EEB8C
	stmdb sp!, {r4, lr}
	mov r4, r1
	mov r0, #4
	strh r0, [r4, #2]
	mov r0, #0x13
	bl BBP_Read
	strh r0, [r4, #6]
	mov r0, #0x35
	bl BBP_Read
	strh r0, [r4, #8]
	mov r0, #0x2e
	bl BBP_Read
	strh r0, [r4, #0xa]
	mov r0, #0
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end PARAMGET_CCAModeEDThReqCmd

	arm_func_start PARAMGET_MaxConnReqCmd
PARAMGET_MaxConnReqCmd: ; 0x027EEBCC
	ldr r0, _027EEBF4 ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x22]
	sub r2, r2, #1
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEBF4: .word 0x0380FFF4
	arm_func_end PARAMGET_MaxConnReqCmd

	arm_func_start PARAMGET_MainAntennaReqCmd
PARAMGET_MainAntennaReqCmd: ; 0x027EEBF8
	ldr r0, _027EEC30 ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r2, [r0, #0x4c]
	cmp r2, #0x10
	movlo r0, #1
	ldrhsh r2, [r0, #0x3a]
	movhs r0, #0
	movhs r2, r2, lsl #0x1c
	movhs r2, r2, lsr #0x1f
	strhsh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEC30: .word 0x0380FFF4
	arm_func_end PARAMGET_MainAntennaReqCmd

	arm_func_start PARAMGET_DiversityReqCmd
PARAMGET_DiversityReqCmd: ; 0x027EEC34
	ldr r3, _027EEC90 ; =0x0380FFF4
	mov r0, #3
	strh r0, [r1, #2]
	ldr r0, [r3]
	add r0, r0, #0x300
	ldrh r2, [r0, #0x4c]
	cmp r2, #0x10
	movlo r0, #1
	bxlo lr
	ldrh r2, [r0, #0x3a]
	mov r0, #0
	mov r2, r2, lsl #0x1b
	mov r2, r2, lsr #0x1f
	strh r2, [r1, #6]
	ldr r2, [r3]
	add r2, r2, #0x300
	ldrh r3, [r2, #0x3a]
	mov r2, r3, lsl #0x1c
	mov r3, r3, lsl #0x1a
	mov r2, r2, lsr #0x1f
	eor r2, r2, r3, lsr #31
	strh r2, [r1, #8]
	bx lr
	.align 2, 0
_027EEC90: .word 0x0380FFF4
	arm_func_end PARAMGET_DiversityReqCmd

	arm_func_start PARAMGET_BcnSendRecvIndReqCmd
PARAMGET_BcnSendRecvIndReqCmd: ; 0x027EEC94
	ldr r0, _027EECCC ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r2, [r0, #0x4c]
	cmp r2, #0x10
	movlo r0, #1
	ldrhsh r2, [r0, #0x3a]
	movhs r0, #0
	movhs r2, r2, lsl #0x19
	movhs r2, r2, lsr #0x1f
	strhsh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EECCC: .word 0x0380FFF4
	arm_func_end PARAMGET_BcnSendRecvIndReqCmd

	arm_func_start PARAMGET_NullKeyModeReqCmd
PARAMGET_NullKeyModeReqCmd: ; 0x027EECD0
	ldr r0, _027EED08 ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r2, [r0, #0x4c]
	cmp r2, #0x10
	movlo r0, #1
	ldrhsh r2, [r0, #0x3a]
	movhs r0, #0
	movhs r2, r2, lsl #0x18
	movhs r2, r2, lsr #0x1f
	strhsh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EED08: .word 0x0380FFF4
	arm_func_end PARAMGET_NullKeyModeReqCmd

	arm_func_start PARAMGET_BSSIDReqCmd
PARAMGET_BSSIDReqCmd: ; 0x027EED0C
	stmdb sp!, {r3, lr}
	ldr r0, _027EED38 ; =0x0380FFF4
	mov r2, #4
	strh r2, [r1, #2]
	ldr r2, [r0]
	add r0, r1, #6
	add r1, r2, #0x3a8
	bl sub_027EA0E0
	mov r0, #0
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EED38: .word 0x0380FFF4
	arm_func_end PARAMGET_BSSIDReqCmd

	arm_func_start PARAMGET_SSIDReqCmd
PARAMGET_SSIDReqCmd: ; 0x027EED3C
	ldr r2, _027EED84 ; =0x0380FFF4
	mov r0, #0x12
	strh r0, [r1, #2]
	ldr r0, [r2]
	add ip, r1, #8
	add r0, r0, #0x300
	ldrh r0, [r0, #0x62]
	mov r3, #0
	strh r0, [r1, #6]
	ldr r0, [r2]
	add r1, r0, #0x364
_027EED68:
	ldrh r0, [r1], #2
	add r3, r3, #2
	cmp r3, #0x20
	strh r0, [ip], #2
	blo _027EED68
	mov r0, #0
	bx lr
	.align 2, 0
_027EED84: .word 0x0380FFF4
	arm_func_end PARAMGET_SSIDReqCmd

	arm_func_start PARAMGET_BeaconPeriodReqCmd
PARAMGET_BeaconPeriodReqCmd: ; 0x027EED88
	ldr r0, _027EEDAC ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0xb2]
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEDAC: .word 0x0380FFF4
	arm_func_end PARAMGET_BeaconPeriodReqCmd

	arm_func_start PARAMGET_DTIMPeriodReqCmd
PARAMGET_DTIMPeriodReqCmd: ; 0x027EEDB0
	ldr r0, _027EEDD4 ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0xb8]
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEDD4: .word 0x0380FFF4
	arm_func_end PARAMGET_DTIMPeriodReqCmd

	arm_func_start PARAMGET_ListenIntervalReqCmd
PARAMGET_ListenIntervalReqCmd: ; 0x027EEDD8
	ldr r0, _027EEDFC ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0xb4]
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EEDFC: .word 0x0380FFF4
	arm_func_end PARAMGET_ListenIntervalReqCmd

	arm_func_start PARAMGET_GameInfoReqCmd
PARAMGET_GameInfoReqCmd: ; 0x027EEE00
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r1
	ldrh r0, [r4, #2]
	ldr r1, _027EEED4 ; =0x0380FFF4
	cmp r0, #1
	ldrhi r0, _027EEED4 ; =0x0380FFF4
	ldrhi r0, [r0]
	addhi r0, r0, #0x300
	ldrhih r0, [r0, #0xe4]
	strhih r0, [r4, #6]
	ldrh r0, [r4, #2]
	ldr r3, [r1]
	sub r1, r0, #2
	add r0, r3, #0x300
	ldrh r2, [r0, #0xe4]
	cmp r2, r1, lsl #1
	movgt r0, #4
	bgt _027EEECC
	ldrh r2, [r4, #6]
	cmp r2, #0
	beq _027EEEB0
	ldrh r0, [r0, #0xe6]
	tst r0, #1
	ldr r0, [r3, #0x3e0]
	beq _027EEEA4
	add r6, r4, #8
	add r5, r0, #1
	mov r7, #0
	b _027EEE94
_027EEE74:
	mov r0, r5
	bl WL_ReadByte
	mov r1, r0
	mov r0, r6
	bl WL_WriteByte
	add r6, r6, #1
	add r5, r5, #1
	add r7, r7, #1
_027EEE94:
	ldrh r0, [r4, #6]
	cmp r7, r0
	blo _027EEE74
	b _027EEEB0
_027EEEA4:
	add r1, r4, #8
	add r2, r2, #1
	bl MIi_CpuCopy16
_027EEEB0:
	ldrh r1, [r4, #6]
	mov r0, #0
	add r1, r1, #1
	add r1, r1, r1, lsr #31
	mov r1, r1, asr #1
	add r1, r1, #2
	strh r1, [r4, #2]
_027EEECC:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027EEED4: .word 0x0380FFF4
	arm_func_end PARAMGET_GameInfoReqCmd
