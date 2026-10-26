	.include "asm/macros.inc"
	.include "include/available.inc"

	.text

	arm_func_start get_sockaddrin
get_sockaddrin: ; 0x022F5B34
	stmdb sp!, {r3, r4, r5, lr}
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	mov r3, r1, asr #8
	mov r1, r1, lsl #8
	mov r4, r2
	mov ip, #2
	and r2, r3, #0xff
	and r1, r1, #0xff00
	strb ip, [r4, #1]
	orr r1, r2, r1
	mov r5, r0
	strh r1, [r4, #2]
	bl inet_addr
	mvn r1, #0
	str r0, [r4, #4]
	cmp r0, r1
	bne _022F5BA0
	mov r0, r5
	bl SOC_GetHostByName
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r0, #0xc]
	ldr r0, [r0]
	ldr r0, [r0]
	str r0, [r4, #4]
_022F5BA0:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end get_sockaddrin

	arm_func_start SendPacket_Gsi
SendPacket_Gsi: ; 0x022F5BA8
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r1, _022F5BEC ; =ov00_02328888
	mov r0, #8
	str r1, [sp]
	ldr r1, _022F5BF0 ; =ov00_02328884
	str r0, [sp, #4]
	ldr r0, [r1]
	ldr r2, [r1, #0x4c]
	ldr r1, _022F5BF4 ; =ov00_02328890
	mov r3, #0
	bl sendto
	bl current_time
	ldr r1, _022F5BF0 ; =ov00_02328884
	str r0, [r1, #0x50]
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5BEC: .word ov00_02328888
_022F5BF0: .word ov00_02328884
_022F5BF4: .word ov00_02328890
	arm_func_end SendPacket_Gsi

	arm_func_start GSIStartAvailableCheckA
GSIStartAvailableCheckA: ; 0x022F5BF8
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x40
	mov r4, r0
	ldr r0, _022F5CD4 ; =ov00_02328804
	mov r1, r4
	bl strcpy
	ldr r0, _022F5CD8 ; =ov00_02328884
	mvn r1, #0
	str r1, [r0]
	bl SocketStartUp_Ghi
	ldr r0, _022F5CDC ; =ov00_02328844
	ldrsb r5, [r0]
	cmp r5, #0
	bne _022F5C40
	ldr r1, _022F5CE0 ; =ov00_0231A7BC
	add r0, sp, #0
	mov r2, r4
	bl OS_SPrintf
_022F5C40:
	cmp r5, #0
	ldrne r0, _022F5CDC ; =ov00_02328844
	ldr r1, _022F5CE4 ; =0x00006CFC
	ldr r2, _022F5CE8 ; =ov00_02328888
	addeq r0, sp, #0
	bl get_sockaddrin
	cmp r0, #0
	addeq sp, sp, #0x40
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, #2
	mov r1, r0
	mov r2, #0
	bl socket
	ldr r2, _022F5CD8 ; =ov00_02328884
	mvn r1, #0
	cmp r0, r1
	str r0, [r2]
	addeq sp, sp, #0x40
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r1, #9
	mov r0, r4
	strb r1, [r2, #0xc]
	bl strlen
	mov r5, r0
	ldr r0, _022F5CEC ; =ov00_02328895
	mov r1, r4
	add r2, r5, #1
	bl memcpy
	ldr r0, _022F5CD8 ; =ov00_02328884
	add r1, r5, #6
	str r1, [r0, #0x4c]
	bl SendPacket_Gsi
	ldr r0, _022F5CD8 ; =ov00_02328884
	mov r1, #0
	str r1, [r0, #0x54]
	add sp, sp, #0x40
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F5CD4: .word ov00_02328804
_022F5CD8: .word ov00_02328884
_022F5CDC: .word ov00_02328844
_022F5CE0: .word ov00_0231A7BC
_022F5CE4: .word 0x00006CFC
_022F5CE8: .word ov00_02328888
_022F5CEC: .word ov00_02328895
	arm_func_end GSIStartAvailableCheckA

	arm_func_start HandlePacket
HandlePacket: ; 0x022F5CF0
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	cmp r1, #7
	mov r6, r2
	mov r4, r3
	movlt r0, #1
	ldmltia sp!, {r4, r5, r6, pc}
	ldr r1, _022F5D9C ; =ov00_0232888C
	add r0, r6, #4
	mov r2, #4
	bl memcmp
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r0, _022F5DA0 ; =ov00_02328884
	ldrh r1, [r6, #2]
	ldrh r0, [r0, #6]
	cmp r1, r0
	movne r0, #1
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r1, _022F5DA4 ; =ov00_0231A7E0
	mov r0, r5
	mov r2, #3
	bl memcmp
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r4, r5, r6, pc}
	ldrsb r2, [r5, #3]
	ldrsb r1, [r5, #4]
	ldrsb r0, [r5, #5]
	mov r3, r2, lsl #0x18
	mov r2, r1, lsl #0x10
	mov r1, r0, lsl #8
	and r3, r3, #0xff000000
	and r2, r2, #0xff0000
	ldrb r0, [r5, #6]
	orr r2, r3, r2
	and r1, r1, #0xff00
	orr r1, r2, r1
	orr r0, r1, r0
	str r0, [r4]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F5D9C: .word ov00_0232888C
_022F5DA0: .word ov00_02328884
_022F5DA4: .word ov00_0231A7E0
	arm_func_end HandlePacket

	arm_func_start GSIAvailableCheckThink
GSIAvailableCheckThink: ; 0x022F5DA8
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x58
	ldr r0, _022F5EE8 ; =ov00_02328884
	mov r2, #8
	ldr r0, [r0]
	sub r1, r2, #9
	str r2, [sp, #0xc]
	cmp r0, r1
	bne _022F5DE0
	ldr r1, _022F5EEC ; =ov00_02328800
	mov r0, #1
	str r0, [r1]
	add sp, sp, #0x58
	ldmia sp!, {r3, pc}
_022F5DE0:
	bl CanReceiveOnSocket
	cmp r0, #0
	beq _022F5E88
	add r0, sp, #0x10
	str r0, [sp]
	add r1, sp, #0xc
	str r1, [sp, #4]
	ldr r0, _022F5EE8 ; =ov00_02328884
	add r1, sp, #0x18
	ldr r0, [r0]
	mov r2, #0x40
	mov r3, #0
	bl recvfrom
	mov r1, r0
	add r0, sp, #0x18
	add r2, sp, #0x10
	add r3, sp, #8
	bl HandlePacket
	cmp r0, #0
	bne _022F5E88
	ldr r0, _022F5EE8 ; =ov00_02328884
	ldr r0, [r0]
	bl closesocket
	ldr r0, [sp, #8]
	tst r0, #1
	beq _022F5E58
	ldr r0, _022F5EEC ; =ov00_02328800
	mov r1, #2
	str r1, [r0]
	b _022F5E78
_022F5E58:
	tst r0, #2
	ldreq r0, _022F5EEC ; =ov00_02328800
	moveq r1, #1
	streq r1, [r0]
	beq _022F5E78
	ldr r0, _022F5EEC ; =ov00_02328800
	mov r1, #3
	str r1, [r0]
_022F5E78:
	ldr r0, _022F5EEC ; =ov00_02328800
	add sp, sp, #0x58
	ldr r0, [r0]
	ldmia sp!, {r3, pc}
_022F5E88:
	bl current_time
	ldr r1, _022F5EE8 ; =ov00_02328884
	ldr r2, [r1, #0x50]
	add r2, r2, #0x7d0
	cmp r0, r2
	bls _022F5EDC
	ldr r0, [r1, #0x54]
	cmp r0, #1
	bne _022F5EC8
	ldr r0, [r1]
	bl closesocket
	ldr r1, _022F5EEC ; =ov00_02328800
	mov r0, #1
	str r0, [r1]
	add sp, sp, #0x58
	ldmia sp!, {r3, pc}
_022F5EC8:
	bl SendPacket_Gsi
	ldr r0, _022F5EE8 ; =ov00_02328884
	ldr r1, [r0, #0x54]
	add r1, r1, #1
	str r1, [r0, #0x54]
_022F5EDC:
	mov r0, #0
	add sp, sp, #0x58
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5EE8: .word ov00_02328884
_022F5EEC: .word ov00_02328800
	arm_func_end GSIAvailableCheckThink
