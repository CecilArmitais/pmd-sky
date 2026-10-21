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

	arm_func_start GpiStartConnect
GpiStartConnect: ; 0x02303300
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x24
	mov r7, r0
	ldr r4, [r7]
	mov r6, r1
	ldr r1, _0230362C ; =ov00_0231B0BC
	add r0, r4, #0x220
	mov r2, #0x10
	bl strncpy
	bl GsUdpEngineIsInitialized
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
	bl GsUdpEngineInitialize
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
	bl GsUdpEngineInitialize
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
	bl GsUdpEngineGetLocalPort
	add r1, r4, #0x200
	strh r0, [r1, #0x30]
_02303418:
	ldr r0, _02303638 ; =GpiPeerLeftCallback
	ldr r1, _0230363C ; =GpiPeerPingReplyCallback
	str r0, [sp]
	ldr r0, _02303640 ; =GpiPeerMessageCallback
	str r1, [sp, #4]
	str r0, [sp, #8]
	add r0, r4, #0x220
	ldr r3, _02303644 ; =GpiPeerAcceptedCallback
	mov r1, r0
	mov r2, #0
	str r7, [sp, #0xc]
	bl GsUdpEngineAddMsgHandler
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
	bl SocketCreate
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
	bl SocketConnect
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
_02303638: .word GpiPeerLeftCallback
_0230363C: .word GpiPeerPingReplyCallback
_02303640: .word GpiPeerMessageCallback
_02303644: .word GpiPeerAcceptedCallback
_02303648: .word ov00_0231B0F0
_0230364C: .word ov00_0231B11C
_02303650: .word ov00_0231B144
_02303654: .word ov00_0231B03C
_02303658: .word ov00_0231B178
_0230365C: .word 0x0000CC74
_02303660: .word ov00_0231B1AC
	arm_func_end GpiStartConnect

	arm_func_start GpiConnect
GpiConnect: ; 0x02303664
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
	bl gsimalloc__cfg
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
	bl GpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r1, [sp, #0xc]
	mov r0, r8
	bl GpiStartConnect
	movs r4, r0
	beq _02303824
	ldr r1, [sp, #0xc]
	mov r0, r8
	str r4, [r1, #0x1c]
	ldr r1, [sp, #0xc]
	bl GpiFailedOpCallback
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
	arm_func_end GpiConnect

