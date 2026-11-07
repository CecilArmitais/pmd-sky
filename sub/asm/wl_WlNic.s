	.include "asm/macros.inc"
	.include "asm/include/wl_WlNic.inc"

	.text

	arm_func_start InitializeParam
InitializeParam: ; 0x027E8DDC
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _027E8E58 ; =0x0380FFF4
	mov r5, r0
	ldr r3, [r2]
	mov r6, r1
	add r1, r3, #0x31c
	mov r0, #0
	mov r2, #0x28
	ldr r4, [r3, #0x3e0]
	bl MIi_CpuClear16
	ldr r1, _027E8E58 ; =0x0380FFF4
	mov r0, #0
	ldr r1, [r1]
	mov r2, #0xc0
	add r1, r1, #0x344
	bl MIi_CpuClear16
	ldr r3, _027E8E58 ; =0x0380FFF4
	mov r0, r6, lsl #0x10
	ldr r2, [r3]
	mov r1, r0, lsr #0x10
	str r5, [r2, #0x31c]
	ldr r0, [r3]
	add r0, r0, #0x300
	strh r1, [r0, #0x20]
	ldr r0, [r3]
	add r0, r0, #0x300
	strh r1, [r0, #0x22]
	ldr r0, [r3]
	str r4, [r0, #0x3e0]
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027E8E58: .word 0x0380FFF4
	arm_func_end InitializeParam

	arm_func_start WSetMacAdrs
WSetMacAdrs: ; 0x027E8E5C
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrh r0, [r4]
	tst r0, #1
	movne r0, #5
	bne _027E8EAC
	ldr r0, _027E8EB4 ; =0x0380FFF4
	mov r1, r4
	ldr r0, [r0]
	add r0, r0, #0x324
	bl sub_027EA0E0
	ldr r0, _027E8EB8 ; =0x04808018
	mov r1, r4
	bl sub_027EA0E0
	ldr r1, _027E8EB4 ; =0x0380FFF4
	mov r0, #0
	ldr r2, [r1]
	ldr r1, [r2, #0x340]
	orr r1, r1, #2
	str r1, [r2, #0x340]
_027E8EAC:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E8EB4: .word 0x0380FFF4
_027E8EB8: .word 0x04808018
	arm_func_end WSetMacAdrs

	arm_func_start WSetRetryLimit
WSetRetryLimit: ; 0x027E8EBC
	cmp r0, #0xff
	movhi r0, #5
	bxhi lr
	ldr r1, _027E8EE8 ; =0x0380FFF4
	ldr r2, _027E8EEC ; =0x0480802C
	ldr r1, [r1]
	add r1, r1, #0x300
	strh r0, [r1, #0x2a]
	strh r0, [r2]
	mov r0, #0
	bx lr
	.align 2, 0
_027E8EE8: .word 0x0380FFF4
_027E8EEC: .word 0x0480802C
	arm_func_end WSetRetryLimit

	arm_func_start WSetEnableChannel
WSetEnableChannel: ; 0x027E8EF0
	ldr r1, _027E8F28 ; =0x00007FFE
	tst r0, r1
	moveq r0, #5
	bxeq lr
	ldr r2, _027E8F2C ; =0x0380FFF4
	ldr r1, [r2]
	add r1, r1, #0x300
	strh r0, [r1, #0x2c]
	ldr r2, [r2]
	mov r0, #0
	ldr r1, [r2, #0x340]
	orr r1, r1, #4
	str r1, [r2, #0x340]
	bx lr
	.align 2, 0
_027E8F28: .word 0x00007FFE
_027E8F2C: .word 0x0380FFF4
	arm_func_end WSetEnableChannel

	arm_func_start WSetMode
WSetMode: ; 0x027E8F30
	stmdb sp!, {r3, lr}
	cmp r0, #3
	movhi r0, #5
	bhi _027E8F9C
	ldr ip, _027E8FA4 ; =0x0380FFF4
	ldr r3, _027E8FA8 ; =0x04808006
	ldr r1, [ip]
	ldr r2, _027E8FAC ; =0x0000FFF8
	add r1, r1, #0x300
	strh r0, [r1, #0x2e]
	ldr r1, [ip]
	add r1, r1, #0x300
	strh r0, [r1, #0x50]
	ldrh r1, [r3]
	and r1, r1, r2
	orr r0, r1, r0
	strh r0, [r3]
	ldr r0, [ip]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x52]
	bl WSetPowerMgtMode
	ldr r1, _027E8FA4 ; =0x0380FFF4
	mov r0, #0
	ldr r2, [r1]
	ldr r1, [r2, #0x340]
	orr r1, r1, #8
	str r1, [r2, #0x340]
_027E8F9C:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E8FA4: .word 0x0380FFF4
_027E8FA8: .word 0x04808006
_027E8FAC: .word 0x0000FFF8
	arm_func_end WSetMode

	arm_func_start WSetRate
WSetRate: ; 0x027E8FB0
	stmdb sp!, {r3, lr}
	cmp r0, #2
	movhi r0, #5
	bhi _027E8FD8
	ldr r1, _027E8FE0 ; =0x0380FFF4
	ldr r1, [r1]
	add r1, r1, #0x300
	strh r0, [r1, #0x30]
	bl WSetTxTimeStampOffset
	mov r0, #0
_027E8FD8:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E8FE0: .word 0x0380FFF4
	arm_func_end WSetRate

	arm_func_start WSetWepMode
WSetWepMode: ; 0x027E8FE4
	ldr r1, _027E9078 ; =0x0380FFF4
	cmp r0, #3
	ldr r1, [r1]
	movhi r0, #5
	add r2, r1, #0x344
	bxhi lr
	add r1, r1, #0x300
	strh r0, [r1, #0x34]
	ldrh r1, [r2, #0x7c]
	cmp r0, #0
	biceq r1, r1, #0x10
	streqh r1, [r2, #0x7c]
	ldreqh r1, [r2, #0x8a]
	ldr r3, _027E907C ; =0x04808006
	biceq r1, r1, #0x4000
	orrne r1, r1, #0x10
	strneh r1, [r2, #0x7c]
	ldrneh r1, [r2, #0x8a]
	orrne r1, r1, #0x4000
	strh r1, [r2, #0x8a]
	ldrh r1, [r2, #8]
	cmp r1, #0x40
	cmpeq r0, #1
	ldreq r1, _027E9078 ; =0x0380FFF4
	ldreqh r2, [r2, #0x7c]
	ldreq r1, [r1]
	ldreq r1, [r1, #0x4ac]
	streqh r2, [r1, #0x2e]
	cmp r0, #0
	ldr r1, _027E9080 ; =0x0000FFC7
	ldrh r2, [r3]
	moveq r0, #1
	and r1, r2, r1
	orr r0, r1, r0, lsl #3
	strh r0, [r3]
	mov r0, #0
	bx lr
	.align 2, 0
_027E9078: .word 0x0380FFF4
_027E907C: .word 0x04808006
_027E9080: .word 0x0000FFC7
	arm_func_end WSetWepMode

	arm_func_start WSetWepKeyId
WSetWepKeyId: ; 0x027E9084
	cmp r0, #3
	ldrls r1, _027E90A4 ; =0x0380FFF4
	movhi r0, #5
	ldrls r1, [r1]
	addls r1, r1, #0x300
	strlsh r0, [r1, #0x36]
	movls r0, #0
	bx lr
	.align 2, 0
_027E90A4: .word 0x0380FFF4
	arm_func_end WSetWepKeyId

	arm_func_start WSetWepKey
WSetWepKey: ; 0x027E90A8
	stmdb sp!, {r4, lr}
	ldr r1, _027E90F8 ; =0x04805F80
	mov r2, #0x14
	mov r4, r0
	bl MIi_CpuCopy16
	ldr r1, _027E90FC ; =0x04805FA0
	add r0, r4, #0x14
	mov r2, #0x14
	bl MIi_CpuCopy16
	ldr r1, _027E9100 ; =0x04805FC0
	add r0, r4, #0x28
	mov r2, #0x14
	bl MIi_CpuCopy16
	ldr r1, _027E9104 ; =0x04805FE0
	add r0, r4, #0x3c
	mov r2, #0x14
	bl MIi_CpuCopy16
	mov r0, #0
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E90F8: .word 0x04805F80
_027E90FC: .word 0x04805FA0
_027E9100: .word 0x04805FC0
_027E9104: .word 0x04805FE0
	arm_func_end WSetWepKey

	arm_func_start WSetBeaconType
WSetBeaconType: ; 0x027E9108
	cmp r0, #1
	movhi r0, #5
	bxhi lr
	ldr r1, _027E913C ; =0x0380FFF4
	and r2, r0, #1
	ldr r1, [r1]
	mov r0, #0
	add r1, r1, #0x300
	ldrh r3, [r1, #0x3a]
	bic r3, r3, #1
	orr r2, r3, r2
	strh r2, [r1, #0x3a]
	bx lr
	.align 2, 0
_027E913C: .word 0x0380FFF4
	arm_func_end WSetBeaconType

	arm_func_start WSetBcSsidResponse
WSetBcSsidResponse: ; 0x027E9140
	cmp r0, #1
	movhi r0, #5
	bxhi lr
	ldr r1, _027E9174 ; =0x0380FFF4
	mov r2, r0, lsl #0x1f
	ldr r1, [r1]
	mov r0, #0
	add r1, r1, #0x300
	ldrh r3, [r1, #0x3a]
	bic r3, r3, #2
	orr r2, r3, r2, lsr #30
	strh r2, [r1, #0x3a]
	bx lr
	.align 2, 0
_027E9174: .word 0x0380FFF4
	arm_func_end WSetBcSsidResponse

	arm_func_start WSetBeaconLostThreshold
WSetBeaconLostThreshold: ; 0x027E9178
	cmp r0, #0xff
	movhi r0, #5
	bxhi lr
	ldr r2, _027E91AC ; =0x0380FFF4
	mov r3, #0
	ldr r1, [r2]
	add r1, r1, #0x300
	strh r3, [r1, #0xc4]
	ldr r1, [r2]
	add r1, r1, #0x300
	strh r0, [r1, #0xc2]
	mov r0, r3
	bx lr
	.align 2, 0
_027E91AC: .word 0x0380FFF4
	arm_func_end WSetBeaconLostThreshold

	arm_func_start WSetActiveZoneTime
WSetActiveZoneTime: ; 0x027E91B0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	cmp r4, #0xa
	movlo r0, #5
	blo _027E9250
	ldr r0, _027E9258 ; =0x0380FFF4
	cmp r1, #0
	ldr r0, [r0]
	add r0, r0, #0x300
	strh r4, [r0, #0x3c]
	ldrne r0, _027E925C ; =0x04808134
	strneh r4, [r0]
	ldr r0, _027E9258 ; =0x0380FFF4
	ldr r1, [r0]
	add r0, r1, #0x400
	ldrh r0, [r0, #0xa4]
	cmp r0, #0
	beq _027E924C
	ldr r2, [r1, #0x4ac]
	add r0, r1, #0x300
	ldrh r1, [r0, #0x52]
	ldrh r0, [r0, #0xda]
	add r2, r2, #0x24
	add r5, r2, r0
	cmp r1, #1
	add r0, r5, #6
	bne _027E9238
	and r1, r4, #0xff
	bl WL_WriteByte
	mov r1, r4, asr #8
	add r0, r5, #7
	and r1, r1, #0xff
	bl WL_WriteByte
	b _027E924C
_027E9238:
	mov r1, #0xff
	bl WL_WriteByte
	add r0, r5, #7
	mov r1, #0xff
	bl WL_WriteByte
_027E924C:
	mov r0, #0
_027E9250:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E9258: .word 0x0380FFF4
_027E925C: .word 0x04808134
	arm_func_end WSetActiveZoneTime

	arm_func_start WSetSsidMask
WSetSsidMask: ; 0x027E9260
	ldr r1, _027E928C ; =0x0380FFF4
	mov r2, #0
	ldr r1, [r1]
	add r3, r1, #0x384
_027E9270:
	ldrh r1, [r0], #2
	add r2, r2, #1
	cmp r2, #0x10
	strh r1, [r3], #2
	blo _027E9270
	mov r0, #0
	bx lr
	.align 2, 0
_027E928C: .word 0x0380FFF4
	arm_func_end WSetSsidMask

	arm_func_start WSetPreambleType
WSetPreambleType: ; 0x027E9290
	stmdb sp!, {r3, lr}
	ldr r1, _027E9330 ; =0x0380FFF4
	cmp r0, #1
	ldr r2, [r1]
	movhi r0, #5
	add r1, r2, #0x344
	bhi _027E9328
	add r2, r2, #0x300
	ldrh ip, [r2, #0x3a]
	mov r3, r0, lsl #0x1f
	bic ip, ip, #4
	orr r3, ip, r3, lsr #29
	strh r3, [r2, #0x3a]
	ldrh r2, [r1, #0x7c]
	cmp r0, #0
	biceq r2, r2, #0x20
	orrne r2, r2, #0x20
	strh r2, [r1, #0x7c]
	ldrh r2, [r1, #8]
	cmp r2, #0x40
	ldreq r2, _027E9330 ; =0x0380FFF4
	ldreq r3, [r2]
	addeq r2, r3, #0x300
	ldreqh r2, [r2, #0x2e]
	cmpeq r2, #1
	ldreqh r2, [r1, #0x7c]
	ldreq r1, [r3, #0x4ac]
	streqh r2, [r1, #0x2e]
	ldr r1, _027E9334 ; =0x048080BC
	cmp r0, #0
	ldreqh r0, [r1]
	biceq r0, r0, #6
	streqh r0, [r1]
	ldrneh r0, [r1]
	orrne r0, r0, #6
	strneh r0, [r1]
	bl WSetTxTimeStampOffset
	mov r0, #0
_027E9328:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E9330: .word 0x0380FFF4
_027E9334: .word 0x048080BC
	arm_func_end WSetPreambleType

	arm_func_start WSetAuthAlgo
WSetAuthAlgo: ; 0x027E9338
	cmp r0, #1
	ldrls r1, _027E9358 ; =0x0380FFF4
	movhi r0, #5
	ldrls r1, [r1]
	addls r1, r1, #0x300
	strlsh r0, [r1, #0x32]
	movls r0, #0
	bx lr
	.align 2, 0
_027E9358: .word 0x0380FFF4
	arm_func_end WSetAuthAlgo

	arm_func_start WSetCCA_ED
WSetCCA_ED: ; 0x027E935C
	stmdb sp!, {r4, lr}
	cmp r0, #3
	mov r4, r1
	movhi r0, #5
	bhi _027E9398
	cmp r4, #0x3f
	movhi r0, #5
	bhi _027E9398
	mov r1, r0
	mov r0, #0x13
	bl BBP_Write
	mov r1, r4
	mov r0, #0x35
	bl BBP_Write
	mov r0, #0
_027E9398:
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end WSetCCA_ED

	arm_func_start WSetMainAntenna
WSetMainAntenna: ; 0x027E93A0
	cmp r0, #1
	movhi r0, #5
	bxhi lr
	ldr r3, _027E9400 ; =0x0380FFF4
	mov r0, r0, lsl #0x10
	ldr r2, [r3]
	mov r1, r0, lsr #0x10
	add r0, r2, #0x300
	ldrh r2, [r0, #0x3a]
	mov r1, r1, lsl #0x1f
	bic r2, r2, #8
	orr r1, r2, r1, lsr #28
	strh r1, [r0, #0x3a]
	ldr r0, [r3]
	ldr r1, _027E9404 ; =0x04808290
	add r0, r0, #0x300
	ldrh r3, [r0, #0x3a]
	mov r0, #0
	mov r2, r3, lsl #0x1c
	mov r3, r3, lsl #0x1a
	mov r2, r2, lsr #0x1f
	eor r2, r2, r3, lsr #31
	strh r2, [r1]
	bx lr
	.align 2, 0
_027E9400: .word 0x0380FFF4
_027E9404: .word 0x04808290
	arm_func_end WSetMainAntenna

	arm_func_start WSetDiversity
WSetDiversity: ; 0x027E9408
	cmp r0, #1
	cmpls r1, #1
	movhi r0, #5
	bxhi lr
	cmp r0, #0
	beq _027E942C
	cmp r0, #1
	beq _027E9458
	b _027E9480
_027E942C:
	ldr r2, _027E94D4 ; =0x0380FFF4
	mov r1, r1, lsl #0x10
	ldr r3, [r2]
	mov r2, r1, lsr #0x10
	add r1, r3, #0x300
	ldrh r3, [r1, #0x3a]
	mov r2, r2, lsl #0x1f
	bic r3, r3, #0x20
	orr r2, r3, r2, lsr #26
	strh r2, [r1, #0x3a]
	b _027E9480
_027E9458:
	ldr r1, _027E94D4 ; =0x0380FFF4
	ldr r1, [r1]
	add r1, r1, #0x300
	ldrh r2, [r1, #0x2e]
	cmp r2, #1
	movne r0, #0xb
	bxne lr
	ldrh r2, [r1, #0x3a]
	bic r2, r2, #0x20
	strh r2, [r1, #0x3a]
_027E9480:
	ldr r3, _027E94D4 ; =0x0380FFF4
	mov r0, r0, lsl #0x10
	ldr r2, [r3]
	mov r1, r0, lsr #0x10
	add r0, r2, #0x300
	ldrh r2, [r0, #0x3a]
	mov r1, r1, lsl #0x1f
	bic r2, r2, #0x10
	orr r1, r2, r1, lsr #27
	strh r1, [r0, #0x3a]
	ldr r0, [r3]
	ldr r1, _027E94D8 ; =0x04808290
	add r0, r0, #0x300
	ldrh r3, [r0, #0x3a]
	mov r0, #0
	mov r2, r3, lsl #0x1c
	mov r3, r3, lsl #0x1a
	mov r2, r2, lsr #0x1f
	eor r2, r2, r3, lsr #31
	strh r2, [r1]
	bx lr
	.align 2, 0
_027E94D4: .word 0x0380FFF4
_027E94D8: .word 0x04808290
	arm_func_end WSetDiversity

	arm_func_start WSetBeaconSendRecvIndicate
WSetBeaconSendRecvIndicate: ; 0x027E94DC
	cmp r0, #1
	movhi r0, #5
	bxhi lr
	ldr r1, _027E9518 ; =0x0380FFF4
	mov r0, r0, lsl #0x10
	ldr r2, [r1]
	mov r1, r0, lsr #0x10
	add r0, r2, #0x300
	ldrh r2, [r0, #0x3a]
	mov r1, r1, lsl #0x1f
	bic r2, r2, #0x40
	orr r1, r2, r1, lsr #25
	strh r1, [r0, #0x3a]
	mov r0, #0
	bx lr
	.align 2, 0
_027E9518: .word 0x0380FFF4
	arm_func_end WSetBeaconSendRecvIndicate

	arm_func_start WSetNullKeyMode
WSetNullKeyMode: ; 0x027E951C
	cmp r0, #1
	movhi r0, #5
	bxhi lr
	ldr r2, _027E9564 ; =0x0380FFF4
	mov r1, r0, lsl #0x10
	ldr r3, [r2]
	mov r2, r1, lsr #0x10
	add r1, r3, #0x300
	ldrh r3, [r1, #0x3a]
	mov r2, r2, lsl #0x1f
	bic r3, r3, #0x80
	orr r2, r3, r2, lsr #24
	strh r2, [r1, #0x3a]
	ldreq r1, _027E9568 ; =0x0480802A
	ldreqh r0, [r1]
	streqh r0, [r1, #-2]
	mov r0, #0
	bx lr
	.align 2, 0
_027E9564: .word 0x0380FFF4
_027E9568: .word 0x0480802A
	arm_func_end WSetNullKeyMode

	arm_func_start WSetBssid
WSetBssid: ; 0x027E956C
	stmdb sp!, {r4, lr}
	ldr r1, _027E95C4 ; =0x0380FFF4
	mov r4, r0
	ldr r0, [r1]
	mov r1, r4
	add r0, r0, #0x3a8
	bl sub_027EA0E0
	ldr r0, _027E95C8 ; =0x04808020
	mov r1, r4
	bl sub_027EA0E0
	ldrh r0, [r4]
	ldr r1, _027E95CC ; =0x048080D0
	tst r0, #1
	ldrneh r0, [r1]
	bicne r0, r0, #0x400
	strneh r0, [r1]
	ldreqh r0, [r1]
	orreq r0, r0, #0x400
	streqh r0, [r1]
	mov r0, #0
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E95C4: .word 0x0380FFF4
_027E95C8: .word 0x04808020
_027E95CC: .word 0x048080D0
	arm_func_end WSetBssid

	arm_func_start WSetSsid
WSetSsid: ; 0x027E95D0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r2, _027E96DC ; =0x0380FFF4
	mov r8, r0
	ldr r2, [r2]
	cmp r8, #0x20
	mov r7, r1
	add r4, r2, #0x344
	mov r6, #0
	movhi r0, #5
	bhi _027E96D4
	ldrh r0, [r4, #8]
	cmp r0, #0x40
	addeq r0, r2, #0x300
	ldreqh r0, [r0, #0x2e]
	cmpeq r0, #1
	bne _027E962C
	ldrh r0, [r4, #0x1e]
	cmp r0, r8
	movne r0, #6
	bne _027E96D4
	ldrh r0, [r4, #0x92]
	cmp r0, #0
	movne r6, #1
_027E962C:
	mov r5, #0
	add sb, r4, #0x20
	b _027E9654
_027E9638:
	mov r0, r7
	bl WL_ReadByte
	mov r1, r0
	add r0, sb, r5
	bl WL_WriteByte
	add r7, r7, #1
	add r5, r5, #1
_027E9654:
	cmp r5, r8
	blo _027E9638
	add sb, r4, #0x20
	mov r7, #0
	b _027E9678
_027E9668:
	mov r1, r7
	add r0, sb, r5
	bl WL_WriteByte
	add r5, r5, #1
_027E9678:
	cmp r5, #0x20
	blo _027E9668
	strh r8, [r4, #0x1e]
	cmp r6, #0
	beq _027E96D0
	ldr r1, _027E96DC ; =0x0380FFF4
	ldrh r0, [r4, #0x92]
	ldr r1, [r1]
	mov r5, #0
	ldr r1, [r1, #0x4ac]
	add r4, r4, #0x20
	add r1, r1, #0x26
	add r6, r1, r0
	b _027E96C8
_027E96B0:
	add r0, r4, r5
	bl WL_ReadByte
	mov r1, r0
	add r0, r6, r5
	bl WL_WriteByte
	add r5, r5, #1
_027E96C8:
	cmp r5, r8
	blo _027E96B0
_027E96D0:
	mov r0, #0
_027E96D4:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_027E96DC: .word 0x0380FFF4
	arm_func_end WSetSsid

	arm_func_start WSetBeaconPeriod
WSetBeaconPeriod: ; 0x027E96E0
	stmdb sp!, {r3, lr}
	cmp r0, #0xa
	blo _027E96F4
	cmp r0, #0x3e8
	bls _027E96FC
_027E96F4:
	mov r0, #5
	b _027E9728
_027E96FC:
	ldr r3, _027E9730 ; =0x0380FFF4
	ldr r2, _027E9734 ; =0x0480808C
	ldr r1, [r3]
	add r1, r1, #0x300
	strh r0, [r1, #0xb2]
	strh r0, [r2]
	ldr r0, [r3]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x38]
	bl WSetFrameLifeTime
	mov r0, #0
_027E9728:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E9730: .word 0x0380FFF4
_027E9734: .word 0x0480808C
	arm_func_end WSetBeaconPeriod

	arm_func_start WSetDTIMPeriod
WSetDTIMPeriod: ; 0x027E9738
	cmp r0, #1
	blo _027E9748
	cmp r0, #0xff
	bls _027E9750
_027E9748:
	mov r0, #5
	bx lr
_027E9750:
	ldr r1, _027E9774 ; =0x0380FFF4
	ldr r2, _027E9778 ; =0x0480808E
	ldr r1, [r1]
	add r1, r1, #0x300
	strh r0, [r1, #0xb8]
	strh r0, [r2]
	mov r0, #0
	strh r0, [r2, #-6]
	bx lr
	.align 2, 0
_027E9774: .word 0x0380FFF4
_027E9778: .word 0x0480808E
	arm_func_end WSetDTIMPeriod

	arm_func_start WSetListenInterval
WSetListenInterval: ; 0x027E977C
	cmp r0, #1
	blo _027E978C
	cmp r0, #0xff
	bls _027E9794
_027E978C:
	mov r0, #5
	bx lr
_027E9794:
	ldr r1, _027E97AC ; =0x0380FFF4
	ldr r1, [r1]
	add r1, r1, #0x300
	strh r0, [r1, #0xb4]
	mov r0, #0
	bx lr
	.align 2, 0
_027E97AC: .word 0x0380FFF4
	arm_func_end WSetListenInterval

	arm_func_start WSetDefaultParameters
WSetDefaultParameters: ; 0x027E97B0
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	add r2, sp, #2
	mov r0, #0x36
	mov r1, #6
	bl FLASH_Read
	add r2, sp, #0
	mov r0, #0x3c
	mov r1, #2
	bl FLASH_Read
	add r0, sp, #2
	bl WSetMacAdrs
	mov r0, #7
	bl WSetRetryLimit
	ldrh r1, [sp]
	ldr r0, _027E98E4 ; =0x00007FFE
	and r0, r1, r0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl WSetEnableChannel
	mov r0, #2
	bl WSetMode
	mov r0, #0
	bl WSetRate
	mov r0, #0
	bl WSetWepMode
	mov r0, #0
	bl WSetWepKeyId
	ldr r0, _027E98E8 ; =_027F7300
	bl WSetWepKey
	mov r0, #0x1f4
	bl WSetBeaconPeriod
	mov r0, #0
	bl WSetBeaconType
	mov r0, #0
	bl WSetBcSsidResponse
	mov r0, #0x10
	bl WSetBeaconLostThreshold
	ldr r0, _027E98EC ; =0x0000FFFF
	mov r1, #0
	bl WSetActiveZoneTime
	ldr r0, _027E98F0 ; =_027F72A0
	bl WSetSsidMask
	mov r0, #1
	bl WSetPreambleType
	mov r0, #0
	bl WSetAuthAlgo
	ldr r0, _027E98F4 ; =_027F729C
	bl WSetRateSet
	mov r0, #0
	mov r1, #0x1f
	bl WSetCCA_ED
	mov r0, #5
	bl WSetFrameLifeTime
	mov r0, #0
	mov r1, r0
	bl WSetDiversity
	mov r0, #0
	bl WSetMainAntenna
	mov r0, #0
	bl WSetBeaconSendRecvIndicate
	mov r0, #0
	bl WSetNullKeyMode
	ldr r1, _027E98F8 ; =0x04808044
	ldrh r2, [r1]
	ldrh r0, [r1]
	ldrh r1, [r1]
	add r0, r2, r0, lsl #8
	bl RND_init
	ldr r0, _027E98FC ; =0x0380FFF4
	mov r1, #1
	ldr r0, [r0]
	add r0, r0, #0x300
	strh r1, [r0, #0x58]
	add sp, sp, #8
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E98E4: .word 0x00007FFE
_027E98E8: .word _027F7300
_027E98EC: .word 0x0000FFFF
_027E98F0: .word _027F72A0
_027E98F4: .word _027F729C
_027E98F8: .word 0x04808044
_027E98FC: .word 0x0380FFF4
	arm_func_end WSetDefaultParameters

	arm_func_start WSetChannel
WSetChannel: ; 0x027E9900
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov sl, r0
	ldr r0, _027E9B7C ; =0x0380FFF4
	cmp r1, #0
	ldr r0, [r0]
	ldrne sb, _027E9B80 ; =FLASH_DirectRead
	add r0, r0, #0x300
	ldrh r0, [r0, #0x2c]
	ldreq sb, _027E9B84 ; =FLASH_Read
	mov r2, #1
	tst r0, r2, lsl sl
	moveq r0, #5
	beq _027E9B70
	ldr r1, _027E9B88 ; =0x04808040
	add r0, r2, #0x8000
	ldrh r6, [r1]
	strh r0, [r1]
	sub r3, r1, #4
	add r1, r1, #0x1d4
_027E9950:
	ldrh r2, [r3]
	ldrh r0, [r1]
	mov r2, r2, asr #8
	cmp r2, #2
	bne _027E9950
	cmp r0, #0
	cmpne r0, #9
	bne _027E9950
	ldr r5, _027E9B7C ; =0x0380FFF4
	ldr r0, [r5]
	add r0, r0, #0x300
	strh sl, [r0, #0xbe]
	ldr r0, [r5]
	add r0, r0, #0x500
	ldrh r1, [r0, #0xf8]
	cmp r1, #2
	beq _027E99A4
	cmp r1, #3
	beq _027E9A74
	cmp r1, #5
	bne _027E9B5C
_027E99A4:
	sub r4, sl, #1
	mov r0, #6
	mul r5, r4, r0
	mov r0, #0
	str r0, [sp, #4]
	add r2, sp, #4
	add r0, r5, #0xf2
	mov r1, #3
	mov lr, pc
	bx sb
_027E99CC:
	ldr r0, [sp, #4]
	bl RF_Write
	add r2, sp, #4
	add r0, r5, #0xf5
	mov r1, #3
	mov lr, pc
	bx sb
_027E99E8:
	ldr r0, [sp, #4]
	bl RF_Write
	mov r1, #0
	ldr r0, _027E9B7C ; =0x0380FFF4
	str r1, [sp, #4]
	ldr r0, [r0]
	ldr r0, [r0, #0x604]
	tst r0, #0x10000
	beq _027E9A4C
	tst r0, #0x8000
	bne _027E9B5C
	add r2, sp, #4
	add r0, r4, #0x154
	mov r1, #1
	mov lr, pc
	bx sb
sub_027E9A28: ; 0x027E9A28
	ldr r1, _027E9B7C ; =0x0380FFF4
	ldr r0, [sp, #4]
	ldr r1, [r1]
	mov r0, r0, lsl #0x1b
	ldr r1, [r1, #0x604]
	orr r0, r1, r0, lsr #17
	str r0, [sp, #4]
	bl RF_Write
	b _027E9B5C
_027E9A4C:
	add r0, r4, #0x46
	add r2, sp, #4
	add r0, r0, #0x100
	mov r1, #1
	mov lr, pc
	bx sb
_027E9A64:
	ldr r1, [sp, #4]
	mov r0, #0x1e
	bl BBP_Write
	b _027E9B5C
_027E9A74:
	ldrh r0, [r0, #0xfc]
	mov r8, #0
	add r7, r0, #0xcf
	mov r4, r8
	mov fp, #1
	b _027E9AD0
_027E9A8C:
	mov r0, r7
	mov r1, fp
	add r2, sp, #0
	str r4, [sp, #4]
	str r4, [sp]
	mov lr, pc
	bx sb
_027E9AA8:
	add r0, r7, sl
	mov r1, #1
	add r2, sp, #4
	mov lr, pc
	bx sb
_027E9ABC:
	ldr r0, [sp]
	ldr r1, [sp, #4]
	bl BBP_Write
	add r7, r7, #0xf
	add r8, r8, #1
_027E9AD0:
	ldr r0, [r5]
	add r0, r0, #0x600
	ldrh r0, [r0]
	cmp r8, r0
	blo _027E9A8C
	mov r8, #0
	ldr r4, _027E9B7C ; =0x0380FFF4
	mov r5, r8
	mov fp, #1
	b _027E9B48
_027E9AF8:
	str r5, [sp, #4]
	mov r0, r7
	mov r1, fp
	add r2, sp, #4
	mov lr, pc
	bx sb
_027E9B10:
	ldr r1, [sp, #4]
	add r0, r7, sl
	mov r1, r1, lsl #8
	str r1, [sp, #4]
	mov r1, #1
	add r2, sp, #4
	mov lr, pc
	bx sb
_027E9B30:
	ldr r0, [sp, #4]
	orr r0, r0, #0x50000
	str r0, [sp, #4]
	bl RF_Write
	add r7, r7, #0xf
	add r8, r8, #1
_027E9B48:
	ldr r0, [r4]
	add r0, r0, #0x500
	ldrh r0, [r0, #0xfe]
	cmp r8, r0
	blo _027E9AF8
_027E9B5C:
	ldr r1, _027E9B88 ; =0x04808040
	mov r0, #3
	strh r6, [r1]
	strh r0, [r1, #8]
	mov r0, #0
_027E9B70:
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027E9B7C: .word 0x0380FFF4
_027E9B80: .word FLASH_DirectRead
_027E9B84: .word FLASH_Read
_027E9B88: .word 0x04808040
	arm_func_end WSetChannel

	arm_func_start WSetRateSet
WSetRateSet: ; 0x027E9B8C
	stmdb sp!, {r3, lr}
	ldr r1, _027E9BC8 ; =0x0380FFF4
	ldrh r2, [r0]
	ldr r3, [r1]
	add r1, r3, #0x300
	strh r2, [r1, #0xa4]
	ldrh r1, [r0, #2]
	ldrh r0, [r0]
	add r2, r3, #0x3a4
	orr r0, r1, r0
	strh r0, [r2, #2]
	bl WSetTxTimeStampOffset
	mov r0, #0
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E9BC8: .word 0x0380FFF4
	arm_func_end WSetRateSet

	arm_func_start WSetTxTimeStampOffset
WSetTxTimeStampOffset: ; 0x027E9BCC
	stmdb sp!, {r3, lr}
	ldr r0, _027E9C40 ; =0x0000E2E2
	add r2, sp, #0
	str r0, [sp]
	mov r0, #0x58
	mov r1, #2
	bl FLASH_Read
	ldr r0, [sp]
	add r0, r0, #2
	add r0, r0, #0x200
	str r0, [sp]
	bl WCalcManRate
	cmp r0, #0x14
	bne _027E9C2C
	ldr r1, [sp]
	ldr r0, _027E9C44 ; =0x048080BC
	sub r1, r1, #0x61
	sub r1, r1, #0x6100
	str r1, [sp]
	ldrh r0, [r0]
	tst r0, #2
	subne r0, r1, #0x60
	subne r0, r0, #0x6000
	strne r0, [sp]
_027E9C2C:
	ldr r1, [sp]
	ldr r0, _027E9C48 ; =0x04808140
	strh r1, [r0]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E9C40: .word 0x0000E2E2
_027E9C44: .word 0x048080BC
_027E9C48: .word 0x04808140
	arm_func_end WSetTxTimeStampOffset

	arm_func_start WSetPowerMgtMode
WSetPowerMgtMode: ; 0x027E9C4C
	stmdb sp!, {r3, lr}
	ldr r1, _027E9CAC ; =0x0380FFF4
	cmp r0, #0
	ldr r2, [r1]
	add r1, r2, #0x300
	add r3, r2, #0x31c
	strh r0, [r1, #0x52]
	ldrneh r0, [r3, #0x12]
	cmpne r0, #1
	ldrne r1, _027E9CB0 ; =0x04808006
	ldrneh r0, [r1]
	orrne r0, r0, #0x40
	strneh r0, [r1]
	bne _027E9CA0
	ldr r2, _027E9CB0 ; =0x04808006
	mov r1, #0
	ldrh r0, [r2]
	bic r0, r0, #0x40
	strh r0, [r2]
	ldrh r0, [r3, #0x20]
	bl WSetActiveZoneTime
_027E9CA0:
	mov r0, #0
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E9CAC: .word 0x0380FFF4
_027E9CB0: .word 0x04808006
	arm_func_end WSetPowerMgtMode

	arm_func_start WSetPowerState
WSetPowerState: ; 0x027E9CB4
	ldr r1, _027E9CD8 ; =0x0380FFF4
	ldr r2, _027E9CDC ; =0x0480803C
	ldr r1, [r1]
	mov r3, r0, lsr #1
	add r1, r1, #0x300
	strh r3, [r1, #0x54]
	strh r0, [r2]
	mov r0, #0
	bx lr
	.align 2, 0
_027E9CD8: .word 0x0380FFF4
_027E9CDC: .word 0x0480803C
	arm_func_end WSetPowerState

	arm_func_start WSetForcePowerState
WSetForcePowerState: ; 0x027E9CE0
	ldr r1, _027E9CF0 ; =0x04808040
	strh r0, [r1]
	mov r0, #0
	bx lr
	.align 2, 0
_027E9CF0: .word 0x04808040
	arm_func_end WSetForcePowerState

	arm_func_start WShutdown
WShutdown: ; 0x027E9CF4
	stmdb sp!, {r3, lr}
	ldr r0, _027E9D5C ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x500
	ldrh r0, [r0, #0xf8]
	cmp r0, #2
	bne _027E9D18
	ldr r0, _027E9D60 ; =0x0000C008
	bl RF_Write
_027E9D18:
	ldr r1, _027E9D64 ; =0x0000601E
	ldr r0, _027E9D68 ; =0x04808158
	strh r1, [r0]
	bl WaitLoop_BbpAccess
	ldr r1, _027E9D6C ; =0x0480815C
	mov r0, #0x1e
	ldrh r1, [r1]
	orr r1, r1, #0x3f
	bl BBP_Write
	ldr r2, _027E9D70 ; =0x0000800D
	ldr r1, _027E9D74 ; =0x04808168
	ldr r0, _027E9D78 ; =0x04808036
	strh r2, [r1]
	mov r1, #1
	strh r1, [r0]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E9D5C: .word 0x0380FFF4
_027E9D60: .word 0x0000C008
_027E9D64: .word 0x0000601E
_027E9D68: .word 0x04808158
_027E9D6C: .word 0x0480815C
_027E9D70: .word 0x0000800D
_027E9D74: .word 0x04808168
_027E9D78: .word 0x04808036
	arm_func_end WShutdown

	arm_func_start WWakeUp
WWakeUp: ; 0x027E9D7C
	stmdb sp!, {r4, lr}
	ldr r2, _027E9E14 ; =0x04808036
	mov r3, #0
	ldr r1, _027E9E18 ; =sub_027EA99C
	mov r0, #0x1f40
	strh r3, [r2]
	bl WaitLoop_Waitus
	ldr r1, _027E9E1C ; =0x04808168
	mov r2, #0
	ldr r0, _027E9E20 ; =0x0380FFF4
	strh r2, [r1]
	ldr r0, [r0]
	add r0, r0, #0x500
	ldrh r0, [r0, #0xf8]
	cmp r0, #2
	beq _027E9DC8
	cmp r0, #3
	beq _027E9E08
	b _027E9E0C
_027E9DC8:
	ldr r0, _027E9E24 ; =0x00006001
	strh r0, [r1, #-0x10]
	bl WaitLoop_BbpAccess
	ldr r1, _027E9E28 ; =0x0480815C
	mov r0, #1
	ldrh r4, [r1]
	and r1, r4, #0x7f
	bl BBP_Write
	mov r1, r4
	mov r0, #1
	bl BBP_Write
	ldr r0, _027E9E2C ; =0x00009C40
	ldr r1, _027E9E18 ; =sub_027EA99C
	bl WaitLoop_Waitus
	bl InitRF
	b _027E9E0C
_027E9E08:
	bl InitRF
_027E9E0C:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E9E14: .word 0x04808036
_027E9E18: .word sub_027EA99C
_027E9E1C: .word 0x04808168
_027E9E20: .word 0x0380FFF4
_027E9E24: .word 0x00006001
_027E9E28: .word 0x0480815C
_027E9E2C: .word 0x00009C40
	arm_func_end WWakeUp

	arm_func_start WSetFrameLifeTime
WSetFrameLifeTime: ; 0x027E9E30
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _027E9E8C ; =0x0380FFF4
	ldr r1, _027E9E90 ; =0x0000FFFF
	ldr r2, [r2]
	mov r6, r0
	add r5, r2, #0x31c
	cmp r6, r1
	streqh r1, [r5, #0x1c]
	add r4, r2, #0x344
	streqh r1, [r4, #0x8c]
	beq _027E9E80
	ldrh r0, [r4, #0x6e]
	mov r1, #0x64
	mul r0, r6, r0
	bl _u32_div_f
	cmp r0, #0x10000
	movhi r0, #5
	bhi _027E9E84
	strh r6, [r5, #0x1c]
	strh r0, [r4, #0x8c]
_027E9E80:
	mov r0, #0
_027E9E84:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027E9E8C: .word 0x0380FFF4
_027E9E90: .word 0x0000FFFF
	arm_func_end WSetFrameLifeTime

	arm_func_start WDisableTmpttPowerSave
WDisableTmpttPowerSave: ; 0x027E9E94
	ldr r1, _027E9ED8 ; =0x0380FFF4
	mov r2, #1
	ldr r0, [r1]
	add r0, r0, #0x300
	strh r2, [r0, #0xea]
	ldr r0, [r1]
	add r0, r0, #0x400
	ldrh r0, [r0, #0x68]
	cmp r0, #0
	bxne lr
	ldr r2, _027E9EDC ; =0x04808038
	mov r0, #0
	ldrh r1, [r2]
	bic r1, r1, #2
	strh r1, [r2]
	strh r0, [r2, #0x10]
	bx lr
	.align 2, 0
_027E9ED8: .word 0x0380FFF4
_027E9EDC: .word 0x04808038
	arm_func_end WDisableTmpttPowerSave

	arm_func_start WEnableTmpttPowerSave
WEnableTmpttPowerSave: ; 0x027E9EE0
	ldr r0, _027E9F08 ; =0x0380FFF4
	ldr r1, _027E9F0C ; =0x04808038
	ldr r0, [r0]
	mov r2, #0
	add r0, r0, #0x300
	strh r2, [r0, #0xea]
	ldrh r0, [r1]
	orr r0, r0, #2
	strh r0, [r1]
	bx lr
	.align 2, 0
_027E9F08: .word 0x0380FFF4
_027E9F0C: .word 0x04808038
	arm_func_end WEnableTmpttPowerSave

	arm_func_start WInitGameInfo
WInitGameInfo: ; 0x027E9F10
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _027E9F50 ; =0x0380FFF4
	mov r5, r0
	ldr r0, [r2]
	cmp r5, #0x80
	add r4, r0, #0x344
	movhi r0, #4
	bhi _027E9F48
	mov r0, r1
	ldr r1, [r4, #0x9c]
	add r2, r5, #1
	bl MIi_CpuCopy16
	strh r5, [r4, #0xa0]
	mov r0, #0
_027E9F48:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E9F50: .word 0x0380FFF4
	arm_func_end WInitGameInfo

	arm_func_start WSetGameInfo
WSetGameInfo: ; 0x027E9F54
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r2, _027E9FFC ; =0x0380FFF4
	mov r4, r0
	ldr r0, [r2]
	mov r8, r1
	cmp r4, #0x80
	add r5, r0, #0x344
	movhi r0, #4
	bhi _027E9FF4
	cmp r4, #0
	beq _027E9FE4
	ldrh r0, [r5, #0xa2]
	tst r0, #1
	beq _027E9FD4
	ldr r6, [r5, #0x9c]
	mov r1, #0xff
	mov r0, r6
	bl WL_WriteByte
	add r6, r6, #1
	mov r7, #0
	b _027E9FC8
_027E9FA8:
	mov r0, r8
	bl WL_ReadByte
	mov r1, r0
	mov r0, r6
	bl WL_WriteByte
	add r6, r6, #1
	add r8, r8, #1
	add r7, r7, #1
_027E9FC8:
	cmp r7, r4
	blo _027E9FA8
	b _027E9FE4
_027E9FD4:
	ldr r1, [r5, #0x9c]
	mov r0, r8
	add r2, r4, #1
	bl MIi_CpuCopy16
_027E9FE4:
	strh r4, [r5, #0xa0]
	mov r0, #1
	strh r0, [r5, #0xa4]
	mov r0, #0
_027E9FF4:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_027E9FFC: .word 0x0380FFF4
	arm_func_end WSetGameInfo

	arm_func_start WSetAids
WSetAids: ; 0x027EA000
	ldr r3, _027EA034 ; =0x0380FFF4
	ldr r2, _027EA038 ; =0x0480802A
	ldr r1, [r3]
	add r1, r1, #0x300
	strh r0, [r1, #0xae]
	strh r0, [r2]
	ldr r1, [r3]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x3a]
	mov r1, r1, lsl #0x18
	movs r1, r1, lsr #0x1f
	strneh r0, [r2, #-2]
	bx lr
	.align 2, 0
_027EA034: .word 0x0380FFF4
_027EA038: .word 0x0480802A
	arm_func_end WSetAids

	arm_func_start WClearAids
WClearAids: ; 0x027EA03C
	stmdb sp!, {r4, lr}
	ldr r1, _027EA090 ; =0x0380FFF4
	mov r0, #0
	ldr r1, [r1]
	add r4, r1, #0x344
	strh r0, [r4, #0x6a]
	bl WaitLoop_ClrAid
	ldr r0, _027EA094 ; =0x0480802A
	mov r1, #0
	strh r1, [r0]
	ldrh r0, [r4, #0x88]
	cmp r0, #0
	beq _027EA088
	bl DeleteTxFrames
	ldrh r0, [r4, #0x88]
	mov r1, #0x20
	bl CAM_SetStaState
	mov r0, #0
	strh r0, [r4, #0x88]
_027EA088:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EA090: .word 0x0380FFF4
_027EA094: .word 0x0480802A
	arm_func_end WClearAids

	arm_func_start WSetKSID
WSetKSID: ; 0x027EA098
	ldr r0, _027EA0B4 ; =0x0380FFF4
	ldr r1, _027EA0B8 ; =0x04808028
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0xae]
	strh r0, [r1]
	bx lr
	.align 2, 0
_027EA0B4: .word 0x0380FFF4
_027EA0B8: .word 0x04808028
	arm_func_end WSetKSID

	arm_func_start WClearKSID
WClearKSID: ; 0x027EA0BC
	stmdb sp!, {r3, lr}
	ldr r0, _027EA0DC ; =0x04808094
	ldrh r0, [r0]
	tst r0, #0x8000
	bne _027EA0D4
	bl WaitLoop_ClrAid
_027EA0D4:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EA0DC: .word 0x04808094
	arm_func_end WClearKSID

	arm_func_start sub_027EA0E0
sub_027EA0E0: ; 0x027EA0E0
	ldrh r2, [r1]
	strh r2, [r0]
	ldrh r2, [r1, #2]
	strh r2, [r0, #2]
	ldrh r1, [r1, #4]
	strh r1, [r0, #4]
	bx lr
	arm_func_end sub_027EA0E0

	arm_func_start WSetMacAdrs2
WSetMacAdrs2: ; 0x027EA0FC
	ldrh r3, [r1]
	strh r3, [r0]
	ldrh r3, [r1, #2]
	strh r3, [r0, #2]
	ldrh r1, [r1, #4]
	strh r1, [r0, #4]
	ldrh r1, [r2]
	strh r1, [r0, #6]
	ldrh r1, [r2, #2]
	strh r1, [r0, #8]
	ldrh r1, [r2, #4]
	strh r1, [r0, #0xa]
	bx lr
	arm_func_end WSetMacAdrs2

	arm_func_start WSetMacAdrs3
WSetMacAdrs3: ; 0x027EA130
	ldrh ip, [r1]
	strh ip, [r0]
	ldrh ip, [r1, #2]
	strh ip, [r0, #2]
	ldrh r1, [r1, #4]
	strh r1, [r0, #4]
	ldrh r1, [r2]
	strh r1, [r0, #6]
	ldrh r1, [r2, #2]
	strh r1, [r0, #8]
	ldrh r1, [r2, #4]
	strh r1, [r0, #0xa]
	ldrh r1, [r3]
	strh r1, [r0, #0xc]
	ldrh r1, [r3, #2]
	strh r1, [r0, #0xe]
	ldrh r1, [r3, #4]
	strh r1, [r0, #0x10]
	bx lr
	arm_func_end WSetMacAdrs3

	arm_func_start WInitCounter
WInitCounter: ; 0x027EA17C
	stmdb sp!, {r3, lr}
	bl WUpdateCounter
	ldr r1, _027EA1A8 ; =0x0380FFF4
	mov r0, #0
	ldr r1, [r1]
	mov r2, #0xb4
	add r1, r1, #0x13c
	add r1, r1, #0x400
	bl MIi_CpuClear32
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EA1A8: .word 0x0380FFF4
	arm_func_end WInitCounter

	arm_func_start WUpdateCounter
WUpdateCounter: ; 0x027EA1AC
	ldr r1, _027EA39C ; =0x0380FFF4
	ldr r0, _027EA3A0 ; =0x048081B0
	ldr r1, [r1]
	ldrh r2, [r0]
	ldr r3, [r1, #0x58c]
	and r2, r2, #0xff
	add r2, r3, r2
	str r2, [r1, #0x58c]
	ldrh ip, [r0, #2]
	ldr r3, [r1, #0x588]
	and r2, ip, #0xff
	add r3, r3, ip, asr #8
	str r3, [r1, #0x588]
	ldr r3, [r1, #0x598]
	add r2, r3, r2
	str r2, [r1, #0x598]
	ldrh ip, [r0, #4]
	ldr r3, [r1, #0x594]
	and r2, ip, #0xff
	add r3, r3, ip, asr #8
	str r3, [r1, #0x594]
	ldr r3, [r1, #0x590]
	add r2, r3, r2
	str r2, [r1, #0x590]
	ldrh ip, [r0, #6]
	ldr r3, [r1, #0x59c]
	and r2, ip, #0xff
	add r3, r3, ip, asr #8
	str r3, [r1, #0x59c]
	ldr r3, [r1, #0x574]
	add r2, r3, r2
	str r2, [r1, #0x574]
	ldrh r2, [r0, #8]
	ldr r3, [r1, #0x584]
	and r2, r2, #0xff
	add r2, r3, r2
	str r2, [r1, #0x584]
	ldrh r2, [r0, #0xa]
	ldr r3, [r1, #0x55c]
	and r2, r2, #0xff
	add r2, r3, r2
	str r2, [r1, #0x55c]
	ldrh ip, [r0, #0xc]
	ldr r3, [r1, #0x56c]
	and r2, ip, #0xff
	add r3, r3, ip, asr #8
	str r3, [r1, #0x56c]
	ldr r3, [r1, #0x580]
	add r2, r3, r2
	str r2, [r1, #0x580]
	ldrh ip, [r0, #0xe]
	ldr r3, [r1, #0x578]
	and r2, ip, #0xff
	add r2, r3, r2
	str r2, [r1, #0x578]
	ldr r2, [r1, #0x57c]
	add r2, r2, ip, asr #8
	str r2, [r1, #0x57c]
	ldrh r2, [r0, #0x10]
	ldr r3, [r1, #0x548]
	and r2, r2, #0xff
	add r2, r3, r2
	str r2, [r1, #0x548]
	ldrh r3, [r0, #0x20]
	ldr r2, [r1, #0x5b4]
	add r2, r2, r3, asr #8
	str r2, [r1, #0x5b4]
	ldrh ip, [r0, #0x22]
	ldr r3, [r1, #0x5b8]
	and r2, ip, #0xff
	add r2, r3, r2
	str r2, [r1, #0x5b8]
	ldr r2, [r1, #0x5bc]
	add r2, r2, ip, asr #8
	str r2, [r1, #0x5bc]
	ldrh ip, [r0, #0x24]
	ldr r3, [r1, #0x5c0]
	and r2, ip, #0xff
	add r2, r3, r2
	str r2, [r1, #0x5c0]
	ldr r2, [r1, #0x5c4]
	add r2, r2, ip, asr #8
	str r2, [r1, #0x5c4]
	ldrh ip, [r0, #0x26]
	ldr r3, [r1, #0x5c8]
	and r2, ip, #0xff
	add r2, r3, r2
	str r2, [r1, #0x5c8]
	ldr r2, [r1, #0x5cc]
	add r2, r2, ip, asr #8
	str r2, [r1, #0x5cc]
	ldrh ip, [r0, #0x28]
	ldr r3, [r1, #0x5d0]
	and r2, ip, #0xff
	add r2, r3, r2
	str r2, [r1, #0x5d0]
	ldr r2, [r1, #0x5d4]
	add r2, r2, ip, asr #8
	str r2, [r1, #0x5d4]
	ldrh ip, [r0, #0x2a]
	ldr r3, [r1, #0x5d8]
	and r2, ip, #0xff
	add r2, r3, r2
	str r2, [r1, #0x5d8]
	ldr r2, [r1, #0x5dc]
	add r2, r2, ip, asr #8
	str r2, [r1, #0x5dc]
	ldrh ip, [r0, #0x2c]
	ldr r3, [r1, #0x5e0]
	and r2, ip, #0xff
	add r2, r3, r2
	str r2, [r1, #0x5e0]
	ldr r2, [r1, #0x5e4]
	add r2, r2, ip, asr #8
	str r2, [r1, #0x5e4]
	ldrh r3, [r0, #0x2e]
	ldr r2, [r1, #0x5e8]
	and r0, r3, #0xff
	add r0, r2, r0
	str r0, [r1, #0x5e8]
	ldr r0, [r1, #0x5ec]
	add r0, r0, r3, asr #8
	str r0, [r1, #0x5ec]
	bx lr
	.align 2, 0
_027EA39C: .word 0x0380FFF4
_027EA3A0: .word 0x048081B0
	arm_func_end WUpdateCounter

	arm_func_start WCheckSSID
WCheckSSID: ; 0x027EA3A4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r2, _027EA470 ; =0x0380FFF4
	mov sb, r0
	ldr r0, [r2]
	mov r8, r1
	cmp sb, #0x20
	add r2, r0, #0x344
	movhi r0, #0
	bhi _027EA468
	ldrh r1, [r2, #0x1e]
	cmp r1, #0
	moveq r0, #1
	beq _027EA468
	add r0, r0, #0x400
	ldrh r0, [r0, #4]
	cmp r0, #0x13
	bne _027EA3FC
	cmp sb, r1
	movlo r0, #0
	blo _027EA468
	mov sb, r1
	b _027EA408
_027EA3FC:
	cmp sb, r1
	movne r0, #0
	bne _027EA468
_027EA408:
	add r5, r2, #0x20
	add r6, r2, #0x40
	mov r7, #0
	b _027EA45C
_027EA418:
	mov r0, r6
	bl WL_ReadByte
	mov r4, r0
	mov r0, r8
	add r6, r6, #1
	bl WL_ReadByte
	mov sl, r0
	mov r0, r5
	add r8, r8, #1
	bl WL_ReadByte
	orr r1, sl, r4
	orr r0, r0, r4
	cmp r1, r0
	add r5, r5, #1
	movne r0, #0
	bne _027EA468
	add r7, r7, #1
_027EA45C:
	cmp r7, sb
	blo _027EA418
	mov r0, #1
_027EA468:
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_027EA470: .word 0x0380FFF4
	arm_func_end WCheckSSID

	arm_func_start MatchMacAdrs
MatchMacAdrs: ; 0x027EA474
	ldrh r3, [r0, #4]
	ldrh r2, [r1, #4]
	cmp r3, r2
	ldreqh r3, [r0, #2]
	ldreqh r2, [r1, #2]
	cmpeq r3, r2
	ldreqh r2, [r0]
	ldreqh r0, [r1]
	cmpeq r2, r0
	moveq r0, #1
	movne r0, #0
	bx lr
	arm_func_end MatchMacAdrs

	arm_func_start CheckEnableChannel
CheckEnableChannel: ; 0x027EA4A4
	ldr r1, _027EA4C0 ; =0x0380FFF4
	mov r2, #1
	ldr r1, [r1]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x2c]
	and r0, r1, r2, lsl r0
	bx lr
	.align 2, 0
_027EA4C0: .word 0x0380FFF4
	arm_func_end CheckEnableChannel

	arm_func_start WElement2RateSet
WElement2RateSet: ; 0x027EA4C4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov sb, r1
	mov r1, #0
	mov r4, r0
	strh r1, [sb]
	add r0, r4, #1
	strh r1, [sb, #2]
	bl WL_ReadByte
	add r6, r4, #2
	ldr r5, _027EA574 ; =_027F73B4
	mov r8, r0
	mov r7, #0
	mov r4, #1
	b _027EA564
_027EA4FC:
	add r0, r6, r7
	bl WL_ReadByte
	and r1, r0, #0x7f
	sub r1, r1, #1
	cmp r1, #0x78
	bhs _027EA544
	mov r1, r1, lsl #1
	ldrh r2, [r5, r1]
	cmp r2, #0xff
	beq _027EA544
	ldrh r1, [sb, #2]
	tst r0, #0x80
	orr r0, r1, r4, lsl r2
	strh r0, [sb, #2]
	ldrneh r0, [sb]
	orrne r0, r0, r4, lsl r2
	strneh r0, [sb]
	b _027EA560
_027EA544:
	ldrh r1, [sb, #2]
	tst r0, #0x80
	orr r0, r1, #0x8000
	strh r0, [sb, #2]
	ldrneh r0, [sb]
	orrne r0, r0, #0x8000
	strneh r0, [sb]
_027EA560:
	add r7, r7, #1
_027EA564:
	cmp r7, r8
	blo _027EA4FC
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_027EA574: .word _027F73B4
	arm_func_end WElement2RateSet

	arm_func_start WCalcManRate
WCalcManRate: ; 0x027EA578
	ldr r0, _027EA5C0 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r1, [r0, #0x30]
	cmp r1, #0
	beq _027EA59C
	cmp r1, #1
	beq _027EA5B0
	b _027EA5B8
_027EA59C:
	ldrh r0, [r0, #0xa4]
	tst r0, #1
	beq _027EA5B8
	mov r0, #0xa
	bx lr
_027EA5B0:
	mov r0, #0xa
	bx lr
_027EA5B8:
	mov r0, #0x14
	bx lr
	.align 2, 0
_027EA5C0: .word 0x0380FFF4
	arm_func_end WCalcManRate

	arm_func_start BBP_Read
BBP_Read: ; 0x027EA5C4
	stmdb sp!, {r3, lr}
	ldr r1, _027EA5E8 ; =0x04808158
	orr r0, r0, #0x6000
	strh r0, [r1]
	bl WaitLoop_BbpAccess
	ldr r0, _027EA5EC ; =0x0480815C
	ldrh r0, [r0]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EA5E8: .word 0x04808158
_027EA5EC: .word 0x0480815C
	arm_func_end BBP_Read

	arm_func_start BBP_Write
BBP_Write: ; 0x027EA5F0
	stmdb sp!, {r3, lr}
	ldr r2, _027EA61C ; =0x0480815A
	orr r0, r0, #0x5000
	strh r1, [r2]
	strh r0, [r2, #-2]
	bl WaitLoop_BbpAccess
	cmp r0, #0
	mvnne r0, #0
	moveq r0, #0
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EA61C: .word 0x0480815A
	arm_func_end BBP_Write

	arm_func_start RF_Write
RF_Write: ; 0x027EA620
	ldr r2, _027EA638 ; =0x0480817E
	ldr ip, _027EA63C ; =WaitLoop_RfAccess
	strh r0, [r2]
	mov r1, r0, lsr #0x10
	strh r1, [r2, #-2]
	bx ip
	.align 2, 0
_027EA638: .word 0x0480817E
_027EA63C: .word WaitLoop_RfAccess
	arm_func_end RF_Write

	arm_func_start CalcBbpCRC
CalcBbpCRC: ; 0x027EA640
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	mov r8, #0
	str r8, [sp]
	mov r7, r8
	mov r6, #0x64
	add r4, sp, #0
	mov r5, #1
_027EA660:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl FLASH_Read
	cmp r7, #1
	ldreq r0, [sp]
	mov r1, r8
	andeq r0, r0, #0x80
	streq r0, [sp]
	ldr r0, [sp]
	and r0, r0, #0xff
	bl calc_NextCRC
	add r7, r7, #1
	mov r8, r0
	cmp r7, #0x69
	add r6, r6, #1
	blo _027EA660
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, lr}
	bx lr
	arm_func_end CalcBbpCRC

	arm_func_start WConfigDevice
WConfigDevice: ; 0x027EA6B0
	stmdb sp!, {r4, lr}
	ldr r1, _027EA71C ; =0x0380FFF4
	mov r0, #0
	ldr r1, [r1]
	mov r2, #0x10
	add r1, r1, #0x1f8
	add r4, r1, #0x400
	mov r1, r4
	bl MIi_CpuClear16
	mov r2, r4
	mov r0, #0x40
	mov r1, #1
	bl FLASH_Read
	add r2, r4, #2
	mov r0, #0x41
	mov r1, #1
	bl FLASH_Read
	add r2, r4, #4
	mov r0, #0x42
	mov r1, #1
	bl FLASH_Read
	add r2, r4, #6
	mov r0, #0x43
	mov r1, #1
	bl FLASH_Read
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EA71C: .word 0x0380FFF4
	arm_func_end WConfigDevice

	arm_func_start InitMac
InitMac: ; 0x027EA720
	ldr r2, _027EA754 ; =_027F7350
	mov r3, #0
_027EA728:
	mov r0, r3, lsl #2
	ldrh r0, [r2, r0]
	add r1, r2, r3, lsl #2
	add r0, r0, #0x4800000
	add r3, r3, #1
	ldrh r1, [r1, #2]
	add r0, r0, #0x8000
	strh r1, [r0]
	cmp r3, #0x19
	blo _027EA728
	bx lr
	.align 2, 0
_027EA754: .word _027F7350
	arm_func_end InitMac

	arm_func_start InitBaseBand
InitBaseBand: ; 0x027EA758
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r0, _027EA7BC ; =0x04808160
	mov r1, #0x100
	strh r1, [r0]
	mov r6, #0
	str r6, [sp]
	mov r7, #0x64
	add r4, sp, #0
	mov r5, #1
_027EA77C:
	mov r0, r7
	mov r1, r5
	mov r2, r4
	bl FLASH_Read
	ldr r1, [sp]
	mov r0, r6
	bl BBP_Write
	add r6, r6, #1
	cmp r6, #0x69
	add r7, r7, #1
	blo _027EA77C
	mov r0, #0x5a
	mov r1, #2
	bl BBP_Write
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027EA7BC: .word 0x04808160
	arm_func_end InitBaseBand

	arm_func_start InitRF
InitRF: ; 0x027EA7C0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	ldr r0, _027EA93C ; =0x0380FFF4
	ldr r5, _027EA940 ; =_027F72E0
	ldr r0, [r0]
	mov r8, #0
	add r0, r0, #0x1f8
	str r8, [sp]
	add r4, r0, #0x400
	add r6, sp, #0
	mov r7, #2
_027EA7EC:
	mov r0, r8, lsl #1
	mov r1, r7
	mov r2, r6
	add r0, r0, #0x44
	bl FLASH_Read
	mov r0, r8, lsl #1
	ldrh r0, [r5, r0]
	add r8, r8, #1
	add r0, r0, #0x4800000
	ldr r1, [sp]
	add r0, r0, #0x8000
	strh r1, [r0]
	cmp r8, #0x10
	blo _027EA7EC
	ldrh r1, [r4, #2]
	ldr r0, _027EA944 ; =0x04808184
	mov r2, r1, lsr #7
	mov r1, r2, lsl #8
	str r1, [sp, #4]
	ldrh r1, [r4, #2]
	mov r7, #0xce
	and r1, r1, #0x7f
	orr r1, r1, r2, lsl #8
	str r1, [sp, #4]
	strh r1, [r0]
	ldrh r0, [r4, #2]
	ldrh r1, [r4]
	and r0, r0, #0x7f
	add r2, r0, #7
	mov r0, r2, asr #2
	add r0, r2, r0, lsr #29
	ldrh r8, [r4, #4]
	cmp r1, #3
	mov r6, r0, asr #3
	bne _027EA8DC
	add r0, r8, #0xce
	add r2, r4, #8
	mov r1, #1
	bl FLASH_Read
	mov sb, #0
	add r4, sp, #4
	mov r6, sb
	mov r5, #1
	b _027EA8D0
_027EA89C:
	str r6, [sp, #4]
	mov r0, r7
	mov r1, r5
	mov r2, r4
	bl FLASH_Read
	mov r0, sb, lsl #8
	ldr r1, [sp, #4]
	add r0, r0, #0x50000
	orr r0, r1, r0
	str r0, [sp, #4]
	bl RF_Write
	add sb, sb, #1
	add r7, r7, #1
_027EA8D0:
	cmp sb, r8
	blo _027EA89C
	b _027EA930
_027EA8DC:
	mov r0, #0
	str r0, [sp, #4]
	add r5, sp, #4
	b _027EA928
_027EA8EC:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl FLASH_Read
	ldr r0, [sp, #4]
	bl RF_Write
	ldrh r0, [r4]
	sub r8, r8, #1
	cmp r0, #2
	ldreq r1, [sp, #4]
	add r7, r7, r6
	moveq r0, r1, lsr #0x12
	cmpeq r0, #9
	biceq r0, r1, #0x7c00
	streq r0, [r4, #0xc]
_027EA928:
	cmp r8, #0
	bne _027EA8EC
_027EA930:
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_027EA93C: .word 0x0380FFF4
_027EA940: .word _027F72E0
_027EA944: .word 0x04808184
	arm_func_end InitRF

	arm_func_start InitializeAlarm
InitializeAlarm: ; 0x027EA948
	stmdb sp!, {r4, lr}
	ldr r0, _027EA998 ; =0x0380FFF4
	ldr r4, [r0]
	bl OS_IsAlarmAvailable
	cmp r0, #0
	addeq r0, r4, #0x300
	ldreqh r1, [r0, #0x3e]
	orreq r1, r1, #0x40
	streqh r1, [r0, #0x3e]
	beq _027EA990
	add r0, r4, #0x208
	add r0, r0, #0x400
	bl OS_CreateAlarm
	add r0, r4, #0x234
	add r0, r0, #0x400
	bl OS_CreateAlarm
	add r0, r4, #0x660
	bl OS_CreateAlarm
_027EA990:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EA998: .word 0x0380FFF4
	arm_func_end InitializeAlarm

	arm_func_start sub_027EA99C
sub_027EA99C: ; 0x027EA99C
	mov r1, #0
	str r1, [r0]
	bx lr
	arm_func_end sub_027EA99C

	arm_func_start sub_027EA9A8
sub_027EA9A8: ; 0x027EA9A8
	ldr ip, _027EA9B4 ; =WaitLoop_Waitus
	ldr r1, _027EA9B8 ; =sub_027EA99C
	bx ip
	.align 2, 0
_027EA9B4: .word WaitLoop_Waitus
_027EA9B8: .word sub_027EA99C
	arm_func_end sub_027EA9A8

	arm_func_start SetupPeriodicTimeOut
SetupPeriodicTimeOut: ; 0x027EA9BC
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	ldr r2, _027EAA44 ; =0x0380FFF4
	mov r5, r0
	ldr r0, [r2]
	mov r4, r1
	add r0, r0, #0x208
	add r0, r0, #0x400
	bl OS_CancelAlarm
	ldr r0, _027EAA48 ; =0x000082EA
	mov r1, #0
	umull r3, r2, r5, r0
	mla r2, r5, r1, r2
	mov r5, r1
	mla r2, r5, r0, r2
	mov r6, r3, lsr #6
	orr r6, r6, r2, lsl #26
	bl OS_GetTick
	adds r0, r6, r0
	adc r2, r1, #0
	mov r1, r0
	str r4, [sp, #4]
	mov r0, r5
	str r0, [sp, #8]
	ldr r0, _027EAA44 ; =0x0380FFF4
	str r5, [sp]
	ldr r0, [r0]
	mov r3, r6
	add r0, r0, #0x208
	add r0, r0, #0x400
	bl OS_SetPeriodicAlarm
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027EAA44: .word 0x0380FFF4
_027EAA48: .word 0x000082EA
	arm_func_end SetupPeriodicTimeOut

	arm_func_start ClearPeriodicTimeOut
ClearPeriodicTimeOut: ; 0x027EAA4C
	ldr r0, _027EAA64 ; =0x0380FFF4
	ldr ip, _027EAA68 ; =OS_CancelAlarm
	ldr r0, [r0]
	add r0, r0, #0x208
	add r0, r0, #0x400
	bx ip
	.align 2, 0
_027EAA64: .word 0x0380FFF4
_027EAA68: .word OS_CancelAlarm
	arm_func_end ClearPeriodicTimeOut

	arm_func_start WIntervalTimer
WIntervalTimer: ; 0x027EAA6C
	stmdb sp!, {r4, lr}
	ldr r1, _027EAAE8 ; =0x0380FFF4
	mov r0, #1
	ldr r4, [r1]
	mov r1, #0xa
	ldr r2, [r4, #0x3ec]
	add r2, r2, #1
	str r2, [r4, #0x3ec]
	bl AddTask
	mov r0, #2
	mov r1, #0x12
	bl AddTask
	mov r0, #1
	mov r1, #0x11
	bl AddTask
	add r0, r4, #0x100
	ldrh r0, [r0, #0xfc]
	cmp r0, #0
	beq _027EAAC4
	mov r0, #2
	mov r1, #0x13
	bl AddTask
_027EAAC4:
	add r0, r4, #0x300
	ldrh r0, [r0, #0xf4]
	cmp r0, #0
	beq _027EAAE0
	mov r0, #2
	mov r1, #0x15
	bl AddTask
_027EAAE0:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EAAE8: .word 0x0380FFF4
	arm_func_end WIntervalTimer

	arm_func_start SetupTimeOut
SetupTimeOut: ; 0x027EAAEC
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _027EAB54 ; =0x0380FFF4
	mov r5, r0
	ldr r0, [r2]
	mov r4, r1
	add r0, r0, #0x234
	add r0, r0, #0x400
	bl OS_CancelAlarm
	mov r3, #0
	ldr r0, _027EAB58 ; =0x000082EA
	mov r1, r3
	umull r2, ip, r5, r0
	mla ip, r5, r3, ip
	mla ip, r1, r0, ip
	mov r1, r2, lsr #6
	str r3, [sp]
	ldr r0, _027EAB54 ; =0x0380FFF4
	mov r3, r4
	ldr r0, [r0]
	mov r2, ip, lsr #6
	add r0, r0, #0x234
	add r0, r0, #0x400
	orr r1, r1, ip, lsl #26
	bl OS_SetAlarm
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027EAB54: .word 0x0380FFF4
_027EAB58: .word 0x000082EA
	arm_func_end SetupTimeOut

	arm_func_start SetupUsTimeOut
SetupUsTimeOut: ; 0x027EAB5C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _027EABD8 ; =0x0380FFF4
	mov r5, r0
	ldr r0, [r2]
	mov r4, r1
	add r0, r0, #0x234
	add r0, r0, #0x400
	bl OS_CancelAlarm
	ldr r0, _027EABDC ; =0x000082EA
	mov r3, #0
	umull ip, r2, r5, r0
	mla r2, r5, r3, r2
	mov r1, r3
	mla r2, r1, r0, r2
	mov r0, ip, lsr #6
	mov r1, r2, lsr #6
	orr r0, r0, r2, lsl #26
	mov r2, #0x3e8
	bl sub_03806B80
	mov r2, r1
	mov r1, r0
	mov r0, #0
	str r0, [sp]
	ldr r0, _027EABD8 ; =0x0380FFF4
	mov r3, r4
	ldr r0, [r0]
	add r0, r0, #0x234
	add r0, r0, #0x400
	bl OS_SetAlarm
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027EABD8: .word 0x0380FFF4
_027EABDC: .word 0x000082EA
	arm_func_end SetupUsTimeOut

	arm_func_start ClearTimeOut
ClearTimeOut: ; 0x027EABE0
	ldr r0, _027EABF8 ; =0x0380FFF4
	ldr ip, _027EABFC ; =OS_CancelAlarm
	ldr r0, [r0]
	add r0, r0, #0x234
	add r0, r0, #0x400
	bx ip
	.align 2, 0
_027EABF8: .word 0x0380FFF4
_027EABFC: .word OS_CancelAlarm
	arm_func_end ClearTimeOut

	arm_func_start DMA_Read
DMA_Read: ; 0x027EAC00
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r3, _027EAC74 ; =0x04805F60
	add r2, r2, #1
	mov r5, r1
	bic r2, r2, #1
	add r1, r5, r2
	cmp r1, r3
	mov r6, r0
	subhi r4, r3, r5
	subhi r7, r2, r4
	movls r4, r2
	movls r7, #0
	mov r0, r5
	mov r1, r6
	mov r2, r4
	bl MIi_CpuCopy16
	cmp r7, #0
	beq _027EAC6C
	ldr r0, _027EAC78 ; =0x0380FFF4
	add r3, r5, r4
	ldr r0, [r0]
	mov r2, r7
	add r0, r0, #0x300
	ldrh r0, [r0, #0xde]
	add r1, r6, r4
	sub r0, r3, r0
	bl MIi_CpuCopy16
_027EAC6C:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027EAC74: .word 0x04805F60
_027EAC78: .word 0x0380FFF4
	arm_func_end DMA_Read

	arm_func_start DMA_Write
DMA_Write: ; 0x027EAC7C
	ldr ip, _027EAC98 ; =MIi_CpuCopy16
	mov r3, r0
	add r2, r2, #1
	mov r0, r1
	mov r1, r3
	bic r2, r2, #1
	bx ip
	.align 2, 0
_027EAC98: .word MIi_CpuCopy16
	arm_func_end DMA_Write

	arm_func_start DMA_WriteHeaderData
DMA_WriteHeaderData: ; 0x027EAC9C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r2
	mov r0, r1
	mov r4, r3
	mov r1, r6
	mov r2, #0x24
	bl MIi_CpuCopy16
	cmp r4, #0
	beq _027EACD8
	add r2, r4, #1
	mov r0, r5
	add r1, r6, #0x24
	bic r2, r2, #1
	bl MIi_CpuCopy16
_027EACD8:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	arm_func_end DMA_WriteHeaderData

	arm_func_start DMA_WepWriteHeaderData
DMA_WepWriteHeaderData: ; 0x027EACE0
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r2
	mov r0, r1
	mov r4, r3
	mov r1, r6
	mov r2, #0x24
	bl MIi_CpuCopy16
	cmp r4, #0
	beq _027EAD1C
	add r2, r4, #1
	mov r0, r5
	add r1, r6, #0x28
	bic r2, r2, #1
	bl MIi_CpuCopy16
_027EAD1C:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	arm_func_end DMA_WepWriteHeaderData

	arm_func_start WL_WriteByte
WL_WriteByte: ; 0x027EAD24
	tst r0, #1
	ldrneh r2, [r0, #-1]
	andne r2, r2, #0xff
	orrne r1, r2, r1, lsl #8
	strneh r1, [r0, #-1]
	ldreqh r2, [r0]
	andeq r1, r1, #0xff
	andeq r2, r2, #0xff00
	orreq r1, r2, r1
	streqh r1, [r0]
	bx lr
	arm_func_end WL_WriteByte

	arm_func_start WL_ReadByte
WL_ReadByte: ; 0x027EAD50
	tst r0, #1
	ldrneh r0, [r0, #-1]
	movne r0, r0, asr #8
	ldreqh r0, [r0]
	and r0, r0, #0xff
	and r0, r0, #0xff
	bx lr
	arm_func_end WL_ReadByte

	arm_func_start RND_init
RND_init: ; 0x027EAD6C
	ldr r3, _027EAD98 ; =0x0380FFF4
	ldr r2, _027EAD9C ; =0x0000FFF8
	ldr r3, [r3]
	and r0, r0, r2
	add r2, r0, #5
	add r0, r3, #0x500
	strh r2, [r0, #0xf0]
	add r2, r3, #0x5f0
	orr r0, r1, #1
	strh r0, [r2, #2]
	bx lr
	.align 2, 0
_027EAD98: .word 0x0380FFF4
_027EAD9C: .word 0x0000FFF8
	arm_func_end RND_init

	arm_func_start RND_seed
RND_seed: ; 0x027EADA0
	ldr r1, _027EADB4 ; =0x0380FFF4
	ldr r1, [r1]
	add r1, r1, #0x500
	strh r0, [r1, #0xf4]
	bx lr
	.align 2, 0
_027EADB4: .word 0x0380FFF4
	arm_func_end RND_seed

	arm_func_start RND_rand
RND_rand: ; 0x027EADB8
	ldr r0, _027EADE4 ; =0x0380FFF4
	ldr r0, [r0]
	add r3, r0, #0x5f0
	add r0, r0, #0x500
	ldrh r2, [r3, #2]
	ldrh r1, [r3, #4]
	ldrh r0, [r0, #0xf0]
	mla r0, r1, r0, r2
	strh r0, [r3, #4]
	ldrh r0, [r3, #4]
	bx lr
	.align 2, 0
_027EADE4: .word 0x0380FFF4
	arm_func_end RND_rand

	arm_func_start calc_NextCRC
calc_NextCRC: ; 0x027EADE8
	stmdb sp!, {r4, lr}
	ldr r2, _027EAE60 ; =_027F72C0
	mov r4, r1, lsl #0x1c
	ldr r3, _027EAE64 ; =0x00000FFF
	mov r4, r4, lsr #0x1b
	mov ip, r0, lsl #0x1c
	mov lr, ip, lsr #0x1b
	and r1, r3, r1, asr #4
	ldrh r4, [r2, r4]
	mov r1, r1, lsl #0x10
	mov r0, r0, asr #4
	mov r0, r0, lsl #0x1c
	mov ip, r0, lsr #0x1b
	ldrh r0, [r2, lr]
	eor r1, r4, r1, lsr #16
	eor r0, r1, r0
	mov r0, r0, lsl #0x10
	mov r1, r0, lsr #0x10
	mov r0, r1, lsl #0x1c
	mov r0, r0, lsr #0x1b
	and r1, r3, r1, asr #4
	ldrh r3, [r2, r0]
	mov r0, r1, lsl #0x10
	ldrh r1, [r2, ip]
	eor r0, r3, r0, lsr #16
	eor r0, r0, r1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EAE60: .word _027F72C0
_027EAE64: .word 0x00000FFF
	arm_func_end calc_NextCRC

	arm_func_start WCheckTxBufIdBeforeFrame
WCheckTxBufIdBeforeFrame: ; 0x027EAE68
	stmdb sp!, {r4, lr}
	ldr r4, [r0, #8]
	ldr r1, _027EAEDC ; =0x0000B6B8
	ldrh r2, [r4, #-4]
	sub lr, r4, #4
	cmp r2, r1
	ldreqh r2, [lr, #2]
	ldreq r1, _027EAEE0 ; =0x00001D46
	cmpeq r2, r1
	moveq r0, #0
	beq _027EAED4
	ldr r3, _027EAEDC ; =0x0000B6B8
	mov ip, #1
	strh ip, [r4, #0xa]
	ldr r2, _027EAEE0 ; =0x00001D46
	strh r3, [lr]
	strh r2, [lr, #2]
	ldr r1, [r0, #8]
	ldr r0, _027EAEE4 ; =0x0380FFF4
	strh r3, [r1, #0xc]
	strh r2, [r1, #0xe]
	ldr r1, [r0]
	mov r0, ip
	add r1, r1, #0x300
	ldrh r2, [r1, #0xfa]
	add r2, r2, #1
	strh r2, [r1, #0xfa]
_027EAED4:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EAEDC: .word 0x0000B6B8
_027EAEE0: .word 0x00001D46
_027EAEE4: .word 0x0380FFF4
	arm_func_end WCheckTxBufIdBeforeFrame

	arm_func_start WaitMacStop
WaitMacStop: ; 0x027EAEE8
	ldr r0, _027EAF20 ; =0x04808004
	mov r1, #0
	strh r1, [r0]
	mov r2, #0x10
	add r1, r0, #0x210
	b _027EAF14
_027EAF00:
	ldrh r0, [r1]
	cmp r0, #0
	cmpne r0, #9
	bxeq lr
	sub r2, r2, #1
_027EAF14:
	cmp r2, #0
	bne _027EAF00
	bx lr
	.align 2, 0
_027EAF20: .word 0x04808004
	arm_func_end WaitMacStop

	arm_func_start RestoreTxFrame
RestoreTxFrame: ; 0x027EAF24
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrh r0, [r4]
	cmp r0, #0
	beq _027EAF64
	bl WaitMacStop
	ldr r1, [r4, #0xc]
	ldr r0, [r4, #8]
	sub r1, r1, #0x10
	bl CopyTxFrmToMacBuf
	ldr r0, _027EAF6C ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r1, [r0, #0xfc]
	add r1, r1, #1
	strh r1, [r0, #0xfc]
_027EAF64:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EAF6C: .word 0x0380FFF4
	arm_func_end RestoreTxFrame

	arm_func_start WCheckTxBuf
WCheckTxBuf: ; 0x027EAF70
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _027EB064 ; =0x0380FFF4
	ldr r2, [r0]
	add r0, r2, #0x300
	ldrh r1, [r0, #0x50]
	add r0, r2, #0x2c
	cmp r1, #1
	add r4, r2, #0x344
	add r5, r0, #0x400
	beq _027EAFA8
	cmp r1, #2
	beq _027EAFDC
	cmp r1, #3
	b _027EB018
_027EAFA8:
	add r0, r5, #0x78
	bl WCheckTxBufIdBeforeFrame
	cmp r0, #0
	beq _027EAFC0
	bl WaitMacStop
	bl MakeBeaconFrame
_027EAFC0:
	add r0, r5, #0x28
	bl WCheckTxBufIdBeforeFrame
	cmp r0, #0
	beq _027EB018
	add r0, r5, #0x28
	bl RestoreTxFrame
	b _027EB018
_027EAFDC:
	add r0, r5, #0x64
	bl WCheckTxBufIdBeforeFrame
	add r0, r5, #0x28
	bl WCheckTxBufIdBeforeFrame
	cmp r0, #0
	beq _027EB018
	ldrh r0, [r5, #0x28]
	cmp r0, #0
	beq _027EB004
	bl WaitMacStop
_027EB004:
	ldrh r0, [r4, #0x6a]
	bl MakePsPollFrame
	ldrh r0, [r4, #0xb8]
	add r0, r0, #1
	strh r0, [r4, #0xb8]
_027EB018:
	add r0, r5, #0x14
	bl WCheckTxBufIdBeforeFrame
	cmp r0, #0
	beq _027EB030
	add r0, r5, #0x14
	bl RestoreTxFrame
_027EB030:
	mov r0, r5
	bl WCheckTxBufIdBeforeFrame
	cmp r0, #0
	beq _027EB048
	mov r0, r5
	bl RestoreTxFrame
_027EB048:
	ldr r1, _027EB068 ; =0x04808004
	ldrh r0, [r1]
	cmp r0, #0
	moveq r0, #1
	streqh r0, [r1]
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027EB064: .word 0x0380FFF4
_027EB068: .word 0x04808004
	arm_func_end WCheckTxBuf

	arm_func_start SetFatalErr
SetFatalErr: ; 0x027EB06C
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x1000000
	bl OS_DisableIrqMask
	ldr r1, _027EB0AC ; =0x0380FFF4
	ldr r1, [r1]
	add r1, r1, #0x300
	ldrh r2, [r1, #0xf4]
	orr r2, r2, r4
	strh r2, [r1, #0xf4]
	bl OS_EnableIrqMask
	mov r0, #2
	mov r1, #0x15
	bl AddTask
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EB0AC: .word 0x0380FFF4
	arm_func_end SetFatalErr

	arm_func_start SendFatalErrMsgTask
SendFatalErrMsgTask: ; 0x027EB0B0
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _027EB128 ; =0x0380FFF4
	ldr r1, [r0]
	add r4, r1, #0x344
	ldrh r0, [r4, #0xb0]
	cmp r0, #0
	beq _027EB120
	add r0, r1, #0x188
	mov r1, #0x12
	bl AllocateHeapBuf
	movs r5, r0
	beq _027EB120
	ldr r1, _027EB12C ; =0x00000186
	mov r0, #1
	strh r1, [r5, #0xc]
	strh r0, [r5, #0xe]
	mov r0, #0x1000000
	bl OS_DisableIrqMask
	ldrh r2, [r4, #0xb0]
	mov r1, #0
	strh r2, [r5, #0x10]
	strh r1, [r4, #0xb0]
	bl OS_EnableIrqMask
	ldr r0, _027EB128 ; =0x0380FFF4
	mov r1, r5
	ldr r0, [r0]
	add r0, r0, #0x188
	bl SendMessageToWmDirect
_027EB120:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027EB128: .word 0x0380FFF4
_027EB12C: .word 0x00000186
	arm_func_end SendFatalErrMsgTask

	arm_func_start TerminateWlTask
TerminateWlTask: ; 0x027EB130
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _027EB1C8 ; =0x0380FFF4
	ldr r0, [r2]
	add r0, r0, #0x300
	ldrh r1, [r0, #0x3e]
	orr r1, r1, #0x8000
	strh r1, [r0, #0x3e]
	ldr r0, [r2]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x4c]
	cmp r0, #0
	beq _027EB19C
	bl WStop
	ldr r2, _027EB1C8 ; =0x0380FFF4
	ldr r0, [r2]
	add r0, r0, #0x400
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027EB198
	mov r1, #0
	strh r1, [r0, #4]
	ldr r0, [r2]
	mov r1, #6
	ldr r0, [r0, #0x420]
	strh r1, [r0, #4]
	bl IssueMlmeConfirm
_027EB198:
	bl WShutdown
_027EB19C:
	ldr r4, _027EB1CC ; =0x0000FFFF
	mov r5, #3
_027EB1A4:
	mov r0, r5
	bl DeleteTask
	cmp r0, r4
	bne _027EB1A4
	mov r0, #3
	mov r1, #0x17
	bl AddTask
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027EB1C8: .word 0x0380FFF4
_027EB1CC: .word 0x0000FFFF
	arm_func_end TerminateWlTask

	arm_func_start ReleaseWlTask
ReleaseWlTask: ; 0x027EB1D0
	stmdb sp!, {r4, lr}
	ldr r0, _027EB21C ; =0x0380FFF4
	ldr r4, [r0]
	bl ReleaseIntr
	ldr r1, _027EB21C ; =0x0380FFF4
	add r0, r4, #0x188
	ldr r1, [r1]
	ldr r1, [r1, #0x318]
	sub r1, r1, #0xc
	bl ReleaseHeapBuf
	ldr r1, _027EB21C ; =0x0380FFF4
	add r0, r4, #0x188
	ldr r1, [r1]
	ldr r1, [r1, #0x3e0]
	sub r1, r1, #0xc
	bl ReleaseHeapBuf
	bl OS_ExitThread
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EB21C: .word 0x0380FFF4
	arm_func_end ReleaseWlTask
