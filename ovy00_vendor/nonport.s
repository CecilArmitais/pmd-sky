	.include "asm/macros.inc"
	.include "include/nonport.inc"

	.text

	arm_func_start CheckRcode
CheckRcode: ; 0x022F4F88
	cmp r0, #0
	ldrlt r2, _022F4F9C ; =ov00_02328788
	strlt r0, [r2, #4]
	movlt r0, r1
	bx lr
	.align 2, 0
_022F4F9C: .word ov00_02328788
	arm_func_end CheckRcode

	arm_func_start socket
socket: ; 0x022F4FA0
	stmdb sp!, {r3, lr}
	bl SOC_Socket
	mvn r1, #0
	bl CheckRcode
	ldmia sp!, {r3, pc}
	arm_func_end socket

	arm_func_start closesocket
closesocket: ; 0x022F4FB4
	stmdb sp!, {r3, lr}
	bl SOC_Close
	mvn r1, #0
	bl CheckRcode
	ldmia sp!, {r3, pc}
	arm_func_end closesocket

	arm_func_start shutdown
shutdown: ; 0x022F4FC8
	stmdb sp!, {r3, lr}
	bl SOC_Shutdown
	mvn r1, #0
	bl CheckRcode
	ldmia sp!, {r3, pc}
	arm_func_end shutdown

	arm_func_start bind
bind: ; 0x022F4FDC
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldrh r3, [r1, #2]
	cmp r3, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	add r4, sp, #0
	mov lr, #4
_022F5000:
	ldrb ip, [r1]
	ldrb r3, [r1, #1]
	add r1, r1, #2
	subs lr, lr, #1
	strb ip, [r4]
	strb r3, [r4, #1]
	add r4, r4, #2
	bne _022F5000
	add r1, sp, #0
	strb r2, [sp]
	bl SOC_Bind
	mvn r1, #0
	bl CheckRcode
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end bind

	arm_func_start connect
connect: ; 0x022F503C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	add r4, sp, #0
	mov lr, #4
_022F504C:
	ldrb ip, [r1]
	ldrb r3, [r1, #1]
	add r1, r1, #2
	subs lr, lr, #1
	strb ip, [r4]
	strb r3, [r4, #1]
	add r4, r4, #2
	bne _022F504C
	add r1, sp, #0
	strb r2, [sp]
	bl SOC_Connect
	mvn r1, #0
	bl CheckRcode
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end connect

	arm_func_start recv
recv: ; 0x022F5088
	stmdb sp!, {r3, lr}
	bl SOC_Recv
	mvn r1, #0
	bl CheckRcode
	ldmia sp!, {r3, pc}
	arm_func_end recv

	arm_func_start recvfrom
recvfrom: ; 0x022F509C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r4, [sp, #0x14]
	ldr r5, [sp, #0x10]
	ldr ip, [r4]
	strb ip, [r5]
	str r5, [sp]
	bl SOC_RecvFrom
	ldrb r2, [r5]
	mvn r1, #0
	str r2, [r4]
	bl CheckRcode
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end recvfrom

	arm_func_start send
send: ; 0x022F50CC
	stmdb sp!, {r3, lr}
	bl SOC_Send
	mvn r1, #0
	bl CheckRcode
	ldmia sp!, {r3, pc}
	arm_func_end send

	arm_func_start sendto
sendto: ; 0x022F50E0
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	ldr r5, [sp, #0x20]
	add r6, sp, #4
	mov r4, #4
_022F50F4:
	ldrb lr, [r5]
	ldrb ip, [r5, #1]
	add r5, r5, #2
	subs r4, r4, #1
	strb lr, [r6]
	strb ip, [r6, #1]
	add r6, r6, #2
	bne _022F50F4
	ldr lr, [sp, #0x24]
	add ip, sp, #4
	strb lr, [sp, #4]
	str ip, [sp]
	bl SOC_SendTo
	mvn r1, #0
	bl CheckRcode
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end sendto

	arm_func_start setsockopt
setsockopt: ; 0x022F5138
	ldr ip, _022F5148 ; =CheckRcode
	mov r0, #0
	sub r1, r0, #1
	bx ip
	.align 2, 0
_022F5148: .word CheckRcode
	arm_func_end setsockopt

	arm_func_start getsockname
getsockname: ; 0x022F514C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r2
	ldr r2, [r4]
	mov r5, r1
	strb r2, [r5]
	bl SOC_GetSockName
	ldrb r2, [r5]
	mvn r1, #0
	str r2, [r4]
	bl CheckRcode
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end getsockname

	arm_func_start inet_addr
inet_addr: ; 0x022F5178
	stmdb sp!, {r3, lr}
	add r1, sp, #0
	bl SOC_InetAtoN
	cmp r0, #0
	mvneq r0, #0
	ldrne r0, [sp]
	ldmia sp!, {r3, pc}
	arm_func_end inet_addr

	arm_func_start GOAGetLastError
GOAGetLastError: ; 0x022F5194
	ldr r0, _022F51A0 ; =ov00_02328788
	ldr r0, [r0, #4]
	bx lr
	.align 2, 0
_022F51A0: .word ov00_02328788
	arm_func_end GOAGetLastError

	arm_func_start GSISocketSelect
GSISocketSelect: ; 0x022F51A4
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	movs r6, r1
	mov r1, #0
	strh r1, [sp, #4]
	str r0, [sp]
	ldrnesh r0, [sp, #4]
	mov r5, r2
	mov r2, #0
	orrne r0, r0, #1
	strneh r0, [sp, #4]
	cmp r5, #0
	ldrnesh r0, [sp, #4]
	mov r4, r3
	mov r3, r2
	orrne r0, r0, #8
	strneh r0, [sp, #4]
	add r0, sp, #0
	mov r1, #1
	strh r2, [sp, #6]
	bl SOC_Poll
	cmp r0, #0
	addlt sp, sp, #8
	mvnlt r0, #0
	ldmltia sp!, {r4, r5, r6, pc}
	cmp r6, #0
	beq _022F5234
	cmp r0, #0
	ble _022F522C
	ldrsh r1, [sp, #6]
	tst r1, #0x41
	movne r1, #1
	strne r1, [r6]
	bne _022F5234
_022F522C:
	mov r1, #0
	str r1, [r6]
_022F5234:
	cmp r5, #0
	beq _022F5260
	cmp r0, #0
	ble _022F5258
	ldrsh r1, [sp, #6]
	tst r1, #8
	movne r1, #1
	strne r1, [r5]
	bne _022F5260
_022F5258:
	mov r1, #0
	str r1, [r5]
_022F5260:
	cmp r4, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, pc}
	cmp r0, #0
	ble _022F528C
	ldrsh r1, [sp, #6]
	tst r1, #0x20
	movne r1, #1
	addne sp, sp, #8
	strne r1, [r4]
	ldmneia sp!, {r4, r5, r6, pc}
_022F528C:
	mov r1, #0
	str r1, [r4]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GSISocketSelect

	arm_func_start SetSockBlocking
SetSockBlocking: ; 0x022F529C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r1, #3
	mov r2, #0
	mov r5, r0
	bl SOC_Fcntl
	cmp r4, #0
	bicne r2, r0, #4
	orreq r2, r0, #4
	mov r0, r5
	mov r1, #4
	bl SOC_Fcntl
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SetSockBlocking

	arm_func_start SetReceiveBufferSize
SetReceiveBufferSize: ; 0x022F52DC
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, lr}
	ldr r1, _022F5318 ; =0x0000FFFF
	mov ip, #4
	ldr r2, _022F531C ; =0x00001002
	add r3, sp, #0xc
	str ip, [sp]
	bl setsockopt
	mvn r1, #0
	cmp r0, r1
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, lr}
	add sp, sp, #0x10
	bx lr
	.align 2, 0
_022F5318: .word 0x0000FFFF
_022F531C: .word 0x00001002
	arm_func_end SetReceiveBufferSize

	arm_func_start CanReceiveOnSocket
CanReceiveOnSocket: ; 0x022F5320
	stmdb sp!, {r3, lr}
	mov r2, #0
	add r1, sp, #0
	mov r3, r2
	str r2, [sp]
	bl GSISocketSelect
	cmp r0, #1
	ldreq r0, [sp]
	movne r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end CanReceiveOnSocket

	arm_func_start CanSendOnSocket
CanSendOnSocket: ; 0x022F5348
	stmdb sp!, {r3, lr}
	mov r1, #0
	add r2, sp, #0
	mov r3, r1
	str r1, [sp]
	bl GSISocketSelect
	cmp r0, #1
	ldreq r0, [sp]
	movne r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end CanSendOnSocket

	arm_func_start getlocalhost
getlocalhost: ; 0x022F5370
	stmdb sp!, {r3, lr}
	ldr r2, _022F53E4 ; =ov00_0231A7B0
	ldr r0, _022F53E8 ; =ov00_02328788
	ldr r1, _022F53EC ; =ov00_02328788
	str r2, [r0, #0x18]
	str r1, [r0, #0x1c]
	mov r1, #2
	strh r1, [r0, #0x20]
	mov r2, #0
	ldr r1, _022F53F0 ; =ov00_023287C4
	strh r2, [r0, #0x22]
	str r1, [r0, #0x24]
	str r2, [r0, #0x28]
	bl SOCL_GetHostID
	ldr r1, _022F53F4 ; =ov00_023287B0
	bl SOC_U32to4U8
	ldr r1, _022F53E8 ; =ov00_02328788
	ldr r0, [r1, #0x28]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r2, _022F53F4 ; =ov00_023287B0
	mov r0, #4
	str r2, [r1, #0x3c]
	strh r0, [r1, #0x22]
	mov r2, #0
	ldr r0, _022F53F8 ; =ov00_023287A0
	str r2, [r1, #0x40]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F53E4: .word ov00_0231A7B0
_022F53E8: .word ov00_02328788
_022F53EC: .word ov00_02328788
_022F53F0: .word ov00_023287C4
_022F53F4: .word ov00_023287B0
_022F53F8: .word ov00_023287A0
	arm_func_end getlocalhost

	arm_func_start IsPrivateIP
IsPrivateIP: ; 0x022F53FC
	ldr r3, [r0]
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
	orr r1, r1, r0
	mov r0, r1, lsr #0x18
	and r2, r0, #0xff
	mov r0, r1, lsr #0x10
	and r0, r0, #0xff
	cmp r2, #0xa
	moveq r0, #1
	bxeq lr
	cmp r2, #0xac
	bne _022F5464
	cmp r0, #0x10
	blt _022F5464
	cmp r0, #0x1f
	movle r0, #1
	bxle lr
_022F5464:
	cmp r2, #0xc0
	cmpeq r0, #0xa8
	moveq r0, #1
	movne r0, #0
	bx lr
	arm_func_end IsPrivateIP

	arm_func_start time_gsi
time_gsi: ; 0x022F5478
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_GetTick
	mov r1, r1, lsl #6
	orr r1, r1, r0, lsr #26
	ldr r2, _022F54A8 ; =0x01FF6210
	mov r0, r0, lsl #6
	mov r3, #0
	bl _ll_udiv
	cmp r4, #0
	strne r0, [r4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F54A8: .word 0x01FF6210
	arm_func_end time_gsi

	arm_func_start gsiStartResolvingHostname
gsiStartResolvingHostname: ; 0x022F54AC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r1
	bl SOC_GetHostByName
	movs r4, r0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, #8
	bl gsimalloc
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r4, #0xc]
	ldr r1, [r1]
	ldr r1, [r1]
	str r1, [r0, #4]
	str r0, [r5]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gsiStartResolvingHostname

	arm_func_start gsiCancelResolvingHostname
gsiCancelResolvingHostname: ; 0x022F54F4
	ldr ip, _022F54FC ; =gsifree
	bx ip
	.align 2, 0
_022F54FC: .word gsifree
	arm_func_end gsiCancelResolvingHostname

	arm_func_start gsiGetResolvedIP
gsiGetResolvedIP: ; 0x022F5500
	stmdb sp!, {r4, lr}
	ldr r4, [r0, #4]
	bl gsifree
	mov r0, r4
	ldmia sp!, {r4, pc}
	arm_func_end gsiGetResolvedIP

	arm_func_start goastrdup
goastrdup: ; 0x022F5514
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	bl strlen
	add r0, r0, #1
	bl gsimalloc
	movs r4, r0
	beq _022F5540
	mov r1, r5
	bl strcpy
_022F5540:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end goastrdup

	arm_func_start _strlwr
_strlwr: ; 0x022F5548
	ldrsb r3, [r0]
	mov r2, r0
	cmp r3, #0
	beq _022F5580
	ldr r1, _022F5588 ; =_020AECB0
_022F555C:
	cmp r3, #0
	blt _022F5570
	cmp r3, #0x80
	bge _022F5570
	ldrb r3, [r1, r3]
_022F5570:
	strb r3, [r0]
	ldrsb r3, [r0, #1]!
	cmp r3, #0
	bne _022F555C
_022F5580:
	mov r0, r2
	bx lr
	.align 2, 0
_022F5588: .word _020AECB0
	arm_func_end _strlwr

	arm_func_start SocketStartUp_Ghi
SocketStartUp_Ghi: ; 0x022F558C
	bx lr
	arm_func_end SocketStartUp_Ghi

	arm_func_start SocketShutDown
SocketShutDown: ; 0x022F5590
	bx lr
	arm_func_end SocketShutDown

	arm_func_start current_time
current_time: ; 0x022F5594
	stmdb sp!, {r3, lr}
	bl OS_GetTick
	mov r1, r1, lsl #6
	orr r1, r1, r0, lsr #26
	ldr r2, _022F55B8 ; =0x000082EA
	mov r0, r0, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F55B8: .word 0x000082EA
	arm_func_end current_time

	arm_func_start current_time_hires_gsi
current_time_hires_gsi: ; 0x022F55BC
	stmdb sp!, {r3, lr}
	bl OS_GetTick
	mov r2, #0xfa00
	umull ip, r3, r0, r2
	mla r3, r1, r2, r3
	ldr r2, _022F55E8 ; =0x000082EA
	mov r0, ip
	mov r1, r3
	mov r3, #0
	bl _ll_udiv
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F55E8: .word 0x000082EA
	arm_func_end current_time_hires_gsi

	arm_func_start msleep
msleep: ; 0x022F55EC
	ldr ip, _022F55F4 ; =OS_Sleep
	bx ip
	.align 2, 0
_022F55F4: .word OS_Sleep
	arm_func_end msleep

	arm_func_start nextlongrand
nextlongrand: ; 0x022F55F8
	ldr r2, _022F5640 ; =0x000041A7
	mov r1, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mul r3, r0, r2
	mov r1, r1, lsr #0x10
	mul r2, r1, r2
	mov r0, r3, lsl #0x11
	add r0, r2, r0, lsr #1
	mvn r1, #0x80000000
	cmp r0, r1
	bichi r0, r0, #0x80000000
	addhi r0, r0, #1
	add r0, r0, r3, lsr #15
	mvn r1, #0x80000000
	cmp r0, r1
	bichi r0, r0, #0x80000000
	addhi r0, r0, #1
	bx lr
	.align 2, 0
_022F5640: .word 0x000041A7
	arm_func_end nextlongrand

	arm_func_start longrand
longrand: ; 0x022F5644
	stmdb sp!, {r3, lr}
	ldr r0, _022F5660 ; =ov00_0231A740
	ldr r0, [r0]
	bl nextlongrand
	ldr r1, _022F5660 ; =ov00_0231A740
	str r0, [r1]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5660: .word ov00_0231A740
	arm_func_end longrand

	arm_func_start Util_RandSeed
Util_RandSeed: ; 0x022F5664
	cmp r0, #0
	bicne r1, r0, #0x80000000
	ldr r0, _022F567C ; =ov00_0231A740
	moveq r1, #1
	str r1, [r0]
	bx lr
	.align 2, 0
_022F567C: .word ov00_0231A740
	arm_func_end Util_RandSeed

	arm_func_start Util_RandInt
Util_RandInt: ; 0x022F5680
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	subs r4, r1, r5
	ldmeqia sp!, {r3, r4, r5, pc}
	bl longrand
	mov r1, r4
	bl _u32_div_f
	add r0, r1, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Util_RandInt

	arm_func_start QuartToTrip
QuartToTrip: ; 0x022F56A4
	cmp r2, #2
	blt _022F56C0
	ldrsb r3, [r0, #1]
	ldrsb ip, [r0]
	mov r3, r3, asr #4
	orr r3, r3, ip, lsl #2
	strb r3, [r1]
_022F56C0:
	cmp r2, #3
	blt _022F56E0
	ldrsb ip, [r0, #1]
	ldrsb r3, [r0, #2]
	mov ip, ip, lsl #0x1c
	mov r3, r3, asr #2
	orr r3, r3, ip, lsr #24
	strb r3, [r1, #1]
_022F56E0:
	cmp r2, #4
	bxlt lr
	ldrsb r2, [r0, #2]
	ldrsb r0, [r0, #3]
	mov r2, r2, lsl #0x1e
	orr r0, r0, r2, lsr #24
	strb r0, [r1, #2]
	bx lr
	arm_func_end QuartToTrip

	arm_func_start TripToQuart
TripToQuart: ; 0x022F5700
	stmdb sp!, {r3, lr}
	cmp r2, #0
	mov ip, #0
	ble _022F5728
	add lr, sp, #0
_022F5714:
	ldrsb r3, [r0, ip]
	add ip, ip, #1
	cmp ip, r2
	strb r3, [lr], #1
	blt _022F5714
_022F5728:
	cmp ip, #3
	bge _022F574C
	add r0, sp, #0
	add r2, r0, ip
	mov r0, #0
_022F573C:
	add ip, ip, #1
	cmp ip, #3
	strb r0, [r2], #1
	blt _022F573C
_022F574C:
	ldrb r0, [sp]
	mov r0, r0, asr #2
	strb r0, [r1]
	ldrb r2, [sp]
	ldrb r0, [sp, #1]
	mov r2, r2, lsl #0x1e
	mov r0, r0, asr #4
	orr r0, r0, r2, lsr #26
	strb r0, [r1, #1]
	ldrb r2, [sp, #1]
	ldrb r0, [sp, #2]
	mov r2, r2, lsl #0x1c
	mov r0, r0, asr #6
	orr r0, r0, r2, lsr #26
	strb r0, [r1, #2]
	ldrb r0, [sp, #2]
	and r0, r0, #0x3f
	strb r0, [r1, #3]
	ldmia sp!, {r3, pc}
	arm_func_end TripToQuart

	arm_func_start B64Decode
B64Decode: ; 0x022F5798
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r4, [sp, #0x28]
	mov r7, #0
	mov sl, r0
	mov sb, r1
	mov r8, r2
	mov fp, r3
	mov r6, r7
	cmp r4, #1
	beq _022F57CC
	cmp r4, #2
	beq _022F57D4
	b _022F57DC
_022F57CC:
	ldr r5, _022F5980 ; =ov00_02318468
	b _022F57E0
_022F57D4:
	ldr r5, _022F5984 ; =ov00_0231846C
	b _022F57E0
_022F57DC:
	ldr r5, _022F5988 ; =ov00_02318470
_022F57E0:
	cmp r8, #0
	bgt _022F5800
	cmp fp, #0
	movne r0, #0
	strne r0, [fp]
	mov r0, #0
	strb r0, [sb]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F5800:
	add r4, sp, #0
	b _022F5914
_022F5808:
	cmp r0, #0x30
	blt _022F5830
	cmp r0, #0x39
	bgt _022F5830
	mov r2, r7, lsr #0x1f
	rsb r1, r2, r7, lsl #30
	add r1, r2, r1, ror #30
	add r0, r0, #4
	strb r0, [r4, r1]
	b _022F58F4
_022F5830:
	cmp r0, #0x61
	blt _022F5858
	cmp r0, #0x7a
	bgt _022F5858
	mov r2, r7, lsr #0x1f
	rsb r1, r2, r7, lsl #30
	add r1, r2, r1, ror #30
	sub r0, r0, #0x47
	strb r0, [r4, r1]
	b _022F58F4
_022F5858:
	cmp r0, #0x41
	blt _022F5880
	cmp r0, #0x5a
	bgt _022F5880
	mov r2, r7, lsr #0x1f
	rsb r1, r2, r7, lsl #30
	add r1, r2, r1, ror #30
	sub r0, r0, #0x41
	strb r0, [r4, r1]
	b _022F58F4
_022F5880:
	ldrsb r1, [r5]
	cmp r1, r0
	bne _022F58A4
	mov r1, r7, lsr #0x1f
	rsb r0, r1, r7, lsl #30
	add r1, r1, r0, ror #30
	mov r0, #0x3e
	strb r0, [r4, r1]
	b _022F58F4
_022F58A4:
	ldrsb r1, [r5, #1]
	cmp r1, r0
	bne _022F58C8
	mov r1, r7, lsr #0x1f
	rsb r0, r1, r7, lsl #30
	add r1, r1, r0, ror #30
	mov r0, #0x3f
	strb r0, [r4, r1]
	b _022F58F4
_022F58C8:
	ldrsb r1, [sl, r7]
	ldrsb r0, [r5, #2]
	cmp r0, r1
	cmpne r1, #0
	beq _022F592C
	cmp fp, #0
	movne r0, #0
	strne r0, [fp]
	mov r0, #0
	strb r0, [sb]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F58F4:
	cmp r1, #3
	bne _022F5910
	mov r0, r4
	mov r2, #4
	add r1, sb, r6
	bl QuartToTrip
	add r6, r6, #3
_022F5910:
	add r7, r7, #1
_022F5914:
	cmp r7, r8
	bge _022F592C
	ldrsb r0, [sl, r7]
	ldrsb r1, [r5, #2]
	cmp r1, r0
	bne _022F5808
_022F592C:
	cmp r7, #0
	beq _022F5974
	mov r1, r7, lsr #0x1f
	rsb r0, r1, r7, lsl #30
	adds r4, r1, r0, ror #30
	beq _022F5974
	ldrsb r1, [r5, #2]
	add r0, sp, #0
	add r0, r0, r4
	rsb r2, r4, #4
	bl memset
	add r0, sp, #0
	mov r2, r4
	add r1, sb, r6
	bl QuartToTrip
	cmp r4, #3
	addeq r6, r6, #2
	addne r6, r6, #1
_022F5974:
	cmp fp, #0
	strne r6, [fp]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F5980: .word ov00_02318468
_022F5984: .word ov00_0231846C
_022F5988: .word ov00_02318470
	arm_func_end B64Decode

	arm_func_start B64Encode
B64Encode: ; 0x022F598C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r7, r1
	mov r6, r2
	mov sl, r0
	mov r5, r7
	mov sb, r6
	cmp r3, #1
	beq _022F59B8
	cmp r3, #2
	beq _022F59C0
	b _022F59C8
_022F59B8:
	ldr r4, _022F5AB4 ; =ov00_02318468
	b _022F59CC
_022F59C0:
	ldr r4, _022F5AB8 ; =ov00_0231846C
	b _022F59CC
_022F59C8:
	ldr r4, _022F5ABC ; =ov00_02318470
_022F59CC:
	cmp r6, #0
	ble _022F5A04
	mov r8, #3
_022F59D8:
	cmp sb, #3
	movlt r2, sb
	movge r2, r8
	mov r0, sl
	mov r1, r7
	bl TripToQuart
	sub sb, sb, #3
	cmp sb, #0
	add r7, r7, #4
	add sl, sl, #3
	bgt _022F59D8
_022F5A04:
	ldr r1, _022F5AC0 ; =0x55555556
	mov r2, #3
	smull r0, r3, r1, r6
	add r3, r3, r6, lsr #31
	smull r0, r1, r2, r3
	sub r3, r6, r0
	mov r1, r7
	cmp r3, #1
	subeq r1, r7, #2
	beq _022F5A34
	cmp r3, #2
	subeq r1, r7, #1
_022F5A34:
	mov r0, #0
	strb r0, [r7]
	cmp r7, r5
	ldmlsia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022F5A44:
	sub r7, r7, #1
	cmp r7, r1
	ldrhssb r0, [r4, #2]
	strhsb r0, [r7]
	bhs _022F5AA8
	ldrsb r0, [r7]
	cmp r0, #0x19
	addle r0, r0, #0x41
	strleb r0, [r7]
	ble _022F5AA8
	cmp r0, #0x33
	addle r0, r0, #0x47
	strleb r0, [r7]
	ble _022F5AA8
	cmp r0, #0x3d
	suble r0, r0, #4
	strleb r0, [r7]
	ble _022F5AA8
	cmp r0, #0x3e
	ldreqsb r0, [r4]
	streqb r0, [r7]
	beq _022F5AA8
	cmp r0, #0x3f
	ldreqsb r0, [r4, #1]
	streqb r0, [r7]
_022F5AA8:
	cmp r7, r5
	bhi _022F5A44
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F5AB4: .word ov00_02318468
_022F5AB8: .word ov00_0231846C
_022F5ABC: .word ov00_02318470
_022F5AC0: .word 0x55555556
	arm_func_end B64Encode

	arm_func_start gsDebugAssert
gsDebugAssert: ; 0x022F5AC4
	bx lr
	arm_func_end gsDebugAssert


	arm_func_start gsiMemoryCallbacksSet
gsiMemoryCallbacksSet: ; 0x022F5AC8
	ldr ip, _022F5AE0 ; =ov00_02328788
	str r0, [ip, #8]
	str r1, [ip, #0xc]
	str r2, [ip, #0x10]
	str r3, [ip, #0x14]
	bx lr
	.align 2, 0
_022F5AE0: .word ov00_02328788
	arm_func_end gsiMemoryCallbacksSet

	arm_func_start gsimalloc
gsimalloc: ; 0x022F5AE4
	stmdb sp!, {r3, lr}
	ldr r1, _022F5AF8 ; =ov00_02328788
	ldr r1, [r1, #8]
	blx r1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5AF8: .word ov00_02328788
	arm_func_end gsimalloc

	arm_func_start gsirealloc
gsirealloc: ; 0x022F5AFC
	stmdb sp!, {r3, lr}
	ldr r2, _022F5B10 ; =ov00_02328788
	ldr r2, [r2, #0x10]
	blx r2
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5B10: .word ov00_02328788
	arm_func_end gsirealloc

	arm_func_start gsifree
gsifree: ; 0x022F5B14
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r1, _022F5B30 ; =ov00_02328788
	ldr r1, [r1, #0xc]
	blx r1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5B30: .word ov00_02328788
	arm_func_end gsifree

