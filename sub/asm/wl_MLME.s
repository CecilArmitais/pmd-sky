	.include "asm/macros.inc"
	.include "asm/include/wl_MLME.inc"

	.text

	arm_func_start MLME_ResetReqCmd
MLME_ResetReqCmd: ; 0x027EC700
	stmdb sp!, {r4, lr}
	mov r2, #1
	strh r2, [r1, #2]
	mov r4, r0
	ldrh r0, [r4, #0x10]
	cmp r0, #1
	movhi r0, #5
	bhi _027EC738
	bl WStop
	ldrh r0, [r4, #0x10]
	cmp r0, #1
	bne _027EC734
	bl WInitCounter
_027EC734:
	mov r0, #0
_027EC738:
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end MLME_ResetReqCmd

	arm_func_start MLME_PwrMgtReqCmd
MLME_PwrMgtReqCmd: ; 0x027EC740
	stmdb sp!, {r4, lr}
	mov r2, #9
	strh r2, [r1, #2]
	mov r4, r0
	ldrh r0, [r4, #0x10]
	cmp r0, #1
	movhi r0, #5
	bhi _027EC7DC
	ldrh r1, [r4, #0x12]
	cmp r1, #1
	movhi r0, #5
	bhi _027EC7DC
	ldrh r1, [r4, #0x14]
	cmp r1, #1
	movhi r0, #5
	bhi _027EC7DC
	bl WSetPowerMgtMode
	ldrh r0, [r4, #0x10]
	cmp r0, #1
	bne _027EC7C8
	ldrh r0, [r4, #0x12]
	cmp r0, #1
	bne _027EC7A8
	ldr r0, _027EC7E4 ; =0x00008001
	bl WSetForcePowerState
	b _027EC7B0
_027EC7A8:
	mov r0, #0
	bl WSetForcePowerState
_027EC7B0:
	ldr r0, _027EC7E8 ; =0x0380FFF4
	ldrh r1, [r4, #0x14]
	ldr r0, [r0]
	add r0, r0, #0x300
	strh r1, [r0, #0x58]
	b _027EC7D8
_027EC7C8:
	mov r0, #0x8000
	bl WSetForcePowerState
	mov r0, #2
	bl WSetPowerState
_027EC7D8:
	mov r0, #0
_027EC7DC:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EC7E4: .word 0x00008001
_027EC7E8: .word 0x0380FFF4
	arm_func_end MLME_PwrMgtReqCmd

	arm_func_start MLME_ScanReqCmd
MLME_ScanReqCmd: ; 0x027EC7EC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r2, _027EC928 ; =0x0380FFF4
	mov r5, r1
	ldr r3, [r2]
	ldrh r2, [r5, #2]
	add r1, r3, #4
	add r4, r1, #0x400
	sub r1, r2, #3
	strh r1, [r4, #4]
	mov r1, #3
	strh r1, [r5, #2]
	add r1, r3, #0x300
	ldrh r1, [r1, #0x2e]
	mov r6, r0
	cmp r1, #1
	cmpne r1, #3
	cmpne r1, #2
	movne r0, #0xb
	bne _027EC920
	ldr r0, _027EC928 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x4c]
	cmp r0, #0x20
	movlo r0, #1
	blo _027EC920
	ldrh r0, [r6, #0x16]
	cmp r0, #0x20
	movhi r0, #5
	bhi _027EC920
	ldrh r0, [r6, #0x38]
	cmp r0, #1
	movhi r0, #5
	bhi _027EC920
	add r0, r6, #0x3a
	bl WL_ReadByte
	cmp r0, #0
	moveq r0, #5
	beq _027EC920
	ldrh r0, [r6, #0x4a]
	cmp r0, #0x3e8
	movhi r0, #5
	bhi _027EC920
	cmp r0, #0xa
	movlo r0, #5
	blo _027EC920
	ldrh r0, [r6, #0x4c]
	cmp r0, #0x10
	movhi r0, #5
	bhi _027EC920
	mov r8, #0
	add r7, r6, #0x3a
	b _027EC8E4
_027EC8C0:
	add r0, r7, r8
	bl WL_ReadByte
	cmp r0, #0
	beq _027EC8EC
	bl CheckEnableChannel
	cmp r0, #0
	moveq r0, #5
	beq _027EC920
	add r8, r8, #1
_027EC8E4:
	cmp r8, #0x10
	blo _027EC8C0
_027EC8EC:
	add r0, r6, #0x10
	bl WSetBssid
	ldrh r0, [r6, #0x16]
	add r1, r6, #0x18
	bl WSetSsid
	str r6, [r4, #0x18]
	str r5, [r4, #0x1c]
	mov r2, #0x10
	mov r0, #2
	mov r1, #0
	strh r2, [r4]
	bl AddTask
	mov r0, #0x80
_027EC920:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_027EC928: .word 0x0380FFF4
	arm_func_end MLME_ScanReqCmd

	arm_func_start MLME_JoinReqCmd
MLME_JoinReqCmd: ; 0x027EC92C
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _027ECADC ; =0x0380FFF4
	mov r5, r1
	ldr r3, [r2]
	mov r1, #5
	strh r1, [r5, #2]
	add r1, r3, #0x300
	ldrh r2, [r1, #0x2e]
	add r1, r3, #4
	mov r6, r0
	cmp r2, #3
	add r0, r3, #0x344
	cmpne r2, #2
	add r4, r1, #0x400
	movne r0, #0xb
	bne _027ECAD4
	ldrh r0, [r0, #8]
	cmp r0, #0x20
	movlo r0, #1
	blo _027ECAD4
	mov r0, #0x20
	bl WSetStaState
	ldrh r0, [r6, #0x18]
	tst r0, #1
	movne r0, #5
	bne _027ECAD4
	ldrh r0, [r6, #0x1e]
	cmp r0, #0
	moveq r0, #5
	beq _027ECAD4
	cmp r0, #0x20
	movhi r0, #5
	bhi _027ECAD4
	ldrh r0, [r6, #0x46]
	cmp r0, #0xa
	movlo r0, #5
	blo _027ECAD4
	cmp r0, #0x3e8
	movhi r0, #5
	bhi _027ECAD4
	ldrh r0, [r6, #0x48]
	cmp r0, #0xff
	movhi r0, #5
	bhi _027ECAD4
	ldrh r0, [r6, #0x4a]
	ldr r1, _027ECAE0 ; =0x0000FFF0
	tst r0, r1
	movne r0, #5
	bne _027ECAD4
	bl CheckEnableChannel
	cmp r0, #0
	moveq r0, #5
	beq _027ECAD4
	ldrh r2, [r6, #0x42]
	mov r0, #0x1000
	rsb r0, r0, #0
	tst r2, r0
	movne r0, #5
	bne _027ECAD4
	ldrh r1, [r6, #0x44]
	tst r1, r0
	movne r0, #5
	bne _027ECAD4
	cmp r2, #0
	moveq r0, #5
	beq _027ECAD4
	orrs r0, r1, r2
	moveq r0, #5
	beq _027ECAD4
	ldrh r0, [r6, #0x10]
	cmp r0, #0x7d0
	movhi r0, #5
	bhi _027ECAD4
	mov r0, #0
	bl FLASH_VerifyCheckSum
	cmp r0, #0
	movne r0, #0xe
	bne _027ECAD4
	ldrh r0, [r6, #0x40]
	tst r0, #0x20
	beq _027ECA7C
	mov r0, #1
	bl WSetPreambleType
	b _027ECA84
_027ECA7C:
	mov r0, #0
	bl WSetPreambleType
_027ECA84:
	add r0, r6, #0x18
	bl WSetBssid
	ldrh r0, [r6, #0x1e]
	add r1, r6, #0x20
	bl WSetSsid
	ldrh r0, [r6, #0x46]
	bl WSetBeaconPeriod
	ldrh r0, [r6, #0x4a]
	mov r1, #0
	bl WSetChannel
	add r0, r6, #0x42
	bl WSetRateSet
	str r6, [r4, #0x18]
	str r5, [r4, #0x1c]
	mov r2, #0x20
	mov r0, #2
	mov r1, #1
	strh r2, [r4]
	bl AddTask
	mov r0, #0x80
_027ECAD4:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027ECADC: .word 0x0380FFF4
_027ECAE0: .word 0x0000FFF0
	arm_func_end MLME_JoinReqCmd

	arm_func_start MLME_AuthReqCmd
MLME_AuthReqCmd: ; 0x027ECAE4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _027ECBB4 ; =0x0380FFF4
	mov r5, r1
	ldr r3, [r2]
	mov r1, #6
	strh r1, [r5, #2]
	add r1, r3, #0x300
	ldrh r2, [r1, #0x2e]
	add r1, r3, #4
	mov r6, r0
	cmp r2, #3
	add r0, r3, #0x344
	cmpne r2, #2
	add r4, r1, #0x400
	movne r0, #0xb
	bne _027ECBAC
	ldrh r0, [r0, #8]
	cmp r0, #0x20
	movlo r0, #1
	blo _027ECBAC
	ldrh r0, [r6, #0x10]
	tst r0, #1
	movne r0, #5
	bne _027ECBAC
	ldrh r0, [r6, #0x16]
	cmp r0, #1
	movhi r0, #5
	bhi _027ECBAC
	ldrh r0, [r6, #0x18]
	cmp r0, #0x7d0
	movhi r0, #5
	bhi _027ECBAC
	cmp r0, #0xa
	movlo r0, #5
	blo _027ECBAC
	mov r0, #0x20
	bl WSetStaState
	str r6, [r4, #0x18]
	str r5, [r4, #0x1c]
	mov r0, #0x30
	strh r0, [r4]
	ldr r1, [r4, #0x18]
	add r0, r5, #8
	ldrh r1, [r1, #0x16]
	strh r1, [r5, #0xe]
	ldr r1, [r4, #0x18]
	add r1, r1, #0x10
	bl sub_027EA0E0
	bl MLME_AuthTask
	mov r0, #0x80
_027ECBAC:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027ECBB4: .word 0x0380FFF4
	arm_func_end MLME_AuthReqCmd

	arm_func_start MLME_DeAuthReqCmd
MLME_DeAuthReqCmd: ; 0x027ECBB8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r3, _027ECCE8 ; =0x0380FFF4
	mov r6, r1
	ldr r2, [r3]
	mov r1, #4
	strh r1, [r6, #2]
	ldr r3, [r3]
	add r1, r2, #4
	add r2, r3, #0x300
	ldrh r2, [r2, #0x2e]
	mov r7, r0
	cmp r2, #3
	cmpne r2, #2
	cmpne r2, #1
	add r5, r1, #0x400
	movne r0, #0xb
	bne _027ECCE0
	add r0, r3, #0x300
	ldrh r0, [r0, #0x4c]
	cmp r0, #0x30
	movlo r0, #1
	blo _027ECCE0
	add r0, r2, #0xfe
	add r0, r0, #0xff00
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, #1
	bhi _027ECC38
	ldrh r0, [r7, #0x10]
	tst r0, #1
	movne r0, #5
	bne _027ECCE0
_027ECC38:
	add r0, r6, #6
	add r1, r7, #0x10
	bl sub_027EA0E0
	ldrh r1, [r7, #0x16]
	add r0, r6, #6
	mov r2, #0
	bl MakeDeAuthFrame
	movs r4, r0
	moveq r0, #8
	beq _027ECCE0
	str r7, [r5, #0x18]
	str r6, [r5, #0x1c]
	str r4, [r5, #4]
	mov r0, #0x41
	strh r0, [r5]
	ldrh r0, [r7, #0x10]
	tst r0, #1
	beq _027ECCCC
	ldr r2, _027ECCE8 ; =0x0380FFF4
	sub r1, r4, #0x10
	ldr r0, [r2]
	ldr r0, [r0, #0x3ec]
	strh r0, [r4, #4]
	ldr r0, [r2]
	add r0, r0, #0x188
	bl CAM_AddBcFrame
	ldr r0, _027ECCE8 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x500
	ldrh r1, [r0, #0x32]
	ldrh r2, [r0, #0x2e]
	mvn r0, r1
	tst r2, r0
	bne _027ECCDC
	mov r0, #2
	bl TxqPri
	b _027ECCDC
_027ECCCC:
	add r0, r7, #0x10
	bl DeleteTxFrameByAdrs
	mov r0, r4
	bl TxManCtrlFrame
_027ECCDC:
	mov r0, #0x80
_027ECCE0:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027ECCE8: .word 0x0380FFF4
	arm_func_end MLME_DeAuthReqCmd

	arm_func_start MLME_AssReqCmd
MLME_AssReqCmd: ; 0x027ECCEC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r2, _027ECDC0 ; =0x0380FFF4
	mov r6, r1
	ldr r3, [r2]
	mov r1, #3
	strh r1, [r6, #2]
	add r1, r3, #0x300
	ldrh r2, [r1, #0x2e]
	add r1, r3, #4
	cmp r2, #3
	mov r7, r0
	cmpne r2, #2
	add r4, r3, #0x344
	add r5, r1, #0x400
	movne r0, #0xb
	bne _027ECDB8
	ldrh r0, [r4, #8]
	cmp r0, #0x30
	movlo r0, #1
	blo _027ECDB8
	ldrh r0, [r7, #0x10]
	tst r0, #1
	movne r0, #5
	bne _027ECDB8
	ldrh r0, [r7, #0x16]
	cmp r0, #0
	moveq r0, #5
	beq _027ECDB8
	cmp r0, #0xff
	movhi r0, #5
	bhi _027ECDB8
	ldrh r0, [r7, #0x18]
	cmp r0, #0x7d0
	movhi r0, #5
	bhi _027ECDB8
	cmp r0, #0xa
	movlo r0, #5
	blo _027ECDB8
	mov r0, #0x30
	bl WSetStaState
	bl WClearAids
	ldrh r1, [r7, #0x16]
	mov r0, #0x50
	strh r1, [r4, #0x70]
	ldrh r1, [r7, #0x16]
	strh r1, [r4, #0x72]
	str r7, [r5, #0x18]
	str r6, [r5, #0x1c]
	strh r0, [r5]
	bl MLME_AssTask
	mov r0, #0x80
_027ECDB8:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027ECDC0: .word 0x0380FFF4
	arm_func_end MLME_AssReqCmd

	arm_func_start MLME_ReAssReqCmd
MLME_ReAssReqCmd: ; 0x027ECDC4
	stmdb sp!, {r3, lr}
	ldr r3, _027ECE80 ; =0x0380FFF4
	mov r2, #3
	ldr ip, [r3]
	strh r2, [r1, #2]
	add r2, ip, #0x300
	ldrh r3, [r2, #0x2e]
	add r2, ip, #4
	cmp r3, #3
	cmpne r3, #2
	add ip, ip, #0x344
	add lr, r2, #0x400
	movne r0, #0xb
	bne _027ECE78
	ldrh r2, [ip, #8]
	cmp r2, #0x30
	movlo r0, #1
	blo _027ECE78
	ldrh r2, [r0, #0x10]
	tst r2, #1
	movne r0, #5
	bne _027ECE78
	ldrh r3, [r0, #0x16]
	cmp r3, #1
	movlo r0, #5
	blo _027ECE78
	cmp r3, #0xff
	movhi r0, #5
	bhi _027ECE78
	ldrh r2, [r0, #0x18]
	cmp r2, #0x7d0
	movhi r0, #5
	bhi _027ECE78
	cmp r2, #0xa
	movlo r0, #5
	blo _027ECE78
	strh r3, [ip, #0x70]
	ldrh r3, [r0, #0x16]
	mov r2, #0x60
	strh r3, [ip, #0x72]
	str r0, [lr, #0x18]
	str r1, [lr, #0x1c]
	strh r2, [lr]
	bl MLME_ReAssTask
	mov r0, #0x80
_027ECE78:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027ECE80: .word 0x0380FFF4
	arm_func_end MLME_ReAssReqCmd

	arm_func_start MLME_DisAssReqCmd
MLME_DisAssReqCmd: ; 0x027ECE84
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r3, _027ECF8C ; =0x0380FFF4
	mov r6, r1
	ldr r2, [r3]
	mov r1, #1
	strh r1, [r6, #2]
	ldr r3, [r3]
	add r1, r2, #4
	add r2, r3, #0x300
	ldrh r2, [r2, #0x2e]
	mov r7, r0
	cmp r2, #0
	add r5, r1, #0x400
	moveq r0, #0xb
	beq _027ECF84
	cmp r2, #1
	beq _027ECED8
	ldrh r0, [r7, #0x10]
	tst r0, #1
	movne r0, #5
	bne _027ECF84
_027ECED8:
	add r0, r3, #0x300
	ldrh r0, [r0, #0x4c]
	cmp r0, #0x40
	movne r0, #1
	bne _027ECF84
	ldrh r1, [r7, #0x16]
	add r0, r7, #0x10
	bl MakeDisAssFrame
	movs r4, r0
	moveq r0, #8
	beq _027ECF84
	str r7, [r5, #0x18]
	str r6, [r5, #0x1c]
	str r4, [r5, #4]
	mov r0, #0x71
	strh r0, [r5]
	ldrh r0, [r7, #0x10]
	tst r0, #1
	beq _027ECF70
	ldr r2, _027ECF8C ; =0x0380FFF4
	sub r1, r4, #0x10
	ldr r0, [r2]
	ldr r0, [r0, #0x3ec]
	strh r0, [r4, #4]
	ldr r0, [r2]
	add r0, r0, #0x188
	bl CAM_AddBcFrame
	ldr r0, _027ECF8C ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x500
	ldrh r1, [r0, #0x32]
	ldrh r2, [r0, #0x2e]
	mvn r0, r1
	tst r2, r0
	bne _027ECF80
	mov r0, #2
	bl TxqPri
	b _027ECF80
_027ECF70:
	add r0, r7, #0x10
	bl DeleteTxFrameByAdrs
	mov r0, r4
	bl TxManCtrlFrame
_027ECF80:
	mov r0, #0x80
_027ECF84:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027ECF8C: .word 0x0380FFF4
	arm_func_end MLME_DisAssReqCmd

	arm_func_start MLME_StartReqCmd
MLME_StartReqCmd: ; 0x027ECF90
	stmdb sp!, {r4, r5, r6, lr}
	ldr r3, _027ED124 ; =0x0380FFF4
	mov r2, #1
	ldr r3, [r3]
	mov r6, r0
	strh r2, [r1, #2]
	add r5, r3, #0x31c
	ldrh r0, [r5, #0x12]
	add r4, r3, #0x344
	cmp r0, #1
	cmpne r0, #0
	movne r0, #0xb
	bne _027ED11C
	ldrh r0, [r4, #8]
	cmp r0, #0x20
	movne r0, #1
	bne _027ED11C
	ldrh r0, [r6, #0x10]
	cmp r0, #0x20
	movhi r0, #5
	bhi _027ED11C
	cmp r0, #0
	moveq r0, #5
	beq _027ED11C
	ldrh r0, [r6, #0x32]
	cmp r0, #0xa
	movlo r0, #5
	blo _027ED11C
	cmp r0, #0x3e8
	movhi r0, #5
	bhi _027ED11C
	ldrh r0, [r6, #0x34]
	cmp r0, #0
	moveq r0, #5
	beq _027ED11C
	cmp r0, #0xff
	movhi r0, #5
	bhi _027ED11C
	ldrh r0, [r6, #0x36]
	ldr r1, _027ED128 ; =0x0000FFF0
	tst r0, r1
	movne r0, #5
	bne _027ED11C
	bl CheckEnableChannel
	cmp r0, #0
	moveq r0, #5
	beq _027ED11C
	ldrh r1, [r6, #0x38]
	cmp r1, #0
	moveq r0, #5
	beq _027ED11C
	mov r0, #0x1000
	rsb r0, r0, #0
	tst r1, r0
	movne r0, #5
	bne _027ED11C
	ldrh r1, [r6, #0x3a]
	cmp r1, #0
	moveq r0, #5
	beq _027ED11C
	tst r1, r0
	movne r0, #5
	bne _027ED11C
	ldrh r0, [r6, #0x3c]
	cmp r0, #0x80
	movhi r0, #5
	bhi _027ED11C
	mov r0, #0
	bl FLASH_VerifyCheckSum
	cmp r0, #0
	movne r0, #0xe
	bne _027ED11C
	ldrh r0, [r5, #0x12]
	cmp r0, #0
	bne _027ED0C8
	ldr r0, _027ED12C ; =_027F74A4
	bl WSetBssid
	b _027ED0D0
_027ED0C8:
	add r0, r5, #8
	bl WSetBssid
_027ED0D0:
	ldrh r0, [r6, #0x10]
	add r1, r6, #0x12
	bl WSetSsid
	ldrh r0, [r6, #0x32]
	bl WSetBeaconPeriod
	ldrh r0, [r6, #0x34]
	bl WSetDTIMPeriod
	ldrh r0, [r6, #0x36]
	mov r1, #0
	bl WSetChannel
	add r0, r6, #0x38
	bl WSetRateSet
	ldrh r0, [r6, #0x3c]
	add r1, r6, #0x3e
	bl WInitGameInfo
	mov r0, #0
	strh r0, [r4, #0xa4]
	bl WStart
	mov r0, #0
_027ED11C:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027ED124: .word 0x0380FFF4
_027ED128: .word 0x0000FFF0
_027ED12C: .word _027F74A4
	arm_func_end MLME_StartReqCmd

	arm_func_start MLME_MeasChanReqCmd
MLME_MeasChanReqCmd: ; 0x027ED130
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r2, _027ED210 ; =0x0380FFF4
	mov r5, r1
	ldr r3, [r2]
	mov r1, #0x12
	strh r1, [r5, #2]
	ldr r2, [r2]
	add r1, r3, #4
	add r2, r2, #0x300
	ldrh r2, [r2, #0x4c]
	mov r6, r0
	cmp r2, #0x20
	add r4, r1, #0x400
	movne r0, #1
	bne _027ED208
	ldrh r0, [r6, #0x12]
	cmp r0, #3
	movhi r0, #5
	bhi _027ED208
	ldrh r0, [r6, #0x14]
	cmp r0, #0x3f
	movhi r0, #5
	bhi _027ED208
	ldrh r0, [r6, #0x16]
	cmp r0, #0
	moveq r0, #5
	beq _027ED208
	cmp r0, #0x3e8
	movhi r0, #5
	bhi _027ED208
	mov r8, #0
	add r7, r6, #0x18
	b _027ED1D8
_027ED1B4:
	add r0, r7, r8
	bl WL_ReadByte
	cmp r0, #0
	beq _027ED1E0
	bl CheckEnableChannel
	cmp r0, #0
	moveq r0, #5
	beq _027ED208
	add r8, r8, #1
_027ED1D8:
	cmp r8, #0x10
	blo _027ED1B4
_027ED1E0:
	cmp r8, #0
	moveq r0, #5
	beq _027ED208
	str r6, [r4, #0x18]
	str r5, [r4, #0x1c]
	mov r0, #0x80
	strh r0, [r4]
	strh r0, [r5, #4]
	bl MLME_MeasChannelTask
	mov r0, #0x80
_027ED208:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_027ED210: .word 0x0380FFF4
	arm_func_end MLME_MeasChanReqCmd

	arm_func_start MLME_ScanTask
MLME_ScanTask: ; 0x027ED214
	stmdb sp!, {r4, r5, r6, lr}
	ldr r0, _027ED3FC ; =0x0380FFF4
	mov r6, #0
	ldr r2, [r0]
	add r0, r2, #0x400
	ldrh r1, [r0, #4]
	add r0, r2, #4
	sub r1, r1, #0x10
	cmp r1, #5
	add r4, r0, #0x400
	add r5, r2, #0x344
	addls pc, pc, r1, lsl #2
	b _027ED3E0
_027ED248: ; jump table
	b _027ED260 ; case 0
	b _027ED2D8 ; case 1
	b _027ED368 ; case 2
	b _027ED368 ; case 3
	b _027ED3E0 ; case 4
	b _027ED3C0 ; case 5
_027ED260:
	mov r0, #0x20
	bl WSetStaState
	mov r0, #2
	strh r0, [r5, #0xc]
	ldr r0, [r4, #0x1c]
	mov r1, r6
	strh r1, [r0, #8]
	ldr r0, [r4, #0x1c]
	strh r1, [r0, #6]
	strh r1, [r4, #6]
	strh r1, [r4, #8]
	ldr r1, [r4, #0x18]
	ldrh r0, [r1, #0x38]
	cmp r0, #0
	ldrh r0, [r1, #0x4a]
	bne _027ED2C8
	add r1, r0, #3
	mov r0, r1, asr #1
	add r0, r1, r0, lsr #30
	mov r0, r0, asr #2
	strh r0, [r4, #0xc]
	ldrh r0, [r4, #0xc]
	cmp r0, #0xa
	movlo r0, #0xa
	strloh r0, [r4, #0xc]
	b _027ED2CC
_027ED2C8:
	strh r0, [r4, #0xc]
_027ED2CC:
	ldr r0, [r4, #0x1c]
	mov r1, #0
	strh r1, [r0, #4]
_027ED2D8:
	ldr r1, [r4, #0x18]
	ldrh r0, [r4, #6]
	add r1, r1, #0x3a
	add r0, r1, r0
	bl WL_ReadByte
	movs r5, r0
	moveq r0, #0x15
	streqh r0, [r4]
	moveq r6, #1
	beq _027ED3E0
	ldrh r1, [r4, #6]
	mov r0, #0
	add r1, r1, #1
	strh r1, [r4, #6]
	strh r0, [r4, #0xa]
	bl FLASH_VerifyCheckSum
	cmp r0, #0
	beq _027ED33C
	ldr r0, [r4, #0x1c]
	mov r1, #0xe
	strh r1, [r0, #4]
	mov r0, #0x15
	strh r0, [r4]
	mov r6, #1
	b _027ED3E0
_027ED33C:
	ldrh r0, [r4]
	mov r1, #0
	cmp r0, #0x10
	mov r0, r5
	bne _027ED35C
	bl WSetChannel
	bl WStart
	b _027ED360
_027ED35C:
	bl WSetChannel
_027ED360:
	mov r0, #0x12
	strh r0, [r4]
_027ED368:
	mov r0, #0x13
	strh r0, [r4]
	ldr r1, [r4, #0x18]
	ldrh r0, [r1, #0x38]
	cmp r0, #0
	bne _027ED3B0
	add r0, r1, #0x10
	bl MakeProbeReqFrame
	cmp r0, #0
	bne _027ED3AC
	ldr r0, [r4, #0x1c]
	mov r1, #8
	strh r1, [r0, #4]
	mov r0, #0x15
	strh r0, [r4]
	mov r6, #1
	b _027ED3E0
_027ED3AC:
	bl TxManCtrlFrame
_027ED3B0:
	ldrh r0, [r4, #0xc]
	ldr r1, _027ED400 ; =MLME_ScanTimeOut
	bl SetupTimeOut
	b _027ED3E0
_027ED3C0:
	strh r6, [r4]
	bl WStop
	ldr r0, _027ED3FC ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x2e]
	strh r0, [r5, #0xc]
	bl IssueMlmeConfirm
_027ED3E0:
	cmp r6, #0
	beq _027ED3F4
	mov r0, #2
	mov r1, #0
	bl AddTask
_027ED3F4:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027ED3FC: .word 0x0380FFF4
_027ED400: .word MLME_ScanTimeOut
	arm_func_end MLME_ScanTask

	arm_func_start MLME_ScanTimeOut
MLME_ScanTimeOut: ; 0x027ED404
	ldr r0, _027ED460 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #4
	add r2, r0, #0x400
	ldrh r1, [r2, #0xa]
	ldrh r0, [r2, #0xc]
	add r0, r1, r0
	strh r0, [r2, #0xa]
	ldr r0, [r2, #0x18]
	ldrh r1, [r2, #0xa]
	ldrh r0, [r0, #0x4a]
	cmp r1, r0
	blo _027ED450
	ldrh r0, [r2, #6]
	cmp r0, #0x10
	movlo r0, #0x11
	strloh r0, [r2]
	movhs r0, #0x15
	strhsh r0, [r2]
_027ED450:
	ldr ip, _027ED464 ; =AddTask
	mov r0, #2
	mov r1, #0
	bx ip
	.align 2, 0
_027ED460: .word 0x0380FFF4
_027ED464: .word AddTask
	arm_func_end MLME_ScanTimeOut

	arm_func_start MLME_JoinTask
MLME_JoinTask: ; 0x027ED468
	stmdb sp!, {r4, lr}
	ldr r0, _027ED500 ; =0x0380FFF4
	ldr r2, [r0]
	add r0, r2, #0x400
	ldrh r1, [r0, #4]
	add r0, r2, #4
	cmp r1, #0x20
	add r4, r0, #0x400
	beq _027ED498
	cmp r1, #0x25
	beq _027ED4C4
	b _027ED4F8
_027ED498:
	bl WStart
	mov r0, #0
	strh r0, [r4, #4]
	strh r0, [r4, #6]
	mov r0, #0x21
	strh r0, [r4]
	ldr r0, [r4, #0x18]
	ldr r1, _027ED504 ; =MLME_JoinTimeOut
	ldrh r0, [r0, #0x10]
	bl SetupTimeOut
	b _027ED4F8
_027ED4C4:
	ldrh r1, [r4, #4]
	ldr r0, [r4, #0x1c]
	strh r1, [r0, #4]
	ldrh r1, [r4, #6]
	ldr r0, [r4, #0x1c]
	strh r1, [r0, #6]
	ldrh r0, [r4, #4]
	cmp r0, #0
	beq _027ED4EC
	bl WStop
_027ED4EC:
	mov r0, #0
	strh r0, [r4]
	bl IssueMlmeConfirm
_027ED4F8:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027ED500: .word 0x0380FFF4
_027ED504: .word MLME_JoinTimeOut
	arm_func_end MLME_JoinTask

	arm_func_start MLME_JoinTimeOut
MLME_JoinTimeOut: ; 0x027ED508
	ldr r0, _027ED53C ; =0x0380FFF4
	ldr ip, _027ED540 ; =AddTask
	ldr r2, [r0]
	mov r1, #7
	add r0, r2, #4
	add r0, r0, #0x400
	strh r1, [r0, #4]
	mov r3, #0x25
	add r2, r2, #0x400
	mov r0, #2
	mov r1, #1
	strh r3, [r2, #4]
	bx ip
	.align 2, 0
_027ED53C: .word 0x0380FFF4
_027ED540: .word AddTask
	arm_func_end MLME_JoinTimeOut

	arm_func_start MLME_AuthTask
MLME_AuthTask: ; 0x027ED544
	stmdb sp!, {r4, lr}
	ldr r0, _027ED620 ; =0x0380FFF4
	ldr r2, [r0]
	add r0, r2, #0x400
	ldrh r1, [r0, #4]
	add r0, r2, #4
	cmp r1, #0x30
	add r4, r0, #0x400
	beq _027ED574
	cmp r1, #0x35
	beq _027ED5F0
	b _027ED618
_027ED574:
	ldr r0, [r4, #0x18]
	mov r1, #0
	mov r2, r1
	add r0, r0, #0x10
	bl MakeAuthFrame
	cmp r0, #0
	bne _027ED5B4
	ldr r1, [r4, #0x1c]
	mov r2, #8
	mov r0, #2
	strh r2, [r1, #4]
	mov r2, #0x35
	mov r1, r0
	strh r2, [r4]
	bl AddTask
	b _027ED618
_027ED5B4:
	ldr r1, [r4, #0x18]
	mov r2, #1
	ldrh r3, [r1, #0x16]
	mov r1, #0
	strh r3, [r0, #0x2c]
	strh r2, [r0, #0x2e]
	strh r1, [r0, #0x30]
	mov r1, #0x31
	strh r1, [r4]
	bl TxManCtrlFrame
	ldr r0, [r4, #0x18]
	ldr r1, _027ED624 ; =MLME_AuthTimeOut
	ldrh r0, [r0, #0x18]
	bl SetupTimeOut
	b _027ED618
_027ED5F0:
	mov r0, #1
	bl ResetTxqPri
	mov r0, #1
	bl ClearQueuedPri
	mov r0, #1
	mov r1, #0
	bl MessageDeleteTx
	mov r0, #0
	strh r0, [r4]
	bl IssueMlmeConfirm
_027ED618:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027ED620: .word 0x0380FFF4
_027ED624: .word MLME_AuthTimeOut
	arm_func_end MLME_AuthTask

	arm_func_start MLME_AuthTimeOut
MLME_AuthTimeOut: ; 0x027ED628
	stmdb sp!, {r3, lr}
	ldr r1, _027ED664 ; =0x0380FFF4
	mov r0, #2
	ldr ip, [r1]
	mov r3, #7
	add r1, ip, #4
	ldr r2, [r1, #0x41c]
	mov r1, r0
	strh r3, [r2, #4]
	add r2, ip, #0x400
	mov r3, #0x35
	strh r3, [r2, #4]
	bl AddTask
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027ED664: .word 0x0380FFF4
	arm_func_end MLME_AuthTimeOut

	arm_func_start MLME_AssTask
MLME_AssTask: ; 0x027ED668
	stmdb sp!, {r4, lr}
	ldr r0, _027ED720 ; =0x0380FFF4
	ldr r2, [r0]
	add r0, r2, #0x400
	ldrh r1, [r0, #4]
	add r0, r2, #4
	cmp r1, #0x50
	add r4, r0, #0x400
	beq _027ED698
	cmp r1, #0x53
	beq _027ED6F0
	b _027ED718
_027ED698:
	ldr r0, [r4, #0x18]
	add r0, r0, #0x10
	bl MakeAssReqFrame
	cmp r0, #0
	bne _027ED6D0
	ldr r0, [r4, #0x1c]
	mov r1, #8
	strh r1, [r0, #4]
	mov r2, #0x53
	mov r0, #2
	mov r1, #3
	strh r2, [r4]
	bl AddTask
	b _027ED718
_027ED6D0:
	mov r1, #0x51
	strh r1, [r4]
	bl TxManCtrlFrame
	ldr r0, [r4, #0x18]
	ldr r1, _027ED724 ; =MLME_AssTimeOut
	ldrh r0, [r0, #0x18]
	bl SetupTimeOut
	b _027ED718
_027ED6F0:
	mov r0, #1
	bl ResetTxqPri
	mov r0, #1
	bl ClearQueuedPri
	mov r0, #1
	mov r1, #0
	bl MessageDeleteTx
	mov r0, #0
	strh r0, [r4]
	bl IssueMlmeConfirm
_027ED718:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027ED720: .word 0x0380FFF4
_027ED724: .word MLME_AssTimeOut
	arm_func_end MLME_AssTask

	arm_func_start MLME_AssTimeOut
MLME_AssTimeOut: ; 0x027ED728
	ldr r0, _027ED75C ; =0x0380FFF4
	ldr ip, _027ED760 ; =AddTask
	ldr r2, [r0]
	mov r1, #7
	add r0, r2, #4
	ldr r0, [r0, #0x41c]
	mov r3, #0x53
	strh r1, [r0, #4]
	add r2, r2, #0x400
	mov r0, #2
	mov r1, #3
	strh r3, [r2, #4]
	bx ip
	.align 2, 0
_027ED75C: .word 0x0380FFF4
_027ED760: .word AddTask
	arm_func_end MLME_AssTimeOut

	arm_func_start MLME_ReAssTask
MLME_ReAssTask: ; 0x027ED764
	stmdb sp!, {r4, lr}
	ldr r0, _027ED814 ; =0x0380FFF4
	ldr r2, [r0]
	add r0, r2, #0x400
	ldrh r1, [r0, #4]
	add r0, r2, #4
	cmp r1, #0x60
	add r4, r0, #0x400
	beq _027ED794
	cmp r1, #0x63
	beq _027ED7EC
	b _027ED80C
_027ED794:
	ldr r0, [r4, #0x18]
	add r0, r0, #0x10
	bl MakeReAssReqFrame
	cmp r0, #0
	bne _027ED7CC
	ldr r0, [r4, #0x1c]
	mov r1, #8
	strh r1, [r0, #4]
	mov r2, #0x63
	mov r0, #2
	mov r1, #4
	strh r2, [r4]
	bl AddTask
	b _027ED80C
_027ED7CC:
	mov r1, #0x61
	strh r1, [r4]
	bl TxManCtrlFrame
	ldr r0, [r4, #0x18]
	ldr r1, _027ED818 ; =MLME_ReAssTimeOut
	ldrh r0, [r0, #0x18]
	bl SetupTimeOut
	b _027ED80C
_027ED7EC:
	mov r0, #1
	bl ClearQueuedPri
	mov r0, #1
	mov r1, #0
	bl MessageDeleteTx
	mov r0, #0
	strh r0, [r4]
	bl IssueMlmeConfirm
_027ED80C:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027ED814: .word 0x0380FFF4
_027ED818: .word MLME_ReAssTimeOut
	arm_func_end MLME_ReAssTask

	arm_func_start MLME_ReAssTimeOut
MLME_ReAssTimeOut: ; 0x027ED81C
	ldr r0, _027ED850 ; =0x0380FFF4
	ldr ip, _027ED854 ; =AddTask
	ldr r2, [r0]
	mov r1, #7
	add r0, r2, #4
	ldr r0, [r0, #0x41c]
	mov r3, #0x63
	strh r1, [r0, #4]
	add r2, r2, #0x400
	mov r0, #2
	mov r1, #4
	strh r3, [r2, #4]
	bx ip
	.align 2, 0
_027ED850: .word 0x0380FFF4
_027ED854: .word AddTask
	arm_func_end MLME_ReAssTimeOut

	arm_func_start MLME_MeasChannelTask
MLME_MeasChannelTask: ; 0x027ED858
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _027EDAB8 ; =0x0380FFF4
	ldr r2, [r0]
	add r0, r2, #0x400
	ldrh r1, [r0, #4]
	add r0, r2, #4
	sub r1, r1, #0x80
	cmp r1, #4
	add r4, r2, #0x344
	add r5, r0, #0x400
	addls pc, pc, r1, lsl #2
	b _027EDA98
_027ED888: ; jump table
	b _027ED89C ; case 0
	b _027ED8DC ; case 1
	b _027ED990 ; case 2
	b _027ED9B8 ; case 3
	b _027EDA24 ; case 4
_027ED89C:
	mov r0, #0
	strh r0, [r5, #0x14]
	mov r0, #0x13
	bl BBP_Read
	strh r0, [r5, #0xe]
	mov r0, #0x35
	bl BBP_Read
	strh r0, [r5, #0x10]
	ldr r1, [r5, #0x18]
	ldrh r0, [r1, #0x12]
	ldrh r1, [r1, #0x14]
	bl WSetCCA_ED
	mov r0, #4
	strh r0, [r4, #0xc]
	mov r0, #0
	strh r0, [r5, #0x16]
_027ED8DC:
	mov r0, #0
	str r0, [r5, #4]
	str r0, [r5, #8]
	ldr r1, [r5, #0x18]
	ldrh r0, [r5, #0x14]
	add r1, r1, #0x18
	add r0, r1, r0
	bl WL_ReadByte
	movs r4, r0
	beq _027ED910
	ldrh r0, [r5, #0x14]
	cmp r0, #0x10
	blo _027ED91C
_027ED910:
	mov r0, #0x84
	strh r0, [r5]
	b _027EDA98
_027ED91C:
	mov r0, #0
	bl FLASH_VerifyCheckSum
	cmp r0, #0
	movne r0, #0xe
	strneh r0, [r5, #0x16]
	movne r0, #0x84
	strneh r0, [r5]
	bne _027EDA98
	ldrh r0, [r5]
	mov r1, #0
	cmp r0, #0x80
	mov r0, r4, lsl #0x10
	mov r0, r0, lsr #0x10
	bne _027ED974
	bl WSetChannel
	bl WStart
	ldr r1, _027EDABC ; =0x04808040
	mov r0, #0x8000
	ldrh r1, [r1]
	strh r1, [r5, #0xc]
	bl WSetForcePowerState
	b _027ED978
_027ED974:
	bl WSetChannel
_027ED978:
	mov r0, #0x82
	strh r0, [r5]
	ldr r0, [r5, #0x18]
	ldr r1, _027EDAC0 ; =MLME_MeasChanTimeOut
	ldrh r0, [r0, #0x16]
	bl SetupTimeOut
_027ED990:
	ldr r1, [r5, #4]
	ldr r0, _027EDAC4 ; =0x0480819C
	add r1, r1, #1
	str r1, [r5, #4]
	ldrh r0, [r0]
	tst r0, #1
	ldrne r0, [r5, #8]
	addne r0, r0, #0x64
	strne r0, [r5, #8]
	b _027EDA98
_027ED9B8:
	ldr r1, [r5, #0x18]
	ldrh r0, [r5, #0x14]
	add r1, r1, #0x18
	add r0, r1, r0
	bl WL_ReadByte
	ldr r1, [r5, #4]
	mov r4, r0
	cmp r1, #0
	ldrne r0, [r5, #8]
	mov r2, #0
	cmpne r0, #0
	beq _027ED9F8
	bl _u32_div_f
	add r2, r0, #1
	cmp r2, #0x64
	movhi r2, #0x64
_027ED9F8:
	ldr r1, [r5, #0x1c]
	ldrh r0, [r5, #0x14]
	orr r2, r4, r2, lsl #8
	add r0, r1, r0, lsl #1
	strh r2, [r0, #8]
	ldrh r1, [r5, #0x14]
	mov r0, #0x81
	add r1, r1, #1
	strh r1, [r5, #0x14]
	strh r0, [r5]
	b _027EDA98
_027EDA24:
	bl WStop
	ldr r1, _027EDAB8 ; =0x0380FFF4
	mov r0, #0x13
	ldr r1, [r1]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x2e]
	strh r1, [r4, #0xc]
	ldrh r1, [r5, #0xe]
	bl BBP_Write
	ldrh r1, [r5, #0x10]
	mov r0, #0x35
	bl BBP_Write
	ldrh r0, [r5, #0xc]
	bl WSetForcePowerState
	ldrh r2, [r5, #0x16]
	ldr r1, [r5, #0x1c]
	mov r0, #0
	strh r2, [r1, #4]
	strh r0, [r5]
	ldrh r2, [r5, #0x14]
	mov r1, r0
	b _027EDA8C
_027EDA7C:
	ldr r0, [r5, #0x1c]
	add r0, r0, r2, lsl #1
	strh r1, [r0, #8]
	add r2, r2, #1
_027EDA8C:
	cmp r2, #0x10
	blo _027EDA7C
	bl IssueMlmeConfirm
_027EDA98:
	ldrh r0, [r5]
	cmp r0, #0
	beq _027EDAB0
	mov r0, #2
	mov r1, #5
	bl AddTask
_027EDAB0:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027EDAB8: .word 0x0380FFF4
_027EDABC: .word 0x04808040
_027EDAC0: .word MLME_MeasChanTimeOut
_027EDAC4: .word 0x0480819C
	arm_func_end MLME_MeasChannelTask

	arm_func_start MLME_MeasChanTimeOut
MLME_MeasChanTimeOut: ; 0x027EDAC8
	ldr r0, _027EDAEC ; =0x0380FFF4
	ldr ip, _027EDAF0 ; =AddTask
	ldr r1, [r0]
	mov r3, #0x83
	add r2, r1, #0x400
	mov r0, #2
	mov r1, #5
	strh r3, [r2, #4]
	bx ip
	.align 2, 0
_027EDAEC: .word 0x0380FFF4
_027EDAF0: .word AddTask
	arm_func_end MLME_MeasChanTimeOut

	arm_func_start MLME_BeaconLostTask
MLME_BeaconLostTask: ; 0x027EDAF4
	ldr r0, _027EDB0C ; =0x0380FFF4
	ldr ip, _027EDB10 ; =MLME_IssueBeaconLostIndication
	ldr r0, [r0]
	add r0, r0, #0xc6
	add r0, r0, #0x300
	bx ip
	.align 2, 0
_027EDB0C: .word 0x0380FFF4
_027EDB10: .word MLME_IssueBeaconLostIndication
	arm_func_end MLME_BeaconLostTask

	arm_func_start IssueMlmeConfirm
IssueMlmeConfirm: ; 0x027EDB14
	stmdb sp!, {r4, lr}
	ldr r0, _027EDB64 ; =0x0380FFF4
	ldr r2, [r0]
	add r0, r2, #0x24
	add r1, r0, #0x400
	ldrh r0, [r1, #4]
	add r4, r2, #0x17c
	bic r0, r0, #1
	strh r0, [r1, #4]
	ldr r1, [r2, #0x424]
	add r0, r4, #0x84
	bl SendMessageToWmDirect
	ldrh r0, [r4, #0x8c]
	cmp r0, #0
	beq _027EDB5C
	mov r0, #2
	mov r1, #0xb
	bl AddTask
_027EDB5C:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EDB64: .word 0x0380FFF4
	arm_func_end IssueMlmeConfirm

	arm_func_start MLME_IssueAuthIndication
MLME_IssueAuthIndication: ; 0x027EDB68
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _027EDBE0 ; =0x0380FFF4
	mov r5, r1
	ldr r1, [r2]
	mov r6, r0
	add r0, r1, #0x188
	mov r1, #0x18
	bl AllocateHeapBuf
	movs r4, r0
	bne _027EDBA0
	mov r0, #1
	bl SetFatalErr
	mov r0, #0
	b _027EDBD8
_027EDBA0:
	mov r0, #0x84
	strh r0, [r4, #0xc]
	mov r2, #4
	mov r1, r6
	add r0, r4, #0x10
	strh r2, [r4, #0xe]
	bl sub_027EA0E0
	ldr r0, _027EDBE0 ; =0x0380FFF4
	strh r5, [r4, #0x16]
	ldr r0, [r0]
	mov r1, r4
	add r0, r0, #0x188
	bl SendMessageToWmDirect
	mov r0, #1
_027EDBD8:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027EDBE0: .word 0x0380FFF4
	arm_func_end MLME_IssueAuthIndication

	arm_func_start MLME_IssueDeAuthIndication
MLME_IssueDeAuthIndication: ; 0x027EDBE4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _027EDC5C ; =0x0380FFF4
	mov r5, r1
	ldr r1, [r2]
	mov r6, r0
	add r0, r1, #0x188
	mov r1, #0x18
	bl AllocateHeapBuf
	movs r4, r0
	bne _027EDC1C
	mov r0, #1
	bl SetFatalErr
	mov r0, #0
	b _027EDC54
_027EDC1C:
	mov r0, #0x85
	strh r0, [r4, #0xc]
	mov r2, #4
	mov r1, r6
	add r0, r4, #0x10
	strh r2, [r4, #0xe]
	bl sub_027EA0E0
	ldr r0, _027EDC5C ; =0x0380FFF4
	strh r5, [r4, #0x16]
	ldr r0, [r0]
	mov r1, r4
	add r0, r0, #0x188
	bl SendMessageToWmDirect
	mov r0, #1
_027EDC54:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027EDC5C: .word 0x0380FFF4
	arm_func_end MLME_IssueDeAuthIndication

	arm_func_start MLME_IssueAssIndication
MLME_IssueAssIndication: ; 0x027EDC60
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r3, _027EDD50 ; =0x0380FFF4
	mov r5, r1
	ldr r1, [r3]
	mov r7, r0
	add r0, r1, #0x188
	mov r1, #0x3a
	mov r6, r2
	bl AllocateHeapBuf
	movs r4, r0
	bne _027EDC9C
	mov r0, #1
	bl SetFatalErr
	mov r0, #0
	b _027EDD48
_027EDC9C:
	mov r0, #0x86
	strh r0, [r4, #0xc]
	mov r2, #0x15
	mov r1, r7
	add r0, r4, #0x10
	strh r2, [r4, #0xe]
	bl sub_027EA0E0
	ldr r1, _027EDD54 ; =0x00000FFF
	add r0, r6, #1
	and r1, r5, r1
	strh r1, [r4, #0x16]
	bl WL_ReadByte
	add r7, r6, #2
	strh r0, [r4, #0x18]
	mov r5, #0
	add r6, r4, #0x1a
	b _027EDD00
_027EDCE0:
	cmp r5, #0x20
	bhs _027EDD0C
	add r0, r7, r5
	bl WL_ReadByte
	mov r1, r0
	add r0, r6, r5
	bl WL_WriteByte
	add r5, r5, #1
_027EDD00:
	ldrh r0, [r4, #0x18]
	cmp r5, r0
	blo _027EDCE0
_027EDD0C:
	add r7, r4, #0x1a
	mov r6, #0
	b _027EDD28
_027EDD18:
	mov r1, r6
	add r0, r7, r5
	bl WL_WriteByte
	add r5, r5, #1
_027EDD28:
	cmp r5, #0x20
	blo _027EDD18
	ldr r0, _027EDD50 ; =0x0380FFF4
	mov r1, r4
	ldr r0, [r0]
	add r0, r0, #0x188
	bl SendMessageToWmDirect
	mov r0, #1
_027EDD48:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027EDD50: .word 0x0380FFF4
_027EDD54: .word 0x00000FFF
	arm_func_end MLME_IssueAssIndication

	arm_func_start MLME_IssueReAssIndication
MLME_IssueReAssIndication: ; 0x027EDD58
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r3, _027EDE40 ; =0x0380FFF4
	mov r6, r1
	ldr r1, [r3]
	mov r7, r0
	add r0, r1, #0x188
	mov r1, #0x3a
	mov r5, r2
	bl AllocateHeapBuf
	movs r4, r0
	bne _027EDD94
	mov r0, #1
	bl SetFatalErr
	mov r0, #0
	b _027EDE38
_027EDD94:
	mov r0, #0x87
	strh r0, [r4, #0xc]
	mov r0, #0x15
	strh r0, [r4, #0xe]
	mov r1, r7
	add r0, r4, #0x10
	bl sub_027EA0E0
	strh r6, [r4, #0x16]
	add r0, r5, #1
	bl WL_ReadByte
	add r6, r5, #2
	strh r0, [r4, #0x18]
	mov r7, #0
	add r5, r4, #0x1a
	b _027EDDF0
_027EDDD0:
	cmp r7, #0x20
	bhs _027EDDFC
	add r0, r6, r7
	bl WL_ReadByte
	mov r1, r0
	add r0, r5, r7
	bl WL_WriteByte
	add r7, r7, #1
_027EDDF0:
	ldrh r0, [r4, #0x18]
	cmp r7, r0
	blo _027EDDD0
_027EDDFC:
	add r6, r4, #0x1a
	mov r5, #0
	b _027EDE18
_027EDE08:
	mov r1, r5
	add r0, r6, r7
	bl WL_WriteByte
	add r7, r7, #1
_027EDE18:
	cmp r7, #0x20
	blo _027EDE08
	ldr r0, _027EDE40 ; =0x0380FFF4
	mov r1, r4
	ldr r0, [r0]
	add r0, r0, #0x188
	bl SendMessageToWmDirect
	mov r0, #1
_027EDE38:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027EDE40: .word 0x0380FFF4
	arm_func_end MLME_IssueReAssIndication

	arm_func_start MLME_IssueDisAssIndication
MLME_IssueDisAssIndication: ; 0x027EDE44
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _027EDEBC ; =0x0380FFF4
	mov r5, r1
	ldr r1, [r2]
	mov r6, r0
	add r0, r1, #0x188
	mov r1, #0x18
	bl AllocateHeapBuf
	movs r4, r0
	bne _027EDE7C
	mov r0, #1
	bl SetFatalErr
	mov r0, #0
	b _027EDEB4
_027EDE7C:
	mov r0, #0x88
	strh r0, [r4, #0xc]
	mov r2, #4
	mov r1, r6
	add r0, r4, #0x10
	strh r2, [r4, #0xe]
	bl sub_027EA0E0
	ldr r0, _027EDEBC ; =0x0380FFF4
	strh r5, [r4, #0x16]
	ldr r0, [r0]
	mov r1, r4
	add r0, r0, #0x188
	bl SendMessageToWmDirect
	mov r0, #1
_027EDEB4:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027EDEBC: .word 0x0380FFF4
	arm_func_end MLME_IssueDisAssIndication

	arm_func_start MLME_IssueBeaconLostIndication
MLME_IssueBeaconLostIndication: ; 0x027EDEC0
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _027EDF30 ; =0x0380FFF4
	mov r5, r0
	ldr r0, [r1]
	mov r1, #0x16
	add r0, r0, #0x188
	bl AllocateHeapBuf
	movs r4, r0
	bne _027EDEF4
	mov r0, #1
	bl SetFatalErr
	mov r0, #0
	b _027EDF28
_027EDEF4:
	mov r0, #0x8b
	strh r0, [r4, #0xc]
	mov r2, #3
	mov r1, r5
	add r0, r4, #0x10
	strh r2, [r4, #0xe]
	bl sub_027EA0E0
	ldr r0, _027EDF30 ; =0x0380FFF4
	mov r1, r4
	ldr r0, [r0]
	add r0, r0, #0x188
	bl SendMessageToWmDirect
	mov r0, #1
_027EDF28:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027EDF30: .word 0x0380FFF4
	arm_func_end MLME_IssueBeaconLostIndication

	arm_func_start MLME_IssueBeaconSendIndication
MLME_IssueBeaconSendIndication: ; 0x027EDF34
	stmdb sp!, {r3, lr}
	ldr r0, _027EDF90 ; =0x0380FFF4
	mov r1, #0x10
	ldr r0, [r0]
	add r0, r0, #0x188
	bl AllocateHeapBuf
	movs r1, r0
	bne _027EDF64
	mov r0, #1
	bl SetFatalErr
	mov r0, #0
	b _027EDF88
_027EDF64:
	mov r0, #0x8c
	strh r0, [r1, #0xc]
	mov r2, #0
	ldr r0, _027EDF90 ; =0x0380FFF4
	strh r2, [r1, #0xe]
	ldr r0, [r0]
	add r0, r0, #0x188
	bl SendMessageToWmDirect
	mov r0, #1
_027EDF88:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EDF90: .word 0x0380FFF4
	arm_func_end MLME_IssueBeaconSendIndication

	arm_func_start MLME_IssueBeaconRecvIndication
MLME_IssueBeaconRecvIndication: ; 0x027EDF94
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _027EE0AC ; =0x0380FFF4
	mov r6, r0
	ldr r2, [r1]
	add r0, r2, #0x300
	ldrh r1, [r0, #0xe4]
	add r0, r2, #0x188
	add r1, r1, #0x3e
	add r4, r2, #0x344
	bl AllocateHeapBuf
	movs r5, r0
	bne _027EDFD4
	mov r0, #1
	bl SetFatalErr
	mov r0, #0
	b _027EE0A4
_027EDFD4:
	mov r0, #0x8d
	strh r0, [r5, #0xc]
	ldrh r1, [r4, #0xa0]
	add r0, r5, #0x1f
	add r1, r1, #1
	add r1, r1, r1, lsr #31
	mov r1, r1, asr #1
	add r1, r1, #0x16
	strh r1, [r5, #0xe]
	ldrh r1, [r6, #0x12]
	and r1, r1, #0xff
	bl WL_WriteByte
	ldrh r1, [r6, #0xe]
	add r0, r5, #0x1e
	and r1, r1, #0xff
	bl WL_WriteByte
	add r0, r5, #0x2e
	add r1, r6, #0x1e
	bl sub_027EA0E0
	ldrh r2, [r4, #0xa0]
	strh r2, [r5, #0x16]
	cmp r2, #0
	beq _027EE08C
	ldrh r0, [r4, #0xa2]
	tst r0, #1
	ldr r0, [r4, #0x9c]
	beq _027EE080
	add r7, r5, #0x3c
	add r6, r0, #1
	mov r4, #0
	b _027EE070
_027EE050:
	mov r0, r6
	bl WL_ReadByte
	mov r1, r0
	mov r0, r7
	bl WL_WriteByte
	add r6, r6, #1
	add r7, r7, #1
	add r4, r4, #1
_027EE070:
	ldrh r0, [r5, #0x16]
	cmp r4, r0
	blo _027EE050
	b _027EE08C
_027EE080:
	add r1, r5, #0x3c
	add r2, r2, #1
	bl MIi_CpuCopy16
_027EE08C:
	ldr r0, _027EE0AC ; =0x0380FFF4
	mov r1, r5
	ldr r0, [r0]
	add r0, r0, #0x188
	bl SendMessageToWmDirect
	mov r0, #1
_027EE0A4:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027EE0AC: .word 0x0380FFF4
	arm_func_end MLME_IssueBeaconRecvIndication

	arm_func_start InitializeMLME
InitializeMLME: ; 0x027EE0B0
	ldr r1, _027EE0D0 ; =0x0380FFF4
	ldr ip, _027EE0D4 ; =MIi_CpuClear16
	ldr r1, [r1]
	mov r0, #0
	add r1, r1, #4
	mov r2, #0x20
	add r1, r1, #0x400
	bx ip
	.align 2, 0
_027EE0D0: .word 0x0380FFF4
_027EE0D4: .word MIi_CpuClear16
	arm_func_end InitializeMLME
