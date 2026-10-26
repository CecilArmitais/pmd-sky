	.include "asm/macros.inc"
	.include "include/gpiConnect.inc"

	.text

	arm_func_start randomString
randomString: ; 0x02303298
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r8, r1
	mov sb, r0
	cmp r8, #0
	mov r7, #0
	ble _023032EC
	ldr r6, _023032F8 ; =ov00_0231B07C
	ldr r5, _023032FC ; =0x08421085
	mov r4, #0x3e
_023032BC:
	bl rand
	umull r1, r2, r0, r5
	sub r1, r0, r2
	add r2, r2, r1, lsr #1
	mov r2, r2, lsr #5
	umull r1, r2, r4, r2
	sub r2, r0, r1
	ldrsb r0, [r6, r2]
	strb r0, [sb, r7]
	add r7, r7, #1
	cmp r7, r8
	blt _023032BC
_023032EC:
	mov r0, #0
	strb r0, [sb, r7]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_023032F8: .word ov00_0231B07C
_023032FC: .word 0x08421085
	arm_func_end randomString

	arm_func_start gpiStartConnect
gpiStartConnect: ; 0x02303300
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x24
	mov r7, r0
	ldr r4, [r7]
	mov r6, r1
	ldr r1, _0230362C ; =ov00_0231B0BC
	add r0, r4, #0x220
	mov r2, #0x10
	bl strncpy
	bl gsUdpEngineIsInitialized
	cmp r0, #0
	bne _0230340C
	mov r1, #0
	str r1, [sp]
	str r1, [sp, #4]
	str r1, [sp, #8]
	str r1, [sp, #0xc]
	ldr r5, _02303630 ; =0x00001964
	str r1, [sp, #0x10]
	str r1, [sp, #0x14]
	mov r0, r5
	mov r2, r1
	mov r3, r1
	str r1, [sp, #0x18]
	bl gsUdpEngineInitialize
	cmp r0, #0
	beq _023033F8
	mov sb, #0
	add r8, r5, #0x64
	b _023033B4
_02303378:
	str sb, [sp]
	str sb, [sp, #4]
	str sb, [sp, #8]
	add r0, r5, #1
	str sb, [sp, #0xc]
	mov r0, r0, lsl #0x10
	str sb, [sp, #0x10]
	mov r5, r0, lsr #0x10
	str sb, [sp, #0x14]
	mov r0, r5
	mov r1, sb
	mov r2, sb
	mov r3, sb
	str sb, [sp, #0x18]
	bl gsUdpEngineInitialize
_023033B4:
	cmp r0, #0
	beq _023033C4
	cmp r5, r8
	blo _02303378
_023033C4:
	cmp r0, #0
	beq _023033F8
	ldr r2, _02303634 ; =ov00_0231B0C8
	mov r0, r7
	mov r1, #8
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x24
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_023033F8:
	ldr r0, [r4, #0x10c]
	cmp r0, #0
	addeq r0, r4, #0x200
	streqh r5, [r0, #0x30]
	b _02303418
_0230340C:
	bl gsUdpEngineGetLocalPort
	add r1, r4, #0x200
	strh r0, [r1, #0x30]
_02303418:
	ldr r0, _02303638 ; =gpiPeerLeftCallback
	ldr r1, _0230363C ; =gpiPeerPingReplyCallback
	str r0, [sp]
	ldr r0, _02303640 ; =gpiPeerMessageCallback
	str r1, [sp, #4]
	str r0, [sp, #8]
	add r0, r4, #0x220
	ldr r3, _02303644 ; =gpiPeerAcceptedCallback
	mov r1, r0
	mov r2, #0
	str r7, [sp, #0xc]
	bl gsUdpEngineAddMsgHandler
	cmp r0, #0
	beq _0230347C
	ldr r2, _02303648 ; =ov00_0231B0F0
	mov r0, r7
	mov r1, #8
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x24
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_0230347C:
	ldr r0, [r4, #0x10c]
	mov r2, #0
	cmp r0, #0
	addne r0, r4, #0x200
	movne r1, #0
	strneh r1, [r0, #0x30]
	mov r0, #2
	mov r1, #1
	bl socket
	mvn r1, #0
	str r0, [r4, #0x1f0]
	cmp r0, r1
	bne _023034DC
	ldr r2, _0230364C ; =ov00_0231B11C
	mov r0, r7
	mov r1, #5
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x24
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_023034DC:
	mov r1, #0
	bl SetSockBlocking
	cmp r0, #0
	bne _02303518
	ldr r2, _02303650 ; =ov00_0231B144
	mov r0, r7
	mov r1, #5
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x24
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02303518:
	add r3, sp, #0x1c
	mov r2, #0
	ldr r0, _02303654 ; =ov00_0231B03C
	str r2, [r3]
	mov r1, #2
	str r2, [r3, #4]
	strb r1, [sp, #0x1d]
	bl inet_addr
	mvn r1, #0
	cmp r0, r1
	bne _02303594
	ldr r0, _02303654 ; =ov00_0231B03C
	bl SOC_GetHostByName
	cmp r0, #0
	bne _02303580
	ldr r2, _02303658 ; =ov00_0231B178
	mov r0, r7
	mov r1, #5
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x24
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02303580:
	ldr r0, [r0, #0xc]
	ldr r0, [r0]
	ldr r0, [r0]
	str r0, [sp, #0x20]
	b _023035A0
_02303594:
	ldr r0, _02303654 ; =ov00_0231B03C
	bl inet_addr
	str r0, [sp, #0x20]
_023035A0:
	ldr r0, _0230365C ; =0x0000CC74
	add r1, sp, #0x1c
	strh r0, [sp, #0x1e]
	ldr r0, [r4, #0x1f0]
	mov r2, #8
	bl connect
	mvn r1, #0
	cmp r0, r1
	bne _02303614
	ldr r0, [r4, #0x1f0]
	bl GOAGetLastError
	mvn r2, #5
	cmp r0, r2
	subne r1, r2, #0x14
	cmpne r0, r1
	subne r1, r2, #0x46
	cmpne r0, r1
	beq _02303614
	ldr r2, _02303660 ; =ov00_0231B1AC
	mov r0, r7
	mov r1, #5
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x24
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02303614:
	mov r0, #1
	str r0, [r6, #0x14]
	str r0, [r4, #0x1f4]
	mov r0, #0
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_0230362C: .word ov00_0231B0BC
_02303630: .word 0x00001964
_02303634: .word ov00_0231B0C8
_02303638: .word gpiPeerLeftCallback
_0230363C: .word gpiPeerPingReplyCallback
_02303640: .word gpiPeerMessageCallback
_02303644: .word gpiPeerAcceptedCallback
_02303648: .word ov00_0231B0F0
_0230364C: .word ov00_0231B11C
_02303650: .word ov00_0231B144
_02303654: .word ov00_0231B03C
_02303658: .word ov00_0231B178
_0230365C: .word 0x0000CC74
_02303660: .word ov00_0231B1AC
	arm_func_end gpiStartConnect

	arm_func_start gpiConnect
gpiConnect: ; 0x02303664
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x10
	mov r8, r0
	ldr r4, [r8]
	mov r7, r1
	ldr r1, [r4, #0x1f4]
	mov r6, r2
	mov r5, r3
	cmp r1, #4
	bne _0230369C
	bl gpiReset
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
_0230369C:
	ldr r0, [r4, #0x1f4]
	cmp r0, #0
	beq _023036C0
	ldr r1, _02303858 ; =ov00_0231B1D4
	mov r0, r8
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #2
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_023036C0:
	mov r3, #1
	mov r1, r7
	add r0, r4, #0x110
	mov r2, #0x1f
	str r3, [r4, #0x10c]
	bl strzcpy
	add r0, r4, #0x2f
	mov r1, r6
	add r0, r0, #0x100
	mov r2, #0x15
	bl strzcpy
	mov r1, r5
	add r0, r4, #0x144
	mov r2, #0x33
	bl strzcpy
	add r0, r4, #0x77
	ldr r1, [sp, #0x28]
	add r0, r0, #0x100
	mov r2, #0x1f
	bl strzcpy
	add r0, r4, #0x144
	bl _strlwr
	mov r0, #0x308
	bl gsimalloc
	movs r4, r0
	bne _02303740
	ldr r1, _0230385C ; =ov00_0231B1E8
	mov r0, r8
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02303740:
	mov r1, #0
	mov r2, #0x308
	bl memset
	ldr r0, [sp, #0x3c]
	ldr r1, [sp, #0x2c]
	str r0, [r4, #0x304]
	ldrsb r0, [r1]
	cmp r0, #0
	ldrne r0, [sp, #0x30]
	ldrnesb r0, [r0]
	cmpne r0, #0
	beq _02303790
	add r0, r4, #0xc2
	mov r2, #0x100
	bl strzcpy
	add r0, r4, #0xc2
	ldr r1, [sp, #0x30]
	add r0, r0, #0x100
	mov r2, #0x100
	bl strzcpy
_02303790:
	ldr r1, [sp, #0x34]
	cmp r1, #0
	beq _023037AC
	add r0, r4, #0xc2
	add r0, r0, #0x200
	mov r2, #0x41
	bl strzcpy
_023037AC:
	ldr r1, [sp, #0x40]
	ldr r0, [sp, #0x44]
	str r1, [sp]
	str r0, [sp, #4]
	ldr r5, [sp, #0x48]
	add r3, sp, #0xc
	mov r0, r8
	mov r2, r4
	mov r1, #0
	str r5, [sp, #8]
	bl gpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r1, [sp, #0xc]
	mov r0, r8
	bl gpiStartConnect
	movs r4, r0
	beq _02303824
	ldr r1, [sp, #0xc]
	mov r0, r8
	str r4, [r1, #0x1c]
	ldr r1, [sp, #0xc]
	bl gpiFailedOpCallback
	mov r0, r8
	mov r1, #0
	bl gpiDisconnect
	add sp, sp, #0x10
	mov r0, r4
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02303824:
	ldr r1, [sp, #0xc]
	ldr r0, [r1, #8]
	cmp r0, #0
	beq _0230384C
	ldr r1, [r1, #0x18]
	mov r0, r8
	bl gpiProcess
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
_0230384C:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02303858: .word ov00_0231B1D4
_0230385C: .word ov00_0231B1E8
	arm_func_end gpiConnect


	arm_func_start gpiSendLogin
gpiSendLogin: ; 0x02303860
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x294
	mov r5, r1
	mov r6, r0
	add r0, r5, #0x80
	mov r1, #0x20
	ldr r4, [r6]
	bl randomString
	add r0, r5, #0x100
	ldrsb r0, [r0, #0xc2]
	cmp r0, #0
	addne r0, r5, #0xc2
	addeq r0, r4, #0x77
	add r7, r0, #0x100
	mov r0, r7
	bl strlen
	mov r1, r0
	mov r0, r7
	add r2, r5, #0xa1
	bl MD5Digest
	ldr r2, [r4, #0x1a4]
	cmp r2, #0
	beq _023038CC
	ldr r1, _02303C30 ; =ov00_0231B1F8
	add r0, sp, #0x14
	bl OS_SPrintf
	b _023038DC
_023038CC:
	ldr r0, _02303C34 ; =ov00_0231B1FC
	add r1, sp, #0x14
	ldrb r0, [r0]
	strb r0, [r1]
_023038DC:
	ldrsb r0, [r5, #0xc2]
	cmp r0, #0
	addne r0, r5, #0xc2
	bne _02303934
	add r0, r4, #0x100
	ldrsb r0, [r0, #0x2f]
	add r2, sp, #0x14
	cmp r0, #0
	add r0, sp, #0x40
	beq _0230391C
	add r3, r4, #0x2f
	ldr r1, _02303C38 ; =ov00_0231B200
	add r3, r3, #0x100
	bl OS_SPrintf
	add r0, sp, #0x40
	b _02303934
_0230391C:
	ldr r1, _02303C3C ; =ov00_0231B208
	add ip, r4, #0x144
	add r3, r4, #0x110
	str ip, [sp]
	bl OS_SPrintf
	add r0, sp, #0x40
_02303934:
	str r0, [sp]
	add r0, r5, #0x80
	str r0, [sp, #4]
	ldr r1, _02303C40 ; =ov00_0231B210
	ldr r3, _02303C44 ; =ov00_0231B220
	add r0, sp, #0x92
	str r5, [sp, #8]
	add r2, r5, #0xa1
	str r2, [sp, #0xc]
	bl OS_SPrintf
	add r0, sp, #0x92
	bl strlen
	mov r1, r0
	add r0, sp, #0x92
	add r2, sp, #0x1f
	bl MD5Digest
	ldr r0, [r4, #0x100]
	cmp r0, #0
	beq _023039B4
	add r3, sp, #0x10
	mov r0, r6
	add r1, r4, #0x110
	add r2, r4, #0x144
	bl gpiFindProfileByUser
	ldr r0, [sp, #0x10]
	cmp r0, #0
	beq _023039B4
	ldr r0, [r0, #4]
	str r0, [r4, #0x19c]
	ldr r0, [sp, #0x10]
	ldr r0, [r0]
	str r0, [r4, #0x1a0]
_023039B4:
	ldr r2, _02303C48 ; =ov00_0231B254
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _02303C4C ; =ov00_0231B25C
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	add r2, r5, #0x80
	bl gpiAppendStringToBuffer
	ldrsb r0, [r5, #0xc2]
	cmp r0, #0
	beq _02303A14
	ldr r2, _02303C50 ; =ov00_0231B268
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	add r2, r5, #0xc2
	bl gpiAppendStringToBuffer
	b _02303A8C
_02303A14:
	add r0, r4, #0x100
	ldrsb r0, [r0, #0x2f]
	cmp r0, #0
	beq _02303A4C
	ldr r2, _02303C54 ; =ov00_0231B274
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	add r2, r4, #0x2f
	mov r0, r6
	add r1, r4, #0x210
	add r2, r2, #0x100
	bl gpiAppendStringToBuffer
	b _02303A8C
_02303A4C:
	ldr r2, _02303C58 ; =ov00_0231B284
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	add r2, r4, #0x110
	bl gpiAppendStringToBuffer
	ldr r2, _02303C5C ; =ov00_0231B28C
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	add r2, r4, #0x144
	bl gpiAppendStringToBuffer
_02303A8C:
	ldr r0, [r4, #0x19c]
	cmp r0, #0
	beq _02303AB8
	ldr r2, _02303C60 ; =ov00_0231B290
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x19c]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
_02303AB8:
	ldr r0, [r4, #0x1a0]
	cmp r0, #0
	beq _02303AE4
	ldr r2, _02303C64 ; =ov00_0231B29C
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x1a0]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
_02303AE4:
	ldr r2, _02303C68 ; =ov00_0231B2A8
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x1a4]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02303C6C ; =ov00_0231B2B4
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	add r2, sp, #0x1f
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r0, [r4, #0x10c]
	cmp r0, #1
	bne _02303B40
	ldr r2, _02303C70 ; =ov00_0231B2C0
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
_02303B40:
	ldr r2, _02303C74 ; =ov00_0231B2CC
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	add r0, r4, #0x200
	ldrh r2, [r0, #0x30]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02303C78 ; =ov00_0231B2D4
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x608]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C7C ; =ov00_0231B2E0
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C80 ; =__GSIACGamename
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C84 ; =ov00_0231B2EC
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, [r4, #0x60c]
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C88 ; =ov00_0231B2FC
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	mov r2, #3
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C8C ; =ov00_0231B30C
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, [r4, #0x62c]
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C90 ; =ov00_0231B314
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C94 ; =ov00_0231B31C
	bl gpiAppendStringToBuffer
	mov r0, #0
	add sp, sp, #0x294
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_02303C30: .word ov00_0231B1F8
_02303C34: .word ov00_0231B1FC
_02303C38: .word ov00_0231B200
_02303C3C: .word ov00_0231B208
_02303C40: .word ov00_0231B210
_02303C44: .word ov00_0231B220
_02303C48: .word ov00_0231B254
_02303C4C: .word ov00_0231B25C
_02303C50: .word ov00_0231B268
_02303C54: .word ov00_0231B274
_02303C58: .word ov00_0231B284
_02303C5C: .word ov00_0231B28C
_02303C60: .word ov00_0231B290
_02303C64: .word ov00_0231B29C
_02303C68: .word ov00_0231B2A8
_02303C6C: .word ov00_0231B2B4
_02303C70: .word ov00_0231B2C0
_02303C74: .word ov00_0231B2CC
_02303C78: .word ov00_0231B2D4
_02303C7C: .word ov00_0231B2E0
_02303C80: .word __GSIACGamename
_02303C84: .word ov00_0231B2EC
_02303C88: .word ov00_0231B2FC
_02303C8C: .word ov00_0231B30C
_02303C90: .word ov00_0231B314
_02303C94: .word ov00_0231B31C
	arm_func_end gpiSendLogin

	arm_func_start gpiSendNewuser
gpiSendNewuser: ; 0x02303C98
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc8
	mov sl, r0
	ldr r5, [sl]
	mov sb, r1
	add r0, r5, #0x77
	add r1, sp, #0
	add r0, r0, #0x100
	bl gpiEncodeString
	ldr r2, _02303EA8 ; =ov00_0231B324
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _02303EAC ; =ov00_0231B330
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r5, #0x210
	add r2, r5, #0x144
	bl gpiAppendStringToBuffer
	ldr r2, _02303EB0 ; =ov00_0231B338
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r5, #0x210
	add r2, r5, #0x110
	bl gpiAppendStringToBuffer
	ldr r2, _02303EB4 ; =ov00_0231B340
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r5, #0x210
	add r2, sp, #0
	bl gpiAppendStringToBuffer
	ldr r2, _02303EB8 ; =ov00_0231B2D4
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r5, #0x608]
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02303EBC ; =ov00_0231B2E0
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _02303EC0 ; =__GSIACGamename
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _02303EC4 ; =ov00_0231B2EC
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r5, #0x60c]
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02303EC8 ; =ov00_0231B274
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	add r2, r5, #0x2f
	mov r0, sl
	add r1, r5, #0x210
	add r2, r2, #0x100
	bl gpiAppendStringToBuffer
	add r0, sb, #0x200
	ldrsb r0, [r0, #0xc2]
	cmp r0, #0
	beq _02303E5C
	add r0, sb, #0xc2
	add r0, r0, #0x200
	bl strlen
	mov r7, r0
	ldr r0, _02303ECC ; =0x79707367
	bl Util_RandSeed
	cmp r7, #0
	mov r6, #0
	bls _02303E20
	add r8, sp, #0x87
	mov r4, r6
	mov fp, #0xff
_02303DF0:
	mov r0, r4
	mov r1, fp
	bl Util_RandInt
	add r1, sb, r6
	add r1, r1, #0x200
	add r6, r6, #1
	ldrsb r1, [r1, #0xc2]
	mov r0, r0, lsl #0x18
	cmp r6, r7
	eor r0, r1, r0, asr #24
	strb r0, [r8], #1
	blo _02303DF0
_02303E20:
	add r0, sp, #0x87
	mov r4, #0
	add r1, sp, #0x2d
	mov r2, r7
	mov r3, #1
	strb r4, [r0, r6]
	bl B64Encode
	ldr r2, _02303ED0 ; =ov00_0231B350
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	add r2, sp, #0x2d
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
_02303E5C:
	ldr r2, _02303ED4 ; =ov00_0231B2A8
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r5, #0x1a4]
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02303ED8 ; =ov00_0231B314
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _02303EDC ; =ov00_0231B31C
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	mov r0, #0
	add sp, sp, #0xc8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02303EA8: .word ov00_0231B324
_02303EAC: .word ov00_0231B330
_02303EB0: .word ov00_0231B338
_02303EB4: .word ov00_0231B340
_02303EB8: .word ov00_0231B2D4
_02303EBC: .word ov00_0231B2E0
_02303EC0: .word __GSIACGamename
_02303EC4: .word ov00_0231B2EC
_02303EC8: .word ov00_0231B274
_02303ECC: .word 0x79707367
_02303ED0: .word ov00_0231B350
_02303ED4: .word ov00_0231B2A8
_02303ED8: .word ov00_0231B314
_02303EDC: .word ov00_0231B31C
	arm_func_end gpiSendNewuser

	arm_func_start gpiProcessConnect
gpiProcessConnect: ; 0x02303EE0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x2ac
	mov r6, r2
	mov r8, r0
	mov r7, r1
	mov r1, r6
	mov r2, #0
	ldr r5, [r8]
	bl gpiCheckForError
	cmp r0, #0
	beq _02303FA0
	ldr r2, [r5, #0x5b8]
	ldr r0, _02304558 ; =0x00000106
	cmp r2, r0
	bne _02303F40
	ldr r1, [r5, #0x1a0]
	cmp r1, #0
	beq _02303F40
	mov r0, r8
	bl gpiRemoveProfileByID
	mov r0, #0
	str r0, [r5, #0x19c]
	str r0, [r5, #0x1a0]
	b _02303F74
_02303F40:
	ldr r0, _0230455C ; =0x00000201
	cmp r2, r0
	bne _02303F74
	ldr r1, _02304560 ; =ov00_0231B35C
	add r2, sp, #0xab
	mov r0, r6
	mov r3, #0x200
	bl gpiValueForKey
	cmp r0, #0
	beq _02303F74
	add r0, sp, #0xab
	bl atoi
	str r0, [r5, #0x1a0]
_02303F74:
	ldr r1, [r5, #0x5b8]
	mov r0, r8
	mov r2, r5
	bl gpiSetError
	mov r0, r8
	mov r1, #4
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02303FA0:
	ldr r0, [r7, #0x14]
	ldr r4, [r7, #4]
	cmp r0, #1
	beq _02303FC4
	cmp r0, #2
	beq _023041AC
	cmp r0, #3
	beq _0230409C
	b _0230454C
_02303FC4:
	ldr r1, _02304564 ; =ov00_0231B364
	mov r0, r6
	mov r2, #5
	bl strncmp
	cmp r0, #0
	beq _02304008
	ldr r2, _02304568 ; =ov00_0231B36C
	mov r0, r8
	mov r1, #1
	bl gpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304008:
	ldr r1, _0230456C ; =ov00_0231B25C
	mov r0, r6
	mov r2, r4
	mov r3, #0x80
	bl gpiValueForKey
	cmp r0, #0
	bne _02304050
	ldr r2, _02304568 ; =ov00_0231B36C
	mov r0, r8
	mov r1, #1
	bl gpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304050:
	ldr r0, [r4, #0x304]
	mov r1, r4
	cmp r0, #0
	mov r0, r8
	beq _02304080
	bl gpiSendNewuser
	cmp r0, #0
	addne sp, sp, #0x2ac
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r0, #3
	str r0, [r7, #0x14]
	b _0230454C
_02304080:
	bl gpiSendLogin
	cmp r0, #0
	addne sp, sp, #0x2ac
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r0, #2
	str r0, [r7, #0x14]
	b _0230454C
_0230409C:
	ldr r1, _02304570 ; =ov00_0231B39C
	mov r0, r6
	mov r2, #5
	bl strncmp
	cmp r0, #0
	beq _023040E0
	ldr r2, _02304568 ; =ov00_0231B36C
	mov r0, r8
	mov r1, #1
	bl gpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_023040E0:
	ldr r1, _02304574 ; =ov00_0231B290
	add r2, sp, #0xab
	mov r0, r6
	mov r3, #0x200
	bl gpiValueForKey
	cmp r0, #0
	bne _02304128
	ldr r2, _02304578 ; =ov00_0231B3A4
	mov r0, r8
	mov r1, #1
	bl gpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304128:
	add r0, sp, #0xab
	bl atoi
	str r0, [r5, #0x19c]
	ldr r1, _0230457C ; =ov00_0231B29C
	add r2, sp, #0xab
	mov r0, r6
	mov r3, #0x200
	bl gpiValueForKey
	cmp r0, #0
	bne _0230417C
	ldr r2, _02304578 ; =ov00_0231B3A4
	mov r0, r8
	mov r1, #1
	bl gpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_0230417C:
	add r0, sp, #0xab
	bl atoi
	str r0, [r5, #0x1a0]
	mov r0, r8
	mov r1, r4
	bl gpiSendLogin
	cmp r0, #0
	addne sp, sp, #0x2ac
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r0, #2
	str r0, [r7, #0x14]
	b _0230454C
_023041AC:
	ldr r1, _02304580 ; =ov00_0231B3D4
	mov r0, r6
	mov r2, #5
	bl strncmp
	cmp r0, #0
	beq _023041F0
	ldr r2, _02304568 ; =ov00_0231B36C
	mov r0, r8
	mov r1, #1
	bl gpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_023041F0:
	ldr r1, _02304584 ; =ov00_0231B3DC
	add r2, sp, #0xab
	mov r0, r6
	mov r3, #0x200
	bl gpiValueForKey
	cmp r0, #0
	bne _02304238
	ldr r2, _02304578 ; =ov00_0231B3A4
	mov r0, r8
	mov r1, #1
	bl gpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304238:
	add r0, sp, #0xab
	bl atoi
	str r0, [r5, #0x198]
	ldr r1, _02304574 ; =ov00_0231B290
	add r2, sp, #0xab
	mov r0, r6
	mov r3, #0x200
	bl gpiValueForKey
	cmp r0, #0
	bne _0230428C
	ldr r2, _02304578 ; =ov00_0231B3A4
	mov r0, r8
	mov r1, #1
	bl gpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_0230428C:
	add r0, sp, #0xab
	bl atoi
	str r0, [r5, #0x19c]
	ldr r1, _0230457C ; =ov00_0231B29C
	add r2, sp, #0xab
	mov r0, r6
	mov r3, #0x200
	bl gpiValueForKey
	cmp r0, #0
	bne _023042E0
	ldr r2, _02304578 ; =ov00_0231B3A4
	mov r0, r8
	mov r1, #1
	bl gpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_023042E0:
	add r0, sp, #0xab
	bl atoi
	str r0, [r5, #0x1a0]
	ldr r1, _02304588 ; =ov00_0231B274
	add r2, sp, #0x23
	mov r0, r6
	mov r3, #0x15
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streqb r0, [sp, #0x23]
	ldr r1, _0230458C ; =ov00_0231B3E8
	mov r0, r6
	add r2, r5, #0x610
	mov r3, #0x19
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streqb r0, [r5, #0x610]
	ldr r2, [r5, #0x1a4]
	cmp r2, #0
	beq _02304348
	ldr r1, _02304590 ; =ov00_0231B1F8
	add r0, sp, #0x18
	bl OS_SPrintf
	b _02304358
_02304348:
	ldr r0, _02304594 ; =ov00_0231B1FC
	add r1, sp, #0x18
	ldrb r0, [r0]
	strb r0, [r1]
_02304358:
	ldrsb r0, [r4, #0xc2]
	cmp r0, #0
	addne r0, r4, #0xc2
	bne _023043B0
	add r0, r5, #0x100
	ldrsb r0, [r0, #0x2f]
	add r2, sp, #0x18
	cmp r0, #0
	add r0, sp, #0x59
	beq _02304398
	add r3, r5, #0x2f
	ldr r1, _02304598 ; =ov00_0231B200
	add r3, r3, #0x100
	bl OS_SPrintf
	add r0, sp, #0x59
	b _023043B0
_02304398:
	ldr r1, _0230459C ; =ov00_0231B208
	add ip, r5, #0x144
	add r3, r5, #0x110
	str ip, [sp]
	bl OS_SPrintf
	add r0, sp, #0x59
_023043B0:
	stmia sp, {r0, r4}
	add r2, r4, #0x80
	str r2, [sp, #8]
	add r2, r4, #0xa1
	ldr r1, _023045A0 ; =ov00_0231B210
	ldr r3, _023045A4 ; =ov00_0231B220
	add r0, sp, #0xab
	str r2, [sp, #0xc]
	bl OS_SPrintf
	add r0, sp, #0xab
	bl strlen
	mov r1, r0
	add r0, sp, #0xab
	add r2, sp, #0x38
	bl MD5Digest
	ldr r1, _023045A8 ; =ov00_0231B3F0
	mov r0, r6
	add r2, sp, #0xab
	mov r3, #0x200
	bl gpiValueForKey
	cmp r0, #0
	bne _02304434
	ldr r2, _02304578 ; =ov00_0231B3A4
	mov r0, r8
	mov r1, #1
	bl gpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304434:
	add r0, sp, #0x38
	add r1, sp, #0xab
	mov r2, #0x20
	bl memcmp
	cmp r0, #0
	beq _02304478
	ldr r2, _023045AC ; =ov00_0231B3F8
	mov r0, r8
	mov r1, #0x108
	bl gpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304478:
	ldr r0, [r5, #0x100]
	cmp r0, #0
	beq _023044A0
	ldr r1, [r5, #0x1a0]
	mov r0, r8
	bl gpiProfileListAdd
	ldr r1, [r5, #0x1a0]
	str r1, [r0]
	ldr r1, [r5, #0x19c]
	str r1, [r0, #4]
_023044A0:
	mov r0, #3
	str r0, [r5, #0x1f4]
	ldr r1, [r7, #0xc]
	ldr r0, [r7, #0x10]
	str r1, [sp, #0x10]
	str r0, [sp, #0x14]
	cmp r1, #0
	beq _02304540
	mov r0, #0x20
	bl gsimalloc
	movs r4, r0
	bne _023044E8
	ldr r1, _023045B0 ; =ov00_0231B1E8
	mov r0, r8
	bl gpiSetErrorString
	add sp, sp, #0x2ac
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_023044E8:
	mov r1, #0
	mov r2, #0x20
	bl memset
	ldr r0, [r5, #0x1a0]
	mov r3, #0
	str r0, [r4, #4]
	add r1, sp, #0x23
	add r0, r4, #8
	mov r2, #0x15
	str r3, [r4]
	bl strzcpy
	add r1, sp, #0x10
	mov r0, r8
	mov r3, r4
	str r7, [sp]
	mov r2, #0
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x2ac
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304540:
	mov r0, r8
	mov r1, r7
	bl gpiRemoveOperation
_0230454C:
	mov r0, #0
	add sp, sp, #0x2ac
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02304558: .word 0x00000106
_0230455C: .word 0x00000201
_02304560: .word ov00_0231B35C
_02304564: .word ov00_0231B364
_02304568: .word ov00_0231B36C
_0230456C: .word ov00_0231B25C
_02304570: .word ov00_0231B39C
_02304574: .word ov00_0231B290
_02304578: .word ov00_0231B3A4
_0230457C: .word ov00_0231B29C
_02304580: .word ov00_0231B3D4
_02304584: .word ov00_0231B3DC
_02304588: .word ov00_0231B274
_0230458C: .word ov00_0231B3E8
_02304590: .word ov00_0231B1F8
_02304594: .word ov00_0231B1FC
_02304598: .word ov00_0231B200
_0230459C: .word ov00_0231B208
_023045A0: .word ov00_0231B210
_023045A4: .word ov00_0231B220
_023045A8: .word ov00_0231B3F0
_023045AC: .word ov00_0231B3F8
_023045B0: .word ov00_0231B1E8
	arm_func_end gpiProcessConnect

	arm_func_start gpiCheckConnect
gpiCheckConnect: ; 0x023045B4
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r4, [r5]
	add r2, sp, #0
	ldr r1, [r4, #0x1f0]
	bl gpiCheckSocketConnect
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, [sp]
	cmp r0, #4
	bne _02304608
	ldr r1, _02304620 ; =0x00000107
	ldr r2, _02304624 ; =ov00_0231B418
	mov r0, r5
	bl gpiSetError
	mov r0, r5
	mov r1, #4
	mov r2, #1
	bl gpiCallErrorCallback
	mov r0, #4
	ldmia sp!, {r3, r4, r5, pc}
_02304608:
	cmp r0, #0
	moveq r0, #0
	movne r0, #2
	strne r0, [r4, #0x1f4]
	movne r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02304620: .word 0x00000107
_02304624: .word ov00_0231B418
	arm_func_end gpiCheckConnect

	arm_func_start gpiDisconnectCleanupProfile
gpiDisconnectCleanupProfile: ; 0x02304628
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r1
	ldr r1, [r5, #8]
	mov r6, r0
	cmp r1, #0
	ldr r4, [r6]
	beq _0230468C
	ldr r0, [r4, #0x104]
	cmp r0, #0
	bne _0230468C
	ldr r0, [r1, #8]
	bl gsifree
	ldr r0, [r5, #8]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [r5, #8]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [r5, #8]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [r5, #8]
	bl gsifree
	mov r0, #0
	str r0, [r5, #8]
_0230468C:
	ldr r1, [r5, #0xc]
	cmp r1, #0
	beq _02304730
	ldr r0, [r4, #0x104]
	cmp r0, #0
	bne _02304730
	ldr r0, [r1, #8]
	bl gsifree
	ldr r0, [r5, #0xc]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [r5, #0xc]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [r5, #0xc]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [r5, #0xc]
	ldr r0, [r0, #0x10]
	bl gsifree
	ldr r0, [r5, #0xc]
	mov r1, #0
	str r1, [r0, #0x10]
	ldr r0, [r5, #0xc]
	ldr r0, [r0, #0x14]
	bl gsifree
	ldr r0, [r5, #0xc]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [r5, #0xc]
	ldr r0, [r0, #0x38]
	cmp r0, #0
	beq _02304720
	bl ArrayFree
	ldr r0, [r5, #0xc]
	mov r1, #0
	str r1, [r0, #0x38]
_02304720:
	ldr r0, [r5, #0xc]
	bl gsifree
	mov r0, #0
	str r0, [r5, #0xc]
_02304730:
	ldr r0, [r5, #0x14]
	bl gsifree
	mov r0, #0
	str r0, [r5, #0x14]
	ldr r0, [r5, #0x1c]
	bl gsifree
	mov r0, #0
	str r0, [r5, #0x1c]
	str r0, [r5, #0x18]
	ldr r0, [r5, #0x10]
	cmp r0, #0
	beq _0230477C
	ldr r0, [r4, #0x104]
	cmp r0, #1
	ldreq r0, [r5, #8]
	cmpeq r0, #0
	ldreq r0, [r5, #0xc]
	cmpeq r0, #0
	bne _02304790
_0230477C:
	mov r0, r6
	mov r1, r5
	bl gpiRemoveProfile
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_02304790:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gpiDisconnectCleanupProfile

	arm_func_start gpiDisconnect
gpiDisconnect: ; 0x02304798
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	mov r5, r0
	ldr r4, [r5]
	ldr r2, [r4, #0x1f4]
	cmp r2, #4
	addeq sp, sp, #0xc
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	cmp r2, #0
	beq _0230485C
	cmp r1, #0
	beq _023047FC
	cmp r2, #3
	bne _023047FC
	ldr r2, _02304928 ; =ov00_0231B440
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r5
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _0230492C ; =ov00_0231B31C
	mov r0, r5
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
_023047FC:
	mov r1, #1
	ldr r0, _02304930 ; =ov00_0231B454
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [r4, #0x1f0]
	add r3, sp, #8
	mov r0, r5
	add r2, r4, #0x210
	bl gpiSendFromBuffer
	ldr r0, [r4, #0x1f0]
	mvn r1, #0
	cmp r0, r1
	beq _02304848
	mov r1, #2
	bl shutdown
	ldr r0, [r4, #0x1f0]
	bl closesocket
	mvn r0, #0
	str r0, [r4, #0x1f0]
_02304848:
	mov r0, #4
	str r0, [r4, #0x1f4]
	mov r0, #0
	str r0, [r4, #0x19c]
	str r0, [r4, #0x1a0]
_0230485C:
	ldr r0, [r4, #0x1f8]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x1f8]
	ldr r0, [r4, #0x208]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x208]
	ldr r0, [r4, #0x210]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x210]
	ldr r0, [r4, #0x5e0]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x5e0]
	ldr r0, [r4, #0x5f0]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x5f0]
	ldr r1, [r4, #0x5c4]
	cmp r1, #0
	beq _023048CC
_023048B8:
	mov r0, r5
	bl gpiRemoveOperation
	ldr r1, [r4, #0x5c4]
	cmp r1, #0
	bne _023048B8
_023048CC:
	mov r0, #0
	str r0, [r4, #0x5c4]
	ldr r6, [r4, #0x5d4]
	cmp r6, #0
	beq _023048F8
_023048E0:
	mov r1, r6
	ldr r6, [r6, #0x4c]
	mov r0, r5
	bl gpiDestroyPeer
	cmp r6, #0
	bne _023048E0
_023048F8:
	mov r0, #0
	str r0, [r4, #0x5d4]
	ldr r6, _02304934 ; =gpiDisconnectCleanupProfile
	mov r4, r0
_02304908:
	mov r0, r5
	mov r1, r6
	mov r2, r4
	bl gpiProfileMap
	cmp r0, #0
	beq _02304908
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_02304928: .word ov00_0231B440
_0230492C: .word ov00_0231B31C
_02304930: .word ov00_0231B454
_02304934: .word gpiDisconnectCleanupProfile
	arm_func_end gpiDisconnect

