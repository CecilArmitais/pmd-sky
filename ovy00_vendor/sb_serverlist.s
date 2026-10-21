	.include "asm/macros.inc"
	.include "include/sb_serverlist.inc"

	.text

	arm_func_start SBServerListAppendServer
SBServerListAppendServer: ; 0x02315D98
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #4]
	add r1, sp, #0xc
	bl ArrayAppend
	ldr r2, [sp, #0xc]
	ldr r3, [r4, #0x494]
	ldr ip, [r4, #0x488]
	mov r0, r4
	mov r1, #0
	blx ip
	ldmia sp!, {r4, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end SBServerListAppendServer

	arm_func_start SBServerListFindServerByIP
SBServerListFindServerByIP: ; 0x02315DD4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov sb, r0
	ldr r0, [sb, #4]
	mov r8, r1
	mov r7, r2
	bl ArrayLength
	mov r4, r0
	cmp r4, #0
	mov r6, #0
	ble _02315E3C
_02315DFC:
	ldr r0, [sb, #4]
	mov r1, r6
	bl ArrayNth
	ldr r5, [r0]
	mov r0, r5
	bl SBServerGetPublicInetAddress
	cmp r8, r0
	bne _02315E30
	mov r0, r5
	bl SBServerGetPublicQueryPortNBO
	cmp r7, r0
	moveq r0, r6
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_02315E30:
	add r6, r6, #1
	cmp r6, r4
	blt _02315DFC
_02315E3C:
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end SBServerListFindServerByIP

	arm_func_start AddServerToDeadlist
AddServerToDeadlist: ; 0x02315E44
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	ldr r1, [r5, #0x7d8]
	mov r0, r4
	cmp r1, #0
	bne _02315E6C
	mov r1, #0
	bl SbServerSetNext
	b _02315E70
_02315E6C:
	bl SbServerSetNext
_02315E70:
	str r4, [r5, #0x7d8]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end AddServerToDeadlist

	arm_func_start SBServerListRemoveAt
SBServerListRemoveAt: ; 0x02315E78
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r0, [r6, #4]
	mov r5, r1
	bl ArrayNth
	ldr r4, [r0]
	ldr r3, [r6, #0x494]
	ldr ip, [r6, #0x488]
	mov r0, r6
	mov r2, r4
	mov r1, #2
	blx ip
	ldr r0, [r6, #4]
	mov r1, r5
	bl ArrayDeleteAt
	mov r0, r6
	mov r1, r4
	bl AddServerToDeadlist
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end SBServerListRemoveAt

	arm_func_start SBServerListNth
SBServerListNth: ; 0x02315EC4
	stmdb sp!, {r3, lr}
	ldr r0, [r0, #4]
	bl ArrayNth
	ldr r0, [r0]
	ldmia sp!, {r3, pc}
	arm_func_end SBServerListNth

	arm_func_start SBFreeDeadList
SBFreeDeadList: ; 0x02315ED8
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r6, r0
	ldr r5, [r6, #0x7d8]
	cmp r5, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	str r5, [sp]
	beq _02315F20
	add r4, sp, #0
_02315F00:
	mov r0, r5
	bl SbServerGetNext
	mov r5, r0
	mov r0, r4
	bl SBServerFree
	str r5, [sp]
	cmp r5, #0
	bne _02315F00
_02315F20:
	mov r0, #0
	str r0, [r6, #0x7d8]
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end SBFreeDeadList

	arm_func_start SBServerListClear
SBServerListClear: ; 0x02315F30
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r0, [r6, #4]
	bl ArrayLength
	mov r5, r0
	cmp r5, #0
	mov r4, #0
	ble _02315F74
_02315F50:
	ldr r0, [r6, #4]
	mov r1, r4
	bl ArrayNth
	ldr r1, [r0]
	mov r0, r6
	bl AddServerToDeadlist
	add r4, r4, #1
	cmp r4, r5
	blt _02315F50
_02315F74:
	ldr r0, [r6, #4]
	bl ArrayClear
	mov r0, r6
	bl SBFreeDeadList
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end SBServerListClear

	arm_func_start SBRefStr
SBRefStr: ; 0x02315F88
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r4, r1
	mov r5, r0
	str r4, [sp]
	bl SBRefStrHash
	add r1, sp, #0
	bl TableLookup
	cmp r0, #0
	beq _02315FC8
	ldr r1, [r0, #4]
	add sp, sp, #8
	add r1, r1, #1
	str r1, [r0, #4]
	ldr r0, [r0]
	ldmia sp!, {r3, r4, r5, pc}
_02315FC8:
	mov r0, r4
	bl goastrdup
	str r0, [sp]
	mov r1, #1
	mov r0, r5
	str r1, [sp, #4]
	bl SBRefStrHash
	add r1, sp, #0
	bl TableEnter
	ldr r0, [sp]
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SBRefStr

	arm_func_start SBReleaseStr
SBReleaseStr: ; 0x02315FF8
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	mov r4, r0
	str r1, [sp]
	bl SBRefStrHash
	add r1, sp, #0
	bl TableLookup
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	ldr r1, [r0, #4]
	subs r1, r1, #1
	str r1, [r0, #4]
	addne sp, sp, #8
	ldmneia sp!, {r4, pc}
	mov r0, r4
	bl SBRefStrHash
	add r1, sp, #0
	bl TableRemove
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end SBReleaseStr

	arm_func_start NTSLengthSB
NTSLengthSB: ; 0x0231604C
	cmp r1, #0
	mov r3, #0
	ble _02316074
_02316058:
	ldrsb r2, [r0, r3]
	cmp r2, #0
	addeq r0, r3, #1
	bxeq lr
	add r3, r3, #1
	cmp r3, r1
	blt _02316058
_02316074:
	mvn r0, #0
	bx lr
	arm_func_end NTSLengthSB

	arm_func_start ErrorDisconnect
ErrorDisconnect: ; 0x0231607C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	ldr r5, [r4, #0x80]
	cmp r5, #0
	ble _02316108
	ldr r0, _02316130 ; =ov00_0231D3C8
	ldr r6, [r0]
	mov r0, r6
	bl strlen
	cmp r5, r0
	bls _02316108
	ldr r0, _02316130 ; =ov00_0231D3C8
	ldr r5, [r4, #0x7c]
	ldr r7, [r0]
	mov r0, r7
	bl strlen
	mov r2, r0
	mov r0, r5
	mov r1, r7
	bl strncmp
	cmp r0, #0
	bne _02316108
	mov r0, r6
	bl strlen
	mov r1, r0
	mov r0, r4
	add r1, r5, r1
	bl SbSetLastListErrorPtr
	ldr r0, _02316134 ; =ov00_023294FC
	ldr r3, [r4, #0x494]
	ldr r2, [r0]
	ldr ip, [r4, #0x488]
	mov r0, r4
	mov r1, #5
	blx ip
_02316108:
	ldr r0, _02316134 ; =ov00_023294FC
	ldr r3, [r4, #0x494]
	ldr r2, [r0]
	ldr ip, [r4, #0x488]
	mov r0, r4
	mov r1, #4
	blx ip
	mov r0, r4
	bl SBServerListDisconnect
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02316130: .word ov00_0231D3C8
_02316134: .word ov00_023294FC
	arm_func_end ErrorDisconnect

	arm_func_start StringHash_Sb
StringHash_Sb: ; 0x02316138
	stmdb sp!, {r3, lr}
	ldrsb lr, [r0]
	mov ip, #0
	cmp lr, #0
	beq _02316178
	ldr r3, _02316188 ; =_020AECB0
	ldr r2, _0231618C ; =0x9CCF9319
_02316154:
	cmp lr, #0
	blt _02316168
	cmp lr, #0x80
	bge _02316168
	ldrb lr, [r3, lr]
_02316168:
	mla ip, r2, ip, lr
	ldrsb lr, [r0, #1]!
	cmp lr, #0
	bne _02316154
_02316178:
	mov r0, ip
	bl _u32_div_f
	mov r0, r1
	ldmia sp!, {r3, pc}
	.align 2, 0
_02316188: .word _020AECB0
_0231618C: .word 0x9CCF9319
	arm_func_end StringHash_Sb

	arm_func_start ServerListConnect
ServerListConnect: ; 0x02316190
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x88
	mov r4, r0
	add r0, r4, #0xc
	mov r1, #0x14
	bl StringHash_Sb
	ldr r1, _023162B0 ; =ov00_02329500
	mov r3, r0
	ldr r1, [r1]
	add r0, sp, #8
	cmp r1, #0
	beq _023161C8
	bl strcpy
	b _023161D4
_023161C8:
	ldr r1, _023162B4 ; =ov00_0231D3E0
	add r2, r4, #0xc
	bl OS_SPrintf
_023161D4:
	ldr r1, _023162B8 ; =0x0000EE70
	mov r2, #2
	add r0, sp, #8
	strb r2, [sp, #1]
	strh r1, [sp, #2]
	bl inet_addr
	mvn r1, #0
	str r0, [sp, #4]
	cmp r0, r1
	bne _02316240
	add r0, sp, #8
	bl SOC_GetHostByName
	cmp r0, #0
	addeq sp, sp, #0x88
	moveq r0, #2
	ldmeqia sp!, {r4, pc}
	ldr r0, [r0, #0xc]
	add r3, sp, #4
	ldr r2, [r0]
	ldrb r1, [r2]
	ldrb r0, [r2, #1]
	strb r1, [r3]
	strb r0, [r3, #1]
	ldrb r1, [r2, #2]
	ldrb r0, [r2, #3]
	strb r1, [r3, #2]
	strb r0, [r3, #3]
_02316240:
	ldr r0, [r4, #0x6b4]
	mvn r1, #0
	cmp r0, r1
	bne _02316278
	mov r0, #2
	mov r1, #1
	mov r2, #0
	bl SocketCreate
	mvn r1, #0
	cmp r0, r1
	str r0, [r4, #0x6b4]
	addeq sp, sp, #0x88
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
_02316278:
	add r1, sp, #0
	mov r2, #8
	bl SocketConnect
	cmp r0, #0
	addeq sp, sp, #0x88
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x6b4]
	bl closesocket
	mvn r0, #0
	str r0, [r4, #0x6b4]
	mov r0, #3
	add sp, sp, #0x88
	ldmia sp!, {r4, pc}
	.align 2, 0
_023162B0: .word ov00_02329500
_023162B4: .word ov00_0231D3E0
_023162B8: .word 0x0000EE70
	arm_func_end ServerListConnect

	arm_func_start BufferAddNTS
BufferAddNTS: ; 0x023162BC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r7, r1
	ldreq r7, _02316308 ; =ov00_0231D3DC
	mov r4, r0
	mov r0, r7
	mov r6, r2
	bl strlen
	add r5, r0, #1
	ldr r0, [r4]
	mov r1, r7
	mov r2, r5
	bl memcpy
	ldr r0, [r6]
	add r0, r0, r5
	str r0, [r6]
	ldr r0, [r4]
	add r0, r0, r5
	str r0, [r4]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02316308: .word ov00_0231D3DC
	arm_func_end BufferAddNTS

	arm_func_start BufferAddByte
BufferAddByte: ; 0x0231630C
	ldr r3, [r0]
	strb r1, [r3]
	ldr r1, [r2]
	add r1, r1, #1
	str r1, [r2]
	ldr r1, [r0]
	add r1, r1, #1
	str r1, [r0]
	bx lr
	arm_func_end BufferAddByte

	arm_func_start BufferAddInt
BufferAddInt: ; 0x02316330
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, lr}
	add ip, sp, #0xc
	ldrb r3, [ip]
	ldrb r1, [ip, #1]
	ldr lr, [r0]
	strb r3, [lr]
	strb r1, [lr, #1]
	ldrb r3, [ip, #2]
	ldrb r1, [ip, #3]
	strb r3, [lr, #2]
	strb r1, [lr, #3]
	ldr r1, [r2]
	add r1, r1, #4
	str r1, [r2]
	ldr r1, [r0]
	add r1, r1, #4
	str r1, [r0]
	ldmia sp!, {r3, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end BufferAddInt

	arm_func_start BufferAddIntLE
BufferAddIntLE: ; 0x02316384
	stmdb sp!, {r4, lr}
	mov ip, r1, lsr #0x18
	mov r3, r1, lsr #8
	mov lr, r1, lsl #8
	mov r4, r1, lsl #0x18
	and ip, ip, #0xff
	and r1, r3, #0xff00
	and r3, lr, #0xff0000
	orr r1, ip, r1
	and r4, r4, #0xff000000
	orr r1, r3, r1
	orr r4, r4, r1
	mov r1, #0
	orr r3, r1, r4, lsl #24
	and r1, r4, #0xff00
	orr r3, r3, r1, lsl #8
	and r1, r4, #0xff0000
	orr r3, r3, r1, lsr #8
	and r1, r4, #0xff000000
	orr r1, r3, r1, lsr #24
	bl BufferAddInt
	ldmia sp!, {r4, pc}
	arm_func_end BufferAddIntLE

	arm_func_start BufferAddData
BufferAddData: ; 0x023163DC
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r0, [r6]
	mov r4, r3
	mov r5, r2
	bl memcpy
	ldr r0, [r4]
	add r0, r0, r5
	str r0, [r4]
	ldr r0, [r6]
	add r0, r0, r5
	str r0, [r6]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end BufferAddData

	arm_func_start SetupListChallenge
SetupListChallenge: ; 0x02316410
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	bl rand
	ldr r5, _023164F8 ; =0x2C0B02C1
	mov r8, #0
	smull r2, r4, r5, r0
	mov r1, r0, lsr #0x1f
	add r4, r1, r4, asr #4
	mov r3, #0x5d
	smull r1, r2, r3, r4
	sub r4, r0, r1
	add r0, r4, #0x21
	mov r7, #1
	strb r0, [sl, #0x74]
	mov fp, r8
	mov r6, r7
	mov r4, r3
_02316454:
	add sb, sl, r7
	ldrsb r3, [sb, #0x73]
	ldrsb r0, [sl, #0x74]
	cmp r3, r0
	eor r3, r7, r3
	movlt r1, r6
	and r3, r3, #1
	movge r1, fp
	cmp r0, #0x4f
	movlt r2, #1
	and r0, r0, #1
	eor r3, r8, r3
	movge r2, #0
	eor r0, r0, r3
	eor r0, r0, r2
	eor r8, r0, r1
	bl rand
	smull r2, r3, r5, r0
	mov r1, r0, lsr #0x1f
	add r3, r1, r3, asr #4
	smull r1, r2, r4, r3
	sub r3, r0, r1
	add r0, r3, #0x21
	cmp r8, #0
	strb r0, [sb, #0x74]
	beq _023164C8
	ldrsb r0, [sb, #0x74]
	tst r0, #1
	beq _023164DC
_023164C8:
	cmp r8, #0
	ldreqsb r0, [sb, #0x74]
	andeq r0, r0, #1
	cmpeq r0, #1
	bne _023164E8
_023164DC:
	ldrsb r0, [sb, #0x74]
	add r0, r0, #1
	strb r0, [sb, #0x74]
_023164E8:
	add r7, r7, #1
	cmp r7, #8
	blt _02316454
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023164F8: .word 0x2C0B02C1
	arm_func_end SetupListChallenge

	arm_func_start SendWithRetry
SendWithRetry: ; 0x023164FC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	mov sb, r1
	mov r8, r2
	mov r7, #1
	mov fp, #2
	mov r5, #0
_02316518:
	ldr r0, [sl, #0x6b4]
	mov r1, sb
	mov r2, r8
	mov r3, r5
	sub r7, r7, #1
	bl SocketSend
	mov r6, r0
	cmp r6, #0
	bgt _02316590
	cmp r7, #0
	blt _02316590
	ldr r0, [sl, #0x80]
	cmp r0, #0
	bgt _02316590
	mov r0, sl
	bl SBServerListDisconnect
	mov r1, #0
	mov r2, r1
	mov r0, sl
	mov r3, fp
	str r2, [sp]
	bl SbServerListConnectAndQuery
	movs r4, r0
	beq _02316588
	mov r0, sl
	bl ErrorDisconnect
	mov r0, r4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02316588:
	cmp r7, #0
	bge _02316518
_02316590:
	cmp r6, #0
	movle r0, #3
	movgt r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end SendWithRetry

	arm_func_start SbServerListConnectAndQuery
SbServerListConnectAndQuery: ; 0x023165A0
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x30c
	movs r7, r1
	ldreq r7, _023167D8 ; =ov00_0231D3DC
	mov r6, r2
	mov r5, r0
	cmp r6, #0
	ldreq r6, _023167D8 ; =ov00_0231D3DC
	mov r0, r7
	mov r4, r3
	bl strlen
	cmp r0, #0x100
	addhi sp, sp, #0x30c
	movhi r0, #6
	ldmhiia sp!, {r4, r5, r6, r7, pc}
	mov r0, r6
	bl strlen
	cmp r0, #0x100
	addhi sp, sp, #0x30c
	movhi r0, #6
	ldmhiia sp!, {r4, r5, r6, r7, pc}
	mov r0, r5
	bl ServerListConnect
	cmp r0, #0
	addne sp, sp, #0x30c
	ldmneia sp!, {r4, r5, r6, r7, pc}
	mov r0, r5
	str r4, [r5, #0x7c8]
	bl SetupListChallenge
	add r3, sp, #0xe
	mov ip, #2
	add r0, sp, #4
	add r2, sp, #8
	mov r1, #0
	str ip, [sp, #8]
	str r3, [sp, #4]
	bl BufferAddByte
	add r0, sp, #4
	add r2, sp, #8
	mov r1, #1
	bl BufferAddByte
	add r0, sp, #4
	mov r1, #3
	add r2, sp, #8
	bl BufferAddByte
	ldr r1, [r5, #0x6bc]
	add r0, sp, #4
	add r2, sp, #8
	bl BufferAddIntLE
	add r0, sp, #4
	add r1, r5, #0xc
	add r2, sp, #8
	bl BufferAddNTS
	add r0, sp, #4
	add r1, r5, #0x30
	add r2, sp, #8
	bl BufferAddNTS
	add r0, sp, #4
	add r1, r5, #0x74
	mov r2, #8
	add r3, sp, #8
	bl BufferAddData
	mov r1, r6
	add r0, sp, #4
	add r2, sp, #8
	bl BufferAddNTS
	mov r1, r7
	add r0, sp, #4
	add r2, sp, #8
	bl BufferAddNTS
	mov r1, r4, lsl #0x18
	and ip, r1, #0xff000000
	mov r1, r4, lsl #8
	and r3, r1, #0xff0000
	mov r1, r4, lsr #0x18
	and r2, r1, #0xff
	mov r1, r4, lsr #8
	and r1, r1, #0xff00
	orr r1, r2, r1
	orr r1, r3, r1
	add r0, sp, #4
	orr r1, ip, r1
	add r2, sp, #8
	bl BufferAddInt
	ldr r0, [r5, #0x7c8]
	tst r0, #8
	beq _0231670C
	ldr r1, [r5, #0x6a8]
	add r0, sp, #4
	add r2, sp, #8
	bl BufferAddInt
_0231670C:
	ldr r0, [r5, #0x7c8]
	tst r0, #0x80
	beq _02316728
	ldr r1, [sp, #0x320]
	add r0, sp, #4
	add r2, sp, #8
	bl BufferAddIntLE
_02316728:
	ldr r2, [sp, #8]
	add r4, sp, #0
	mov r0, r2, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp]
	ldrb r3, [r4]
	add r1, sp, #0xc
	ldrb r0, [r4, #1]
	strb r3, [r1]
	mov r3, #0
	strb r0, [r1, #1]
	ldr r0, [r5, #0x6b4]
	bl SocketSend
	cmp r0, #0
	bgt _0231678C
	mov r0, r5
	bl SBServerListDisconnect
	add sp, sp, #0x30c
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, pc}
_0231678C:
	mov r0, #3
	str r0, [r5]
	mov r0, #0
	str r0, [r5, #0x7cc]
	ldr r0, [r5, #0x7c]
	cmp r0, #0
	bne _023167CC
	mov r0, #0x1000
	bl gsimalloc__cfg
	cmp r0, #0
	str r0, [r5, #0x7c]
	addeq sp, sp, #0x30c
	moveq r0, #5
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	mov r0, #0
	str r0, [r5, #0x80]
_023167CC:
	mov r0, #0
	add sp, sp, #0x30c
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_023167D8: .word ov00_0231D3DC
	arm_func_end SbServerListConnectAndQuery

	arm_func_start FreePopularValues
FreePopularValues: ; 0x023167DC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r0, [r5, #0x480]
	mov r4, #0
	cmp r0, #0
	ble _02316814
_023167F4:
	add r0, r5, r4, lsl #2
	ldr r1, [r0, #0x84]
	mov r0, r5
	bl SBReleaseStr
	ldr r0, [r5, #0x480]
	add r4, r4, #1
	cmp r4, r0
	blt _023167F4
_02316814:
	mov r0, #0
	str r0, [r5, #0x480]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end FreePopularValues

	arm_func_start FreeKeyList
FreeKeyList: ; 0x02316820
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r0, [r5, #8]
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r4, #0
	bl ArrayLength
	cmp r0, #0
	ble _02316870
_02316844:
	ldr r0, [r5, #8]
	mov r1, r4
	bl ArrayNth
	ldr r1, [r0]
	mov r0, r5
	bl SBReleaseStr
	ldr r0, [r5, #8]
	add r4, r4, #1
	bl ArrayLength
	cmp r4, r0
	blt _02316844
_02316870:
	ldr r0, [r5, #8]
	bl ArrayFree
	mov r0, #0
	str r0, [r5, #8]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end FreeKeyList

	arm_func_start SBServerListDisconnect
SBServerListDisconnect: ; 0x02316884
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x7c]
	cmp r0, #0
	beq _0231689C
	bl gsifree__cfg
_0231689C:
	mov r1, #0
	str r1, [r4, #0x7c]
	str r1, [r4, #0x80]
	ldr r0, [r4, #0x6b4]
	sub r1, r1, #1
	cmp r0, r1
	beq _023168BC
	bl closesocket
_023168BC:
	mvn r1, #0
	mov r0, r4
	str r1, [r4, #0x6b4]
	mov r1, #1
	str r1, [r4]
	bl FreeKeyList
	mvn r1, #0
	mov r0, r4
	str r1, [r4, #0x484]
	bl FreePopularValues
	ldmia sp!, {r4, pc}
	arm_func_end SBServerListDisconnect

	arm_func_start SBServerListCleanup
SBServerListCleanup: ; 0x023168E8
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl SBServerListDisconnect
	mov r0, r4
	bl SBServerListClear
	mov r0, r4
	bl SBRefStrHashCleanup
	ldr r0, [r4, #4]
	cmp r0, #0
	beq _02316914
	bl ArrayFree
_02316914:
	mov r0, #0
	str r0, [r4, #4]
	ldmia sp!, {r4, pc}
	arm_func_end SBServerListCleanup

	arm_func_start InitCryptKey
InitCryptKey: ; 0x02316920
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov sb, r0
	mov r7, r2
	add r0, sb, #0x54
	mov r8, r1
	bl strlen
	mov r5, r0
	cmp r7, #0
	add r6, sb, #0x54
	mov r4, #0
	ble _023169A8
_0231694C:
	mov r0, r4
	mov r1, r5
	bl _s32_div_f
	ldrsb r1, [r6, r1]
	mov r2, r4, lsr #0x1f
	rsb r0, r2, r4, lsl #29
	mul r3, r4, r1
	mov r1, r3, lsr #0x1f
	add r2, r2, r0, ror #29
	rsb r0, r1, r3, lsl #29
	add r2, sb, r2
	add r3, r1, r0, ror #29
	ldrsb r0, [r8, r4]
	ldrsb r1, [r2, #0x74]
	add r2, sb, r3
	add r4, r4, #1
	eor r0, r1, r0
	ldrsb r1, [r2, #0x74]
	mov r0, r0, lsl #0x18
	cmp r4, r7
	eor r0, r1, r0, asr #24
	strb r0, [r2, #0x74]
	blt _0231694C
_023169A8:
	add r0, sb, #0x6c0
	add r1, sb, #0x74
	mov r2, #8
	bl GOACryptInit
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end InitCryptKey

	arm_func_start ServerSizeForFlags
ServerSizeForFlags: ; 0x023169BC
	mov r1, #5
	tst r0, #2
	addne r1, r1, #4
	tst r0, #8
	addne r1, r1, #4
	tst r0, #0x10
	addne r1, r1, #2
	tst r0, #0x20
	addne r1, r1, #2
	mov r0, r1
	bx lr
	arm_func_end ServerSizeForFlags

	arm_func_start FullRulesPresent
FullRulesPresent: ; 0x023169E8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	b _02316A38
_023169F8:
	mov r0, r5
	mov r1, r4
	bl NTSLengthSB
	cmp r0, #0
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	sub r4, r4, r0
	add r5, r5, r0
	mov r0, r5
	mov r1, r4
	bl NTSLengthSB
	cmp r0, #0
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	add r5, r5, r0
	sub r4, r4, r0
_02316A38:
	cmp r4, #0
	ble _02316A4C
	ldrsb r0, [r5]
	cmp r0, #0
	bne _023169F8
_02316A4C:
	cmp r4, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrsb r0, [r5]
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end FullRulesPresent

	arm_func_start AllKeysPresent
AllKeysPresent: ; 0x02316A6C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r8, r0
	ldr r0, [r8, #8]
	mov r7, r1
	mov r6, r2
	bl ArrayLength
	mov r4, r0
	cmp r4, #0
	mov r5, #0
	ble _02316B3C
	mvn sb, #0
_02316A98:
	ldr r0, [r8, #8]
	mov r1, r5
	bl ArrayNth
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _02316ADC
	cmp r0, #1
	beq _02316AC4
	cmp r0, #2
	beq _02316AD0
	b _02316B1C
_02316AC4:
	add r7, r7, #1
	sub r6, r6, #1
	b _02316B24
_02316AD0:
	add r7, r7, #2
	sub r6, r6, #2
	b _02316B24
_02316ADC:
	cmp r6, #1
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldrb r0, [r7], #1
	sub r6, r6, #1
	cmp r0, #0xff
	bne _02316B24
	mov r0, r7
	mov r1, r6
	bl NTSLengthSB
	cmp r0, sb
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r7, r7, r0
	sub r6, r6, r0
	b _02316B24
_02316B1C:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_02316B24:
	cmp r6, #0
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r5, r5, #1
	cmp r5, r4
	blt _02316A98
_02316B3C:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end AllKeysPresent

	arm_func_start ParseServerIPPort
ParseServerIPPort: ; 0x02316B44
	stmdb sp!, {r4, lr}
	cmp r2, #5
	ldmltia sp!, {r4, pc}
	ldrb r4, [r1]
	ldrb lr, [r1, #1]
	ldrb ip, [r1, #2]
	tst r4, #0x10
	strb lr, [r3]
	strb ip, [r3, #1]
	ldrb lr, [r1, #3]
	ldrb ip, [r1, #4]
	strb lr, [r3, #2]
	strb ip, [r3, #3]
	beq _02316BA0
	sub r0, r2, #5
	cmp r0, #2
	ldmltia sp!, {r4, pc}
	ldrb r2, [r1, #5]
	ldrb r0, [r1, #6]
	ldr r1, [sp, #8]
	strb r2, [r1]
	strb r0, [r1, #1]
	ldmia sp!, {r4, pc}
_02316BA0:
	add r0, r0, #0x600
	ldrh r1, [r0, #0xac]
	ldr r0, [sp, #8]
	strh r1, [r0]
	ldmia sp!, {r4, pc}
	arm_func_end ParseServerIPPort

	arm_func_start ParseServer
ParseServer: ; 0x02316BB4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	mov r8, r2
	ldrb r5, [r8], #5
	mov sb, r1
	mov sl, r0
	mov r7, r3
	mov r0, sb
	mov r1, r5
	str r7, [sp]
	ldr r6, [sp, #0x30]
	bl SBServerSetFlags
	tst r5, #0x10
	sub r7, r7, #5
	addne r8, r8, #2
	subne r7, r7, #2
	tst r5, #2
	moveq r0, #0
	streq r0, [sp, #8]
	beq _02316C30
	ldrb r1, [r8]
	ldrb r0, [r8, #1]
	add r2, sp, #8
	sub r7, r7, #4
	strb r1, [r2]
	strb r0, [r2, #1]
	ldrb r1, [r8, #2]
	ldrb r0, [r8, #3]
	add r8, r8, #4
	strb r1, [r2, #2]
	strb r0, [r2, #3]
_02316C30:
	tst r5, #0x20
	addeq r0, sl, #0x600
	ldreqh r0, [r0, #0xac]
	streqh r0, [sp, #4]
	beq _02316C60
	ldrb r1, [r8]
	ldrb r0, [r8, #1]
	add r2, sp, #4
	add r8, r8, #2
	strb r1, [r2]
	strb r0, [r2, #1]
	sub r7, r7, #2
_02316C60:
	ldrh r2, [sp, #4]
	ldr r1, [sp, #8]
	mov r0, sb
	bl SBServerSetPrivateAddr
	tst r5, #8
	beq _02316CB0
	ldrb r2, [r8]
	ldrb r1, [r8, #1]
	add r3, sp, #8
	mov r0, sb
	strb r2, [r3]
	strb r1, [r3, #1]
	ldrb r2, [r8, #2]
	ldrb r1, [r8, #3]
	add r8, r8, #4
	sub r7, r7, #4
	strb r2, [r3, #2]
	strb r1, [r3, #3]
	ldr r1, [sp, #8]
	bl SBServerSetICMPIP
_02316CB0:
	tst r5, #0x40
	beq _02316DDC
	ldr r0, [sl, #8]
	bl ArrayLength
	mov fp, r0
	cmp fp, #0
	mov r4, #0
	ble _02316DC4
_02316CD0:
	ldr r0, [sl, #8]
	mov r1, r4
	bl ArrayNth
	mov r1, r0
	ldr r0, [r1, #4]
	cmp r0, #0
	beq _02316D64
	cmp r0, #1
	beq _02316D00
	cmp r0, #2
	beq _02316D18
	b _02316DB8
_02316D00:
	ldrb r2, [r8], #1
	ldr r1, [r1]
	mov r0, sb
	bl SBServerAddIntKeyValue
	sub r7, r7, #1
	b _02316DB8
_02316D18:
	ldrb ip, [r8]
	ldrb r3, [r8, #1]
	add r2, sp, #6
	mov r0, sb
	strb ip, [r2]
	strb r3, [r2, #1]
	ldrh r3, [sp, #6]
	ldr r1, [r1]
	mov r2, r3, asr #8
	mov r3, r3, lsl #8
	and r2, r2, #0xff
	and r3, r3, #0xff00
	orr r2, r2, r3
	mov r2, r2, lsl #0x10
	mov r2, r2, lsr #0x10
	bl SBServerAddIntKeyValue
	add r8, r8, #2
	sub r7, r7, #2
	b _02316DB8
_02316D64:
	cmp r6, #0
	ldrneb r0, [r8], #1
	subne r7, r7, #1
	moveq r0, #0xff
	cmp r0, #0xff
	bne _02316DA4
	ldr r1, [r1]
	mov r0, sb
	mov r2, r8
	bl SBServerAddKeyValue
	mov r0, r8
	bl strlen
	add r0, r0, #1
	add r8, r8, r0
	sub r7, r7, r0
	b _02316DB8
_02316DA4:
	add r0, sl, r0, lsl #2
	ldr r1, [r1]
	ldr r2, [r0, #0x84]
	mov r0, sb
	bl SBServerAddKeyValue
_02316DB8:
	add r4, r4, #1
	cmp r4, fp
	blt _02316CD0
_02316DC4:
	mov r0, sb
	bl SBServerGetState
	orr r1, r0, #1
	mov r0, sb
	and r1, r1, #0xff
	bl SBServerSetState
_02316DDC:
	tst r5, #0x80
	beq _02316E54
	b _02316E24
_02316DE8:
	mov r0, r8
	mov r4, r8
	bl strlen
	add r3, r0, #1
	add r8, r8, r3
	mov r0, sb
	mov r1, r4
	mov r2, r8
	sub r7, r7, r3
	bl SBServerAddKeyValue
	mov r0, r8
	bl strlen
	add r0, r0, #1
	add r8, r8, r0
	sub r7, r7, r0
_02316E24:
	ldrsb r0, [r8]
	cmp r0, #0
	beq _02316E38
	cmp r7, #0
	bgt _02316DE8
_02316E38:
	mov r0, sb
	sub r7, r7, #1
	bl SBServerGetState
	orr r1, r0, #2
	mov r0, sb
	and r1, r1, #0xff
	bl SBServerSetState
_02316E54:
	mov r0, sb
	bl SBServerGetState
	tst r5, #0xc0
	bne _02316E7C
	tst r0, #3
	beq _02316E7C
	and r1, r0, #0xfc
	mov r0, sb
	and r1, r1, #0xff
	bl SBServerSetState
_02316E7C:
	ldr r0, [sp]
	sub r0, r0, r7
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end ParseServer

	arm_func_start IncomingListParseServer
IncomingListParseServer: ; 0x02316E8C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0xc
	mov r4, r2
	cmp r4, #1
	mov r6, r0
	mov r5, r1
	addlt sp, sp, #0xc
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldrb r8, [r5]
	mov r0, r8
	bl ServerSizeForFlags
	mov r7, r0
	cmp r4, r7
	addlt sp, sp, #0xc
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, pc}
	tst r8, #0x40
	beq _02316EF8
	mov r0, r6
	add r1, r5, r7
	sub r2, r4, r7
	bl AllKeysPresent
	cmp r0, #0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02316EF8:
	tst r8, #0x80
	beq _02316F1C
	add r0, r5, r7
	sub r1, r4, r7
	bl FullRulesPresent
	cmp r0, #0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02316F1C:
	ldr r1, _02316FB8 ; =ov00_0231D3FC
	add r0, r5, #1
	mov r2, #4
	bl memcmp
	cmp r0, #0
	addeq sp, sp, #0xc
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	add r7, sp, #4
	add r3, sp, #8
	mov r0, r6
	mov r1, r5
	mov r2, r4
	str r7, [sp]
	bl ParseServerIPPort
	ldrh r2, [sp, #4]
	ldr r1, [sp, #8]
	mov r0, r6
	bl SBAllocServer
	mov r7, r0
	bl SBIsNullServer
	cmp r0, #0
	addne sp, sp, #0xc
	mvnne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov ip, #1
	mov r0, r6
	mov r1, r7
	mov r2, r5
	mov r3, r4
	str ip, [sp]
	bl ParseServer
	mov r4, r0
	mov r0, r6
	mov r1, r7
	bl SBServerListAppendServer
	mov r0, r4
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02316FB8: .word ov00_0231D3FC
	arm_func_end IncomingListParseServer

	arm_func_start SbSetLastListErrorPtr
SbSetLastListErrorPtr: ; 0x02316FBC
	str r1, [r0, #0x6b0]
	bx lr
	arm_func_end SbSetLastListErrorPtr

	arm_func_start ProcessMainListData
ProcessMainListData: ; 0x02316FC4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	mov r7, r0
	ldr r1, [r7, #0x7cc]
	ldr r5, [r7, #0x7c]
	ldr r6, [r7, #0x80]
	cmp r1, #4
	addls pc, pc, r1, lsl #2
	b _023173B0
_02316FE8: ; jump table
	b _02316FFC ; case 0
	b _02317088 ; case 1
	b _02317188 ; case 2
	b _02317274 ; case 3
	b _02317320 ; case 4
_02316FFC:
	cmp r6, #1
	blt _023173B0
	ldrb r1, [r5]
	eor r1, r1, #0xec
	add r3, r1, #2
	cmp r6, r3
	blt _023173B0
	sub r1, r3, #1
	ldrb r1, [r5, r1]
	eor r2, r1, #0xea
	add r4, r3, r2
	cmp r6, r4
	blt _023173B0
	add r1, r5, r3
	bl InitCryptKey
	mov r0, #1
	str r0, [r7, #0x7cc]
	ldrb r1, [r5, #1]
	ldrb r0, [r5, #2]
	add r3, r7, #0x700
	add r5, r5, r4
	strb r1, [r7, #0x7d0]
	strb r0, [r7, #0x7d1]
	ldrh r0, [r3, #0xd0]
	sub r6, r6, r4
	mov r1, r5
	mov r2, r0, asr #8
	mov r0, r0, lsl #8
	and r2, r2, #0xff
	and r0, r0, #0xff00
	orr r4, r2, r0
	mov r2, r6
	add r0, r7, #0x6c0
	strh r4, [r3, #0xd0]
	bl GOAEncrypt
_02317088:
	cmp r6, #6
	blt _023173B0
	ldrb r3, [r5]
	ldrb r1, [r5, #1]
	ldr r2, _023173E8 ; =ov00_023294FC
	mov r0, r7
	strb r3, [r7, #0x6a4]
	strb r1, [r7, #0x6a5]
	ldrb r4, [r5, #2]
	ldrb r3, [r5, #3]
	mov r1, #6
	strb r4, [r7, #0x6a6]
	strb r3, [r7, #0x6a7]
	ldr r2, [r2]
	ldr r3, [r7, #0x494]
	ldr r4, [r7, #0x488]
	blx r4
	ldrb r3, [r5, #4]
	ldrb r2, [r5, #5]
	add r0, r7, #0x600
	ldr r1, _023173EC ; =0x0000FFFF
	strb r3, [r7, #0x6ac]
	strb r2, [r7, #0x6ad]
	ldrh r0, [r0, #0xac]
	cmp r0, r1
	bne _0231713C
	add r0, r5, #6
	sub r1, r6, #6
	bl NTSLengthSB
	mvn r1, #0
	cmp r0, r1
	beq _023173B0
	mov r0, r7
	add r1, r5, #6
	bl SbSetLastListErrorPtr
	ldr r0, _023173E8 ; =ov00_023294FC
	ldr r3, [r7, #0x494]
	ldr r2, [r0]
	ldr r4, [r7, #0x488]
	mov r0, r7
	mov r1, #5
	blx r4
	ldr r0, [r7, #0x7c]
	cmp r0, #0
	beq _023173B0
_0231713C:
	ldr r0, [r7, #0x7c8]
	add r5, r5, #6
	tst r0, #2
	sub r6, r6, #6
	bne _02317164
	add r0, r7, #0x600
	ldrh r1, [r0, #0xac]
	ldr r0, _023173EC ; =0x0000FFFF
	cmp r1, r0
	bne _02317178
_02317164:
	mov r0, #5
	str r0, [r7, #0x7cc]
	mov r0, #2
	str r0, [r7]
	b _023173B0
_02317178:
	mov r0, #2
	str r0, [r7, #0x7cc]
	sub r0, r0, #3
	str r0, [r7, #0x484]
_02317188:
	ldr r1, [r7, #0x484]
	mvn r0, #0
	cmp r1, r0
	bne _023171D0
	cmp r6, #1
	blt _023173B0
	ldrb r1, [r5]
	mov r0, #8
	mov r2, #0
	str r1, [r7, #0x484]
	bl ArrayNew
	cmp r0, #0
	str r0, [r7, #8]
	addeq sp, sp, #8
	moveq r0, #5
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r5, r5, #1
	sub r6, r6, #1
_023171D0:
	ldr r0, [r7, #8]
	bl ArrayLength
	ldr r1, [r7, #0x484]
	cmp r1, r0
	ble _02317250
	add r8, sp, #0
	mvn r4, #0
_023171EC:
	cmp r6, #2
	blt _02317250
	add r0, r5, #1
	sub r1, r6, #1
	bl NTSLengthSB
	mov sb, r0
	cmp sb, r4
	beq _02317250
	ldrb r2, [r5]
	mov r0, r7
	add r1, r5, #1
	str r2, [sp, #4]
	bl SBRefStr
	str r0, [sp]
	ldr r0, [r7, #8]
	mov r1, r8
	bl ArrayAppend
	add r1, sb, #1
	ldr r0, [r7, #8]
	add r5, r5, r1
	sub r6, r6, r1
	bl ArrayLength
	ldr r1, [r7, #0x484]
	cmp r1, r0
	bgt _023171EC
_02317250:
	ldr r0, [r7, #8]
	bl ArrayLength
	ldr r1, [r7, #0x484]
	cmp r1, r0
	bgt _023173B0
	mov r0, #3
	str r0, [r7, #0x7cc]
	sub r0, r0, #4
	str r0, [r7, #0x484]
_02317274:
	ldr r1, [r7, #0x484]
	mvn r0, #0
	cmp r1, r0
	bne _023172A0
	cmp r6, #1
	blt _023173B0
	ldrb r1, [r5], #1
	mov r0, #0
	sub r6, r6, #1
	str r1, [r7, #0x484]
	str r0, [r7, #0x480]
_023172A0:
	ldr r1, [r7, #0x484]
	ldr r0, [r7, #0x480]
	cmp r1, r0
	ble _02317308
	mvn r8, #0
_023172B4:
	mov r0, r5
	mov r1, r6
	bl NTSLengthSB
	mov r4, r0
	cmp r4, r8
	beq _02317308
	mov r0, r7
	mov r1, r5
	bl SBRefStr
	ldr r1, [r7, #0x480]
	add r5, r5, r4
	mov r2, r1
	add r1, r1, #1
	str r1, [r7, #0x480]
	add r1, r7, r2, lsl #2
	str r0, [r1, #0x84]
	ldr r1, [r7, #0x484]
	ldr r0, [r7, #0x480]
	sub r6, r6, r4
	cmp r1, r0
	bgt _023172B4
_02317308:
	ldr r1, [r7, #0x484]
	ldr r0, [r7, #0x480]
	cmp r1, r0
	bgt _023173B0
	mov r0, #4
	str r0, [r7, #0x7cc]
_02317320:
	cmp r6, #5
	blt _023173B0
	mvn r4, #0
	sub r8, r4, #1
	mov sb, #0
_02317334:
	mov r0, r7
	mov r1, r5
	mov r2, r6
	bl IncomingListParseServer
	cmp r0, r8
	addeq sp, sp, #8
	moveq r0, #5
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	cmp r0, r4
	bne _02317394
	mov r0, #5
	str r0, [r7, #0x7cc]
	mov r0, #2
	str r0, [r7]
	ldr r0, _023173E8 ; =ov00_023294FC
	ldr r3, [r7, #0x494]
	ldr r2, [r0]
	ldr r4, [r7, #0x488]
	mov r0, r7
	mov r1, #3
	sub r6, r6, #5
	add r5, r5, #5
	blx r4
	b _023173B0
_02317394:
	ldr r1, [r7, #0x7c]
	add r5, r5, r0
	cmp r1, #0
	sub r6, r6, r0
	moveq r0, sb
	cmp r0, #0
	bne _02317334
_023173B0:
	ldr r0, [r7, #0x7c]
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	cmp r6, #0
	beq _023173D8
	mov r1, r5
	mov r2, r6
	bl memmove
_023173D8:
	str r6, [r7, #0x80]
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_023173E8: .word ov00_023294FC
_023173EC: .word 0x0000FFFF
	arm_func_end ProcessMainListData

	arm_func_start ProcessPushKeyList
ProcessPushKeyList: ; 0x023173F0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov sl, r0
	ldr r3, [sl, #8]
	mov sb, r1
	mov r8, r2
	cmp r3, #0
	sub r8, r8, #1
	ldrb r7, [sb], #1
	beq _0231741C
	bl FreeKeyList
_0231741C:
	mov r1, r7
	mov r0, #8
	mov r2, #0
	bl ArrayNew
	cmp r0, #0
	str r0, [sl, #8]
	addeq sp, sp, #8
	moveq r0, #5
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r7, #0
	mov r6, #0
	ble _023174C0
	add fp, sp, #0
	mvn r4, #0
_02317454:
	cmp r8, #2
	addlt sp, sp, #8
	movlt r0, #4
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sb, #1
	sub r1, r8, #1
	bl NTSLengthSB
	mov r5, r0
	cmp r5, r4
	addeq sp, sp, #8
	moveq r0, #4
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r2, [sb]
	mov r0, sl
	add r1, sb, #1
	str r2, [sp, #4]
	bl SBRefStr
	str r0, [sp]
	ldr r0, [sl, #8]
	mov r1, fp
	bl ArrayAppend
	add r0, r5, #1
	add r6, r6, #1
	cmp r6, r7
	add sb, sb, r0
	sub r8, r8, r0
	blt _02317454
_023174C0:
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end ProcessPushKeyList

	arm_func_start ProcessPlayerSearch
ProcessPlayerSearch: ; 0x023174CC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x24
	mov r8, r2
	cmp r8, #2
	mov sl, r0
	mov sb, r1
	addlt sp, sp, #0x24
	movlt r0, #4
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r0, [sb, #1]
	sub r8, r8, #2
	mov fp, #0
	str r0, [sp, #0xc]
	ldrb r0, [sb], #2
	str r0, [sp, #0x14]
	ldr r0, [sp, #0xc]
	cmp r0, #0
	ble _02317648
	add r7, sp, #0x20
	add r6, sp, #0x1c
	mvn r4, #0
_02317520:
	mov r0, sb
	mov r1, r8
	str sb, [sp, #0x10]
	bl NTSLengthSB
	cmp r0, r4
	addeq sp, sp, #0x24
	moveq r0, #4
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	sub r3, r8, r0
	cmp r3, #0xb
	add r2, sb, r0
	addlt sp, sp, #0x24
	movlt r0, #4
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r1, [r2]
	ldrb r0, [r2, #1]
	sub r8, r3, #0xa
	add sb, r2, #0xa
	strb r1, [r7]
	strb r0, [r7, #1]
	ldrb r5, [r2, #2]
	ldrb r3, [r2, #3]
	mov r0, sb
	mov r1, r8
	strb r3, [r7, #3]
	strb r5, [r7, #2]
	ldrb ip, [r2, #4]
	ldrb r5, [r2, #5]
	add r3, sp, #0x18
	strb ip, [r3]
	strb r5, [r3, #1]
	ldrb r5, [r2, #6]
	ldrb r3, [r2, #7]
	strb r5, [r6]
	strb r3, [r6, #1]
	ldrb r3, [r2, #8]
	ldrb r2, [r2, #9]
	strb r3, [r6, #2]
	strb r2, [r6, #3]
	ldr ip, [sp, #0x1c]
	mov r2, ip, lsl #0x18
	and r5, r2, #0xff000000
	mov r2, ip, lsl #8
	and r3, r2, #0xff0000
	mov r2, ip, lsr #0x18
	mov ip, ip, lsr #8
	and r2, r2, #0xff
	and ip, ip, #0xff00
	orr r2, r2, ip
	orr r2, r3, r2
	orr r2, r5, r2
	str r2, [sp, #0x1c]
	bl NTSLengthSB
	mov r5, r0
	cmp r5, r4
	addeq sp, sp, #0x24
	moveq r0, #4
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sp, #0x1c]
	mov r0, sl
	stmia sp, {r1, sb}
	ldr r2, [sl, #0x494]
	ldr r1, [sp, #0x10]
	str r2, [sp, #8]
	ldrh r3, [sp, #0x18]
	ldr r2, [sp, #0x20]
	ldr ip, [sl, #0x490]
	blx ip
	ldr r0, [sp, #0xc]
	add fp, fp, #1
	cmp fp, r0
	add sb, sb, r5
	sub r8, r8, r5
	blt _02317520
_02317648:
	ldr r0, [sp, #0x14]
	cmp r0, #0
	beq _0231767C
	mov r1, #0
	str r1, [sp]
	str r1, [sp, #4]
	ldr r2, [sl, #0x494]
	mov r0, sl
	str r2, [sp, #8]
	ldr r4, [sl, #0x490]
	mov r2, r1
	mov r3, r1
	blx r4
_0231767C:
	mov r0, #0
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end ProcessPlayerSearch

	arm_func_start ProcessMaploop
ProcessMaploop: ; 0x02317688
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x54
	mov r8, r2
	cmp r8, #0xb
	mov sl, r0
	mov sb, r1
	addlt sp, sp, #0x54
	movlt r0, #4
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r2, [sb]
	ldrb r1, [sb, #1]
	add r3, sp, #0xc
	add r4, sp, #8
	strb r2, [r3]
	strb r1, [r3, #1]
	ldrb r2, [sb, #2]
	ldrb r1, [sb, #3]
	strb r1, [r3, #3]
	strb r2, [r3, #2]
	ldrb r3, [sb, #4]
	ldrb r2, [sb, #5]
	ldr r1, [sp, #0xc]
	strb r3, [r4]
	strb r2, [r4, #1]
	ldrh r2, [sp, #8]
	bl SBServerListFindServerByIP
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	addeq sp, sp, #0x54
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, sl
	bl SBServerListNth
	ldrb r2, [sb, #6]
	ldrb r1, [sb, #7]
	add r3, sp, #0x10
	mov fp, r0
	strb r2, [r3]
	strb r1, [r3, #1]
	ldrb r1, [sb, #8]
	ldrb r0, [sb, #9]
	sub r8, r8, #0xb
	mov r7, #0
	strb r1, [r3, #2]
	strb r0, [r3, #3]
	ldr r3, [sp, #0x10]
	add r5, sp, #0x14
	mov r1, r3, lsr #0x18
	mov r0, r3, lsr #8
	mov r2, r3, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	mov r3, r3, lsl #0x18
	orr r0, r1, r0
	and r2, r2, #0xff0000
	and r1, r3, #0xff000000
	orr r0, r2, r0
	orr r0, r1, r0
	str r0, [sp, #0x10]
	ldrb r6, [sb, #0xa]
	add sb, sb, #0xb
	mvn r4, #0
	b _023177BC
_02317788:
	cmp r8, #1
	blt _023177C8
	mov r0, sb
	mov r1, r8
	bl NTSLengthSB
	cmp r0, r4
	addeq sp, sp, #0x54
	moveq r0, #4
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	str sb, [r5, r7, lsl #2]
	add sb, sb, r0
	sub r8, r8, r0
	add r7, r7, #1
_023177BC:
	cmp r7, r6
	cmplt r7, #0x10
	blt _02317788
_023177C8:
	ldr r4, [sl, #0x48c]
	cmp r4, #0
	addeq sp, sp, #0x54
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, sp, #0x14
	str r1, [sp]
	ldr r2, [sl, #0x494]
	mov r0, sl
	str r2, [sp, #4]
	ldr r2, [sp, #0x10]
	mov r1, fp
	mov r3, r7
	blx r4
	mov r0, #0
	add sp, sp, #0x54
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end ProcessMaploop

	arm_func_start ProcessDeleteServer
ProcessDeleteServer: ; 0x0231780C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	cmp r2, #6
	mov r4, r0
	addlt sp, sp, #8
	movlt r0, #4
	ldmltia sp!, {r4, pc}
	ldrb r3, [r1]
	ldrb r2, [r1, #1]
	add lr, sp, #4
	add ip, sp, #0
	strb r3, [lr]
	strb r2, [lr, #1]
	ldrb r3, [r1, #2]
	ldrb r2, [r1, #3]
	strb r3, [lr, #2]
	strb r2, [lr, #3]
	ldrb r3, [r1, #4]
	ldrb r2, [r1, #5]
	ldr r1, [sp, #4]
	strb r3, [ip]
	strb r2, [ip, #1]
	ldrh r2, [sp]
	bl SBServerListFindServerByIP
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	mov r0, r4
	bl SBServerListRemoveAt
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end ProcessDeleteServer

	arm_func_start ProcessPushServer
ProcessPushServer: ; 0x02317898
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0xc
	mov r6, r2
	cmp r6, #5
	mov r8, r0
	mov r7, r1
	addlt sp, sp, #0xc
	movlt r0, #4
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, pc}
	add r4, sp, #4
	add r3, sp, #8
	str r4, [sp]
	bl ParseServerIPPort
	ldrh r2, [sp, #4]
	ldr r1, [sp, #8]
	mov r0, r8
	bl SBServerListFindServerByIP
	mov r5, r0
	mvn r0, #0
	cmp r5, r0
	bne _02317918
	ldrh r2, [sp, #4]
	ldr r1, [sp, #8]
	mov r0, r8
	bl SBAllocServer
	mov r4, r0
	bl SBIsNullServer
	cmp r0, #0
	beq _02317928
	add sp, sp, #0xc
	mov r0, #5
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02317918:
	mov r0, r8
	mov r1, r5
	bl SBServerListNth
	mov r4, r0
_02317928:
	mov ip, #0
	mov r0, r8
	mov r1, r4
	mov r2, r7
	mov r3, r6
	str ip, [sp]
	bl ParseServer
	cmp r0, #0
	addlt sp, sp, #0xc
	movlt r0, #4
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mvn r0, #0
	cmp r5, r0
	bne _0231796C
	mov r0, r8
	mov r1, r4
	bl SBServerListAppendServer
_0231796C:
	ldr r3, [r8, #0x494]
	ldr r5, [r8, #0x488]
	mov r0, r8
	mov r2, r4
	mov r1, #1
	blx r5
	mov r0, #0
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	arm_func_end ProcessPushServer

	arm_func_start ProcessAdHocData
ProcessAdHocData: ; 0x02317990
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	ldr r0, [r7, #0x80]
	mov r6, #0
	cmp r0, #3
	blt _02317AF8
	mov r4, r6
	add r5, sp, #0
_023179B0:
	ldr r0, [r7, #0x7c]
	ldrb r1, [r0]
	ldrb r0, [r0, #1]
	strb r1, [r5]
	strb r0, [r5, #1]
	ldrh r0, [sp]
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp]
	ldrh r2, [sp]
	cmp r2, #0x1000
	movhi r6, #4
	bhi _02317AF8
	ldr r0, [r7, #0x80]
	cmp r0, r2
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r7, #0x7c]
	ldrsb r0, [r1, #2]
	cmp r0, #6
	addls pc, pc, r0, lsl #2
	b _02317AC0
_02317A14: ; jump table
	b _02317AC0 ; case 0
	b _02317A30 ; case 1
	b _02317A48 ; case 2
	b _02317A60 ; case 3
	b _02317A7C ; case 4
	b _02317A94 ; case 5
	b _02317AAC ; case 6
_02317A30:
	mov r0, r7
	add r1, r1, #3
	sub r2, r2, #3
	bl ProcessPushKeyList
	mov r6, r0
	b _02317AC0
_02317A48:
	mov r0, r7
	add r1, r1, #3
	sub r2, r2, #3
	bl ProcessPushServer
	mov r6, r0
	b _02317AC0
_02317A60:
	ldr r0, [r7, #0x6b4]
	mov r3, r4
	bl SocketSend
	cmp r0, #0
	bgt _02317AC0
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02317A7C:
	mov r0, r7
	add r1, r1, #3
	sub r2, r2, #3
	bl ProcessDeleteServer
	mov r6, r0
	b _02317AC0
_02317A94:
	mov r0, r7
	add r1, r1, #3
	sub r2, r2, #3
	bl ProcessMaploop
	mov r6, r0
	b _02317AC0
_02317AAC:
	mov r0, r7
	add r1, r1, #3
	sub r2, r2, #3
	bl ProcessPlayerSearch
	mov r6, r0
_02317AC0:
	ldrh r1, [sp]
	ldr r0, [r7, #0x80]
	subs r2, r0, r1
	str r2, [r7, #0x80]
	ldrne r0, [r7, #0x7c]
	cmpne r0, #0
	beq _02317AE4
	add r1, r0, r1
	bl memmove
_02317AE4:
	cmp r6, #0
	bne _02317AF8
	ldr r0, [r7, #0x80]
	cmp r0, #3
	bge _023179B0
_02317AF8:
	cmp r6, #0
	beq _02317B08
	mov r0, r7
	bl ErrorDisconnect
_02317B08:
	mov r0, r6
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end ProcessAdHocData

	arm_func_start ProcessIncomingData
ProcessIncomingData: ; 0x02317B10
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r0, [r6, #0x6b4]
	bl CanReceiveOnSocket
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r5, [r6, #0x80]
	ldr r1, [r6, #0x7c]
	ldr r0, [r6, #0x6b4]
	add r1, r1, r5
	rsb r2, r5, #0x1000
	mov r3, #0
	bl SocketRecv
	add r1, r0, #1
	cmp r1, #1
	bhi _02317B64
	mov r0, r6
	bl ErrorDisconnect
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_02317B64:
	ldr r1, [r6, #0x80]
	mov r4, #0
	add r0, r1, r0
	str r0, [r6, #0x80]
	ldr r0, [r6]
	cmp r0, #2
	beq _02317B8C
	ldr r0, [r6, #0x7cc]
	cmp r0, #0
	ble _02317BA4
_02317B8C:
	ldr r1, [r6, #0x7c]
	ldr r2, [r6, #0x80]
	add r0, r6, #0x6c0
	add r1, r1, r5
	sub r2, r2, r5
	bl GOAEncrypt
_02317BA4:
	ldr r0, [r6]
	cmp r0, #3
	bne _02317BBC
	mov r0, r6
	bl ProcessMainListData
	mov r4, r0
_02317BBC:
	cmp r4, #0
	movne r0, r4
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r0, [r6]
	cmp r0, #2
	bne _02317BEC
	ldr r0, [r6, #0x80]
	cmp r0, #0
	ble _02317BEC
	mov r0, r6
	bl ProcessAdHocData
	ldmia sp!, {r4, r5, r6, pc}
_02317BEC:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end ProcessIncomingData

	arm_func_start SBSendMessageToServer
SBSendMessageToServer: ; 0x02317BF4
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	mov r5, r0
	ldr r1, [r5]
	mov r4, r3
	cmp r1, #1
	bne _02317C28
	mov r1, #0
	mov r2, r1
	mov r3, #2
	str r1, [sp]
	bl SbServerListConnectAndQuery
_02317C28:
	ldr r0, [r5]
	cmp r0, #1
	addeq sp, sp, #0x18
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	addeq sp, sp, #0x10
	bxeq lr
	ldr r0, [sp, #0x50]
	add r6, sp, #0x44
	add r0, r0, #9
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r2, r0, asr #8
	mov r1, r0, lsl #8
	and r2, r2, #0xff
	and r1, r1, #0xff00
	orr r1, r2, r1
	strh r1, [sp, #4]
	add r2, sp, #4
	ldrb r3, [r2]
	add r0, sp, #0x48
	add r1, sp, #6
	ldrb r2, [r2, #1]
	strb r3, [r1]
	mov fp, #2
	strb r2, [r1, #1]
	ldrb sb, [r6]
	add sl, sp, #9
	ldrb r8, [r6, #1]
	ldrb r7, [r6, #2]
	ldrb r6, [r6, #3]
	ldrb ip, [r0]
	ldrb r3, [r0, #1]
	add lr, sp, #0xd
	mov r0, r5
	mov r2, #9
	strb fp, [sp, #8]
	strb sb, [sl]
	strb r8, [sl, #1]
	strb r7, [sl, #2]
	strb r6, [sl, #3]
	strb ip, [lr]
	strb r3, [lr, #1]
	bl SendWithRetry
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	addne sp, sp, #0x10
	bxne lr
	ldr r0, [r5, #0x6b4]
	ldr r2, [sp, #0x50]
	mov r1, r4
	mov r3, #0
	bl SocketSend
	cmp r0, #0
	movlt r0, #3
	movge r0, #0
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end SBSendMessageToServer

	arm_func_start SBSendNatNegotiateCookieToServer
SBSendNatNegotiateCookieToServer: ; 0x02317D1C
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x10
	ldr r5, [sp, #0x44]
	mov r7, #0xfd
	mov r4, r5, lsr #0x18
	mov r8, r5, lsl #0x18
	mov r3, r5, lsr #8
	mov r6, r5, lsl #8
	and r5, r4, #0xff
	and r4, r3, #0xff00
	orr sb, r5, r4
	and r3, r6, #0xff0000
	mov r6, #0xfc
	mov r5, #0x1e
	mov r4, #0x66
	mov lr, #0x6a
	mov fp, #0xb2
	strb r4, [sp, #7]
	and r8, r8, #0xff000000
	orr r3, r3, sb
	orr r8, r8, r3
	add r3, sp, #0x44
	str r8, [sp, #0x44]
	strb r7, [sp, #4]
	ldrb sl, [r3]
	add ip, sp, #0xa
	ldrb sb, [r3, #1]
	ldrb r8, [r3, #2]
	ldrb r7, [r3, #3]
	add r3, sp, #4
	strb r6, [sp, #5]
	strb r5, [sp, #6]
	strb lr, [sp, #8]
	strb fp, [sp, #9]
	strb sl, [ip]
	strb sb, [ip, #1]
	strb r8, [ip, #2]
	strb r7, [ip, #3]
	mov r4, #0xa
	str r4, [sp]
	bl SBSendMessageToServer
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end SBSendNatNegotiateCookieToServer

	arm_func_start ProcessLanData
ProcessLanData: ; 0x02317DD4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x5f0
	mov r1, #8
	mov sl, r0
	str r1, [sp, #8]
	ldr r0, [sl, #0x6b4]
	bl CanReceiveOnSocket
	cmp r0, #0
	beq _02317E9C
	ldr r6, _02317EF0 ; =0x000005DB
	add sb, sp, #0xc
	add r8, sp, #8
	add r7, sp, #0x14
	mov fp, #0
	mvn r4, #0
_02317E10:
	str sb, [sp]
	str r8, [sp, #4]
	ldr r0, [sl, #0x6b4]
	mov r1, r7
	mov r2, r6
	mov r3, fp
	bl recvfrom
	cmp r0, r4
	beq _02317E8C
	ldrh r2, [sp, #0xe]
	ldr r1, [sp, #0x10]
	mov r0, sl
	bl SBServerListFindServerByIP
	cmp r0, r4
	bne _02317E8C
	ldrh r2, [sp, #0xe]
	ldr r1, [sp, #0x10]
	mov r0, sl
	bl SBAllocServer
	mov r5, r0
	bl SBIsNullServer
	cmp r0, #0
	addne sp, sp, #0x5f0
	movne r0, #5
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r5
	mov r1, #0x11
	bl SBServerSetFlags
	mov r0, sl
	mov r1, r5
	bl SBServerListAppendServer
_02317E8C:
	ldr r0, [sl, #0x6b4]
	bl CanReceiveOnSocket
	cmp r0, #0
	bne _02317E10
_02317E9C:
	bl current_time
	ldr r1, [sl, #0x6b8]
	sub r0, r0, r1
	cmp r0, #0x7d0
	bls _02317EE4
	ldr r0, [sl, #0x6b4]
	bl closesocket
	mvn r0, #0
	str r0, [sl, #0x6b4]
	mov r0, #1
	str r0, [sl]
	ldr r0, _02317EF4 ; =ov00_023294FC
	ldr r3, [sl, #0x494]
	ldr r2, [r0]
	ldr r4, [sl, #0x488]
	mov r0, sl
	mov r1, #3
	blx r4
_02317EE4:
	mov r0, #0
	add sp, sp, #0x5f0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02317EF0: .word 0x000005DB
_02317EF4: .word ov00_023294FC
	arm_func_end ProcessLanData

	arm_func_start SBListThink
SBListThink: ; 0x02317EF8
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl SBFreeDeadList
	ldr r0, [r4]
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _02317F3C
_02317F14: ; jump table
	b _02317F30 ; case 0
	b _02317F3C ; case 1
	b _02317F24 ; case 2
	b _02317F24 ; case 3
_02317F24:
	mov r0, r4
	bl ProcessIncomingData
	ldmia sp!, {r4, pc}
_02317F30:
	mov r0, r4
	bl ProcessLanData
	ldmia sp!, {r4, pc}
_02317F3C:
	mov r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end SBListThink
	; 0x02317F44
