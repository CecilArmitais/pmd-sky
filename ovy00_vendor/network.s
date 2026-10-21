	.include "asm/macros.inc"
	.include "include/network.inc"

	.text

	arm_func_start reset_network_vars
reset_network_vars: ; 0x022C8134
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _022C8228 ; =ov00_02325078
	ldr r2, _022C8228 ; =ov00_02325078
	ldr r1, [r1, #0x50]
	str r0, [r2, #0xc]
	cmp r1, #0
	mov r1, #0
	str r1, [r2, #0x50]
	str r1, [r2, #0x1c]
	str r1, [r2, #0x2c]
	str r1, [r2, #0x60]
	movne r3, #1
	str r1, [r2, #0x64]
	moveq r3, #0
	str r1, [r2, #0x20]
	cmp r3, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, _022C822C ; =ov00_023250F8
	mov r2, #0x60
	bl MI_CpuFill8
	ldr r0, _022C8230 ; =OSi_ThreadInfo
	ldr r6, [r0, #8]
	cmp r6, #0
	beq _022C81E4
	mov r5, #0
	mov r4, r5
_022C819C:
	ldr r1, [r6, #0xa4]
	cmp r1, #0
	ldrne r0, [r1]
	cmpne r0, #0
	beq _022C81D8
	ldrb r0, [r1, #8]
	cmp r0, #0xa
	cmpne r0, #0xb
	strneb r5, [r1, #8]
	ldr r0, [r1, #4]
	cmp r0, #0
	beq _022C81D8
	str r4, [r1, #4]
	ldr r0, [r1]
	bl OS_WakeupThreadDirect
_022C81D8:
	ldr r6, [r6, #0x68]
	cmp r6, #0
	bne _022C819C
_022C81E4:
	mov r6, #0
	ldr r7, _022C8234 ; =ov00_023253A0
	ldr r4, _022C8228 ; =ov00_02325078
	mov r5, r6
_022C81F4:
	ldrh r0, [r7, #4]
	cmp r0, #0
	beq _022C8210
	ldr r0, [r7, #0x34]
	ldr r1, [r4, #0x40]
	blx r1
	strh r5, [r7, #4]
_022C8210:
	add r6, r6, #1
	cmp r6, #8
	add r7, r7, #0x38
	blt _022C81F4
	bl CPSi_SslCleanup
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C8228: .word ov00_02325078
_022C822C: .word ov00_023250F8
_022C8230: .word OSi_ThreadInfo
_022C8234: .word ov00_023253A0
	arm_func_end reset_network_vars

	arm_func_start yield_thread
yield_thread: ; 0x022C8238
	stmdb sp!, {r3, lr}
	ldr r0, _022C825C ; =ov00_02325078
	ldr r0, [r0, #0x24]
	cmp r0, #0
	bne _022C8254
	bl OS_YieldThread
	ldmia sp!, {r3, pc}
_022C8254:
	bl OS_Sleep
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C825C: .word ov00_02325078
	arm_func_end yield_thread

	arm_func_start Empty_Func_Cps
Empty_Func_Cps: ; 0x022C8260
	bx lr
	arm_func_end Empty_Func_Cps

	arm_func_start default_link_is_on
default_link_is_on: ; 0x022C8264
	mov r0, #1
	bx lr
	arm_func_end default_link_is_on

	arm_func_start CPS_Startup
CPS_Startup: ; 0x022C826C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r4, r0
	ldr r0, _022C8464 ; =_02000BDC
	bl OSi_ReferSymbol
	ldr r3, [r4, #0x18]
	ldr r5, [r4, #0x14]
	cmp r3, #0
	cmpeq r5, #0
	mov r1, #0
	beq _022C82C4
	ldr r0, _022C8468 ; =ov00_02325078
	ldr r2, _022C846C ; =0x6C078965
	str r5, [r0, #0x68]
	str r3, [r0, #0x6c]
	ldr r3, _022C8470 ; =0x5D588B65
	str r2, [r0, #0x70]
	ldr r2, _022C8474 ; =0x00269EC3
	str r3, [r0, #0x74]
	str r2, [r0, #0x78]
	str r1, [r0, #0x7c]
	b _022C82F4
_022C82C4:
	bl OS_GetTick
	ldr r2, _022C8468 ; =ov00_02325078
	ldr r3, _022C846C ; =0x6C078965
	str r0, [r2, #0x68]
	str r1, [r2, #0x6c]
	ldr r1, _022C8470 ; =0x5D588B65
	str r3, [r2, #0x70]
	ldr r0, _022C8474 ; =0x00269EC3
	str r1, [r2, #0x74]
	str r0, [r2, #0x78]
	mov r0, #0
	str r0, [r2, #0x7c]
_022C82F4:
	ldr r1, [r4, #4]
	cmp r1, #0
	ldrne r0, [r4, #8]
	cmpne r0, #0
	beq _022C8318
	ldr r0, _022C8468 ; =ov00_02325078
	str r1, [r0, #0x14]
	ldr r1, [r4, #8]
	b _022C8324
_022C8318:
	ldr r1, _022C8478 ; =Empty_Func_Cps
	ldr r0, _022C8468 ; =ov00_02325078
	str r1, [r0, #0x14]
_022C8324:
	str r1, [r0, #0x40]
	ldr r1, [r4]
	ldr r0, _022C8468 ; =ov00_02325078
	ldr r2, _022C8468 ; =ov00_02325078
	str r1, [r0, #0x10]
	ldr r1, [r4, #0x24]
	cmp r1, #0
	ldreq r1, _022C847C ; =0x000005B4
	strh r1, [r0, #2]
	ldr r1, [r4, #0x28]
	ldr r0, _022C8468 ; =ov00_02325078
	str r1, [r0, #0x34]
	ldr r1, [r4, #0x2c]
	str r1, [r0, #0x24]
	ldr r1, [r4, #0xc]
	cmp r1, #0
	ldreq r1, _022C8478 ; =Empty_Func_Cps
	str r1, [r0, #0x18]
	ldr r1, [r4, #0x10]
	cmp r1, #0
	ldrne r0, _022C8468 ; =ov00_02325078
	ldreq r1, _022C8480 ; =default_link_is_on
	ldreq r0, _022C8468 ; =ov00_02325078
	str r1, [r0, #0x48]
	ldr r1, [r4, #0x1c]
	mov r0, #0
	str r1, [r2, #0x58]
	ldr r3, [r4, #0x20]
	ldr r1, _022C8484 ; =0x00000F88
	str r3, [r2, #0x5c]
	str r0, [r2, #0x30]
	str r0, [r2, #0x28]
	ldr ip, [r2, #0x70]
	ldr r4, [r2, #0x68]
	ldr r3, [r2, #0x6c]
	umull r5, lr, ip, r4
	mla lr, ip, r3, lr
	ldr r3, [r2, #0x74]
	ldr ip, [r2, #0x78]
	mla lr, r3, r4, lr
	ldr r3, [r2, #0x7c]
	adds ip, ip, r5
	adc r5, r3, lr
	umull r3, r4, r5, r1
	mla r4, r5, r0, r4
	mla r4, r0, r1, r4
	str ip, [r2, #0x68]
	ldr r0, _022C8488 ; =ov00_02325560
	str r5, [r2, #0x6c]
	add r1, r4, #0x400
	strh r1, [r2, #8]
	bl OS_GetMacAddress
	ldr r0, _022C8468 ; =ov00_02325078
	mov r2, #0
	strb r2, [r0, #1]
	mov r1, #0x800
	str r1, [sp]
	ldr r0, _022C848C ; =ov00_02318844
	ldr r1, _022C8490 ; =tcpip
	ldr r4, [r0]
	ldr r0, _022C8494 ; =ov00_023252E0
	ldr r3, _022C8498 ; =ov00_023268C0
	str r4, [sp, #4]
	bl OS_CreateThread
	mov r1, #0x800
	ldr r0, _022C848C ; =ov00_02318844
	str r1, [sp]
	ldr r1, [r0]
	ldr r0, _022C849C ; =ov00_02325220
	str r1, [sp, #4]
	ldr r1, _022C84A0 ; =scavenger
	ldr r3, _022C84A4 ; =ov00_023260C0
	mov r2, #0
	bl OS_CreateThread
	ldr r0, _022C8494 ; =ov00_023252E0
	bl OS_WakeupThreadDirect
	ldr r0, _022C849C ; =ov00_02325220
	bl OS_WakeupThreadDirect
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C8464: .word _02000BDC
_022C8468: .word ov00_02325078
_022C846C: .word 0x6C078965
_022C8470: .word 0x5D588B65
_022C8474: .word 0x00269EC3
_022C8478: .word Empty_Func_Cps
_022C847C: .word 0x000005B4
_022C8480: .word default_link_is_on
_022C8484: .word 0x00000F88
_022C8488: .word ov00_02325560
_022C848C: .word ov00_02318844
_022C8490: .word tcpip
_022C8494: .word ov00_023252E0
_022C8498: .word ov00_023268C0
_022C849C: .word ov00_02325220
_022C84A0: .word scavenger
_022C84A4: .word ov00_023260C0
	arm_func_end CPS_Startup

	arm_func_start CPS_CalmDown
CPS_CalmDown: ; 0x022C84A8
	stmdb sp!, {r3, r4, r5, lr}
	bl OS_DisableInterrupts
	mov r4, r0
	ldr r0, _022C84F0 ; =ov00_02325220
	bl OS_IsThreadTerminated
	movs r5, r0
	ldreq r1, _022C84F4 ; =ov00_02325078
	ldreq r0, [r1, #0x44]
	cmpeq r0, #0
	bne _022C84E0
	ldr r0, _022C84F0 ; =ov00_02325220
	mov r2, #1
	str r2, [r1, #0x44]
	bl OS_WakeupThreadDirect
_022C84E0:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C84F0: .word ov00_02325220
_022C84F4: .word ov00_02325078
	arm_func_end CPS_CalmDown

	arm_func_start CPS_SetScavengerCallback
CPS_SetScavengerCallback: ; 0x022C84F8
	ldr r1, _022C8504 ; =ov00_02325078
	str r0, [r1, #0x3c]
	bx lr
	.align 2, 0
_022C8504: .word ov00_02325078
	arm_func_end CPS_SetScavengerCallback

	arm_func_start CPS_Cleanup
CPS_Cleanup: ; 0x022C8508
	stmdb sp!, {r3, lr}
	bl CPS_CalmDown
	ldr r0, _022C8544 ; =ov00_02325220
	bl OS_JoinThread
	ldr r0, _022C8548 ; =ov00_023252E0
	bl OS_DestroyThread
	ldr r1, _022C854C ; =ov00_02325078
	mov r0, #0
	str r0, [r1, #0x54]
	bl reset_network_vars
	ldr r0, _022C854C ; =ov00_02325078
	mov r1, #0
	str r1, [r0, #0x58]
	str r1, [r0, #0x5c]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C8544: .word ov00_02325220
_022C8548: .word ov00_023252E0
_022C854C: .word ov00_02325078
	arm_func_end CPS_Cleanup

	arm_func_start CPS_SetThreadPriority
CPS_SetThreadPriority: ; 0x022C8550
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r2, _022C857C ; =ov00_02318844
	ldr r0, _022C8580 ; =ov00_023252E0
	mov r1, r4
	str r4, [r2]
	bl OS_SetThreadPriority
	ldr r0, _022C8584 ; =ov00_02325220
	mov r1, r4
	bl OS_SetThreadPriority
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C857C: .word ov00_02318844
_022C8580: .word ov00_023252E0
_022C8584: .word ov00_02325220
	arm_func_end CPS_SetThreadPriority

	arm_func_start calc_checksum_do
calc_checksum_do: ; 0x022C8588
	tst r0, #1
	beq _022C85C0
	cmp r1, #1
	bls _022C8610
_022C8598:
	ldrb ip, [r0]
	ldrb r3, [r0, #1]
	sub r1, r1, #2
	cmp r1, #1
	orr r3, r3, ip, lsl #8
	mov r3, r3, lsl #0x10
	add r2, r2, r3, lsr #16
	add r0, r0, #2
	bhi _022C8598
	b _022C8610
_022C85C0:
	mov r2, r2, lsl #0x10
	mov r3, r2, lsr #0x10
	mov r2, r3, lsl #8
	orr r2, r2, r3, asr #8
	mov r2, r2, lsl #0x10
	cmp r1, #1
	mov r2, r2, lsr #0x10
	bls _022C85F4
_022C85E0:
	ldrh r3, [r0], #2
	sub r1, r1, #2
	cmp r1, #1
	add r2, r2, r3
	bhi _022C85E0
_022C85F4:
	ldr r3, _022C8638 ; =0x00FF00FF
	mov ip, r3, lsl #8
	and r3, r3, r2, lsr #8
	and r2, ip, r2, lsl #8
	orr r3, r3, r2
	mov r2, r3, lsl #0x10
	orr r2, r2, r3, lsr #16
_022C8610:
	cmp r1, #0
	ldrneb r0, [r0]
	addne r2, r2, r0, lsl #8
	mov r0, r2, lsl #0x10
	mov r1, r2, lsr #0x10
	add r0, r1, r0, lsr #16
	add r0, r0, r0, lsr #16
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bx lr
	.align 2, 0
_022C8638: .word 0x00FF00FF
	arm_func_end calc_checksum_do

	arm_func_start invert_checksum
invert_checksum: ; 0x022C863C
	ldr r1, _022C8654 ; =0x0000FFFF
	eor r0, r0, r1
	mov r0, r0, lsl #0x10
	movs r0, r0, lsr #0x10
	moveq r0, r1
	bx lr
	.align 2, 0
_022C8654: .word 0x0000FFFF
	arm_func_end invert_checksum

	arm_func_start calc_checksum
calc_checksum: ; 0x022C8658
	stmdb sp!, {r3, lr}
	mov r2, #0
	bl calc_checksum_do
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl invert_checksum
	ldmia sp!, {r3, pc}
	arm_func_end calc_checksum

	arm_func_start check_tcpudpsum
check_tcpudpsum: ; 0x022C8674
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r2
	mov r2, r3
	mov r5, r1
	bl calc_checksum_do
	mov r2, r0
	add r0, r4, #0xc
	mov r1, #8
	bl calc_checksum_do
	add r1, r0, r5
	tst r1, #0x10000
	addne r0, r1, #1
	movne r0, r0, lsl #0x10
	movne r1, r0, lsr #0x10
	ldr r0, _022C86C0 ; =0x0000FFFF
	cmp r1, r0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C86C0: .word 0x0000FFFF
	arm_func_end check_tcpudpsum

	arm_func_start ip_islocal
ip_islocal: ; 0x022C86C4
	mov ip, #1
	sub r1, ip, #2
	cmp r0, r1
	subne r1, ip, #0x81000000
	cmpne r0, r1
	beq _022C86F8
	ldr r1, _022C8700 ; =ov00_02325078
	ldr r3, [r1, #0x1c]
	ldr r1, [r1, #0x50]
	and r2, r0, r3
	and r0, r1, r3
	cmp r2, r0
	movne ip, #0
_022C86F8:
	mov r0, ip
	bx lr
	.align 2, 0
_022C8700: .word ov00_02325078
	arm_func_end ip_islocal

	arm_func_start get_targetip
get_targetip: ; 0x022C8704
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl ip_islocal
	cmp r0, #0
	ldreq r0, _022C8724 ; =ov00_02325078
	ldreq r4, [r0, #0x2c]
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C8724: .word ov00_02325078
	arm_func_end get_targetip

	arm_func_start is_broadcast
is_broadcast: ; 0x022C8728
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, #0
	bl ip_islocal
	cmp r0, #0
	beq _022C8758
	ldr r0, _022C8760 ; =ov00_02325078
	ldr r0, [r0, #0x1c]
	mvn r1, r0
	and r0, r1, r5
	cmp r1, r0
	moveq r4, #1
_022C8758:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C8760: .word ov00_02325078
	arm_func_end is_broadcast

	arm_func_start is_multicast
is_multicast: ; 0x022C8764
	and r0, r0, #0xf0000000
	cmp r0, #0xe0000000
	moveq r0, #1
	movne r0, #0
	bx lr
	arm_func_end is_multicast

	arm_func_start ip_isme
ip_isme: ; 0x022C8778
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _022C87F0 ; =ov00_02325078
	mov r4, #1
	ldr r1, [r1, #0x50]
	mov r6, r0
	cmp r1, #0
	mov r0, r4
	cmpne r6, r1
	movne r0, #0
	mov r5, r4
	mov r2, r4
	cmp r0, #0
	bne _022C87B8
	ldr r0, _022C87F4 ; =0x7F000001
	cmp r6, r0
	movne r2, #0
_022C87B8:
	cmp r2, #0
	bne _022C87D0
	mov r0, r6
	bl is_broadcast
	cmp r0, #0
	moveq r5, #0
_022C87D0:
	cmp r5, #0
	bne _022C87E8
	mov r0, r6
	bl is_multicast
	cmp r0, #0
	moveq r4, #0
_022C87E8:
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022C87F0: .word ov00_02325078
_022C87F4: .word 0x7F000001
	arm_func_end ip_isme

	arm_func_start maccmp
maccmp: ; 0x022C87F8
	mov ip, #0
_022C87FC:
	ldrh r3, [r0], #2
	ldrh r2, [r1], #2
	cmp r3, r2
	movne r0, #1
	bxne lr
	add ip, ip, #1
	cmp ip, #3
	blt _022C87FC
	mov r0, #0
	bx lr
	arm_func_end maccmp

	arm_func_start send_packet
send_packet: ; 0x022C8824
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	ldr r0, _022C8878 ; =ov00_02318850
	add r1, r7, #6
	mov r2, #6
	mov r4, r3
	bl MI_CpuCopy8
	mov r0, r7
	mov r3, r5
	add r1, r7, #6
	sub r2, r6, #6
	str r4, [sp]
	bl WCM_SendDCFDataEx
	cmp r0, #0
	movlt r1, #1
	ldr r0, _022C887C ; =ov00_02325078
	movge r1, #0
	strb r1, [r0]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C8878: .word ov00_02318850
_022C887C: .word ov00_02325078
	arm_func_end send_packet

	arm_func_start put_in_buffer
put_in_buffer: ; 0x022C8880
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r4, _022C8A68 ; =ov00_02325078
	mov r7, r0
	ldr ip, [r4, #0x58]
	mov r6, r2
	cmp ip, #0
	ldrne r0, [r4, #0x5c]
	mov r5, r3
	cmpne r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, [sp, #0x1c]
	add r0, r5, r0
	cmp r0, #8
	ldmloia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r2, _022C8A6C ; =0x000005E4
	cmp r0, r2
	ldmhiia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r2, _022C8A70 ; =ov00_02318850
	ldrb r4, [r6]
	ldrb r3, [r2]
	cmp r4, r3
	ldreqb r4, [r6, #1]
	ldreqb r3, [r2, #1]
	cmpeq r4, r3
	ldreqb r3, [r6, #2]
	ldreqb r2, [r2, #2]
	cmpeq r3, r2
	ldreqb r2, [r6, #6]
	cmpeq r2, #8
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldrb r2, [r6, #7]
	cmp r2, #0
	cmpne r2, #6
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r2, _022C8A68 ; =ov00_02325078
	add r0, r0, #9
	bic r0, r0, #1
	ldr r8, [r2, #0x28]
	mov r0, r0, lsl #0x10
	ldr lr, [r2, #0x28]
	ldr r4, [r2, #0x30]
	mov r3, r0, lsr #0x10
	cmp lr, r4
	add r4, r8, r0, lsr #16
	bhs _022C8940
	ldr r0, [r2, #0x30]
	cmp r0, r4
	ldmlsia sp!, {r4, r5, r6, r7, r8, pc}
_022C8940:
	ldr r0, _022C8A68 ; =ov00_02325078
	ldr r2, [r0, #0x5c]
	cmp r4, r2
	bne _022C8964
	ldr r0, [r0, #0x30]
	mov r4, #0
	cmp r0, #0
	bne _022C8980
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022C8964:
	ldr r2, [r0, #0x5c]
	cmp r4, r2
	bls _022C8980
	ldr r0, [r0, #0x30]
	mov r4, r3
	cmp r0, r3
	ldmlsia sp!, {r4, r5, r6, r7, r8, pc}
_022C8980:
	ldr r0, _022C8A68 ; =ov00_02325078
	ldr lr, [r0, #0x28]
	ldr r2, [r0, #0x5c]
	add lr, lr, r3
	cmp lr, r2
	bls _022C89C0
	ldr lr, [r0, #0x5c]
	ldr r2, [r0, #0x28]
	sub r2, lr, r2
	cmp r2, #2
	ldrhs r0, [r0, #0x28]
	movhs r2, #0
	strhsh r2, [ip, r0]
	ldr r0, _022C8A68 ; =ov00_02325078
	mov r2, #0
	str r2, [r0, #0x28]
_022C89C0:
	ldr ip, _022C8A68 ; =ov00_02325078
	mov r0, r1
	ldr lr, [ip, #0x58]
	ldr r1, [ip, #0x28]
	mov r2, #6
	strh r3, [lr, r1]
	ldr r3, [ip, #0x58]
	ldr r1, [ip, #0x28]
	add r1, r3, r1
	add r1, r1, #2
	bl MI_CpuCopy8
	ldr r1, _022C8A68 ; =ov00_02325078
	mov r0, r7
	ldr r3, [r1, #0x58]
	ldr r1, [r1, #0x28]
	mov r2, #6
	add r1, r3, r1
	add r1, r1, #8
	bl MI_CpuCopy8
	ldr r1, _022C8A68 ; =ov00_02325078
	add r0, r6, #6
	ldr r3, [r1, #0x58]
	ldr r1, [r1, #0x28]
	sub r2, r5, #6
	add r1, r3, r1
	add r1, r1, #0xe
	bl MI_CpuCopy8
	ldr r0, [sp, #0x18]
	cmp r0, #0
	ldrne r2, [sp, #0x1c]
	cmpne r2, #0
	beq _022C8A5C
	ldr r1, _022C8A68 ; =ov00_02325078
	ldr r3, [r1, #0x58]
	ldr r1, [r1, #0x28]
	add r1, r3, r1
	add r1, r1, #8
	add r1, r1, r5
	bl MI_CpuCopy8
_022C8A5C:
	ldr r0, _022C8A68 ; =ov00_02325078
	str r4, [r0, #0x28]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022C8A68: .word ov00_02325078
_022C8A6C: .word 0x000005E4
_022C8A70: .word ov00_02318850
	arm_func_end put_in_buffer

	arm_func_start CPSi_RecvCallbackFunc
CPSi_RecvCallbackFunc: ; 0x022C8A74
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	mov ip, #0
	str ip, [sp]
	str ip, [sp, #4]
	bl put_in_buffer
	ldr r0, _022C8AC8 ; =ov00_02325078
	ldr r1, [r0, #0x54]
	cmp r1, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0, #0x54]
	bl OS_IsThreadTerminated
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, pc}
	ldr r0, _022C8AC8 ; =ov00_02325078
	ldr r0, [r0, #0x54]
	bl OS_WakeupThreadDirect
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C8AC8: .word ov00_02325078
	arm_func_end CPSi_RecvCallbackFunc

	arm_func_start receive_packet
receive_packet: ; 0x022C8ACC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r7, r0
	bl OS_DisableInterrupts
	ldr sb, _022C8B84 ; =ov00_02325078
	mov r6, r0
	ldr r1, [sb, #0x30]
	ldr r0, [sb, #0x28]
	cmp r1, r0
	bne _022C8B20
	mov r5, #0
	ldr r8, _022C8B88 ; =OSi_ThreadInfo
	mov r4, r5
_022C8AFC:
	ldr r1, [r8, #4]
	mov r0, r5
	str r1, [sb, #0x54]
	bl OS_SleepThread
	str r4, [sb, #0x54]
	ldr r1, [sb, #0x30]
	ldr r0, [sb, #0x28]
	cmp r1, r0
	beq _022C8AFC
_022C8B20:
	mov r0, r6
	bl OS_RestoreInterrupts
	ldr r0, _022C8B84 ; =ov00_02325078
	mov r3, #0
	ldr r5, [r0, #0x58]
	mov r1, r3
_022C8B38:
	ldr r4, [r0, #0x5c]
	ldr r2, [r0, #0x30]
	sub r2, r4, r2
	cmp r2, #2
	strlo r3, [r0, #0x30]
	ldr r2, [r0, #0x30]
	ldrh r2, [r5, r2]
	cmp r2, #0
	streq r1, [r0, #0x30]
	cmp r2, #0
	beq _022C8B38
	sub r1, r2, #2
	ldr r0, _022C8B84 ; =ov00_02325078
	str r1, [r7]
	ldr r1, [r0, #0x58]
	ldr r0, [r0, #0x30]
	add r0, r1, r0
	add r0, r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022C8B84: .word ov00_02325078
_022C8B88: .word OSi_ThreadInfo
	arm_func_end receive_packet

	arm_func_start throw_packet
throw_packet: ; 0x022C8B8C
	stmdb sp!, {r3, lr}
	bl OS_DisableInterrupts
	ldr r1, _022C8BCC ; =ov00_02325078
	ldr ip, [r1, #0x30]
	ldr r3, [r1, #0x58]
	ldr r2, [r1, #0x30]
	ldrh r2, [r3, r2]
	add r2, ip, r2
	str r2, [r1, #0x30]
	ldr r3, [r1, #0x30]
	ldr r2, [r1, #0x5c]
	cmp r3, r2
	movhs r2, #0
	strhs r2, [r1, #0x30]
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C8BCC: .word ov00_02325078
	arm_func_end throw_packet

	arm_func_start inq_arpcache
inq_arpcache: ; 0x022C8BD0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r1, _022C8C88 ; =0x7F000001
	mov r4, r0
	cmp r5, r1
	ldrne r0, _022C8C8C ; =ov00_02325078
	mov r7, #0
	ldrne r0, [r0, #0x50]
	cmpne r5, r0
	ldreq r7, _022C8C90 ; =ov00_02325560
	beq _022C8C78
	mov r0, r5
	bl is_broadcast
	cmp r0, #0
	bne _022C8C20
	mov r0, r5
	bl is_multicast
	cmp r0, #0
	beq _022C8C28
_022C8C20:
	ldr r7, _022C8C94 ; =ov00_02318848
	b _022C8C78
_022C8C28:
	ldr r1, _022C8C98 ; =ov00_023250F8
	mov r6, r7
_022C8C30:
	ldr r0, [r1]
	cmp r5, r0
	bne _022C8C68
	bl OS_GetTick
	mov r2, #0xc
	mul r3, r6, r2
	ldr r2, _022C8C98 ; =ov00_023250F8
	mov r5, r0, lsr #0x10
	add r0, r2, r3
	ldr r2, _022C8C9C ; =ov00_02325102
	orr r5, r5, r1, lsl #16
	strh r5, [r2, r3]
	add r7, r0, #4
	b _022C8C78
_022C8C68:
	add r6, r6, #1
	cmp r6, #8
	add r1, r1, #0xc
	blo _022C8C30
_022C8C78:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C8C88: .word 0x7F000001
_022C8C8C: .word ov00_02325078
_022C8C90: .word ov00_02325560
_022C8C94: .word ov00_02318848
_022C8C98: .word ov00_023250F8
_022C8C9C: .word ov00_02325102
	arm_func_end inq_arpcache

	arm_func_start send_arprequest
send_arprequest: ; 0x022C8CA0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x2c
	mov r4, r0
	add r0, sp, #0
	mov r1, #0
	mov r2, #0x2a
	bl MI_CpuFill8
	add r0, sp, #0
	mov r1, #0xff
	mov r2, #6
	bl MI_CpuFill8
	ldr r0, _022C8D8C ; =ov00_02325560
	add r1, sp, #6
	mov r2, #6
	bl MI_CpuCopy8
	mov r0, #1
	ldr r1, _022C8D90 ; =0x00000608
	strb r0, [sp, #0xf]
	strh r1, [sp, #0xc]
	strb r0, [sp, #0x15]
	mov r0, #8
	ldr r1, _022C8D94 ; =0x00000406
	strb r0, [sp, #0x10]
	strh r1, [sp, #0x12]
	ldr r0, _022C8D8C ; =ov00_02325560
	add r1, sp, #0x16
	mov r2, #6
	bl MI_CpuCopy8
	ldr r0, _022C8D98 ; =ov00_02325078
	mov r1, r4, lsr #0x10
	ldr r3, [r0, #0x50]
	mov r0, r1, lsl #0x10
	mov r2, r0, lsr #0x10
	mov r0, r4, lsl #0x10
	mov r1, r0, lsr #0x10
	mov r0, r3, lsr #0x10
	mov r0, r0, lsl #0x10
	mov r4, r0, lsr #0x10
	mov r0, r3, lsl #0x10
	mov r3, r0, lsr #0x10
	mov r0, r4, lsl #8
	orr r0, r0, r4, asr #8
	strh r0, [sp, #0x1c]
	mov r0, r3, lsl #8
	orr r0, r0, r3, asr #8
	strh r0, [sp, #0x1e]
	mov r0, r2, lsl #8
	orr r0, r0, r2, asr #8
	strh r0, [sp, #0x26]
	mov r0, r1, lsl #8
	orr r0, r0, r1, asr #8
	mov r2, #0
	strh r0, [sp, #0x28]
	add r0, sp, #0
	mov r1, #0x2a
	mov r3, r2
	bl send_packet
	add sp, sp, #0x2c
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022C8D8C: .word ov00_02325560
_022C8D90: .word 0x00000608
_022C8D94: .word 0x00000406
_022C8D98: .word ov00_02325078
	arm_func_end send_arprequest

	arm_func_start arprequest
arprequest: ; 0x022C8D9C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r7, #0
	ldr r4, _022C8E08 ; =ov00_02325078
	mov sb, r0
	mov r5, #0x64
	mov r6, r7
_022C8DB4:
	mov r0, sb
	bl send_arprequest
	mov r8, r6
_022C8DC0:
	ldr r0, [r4, #0x50]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	mov r0, r5
	bl OS_Sleep
	mov r0, sb
	bl inq_arpcache
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r8, r8, #1
	cmp r8, #0x14
	blo _022C8DC0
	add r7, r7, #1
	cmp r7, #8
	blo _022C8DB4
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022C8E08: .word ov00_02325078
	arm_func_end arprequest

	arm_func_start reg_arpcache
reg_arpcache: ; 0x022C8E0C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r3, _022C8F38 ; =0x7F000001
	mov r6, r1
	mov r7, r0
	cmp r6, r3
	ldrne r0, _022C8F3C ; =ov00_02325078
	mov r5, r2
	ldrne r0, [r0, #0x50]
	cmpne r6, r0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r6
	bl ip_islocal
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r6
	bl is_multicast
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	mov r0, r0, lsl #0x10
	ldr r2, _022C8F40 ; =ov00_023250F8
	mov r4, r0, lsr #0x10
	mov r1, #0
_022C8E70:
	ldr r0, [r2]
	cmp r6, r0
	bne _022C8EA8
	mov r0, #0xc
	mul r5, r1, r0
	ldr r0, _022C8F40 ; =ov00_023250F8
	ldr r3, _022C8F44 ; =ov00_02325102
	add r1, r0, r5
	mov r0, r7
	add r1, r1, #4
	mov r2, #6
	strh r4, [r3, r5]
	bl MI_CpuCopy8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022C8EA8:
	add r1, r1, #1
	cmp r1, #8
	add r2, r2, #0xc
	blo _022C8E70
	cmp r5, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r2, #0
	ldr r3, _022C8F40 ; =ov00_023250F8
	mov r1, r2
	mov r5, r2
_022C8ED0:
	ldr r0, [r3]
	cmp r0, #0
	moveq r1, r5
	beq _022C8F08
	ldrh r0, [r3, #0xa]
	add r3, r3, #0xc
	sub r0, r4, r0
	mov r0, r0, lsl #0x10
	cmp r2, r0, asr #16
	movlt r1, r5
	add r5, r5, #1
	movlt r2, r0, lsr #0x10
	cmp r5, #8
	blo _022C8ED0
_022C8F08:
	mov r0, #0xc
	mul r5, r1, r0
	ldr r3, _022C8F40 ; =ov00_023250F8
	mov r0, r7
	add r1, r3, r5
	add r1, r1, #4
	mov r2, #6
	str r6, [r3, r5]
	bl MI_CpuCopy8
	ldr r0, _022C8F44 ; =ov00_02325102
	strh r4, [r0, r5]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C8F38: .word 0x7F000001
_022C8F3C: .word ov00_02325078
_022C8F40: .word ov00_023250F8
_022C8F44: .word ov00_02325102
	arm_func_end reg_arpcache

	arm_func_start send_ether
send_ether: ; 0x022C8F48
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldrh r5, [sp, #0x1c]
	ldr r4, [sp, #0x18]
	mov r8, r0
	mov r0, r5, lsl #8
	orr ip, r0, r5, asr #8
	mov r0, r4
	mov r7, r1
	mov r6, r2
	mov r5, r3
	strh ip, [r8, #-2]
	bl is_multicast
	cmp r0, #0
	bne _022C8FBC
	mov r0, r4
	bl get_targetip
	movs r4, r0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	bl inq_arpcache
	cmp r0, #0
	bne _022C8FA4
	mov r0, r4
	bl arprequest
_022C8FA4:
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	sub r1, r8, #0xe
	mov r2, #6
	bl MI_CpuCopy8
	b _022C8FEC
_022C8FBC:
	mov r0, #1
	strb r0, [r8, #-0xe]
	mov r1, #0
	mov r0, r4, lsr #0x10
	strb r1, [r8, #-0xd]
	mov r1, #0x5e
	strb r1, [r8, #-0xc]
	and r0, r0, #0x7f
	strb r0, [r8, #-0xb]
	mov r0, r4, lsr #8
	strb r0, [r8, #-0xa]
	strb r4, [r8, #-9]
_022C8FEC:
	ldr r0, _022C9014 ; =ov00_02325560
	sub r1, r8, #8
	mov r2, #6
	bl MI_CpuCopy8
	mov r2, r6
	mov r3, r5
	sub r0, r8, #0xe
	add r1, r7, #0xe
	bl send_packet
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022C9014: .word ov00_02325560
	arm_func_end send_ether

	arm_func_start send_ip_frag
send_ip_frag: ; 0x022C9018
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	mov r7, r1
	mov r5, r3
	add r1, r7, #0x14
	add r1, r1, r5
	mov r1, r1, lsl #0x10
	ldr r3, [sp, #0x24]
	mov r4, r1, lsr #0x10
	mov r1, r3, lsl #0x10
	mov r3, r4, lsl #8
	orr r3, r3, r4, asr #8
	mov r8, r0
	mov r1, r1, lsr #0x10
	mov r0, r1, lsl #8
	strh r3, [r8, #-0x12]
	orr r0, r0, r1, asr #8
	strh r0, [r8, #-0xe]
	mov r3, #0
	sub r0, r8, #0x14
	mov r1, #0x14
	mov r6, r2
	strh r3, [r8, #-0xa]
	ldr r4, [sp, #0x20]
	bl calc_checksum
	mov r2, r0, lsl #8
	ldr r1, _022C9130 ; =0x7F000001
	orr r0, r2, r0, asr #8
	strh r0, [r8, #-0xa]
	cmp r4, r1
	ldrne r0, _022C9134 ; =ov00_02325078
	ldrne r0, [r0, #0x50]
	cmpne r4, r0
	beq _022C90C0
	mov r2, r6
	mov r3, r5
	str r4, [sp]
	mov ip, #0x800
	sub r0, r8, #0x14
	add r1, r7, #0x14
	str ip, [sp, #4]
	bl send_ether
_022C90C0:
	ldr r0, _022C9130 ; =0x7F000001
	cmp r4, r0
	ldrne r0, _022C9134 ; =ov00_02325078
	ldrne r0, [r0, #0x50]
	cmpne r4, r0
	beq _022C90EC
	mov r0, r4
	bl is_multicast
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
_022C90EC:
	ldr r0, _022C9138 ; =ov00_02318850
	sub r1, r8, #0x1c
	mov r2, #8
	bl MI_CpuCopy8
	bl OS_DisableInterrupts
	mov r4, r0
	ldr r0, _022C913C ; =ov00_02325560
	str r6, [sp]
	mov r1, r0
	str r5, [sp, #4]
	sub r2, r8, #0x1c
	add r3, r7, #0x1c
	bl put_in_buffer
	mov r0, r4
	bl OS_RestoreInterrupts
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022C9130: .word 0x7F000001
_022C9134: .word ov00_02325078
_022C9138: .word ov00_02318850
_022C913C: .word ov00_02325560
	arm_func_end send_ip_frag

	arm_func_start send_ip
send_ip: ; 0x022C9140
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov sl, r0
	mov r0, #0x45
	strb r0, [sl, #-0x14]
	mov r4, #0
	ldr r7, _022C9330 ; =ov00_02325078
	strb r4, [sl, #-0x13]
	ldrh r0, [r7, #6]
	ldr r6, [sp, #0x30]
	ldrb r5, [sp, #0x34]
	add r0, r0, #1
	strh r0, [r7, #6]
	ldrh fp, [r7, #6]
	mov r0, r6, lsr #0x10
	mov r8, #0x80
	mov sb, fp, lsl #8
	orr sb, sb, fp, asr #8
	strh sb, [sl, #-0x10]
	strb r8, [sl, #-0xc]
	strb r5, [sl, #-0xb]
	ldr r8, [r7, #0x50]
	mov r5, r0, lsl #0x10
	mov r0, r8, lsr #0x10
	mov r0, r0, lsl #0x10
	mov r8, r0, lsr #0x10
	mov r0, r8, lsl #8
	orr r0, r0, r8, asr #8
	strh r0, [sl, #-8]
	ldr r0, [r7, #0x50]
	mov r8, r5, lsr #0x10
	mov r0, r0, lsl #0x10
	mov r7, r0, lsr #0x10
	mov r5, r7, lsl #8
	mov r0, r6, lsl #0x10
	orr sb, r5, r7, asr #8
	mov r7, r8, lsl #8
	mov r5, r0, lsr #0x10
	mov r0, r5, lsl #8
	strh sb, [sl, #-6]
	orr r7, r7, r8, asr #8
	ldr fp, _022C9334 ; =0x000005C8
	mov sb, r1
	strh r7, [sl, #-4]
	orr r0, r0, r5, asr #8
	mov r8, r2
	mov r7, r3
	strh r0, [sl, #-2]
	cmp sb, fp
	bls _022C92AC
	mov r5, sl
	bls _022C9250
_022C9210:
	mov r0, sl
	mov r1, #0
	mov r2, r5
	mov r3, fp
	str r6, [sp]
	orr ip, r4, #0x2000
	str ip, [sp, #4]
	bl send_ip_frag
	add r1, r4, #0xb9
	add r0, r5, #0x1c8
	sub sb, sb, fp
	mov r1, r1, lsl #0x10
	cmp sb, fp
	add r5, r0, #0x400
	mov r4, r1, lsr #0x10
	bhi _022C9210
_022C9250:
	cmp sb, #0
	beq _022C92AC
	cmp r7, #0
	mov r1, #0
	beq _022C9284
	mov r2, r5
	mov r0, sl
	mov r3, sb
	str r6, [sp]
	orr r5, r4, #0x2000
	str r5, [sp, #4]
	bl send_ip_frag
	b _022C929C
_022C9284:
	str r6, [sp]
	mov r0, sl
	mov r2, r5
	mov r3, sb
	str r4, [sp, #4]
	bl send_ip_frag
_022C929C:
	add r0, r4, sb, lsr #3
	mov r0, r0, lsl #0x10
	mov r4, r0, lsr #0x10
	mov sb, #0
_022C92AC:
	ldr fp, _022C9334 ; =0x000005C8
	add r0, sb, r7
	cmp r0, fp
	bls _022C9300
_022C92BC:
	sub r5, fp, sb
	mov r1, sb
	mov r0, sl
	mov r2, r8
	mov r3, r5
	str r6, [sp]
	orr sb, r4, #0x2000
	str sb, [sp, #4]
	bl send_ip_frag
	add r0, r4, #0xb9
	sub r7, r7, r5
	mov r0, r0, lsl #0x10
	mov sb, #0
	cmp r7, fp
	add r8, r8, r5
	mov r4, r0, lsr #0x10
	bhi _022C92BC
_022C9300:
	adds r0, sb, r7
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	str r6, [sp]
	mov r0, sl
	mov r1, sb
	mov r2, r8
	mov r3, r7
	str r4, [sp, #4]
	bl send_ip_frag
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022C9330: .word ov00_02325078
_022C9334: .word 0x000005C8
	arm_func_end send_ip

	arm_func_start send_ping
send_ping: ; 0x022C9338
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	mov r5, r2
	ldr r4, [r5, #0x4c]
	mov r6, r1
	mov r1, #8
	ldr r3, _022C93E0 ; =ov00_02325078
	ldr r2, _022C93E4 ; =OSi_ThreadInfo
	strh r1, [r4, #0x22]
	ldr r2, [r2, #4]
	ldrh lr, [r3, #4]
	mov r7, r0
	strh r2, [r4, #0x26]
	mov r2, #0
	strh r2, [r4, #0x24]
	strh lr, [r5, #0xa]
	add ip, lr, #1
	add r0, r4, #0x22
	strh ip, [r3, #4]
	strh lr, [r4, #0x28]
	bl calc_checksum_do
	mov r2, r0
	mov r0, r7
	mov r1, r6
	bl calc_checksum_do
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl invert_checksum
	mov r2, r7
	mov r3, r6
	mov r1, r0, lsl #8
	orr r0, r1, r0, asr #8
	strh r0, [r4, #0x24]
	ldr r1, [r5, #0x1c]
	add r0, r4, #0x22
	str r1, [sp]
	mov r1, #1
	str r1, [sp, #4]
	mov r1, #8
	bl send_ip
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C93E0: .word ov00_02325078
_022C93E4: .word OSi_ThreadInfo
	arm_func_end send_ping

	arm_func_start send_udp
send_udp: ; 0x022C93E8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r7, _022C9520 ; =ov00_02325078
	mov r5, r2
	ldr r2, [r7, #0x50]
	mov r6, r1
	mov r1, r2, lsr #0x10
	mov r1, r1, lsl #0x10
	mov r2, r1, lsr #0x10
	ldr r3, [r5, #0x4c]
	mov r1, r2, lsl #8
	add r4, r3, #0x22
	orr r1, r1, r2, asr #8
	strh r1, [r4, #-0xc]
	ldr r1, [r7, #0x50]
	add r2, r6, #8
	mov r1, r1, lsl #0x10
	mov r7, r1, lsr #0x10
	mov r1, r7, lsl #8
	orr r1, r1, r7, asr #8
	strh r1, [r4, #-0xa]
	ldr r1, [r5, #0x1c]
	mov r2, r2, lsl #0x10
	mov r1, r1, lsr #0x10
	mov r1, r1, lsl #0x10
	mov r7, r1, lsr #0x10
	mov r1, r7, lsl #8
	orr r1, r1, r7, asr #8
	strh r1, [r4, #-8]
	ldr r1, [r5, #0x1c]
	mov r2, r2, lsr #0x10
	mov r1, r1, lsl #0x10
	mov r7, r1, lsr #0x10
	mov r1, r7, lsl #8
	orr r7, r1, r7, asr #8
	mov r1, r2, lsl #8
	strh r7, [r4, #-6]
	mov r7, #0x1100
	strh r7, [r4, #-4]
	orr r1, r1, r2, asr #8
	strh r1, [r4, #4]
	ldrh r1, [r4, #4]
	mov r7, r0
	sub r0, r4, #0xc
	strh r1, [r4, #-2]
	ldrh lr, [r5, #0x18]
	mov r2, #0
	mov r1, #0x14
	mov ip, lr, lsl #8
	orr ip, ip, lr, asr #8
	strh ip, [r4, #2]
	ldrh lr, [r5, #0xa]
	mov ip, lr, lsl #8
	orr ip, ip, lr, asr #8
	strh ip, [r3, #0x22]
	strh r2, [r4, #6]
	bl calc_checksum_do
	mov r2, r0
	mov r0, r7
	mov r1, r6
	bl calc_checksum_do
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl invert_checksum
	mov r2, r7
	mov r3, r6
	mov r1, r0, lsl #8
	orr r0, r1, r0, asr #8
	strh r0, [r4, #6]
	ldr r1, [r5, #0x1c]
	mov r0, r4
	str r1, [sp]
	mov r1, #0x11
	str r1, [sp, #4]
	mov r1, #8
	bl send_ip
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C9520: .word ov00_02325078
	arm_func_end send_udp

	arm_func_start send_tcp
send_tcp: ; 0x022C9524
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #8
	mov r7, r2
	ldrb r2, [r7, #8]
	mov sb, r0
	mov r8, r1
	cmp r2, #0
	mov r6, r3
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, _022C9788 ; =OSi_ThreadInfo
	ldr r1, _022C978C ; =ov00_023252E0
	ldr r0, [r0, #4]
	cmp r0, r1
	ldreq r4, _022C9790 ; =ov00_0232558A
	ldrne r0, [r7, #0x4c]
	addne r4, r0, #0x22
	ldr r0, _022C9794 ; =ov00_02325078
	ands r2, r6, #2
	movne r5, #0x18
	moveq r5, #0x14
	add r1, r5, r8
	ldr sl, [r0, #0x50]
	mov r3, r1, lsl #0x10
	mov r1, sl, lsr #0x10
	mov r1, r1, lsl #0x10
	mov sl, r1, lsr #0x10
	mov r1, sl, lsl #8
	orr r1, r1, sl, asr #8
	strh r1, [r4, #-0xc]
	mov r1, r3, lsr #0x10
	ldr sl, [r0, #0x50]
	mov lr, r1, lsl #8
	mov r3, sl, lsl #0x10
	mov sl, r3, lsr #0x10
	mov r3, sl, lsl #8
	orr r3, r3, sl, asr #8
	strh r3, [r4, #-0xa]
	ldr r3, [r7, #0x1c]
	orr r1, lr, r1, asr #8
	mov r3, r3, lsr #0x10
	mov r3, r3, lsl #0x10
	mov sl, r3, lsr #0x10
	mov r3, sl, lsl #8
	orr r3, r3, sl, asr #8
	strh r3, [r4, #-8]
	ldr r3, [r7, #0x1c]
	mov ip, r5, lsr #2
	mov r3, r3, lsl #0x10
	mov sl, r3, lsr #0x10
	mov r3, sl, lsl #8
	orr r3, r3, sl, asr #8
	strh r3, [r4, #-6]
	mov r3, #0x600
	strh r3, [r4, #-4]
	strh r1, [r4, #-2]
	ldrh lr, [r7, #0xa]
	mov r3, ip, lsl #4
	cmp r2, #0
	mov r1, lr, lsl #8
	orr r1, r1, lr, asr #8
	strh r1, [r4]
	ldrh ip, [r7, #0x18]
	mov r1, ip, lsl #8
	orr r1, r1, ip, asr #8
	strh r1, [r4, #2]
	ldr r1, [r7, #0x28]
	mov r1, r1, lsr #0x10
	mov r1, r1, lsl #0x10
	mov ip, r1, lsr #0x10
	mov r1, ip, lsl #8
	orr r1, r1, ip, asr #8
	strh r1, [r4, #4]
	ldr r1, [r7, #0x28]
	mov r1, r1, lsl #0x10
	mov ip, r1, lsr #0x10
	mov r1, ip, lsl #8
	orr r1, r1, ip, asr #8
	strh r1, [r4, #6]
	ldr r1, [r7, #0x24]
	mov r1, r1, lsr #0x10
	mov r1, r1, lsl #0x10
	mov ip, r1, lsr #0x10
	mov r1, ip, lsl #8
	orr r1, r1, ip, asr #8
	strh r1, [r4, #8]
	ldr r1, [r7, #0x24]
	mov r1, r1, lsl #0x10
	mov ip, r1, lsr #0x10
	mov r1, ip, lsl #8
	orr r1, r1, ip, asr #8
	strh r1, [r4, #0xa]
	strb r3, [r4, #0xc]
	strb r6, [r4, #0xd]
	ldr r3, [r7, #0x3c]
	ldr r1, [r7, #0x44]
	sub r1, r3, r1
	mov r1, r1, lsl #0x10
	mov r3, r1, lsr #0x10
	mov r1, r3, lsl #8
	orr r1, r1, r3, asr #8
	strh r1, [r4, #0xe]
	mov r1, #0
	strh r1, [r4, #0x10]
	strh r1, [r4, #0x12]
	beq _022C9708
	ldrh r1, [r0, #2]
	add r1, r1, #0x2040000
	mov r1, r1, lsr #0x10
	mov r1, r1, lsl #0x10
	mov r2, r1, lsr #0x10
	mov r1, r2, lsl #8
	orr r1, r1, r2, asr #8
	strh r1, [r4, #0x14]
	ldrh r0, [r0, #2]
	add r0, r0, #0x2040000
	mov r0, r0, lsl #0x10
	mov r1, r0, lsr #0x10
	mov r0, r1, lsl #8
	orr r0, r0, r1, asr #8
	strh r0, [r4, #0x16]
_022C9708:
	sub r0, r4, #0xc
	add r1, r5, #0xc
	mov r2, #0
	bl calc_checksum_do
	mov r2, r0
	mov r0, sb
	mov r1, r8
	bl calc_checksum_do
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl invert_checksum
	mov r3, r0, lsl #8
	orr r0, r3, r0, asr #8
	strh r0, [r4, #0x10]
	mov r0, r4
	ldr r4, [r7, #0x1c]
	mov r3, #6
	str r4, [sp]
	str r3, [sp, #4]
	mov r1, r5
	mov r2, sb
	mov r3, r8
	bl send_ip
	ldr r0, [r7, #0x28]
	tst r6, #3
	add r0, r0, r8
	str r0, [r7, #0x28]
	ldrne r0, [r7, #0x28]
	addne r0, r0, #1
	strne r0, [r7, #0x28]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022C9788: .word OSi_ThreadInfo
_022C978C: .word ov00_023252E0
_022C9790: .word ov00_0232558A
_022C9794: .word ov00_02325078
	arm_func_end send_tcp

	arm_func_start reply_arp
reply_arp: ; 0x022C9798
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r3, #0x200
	add r0, r4, #8
	add r1, r4, #0x12
	mov r2, #0xa
	strh r3, [r4, #6]
	bl MI_CpuCopy8
	ldr r0, _022C9838 ; =ov00_02325560
	add r1, r4, #8
	mov r2, #6
	bl MI_CpuCopy8
	ldr r3, _022C983C ; =ov00_02325078
	add r0, r4, #0x12
	ldr r2, [r3, #0x50]
	sub r1, r4, #0xe
	mov r2, r2, lsr #0x10
	mov r2, r2, lsl #0x10
	mov ip, r2, lsr #0x10
	mov r2, ip, lsl #8
	orr r2, r2, ip, asr #8
	strh r2, [r4, #0xe]
	ldr r3, [r3, #0x50]
	mov r2, #6
	mov r3, r3, lsl #0x10
	mov ip, r3, lsr #0x10
	mov r3, ip, lsl #8
	orr r3, r3, ip, asr #8
	strh r3, [r4, #0x10]
	bl MI_CpuCopy8
	ldr r0, _022C9838 ; =ov00_02325560
	sub r1, r4, #8
	mov r2, #6
	bl MI_CpuCopy8
	sub r0, r4, #0xe
	mov r1, #0x2a
	mov r2, #0
	mov r3, r2
	bl send_packet
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C9838: .word ov00_02325560
_022C983C: .word ov00_02325078
	arm_func_end reply_arp

	arm_func_start dispatch_arp
dispatch_arp: ; 0x022C9840
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r0
	cmp r1, #0x1c
	ldmloia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _022C9978 ; =ov00_02325560
	add r0, r6, #8
	bl maccmp
	cmp r0, #0
	ldrne r0, _022C997C ; =ov00_02325078
	ldrne r0, [r0, #0x50]
	cmpne r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldrh r0, [r6]
	cmp r0, #0x100
	ldreqh r0, [r6, #2]
	cmpeq r0, #8
	ldreqh r1, [r6, #4]
	ldreq r0, _022C9980 ; =0x00000406
	cmpeq r1, r0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldrh r1, [r6, #6]
	mov r0, r1, lsl #8
	orr r0, r0, r1, asr #8
	mov r0, r0, lsl #0x10
	mov r4, r0, lsr #0x10
	cmp r4, #1
	cmpne r4, #2
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldrh r5, [r6, #0x10]
	ldrh r3, [r6, #0xe]
	ldrh lr, [r6, #0x1a]
	mov r0, r5, lsl #8
	mov r1, r3, lsl #8
	orr r3, r1, r3, asr #8
	orr r1, r0, r5, asr #8
	mov r0, r3, lsl #0x10
	mov r1, r1, lsl #0x10
	ldrh ip, [r6, #0x18]
	ldr r2, _022C997C ; =ov00_02325078
	mov r3, r0, lsr #0x10
	mov r1, r1, lsr #0x10
	ldr r0, [r2, #0x50]
	orr r1, r1, r3, lsl #16
	mov r3, ip, lsl #8
	cmp r1, r0
	moveq r5, #1
	mov r2, lr, lsl #8
	orr ip, r3, ip, asr #8
	orr r3, r2, lr, asr #8
	mov r2, ip, lsl #0x10
	mov r3, r3, lsl #0x10
	mov ip, r2, lsr #0x10
	mov r2, r3, lsr #0x10
	orr r2, r2, ip, lsl #16
	movne r5, #0
	cmp r0, r2
	moveq r7, #1
	movne r7, #0
	cmp r5, #0
	bne _022C993C
	mov r2, r7
	add r0, r6, #8
	bl reg_arpcache
_022C993C:
	cmp r4, #1
	bne _022C9958
	cmp r7, #0
	beq _022C9958
	mov r0, r6
	bl reply_arp
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022C9958:
	cmp r4, #2
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r7, #0
	cmpne r5, #0
	ldrne r0, _022C997C ; =ov00_02325078
	movne r1, #1
	strneb r1, [r0, #1]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C9978: .word ov00_02325560
_022C997C: .word ov00_02325078
_022C9980: .word 0x00000406
	arm_func_end dispatch_arp

	arm_func_start reply_icmp
reply_icmp: ; 0x022C9984
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	mov r6, r0
	ldrh r4, [r6, #0xe]
	ldrh r3, [r6, #0xc]
	mov r5, r1
	mov r0, r4, lsl #8
	mov r1, r3, lsl #8
	orr r3, r1, r3, asr #8
	orr r1, r0, r4, asr #8
	mov r0, r3, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r3, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	orr r0, r0, r3, lsl #16
	mov r4, r2
	bl get_targetip
	movs r7, r0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl inq_arpcache
	cmp r0, #0
	bne _022C99F0
	mov r0, r7
	bl send_arprequest
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022C99F0:
	mov r2, #0
	strb r2, [r5]
	mov r0, r5
	mov r1, r4
	strh r2, [r5, #2]
	bl calc_checksum
	mov r1, r0, lsl #8
	orr r0, r1, r0, asr #8
	strh r0, [r5, #2]
	ldrh ip, [r6, #0xe]
	ldrh r3, [r6, #0xc]
	mov r2, #0
	mov r0, ip, lsl #8
	mov r1, r3, lsl #8
	orr r3, r1, r3, asr #8
	orr r1, r0, ip, asr #8
	mov r0, r3, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r3, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	orr r6, r0, r3, lsl #16
	mov r0, r5
	mov r1, r4
	mov r3, r2
	str r6, [sp]
	mov r4, #1
	str r4, [sp, #4]
	bl send_ip
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end reply_icmp

	arm_func_start process_icmp_reply
process_icmp_reply: ; 0x022C9A68
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r7, r1
	mov r6, r2
	bl OS_DisableInterrupts
	ldr r1, _022C9B64 ; =OSi_ThreadInfo
	mov r5, r0
	ldr r1, [r1, #8]
	cmp r1, #0
	beq _022C9B58
_022C9A90:
	ldr r4, [r1, #0xa4]
	cmp r4, #0
	ldrne r3, [r4]
	cmpne r3, #0
	beq _022C9B4C
	ldrb r0, [r4, #8]
	cmp r0, #0xb
	ldreqh r2, [r7, #4]
	moveq r0, r3, lsl #0x10
	cmpeq r2, r0, lsr #16
	ldreqh r2, [r4, #0xa]
	ldreqh r0, [r7, #6]
	cmpeq r2, r0
	ldreq r0, [r4, #0x44]
	cmpeq r0, #0
	bne _022C9B4C
	ldrh lr, [r8, #0xe]
	ldrh ip, [r8, #0xc]
	ldr r0, [r4, #0x1c]
	mov r2, lr, lsl #8
	mov r3, ip, lsl #8
	orr ip, r3, ip, asr #8
	orr r3, r2, lr, asr #8
	mov r2, ip, lsl #0x10
	mov r3, r3, lsl #0x10
	mov ip, r2, lsr #0x10
	mov r2, r3, lsr #0x10
	orr r2, r2, ip, lsl #16
	cmp r0, r2
	bne _022C9B4C
	ldr r1, [r4, #0x3c]
	sub r0, r6, #8
	cmp r0, r1
	strhi r1, [r4, #0x44]
	strls r0, [r4, #0x44]
	ldr r1, [r4, #0x40]
	ldr r2, [r4, #0x44]
	add r0, r7, #8
	bl MI_CpuCopy8
	ldr r0, [r4, #4]
	cmp r0, #3
	bne _022C9B58
	mov r0, #0
	str r0, [r4, #4]
	ldr r0, [r4]
	bl OS_WakeupThreadDirect
	b _022C9B58
_022C9B4C:
	ldr r1, [r1, #0x68]
	cmp r1, #0
	bne _022C9A90
_022C9B58:
	mov r0, r5
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022C9B64: .word OSi_ThreadInfo
	arm_func_end process_icmp_reply

	arm_func_start valid_IP
valid_IP: ; 0x022C9B68
	cmp r0, #0
	mvnne r2, #0
	cmpne r0, r2
	cmpne r1, #0
	cmpne r1, r2
	movne r0, #1
	moveq r0, #0
	bx lr
	arm_func_end valid_IP

	arm_func_start dispatch_icmp
dispatch_icmp: ; 0x022C9B88
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r5, r1
	mov r4, r2
	mov r6, r0
	mov r0, r5
	mov r1, r4
	bl calc_checksum
	ldr r1, _022C9C54 ; =0x0000FFFF
	cmp r0, r1
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldrh r0, [r6, #0x12]
	ldrh r8, [r6, #0x10]
	ldrh r7, [r6, #0xe]
	ldrh lr, [r6, #0xc]
	mov r2, r8, lsl #8
	orr r2, r2, r8, asr #8
	mov ip, lr, lsl #8
	mov r2, r2, lsl #0x10
	mov r3, r7, lsl #8
	orr lr, ip, lr, asr #8
	mov r1, r0, lsl #8
	orr ip, r3, r7, asr #8
	orr r3, r1, r0, asr #8
	mov r0, lr, lsl #0x10
	mov r1, ip, lsl #0x10
	mov ip, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	mov r3, r3, lsl #0x10
	mov r2, r2, lsr #0x10
	mov r1, r3, lsr #0x10
	orr r0, r0, ip, lsl #16
	orr r1, r1, r2, lsl #16
	bl valid_IP
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldrb r0, [r5]
	cmp r0, #0
	beq _022C9C2C
	cmp r0, #8
	beq _022C9C40
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022C9C2C:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl process_icmp_reply
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022C9C40:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl reply_icmp
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022C9C54: .word 0x0000FFFF
	arm_func_end dispatch_icmp

	arm_func_start check_listener
check_listener: ; 0x022C9C58
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _022C9D28 ; =OSi_ThreadInfo
	ldr ip, [r2, #8]
	cmp ip, #0
	beq _022C9D20
_022C9C6C:
	ldr r3, [ip, #0xa4]
	cmp r3, #0
	ldrne r2, [r3]
	cmpne r2, #0
	beq _022C9D14
	ldrb r2, [r3, #8]
	cmp r2, #1
	bne _022C9D14
	ldrh r5, [r1, #2]
	ldrh r4, [r3, #0xa]
	mov r2, r5, lsl #8
	orr r2, r2, r5, asr #8
	mov r2, r2, lsl #0x10
	cmp r4, r2, lsr #16
	bne _022C9D14
	ldrh r5, [r3, #0x18]
	cmp r5, #0
	beq _022C9CCC
	ldrh r4, [r1]
	mov r2, r4, lsl #8
	orr r2, r2, r4, asr #8
	mov r2, r2, lsl #0x10
	cmp r5, r2, lsr #16
	bne _022C9D14
_022C9CCC:
	ldr r2, [r3, #0x1c]
	cmp r2, #0
	beq _022C9D0C
	ldrh r6, [r0, #0xe]
	ldrh r5, [r0, #0xc]
	mov r4, r6, lsl #8
	mov lr, r5, lsl #8
	orr lr, lr, r5, asr #8
	orr r4, r4, r6, asr #8
	mov lr, lr, lsl #0x10
	mov r4, r4, lsl #0x10
	mov lr, lr, lsr #0x10
	mov r4, r4, lsr #0x10
	orr r4, r4, lr, lsl #16
	cmp r2, r4
	bne _022C9D14
_022C9D0C:
	mov r0, r3
	ldmia sp!, {r4, r5, r6, pc}
_022C9D14:
	ldr ip, [ip, #0x68]
	cmp ip, #0
	bne _022C9C6C
_022C9D20:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022C9D28: .word OSi_ThreadInfo
	arm_func_end check_listener

	arm_func_start check_socket
check_socket: ; 0x022C9D2C
	stmdb sp!, {r4, r5, r6, lr}
	ldrb r4, [r2, #8]
	mov r3, #0
	mov r5, r3
	cmp r4, #0xa
	cmpne r4, #0xb
	movne r5, #1
	mov ip, r3
	mov r6, r3
	cmp r5, #0
	beq _022C9D74
	ldrh lr, [r1, #2]
	ldrh r5, [r2, #0xa]
	mov r4, lr, lsl #8
	orr r4, r4, lr, asr #8
	mov lr, r4, lsl #0x10
	cmp r5, lr, lsr #16
	moveq r6, #1
_022C9D74:
	cmp r6, #0
	beq _022C9D98
	ldrh lr, [r1]
	ldrh r4, [r2, #0x18]
	mov r1, lr, lsl #8
	orr r1, r1, lr, asr #8
	mov r1, r1, lsl #0x10
	cmp r4, r1, lsr #16
	moveq ip, #1
_022C9D98:
	cmp ip, #0
	beq _022C9DD8
	ldrh lr, [r0, #0xc]
	ldrh r4, [r0, #0xe]
	ldr ip, [r2, #0x1c]
	mov r1, lr, lsl #8
	mov r0, r4, lsl #8
	orr r2, r1, lr, asr #8
	orr r1, r0, r4, asr #8
	mov r0, r2, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r2, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	orr r0, r0, r2, lsl #16
	cmp ip, r0
	moveq r3, #1
_022C9DD8:
	mov r0, r3
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end check_socket

	arm_func_start find_socket
find_socket: ; 0x022C9DE0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r2, _022C9E40 ; =OSi_ThreadInfo
	mov r7, r0
	ldr r5, [r2, #8]
	mov r6, r1
	cmp r5, #0
	beq _022C9E38
_022C9DFC:
	ldr r4, [r5, #0xa4]
	cmp r4, #0
	ldrne r0, [r4]
	cmpne r0, #0
	beq _022C9E2C
	mov r0, r7
	mov r1, r6
	mov r2, r4
	bl check_socket
	cmp r0, #0
	movne r0, r4
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
_022C9E2C:
	ldr r5, [r5, #0x68]
	cmp r5, #0
	bne _022C9DFC
_022C9E38:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C9E40: .word OSi_ThreadInfo
	arm_func_end find_socket

	arm_func_start parse_mss
parse_mss: ; 0x022C9E44
	mov r2, #0x218
	strh r2, [r1, #0x2e]
	ldrb r2, [r0, #0xc]
	add r3, r0, #0x14
	and r2, r2, #0xf0
	mov r0, r2, asr #1
	add r0, r2, r0, lsr #30
	mov r0, r0, asr #2
	subs r0, r0, #0x14
	sub ip, r0, #1
	bxeq lr
_022C9E70:
	ldrb r0, [r3], #1
	cmp r0, #0
	bxeq lr
	cmp r0, #1
	beq _022C9EB8
	cmp r0, #2
	bne _022C9EA8
	ldrb r2, [r3, #1]
	ldrb r0, [r3, #2]
	add r3, r3, #3
	sub ip, ip, #3
	orr r0, r0, r2, lsl #8
	strh r0, [r1, #0x2e]
	b _022C9EB8
_022C9EA8:
	ldrb r0, [r3]
	sub r0, r0, #1
	sub ip, ip, r0
	add r3, r3, r0
_022C9EB8:
	cmp ip, #0
	sub ip, ip, #1
	bne _022C9E70
	bx lr
	arm_func_end parse_mss

	arm_func_start no_need_inq
no_need_inq: ; 0x022C9EC8
	stmdb sp!, {r3, lr}
	bl get_targetip
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl inq_arpcache
	ldmia sp!, {r3, pc}
	arm_func_end no_need_inq

	arm_func_start tcp_send_handshake
tcp_send_handshake: ; 0x022C9EE4
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r6, r0
	ldr r0, [r6, #0x1c]
	mov r5, r1
	mov r4, r2
	bl no_need_inq
	cmp r0, #0
	bne _022C9F1C
	ldr r0, _022C9F50 ; =OSi_ThreadInfo
	ldr r1, _022C9F54 ; =ov00_023252E0
	ldr r0, [r0, #4]
	cmp r0, r1
	beq _022C9F3C
_022C9F1C:
	mov r0, #0
	mov r1, r0
	mov r2, r6
	mov r3, r5
	str r4, [sp]
	bl send_tcp
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
_022C9F3C:
	ldr r0, [r6, #0x1c]
	bl get_targetip
	bl send_arprequest
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022C9F50: .word OSi_ThreadInfo
_022C9F54: .word ov00_023252E0
	arm_func_end tcp_send_handshake

	arm_func_start tcp_send_ack
tcp_send_ack: ; 0x022C9F58
	ldr ip, _022C9F68 ; =tcp_send_handshake
	mov r2, r1
	mov r1, #0x10
	bx ip
	.align 2, 0
_022C9F68: .word tcp_send_handshake
	arm_func_end tcp_send_ack

	arm_func_start tcp_send_finack
tcp_send_finack: ; 0x022C9F6C
	ldr ip, _022C9F7C ; =tcp_send_handshake
	mov r2, r1
	mov r1, #0x11
	bx ip
	.align 2, 0
_022C9F7C: .word tcp_send_handshake
	arm_func_end tcp_send_finack

	arm_func_start tcp_send_rst
tcp_send_rst: ; 0x022C9F80
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r4, _022CA0B0 ; =ov00_023251BC
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r0, r4
	mov r1, #0
	mov r2, #0x64
	mov r5, r3
	bl MI_CpuFill8
	ldrh r3, [r7, #2]
	ldr r0, _022CA0B4 ; =ov00_02325178
	ldr r2, _022CA0B8 ; =ov00_02325078
	mov r1, r3, lsl #8
	orr r1, r1, r3, asr #8
	strh r1, [r0, #0x4e]
	ldrh r3, [r7]
	mov r1, r3, lsl #8
	orr r1, r1, r3, asr #8
	strh r1, [r0, #0x5c]
	ldrh ip, [r8, #0xe]
	ldrh r3, [r8, #0xc]
	mov r0, ip, lsl #8
	mov r1, r3, lsl #8
	orr r3, r1, r3, asr #8
	orr r1, r0, ip, asr #8
	mov r0, r3, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r3, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	orr r0, r0, r3, lsl #16
	str r0, [r2, #0x160]
	ldrb r0, [r7, #0xd]
	tst r0, #0x10
	beq _022CA050
	ldrh r6, [r7, #0xa]
	ldrh r3, [r7, #8]
	mov r0, r4
	mov r1, r6, lsl #8
	mov r2, r3, lsl #8
	orr r3, r2, r3, asr #8
	orr r2, r1, r6, asr #8
	mov r1, r3, lsl #0x10
	mov r2, r2, lsl #0x10
	mov r3, r1, lsr #0x10
	mov r1, r2, lsr #0x10
	orr r3, r1, r3, lsl #16
	mov r2, r5
	mov r1, #4
	str r3, [r4, #0x28]
	bl tcp_send_handshake
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022CA050:
	mov r0, #0
	str r0, [r4, #0x28]
	ldrh r3, [r7, #6]
	ldrh r2, [r7, #4]
	mov r0, r3, lsl #8
	mov r1, r2, lsl #8
	orr r2, r1, r2, asr #8
	orr r1, r0, r3, asr #8
	mov r0, r2, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r2, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	orr r0, r0, r2, lsl #16
	add r1, r6, r0
	str r1, [r4, #0x24]
	ldrb r0, [r7, #0xd]
	mov r2, r5
	tst r0, #3
	addne r0, r1, #1
	strne r0, [r4, #0x24]
	mov r0, r4
	mov r1, #0x14
	bl tcp_send_handshake
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022CA0B0: .word ov00_023251BC
_022CA0B4: .word ov00_02325178
_022CA0B8: .word ov00_02325078
	arm_func_end tcp_send_rst

	arm_func_start dt_syn_listen
dt_syn_listen: ; 0x022CA0BC
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r2
	mov r2, #3
	mov r6, r0
	mov r5, r1
	strb r2, [r4, #8]
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	str r0, [r4, #0x10]
	ldrh r2, [r6, #0x12]
	ldrh r3, [r6, #0x10]
	mov r0, r5
	mov r1, r2, lsl #8
	orr r2, r1, r2, asr #8
	mov r1, r3, lsl #8
	orr r1, r1, r3, asr #8
	mov r1, r1, lsl #0x10
	mov r2, r2, lsl #0x10
	mov r3, r1, lsr #0x10
	mov r1, r2, lsr #0x10
	orr r1, r1, r3, lsl #16
	str r1, [r4, #0x14]
	ldrh r3, [r5]
	mov r1, r4
	mov r2, r3, lsl #8
	orr r2, r2, r3, asr #8
	strh r2, [r4, #0x18]
	ldrh r3, [r6, #0xe]
	ldrh r6, [r6, #0xc]
	mov r2, r3, lsl #8
	orr r3, r2, r3, asr #8
	mov r2, r6, lsl #8
	orr r2, r2, r6, asr #8
	mov r2, r2, lsl #0x10
	mov r3, r3, lsl #0x10
	mov r6, r2, lsr #0x10
	mov r2, r3, lsr #0x10
	orr r2, r2, r6, lsl #16
	str r2, [r4, #0x1c]
	ldrh r6, [r5, #6]
	ldrh r5, [r5, #4]
	mov r2, r6, lsl #8
	mov r3, r5, lsl #8
	orr r5, r3, r5, asr #8
	orr r3, r2, r6, asr #8
	mov r2, r5, lsl #0x10
	mov r3, r3, lsl #0x10
	mov r5, r2, lsr #0x10
	mov r2, r3, lsr #0x10
	orr r2, r2, r5, lsl #16
	add r2, r2, #1
	str r2, [r4, #0x24]
	bl parse_mss
	mov r0, r4
	mov r1, #0x12
	mov r2, #0
	bl tcp_send_handshake
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end dt_syn_listen

	arm_func_start find_specific_socket
find_specific_socket: ; 0x022CA1A8
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl find_socket
	movs r2, r0
	beq _022CA228
	ldrb r0, [r2, #8]
	cmp r0, #1
	bne _022CA1E0
	mov r0, r6
	mov r1, r5
	bl dt_syn_listen
	b _022CA220
_022CA1E0:
	add r0, r0, #0xfd
	and r0, r0, #0xff
	cmp r0, #1
	bhi _022CA20C
	ldr r1, [r2, #0x28]
	mov r0, r6
	sub r3, r1, #1
	mov r1, r5
	str r3, [r2, #0x28]
	bl dt_syn_listen
	b _022CA220
_022CA20C:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	mov r3, #0
	bl tcp_send_rst
_022CA220:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022CA228:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end find_specific_socket

	arm_func_start dt_syn
dt_syn: ; 0x022CA230
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r4, r0
	ldrh r0, [r4, #0x12]
	ldrh r8, [r4, #0x10]
	ldrh r7, [r4, #0xe]
	ldrh r6, [r4, #0xc]
	mov ip, r8, lsl #8
	orr ip, ip, r8, asr #8
	mov r5, r6, lsl #8
	mov ip, ip, lsl #0x10
	mov lr, r7, lsl #8
	orr r6, r5, r6, asr #8
	mov r3, r0, lsl #8
	orr r5, lr, r7, asr #8
	orr lr, r3, r0, asr #8
	mov r0, r6, lsl #0x10
	mov r3, r5, lsl #0x10
	mov r5, r0, lsr #0x10
	mov r0, r3, lsr #0x10
	mov lr, lr, lsl #0x10
	orr r0, r0, r5, lsl #16
	mov ip, ip, lsr #0x10
	mov r3, lr, lsr #0x10
	mov r6, r1
	orr r1, r3, ip, lsl #16
	mov r5, r2
	bl valid_IP
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r4
	mov r1, r6
	mov r2, r5
	bl find_specific_socket
	cmp r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r4
	mov r1, r6
	bl check_listener
	movs r2, r0
	beq _022CA2E0
	mov r0, r4
	mov r1, r6
	bl dt_syn_listen
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022CA2E0:
	bl OS_YieldThread
	mov r0, r4
	mov r1, r6
	bl check_listener
	movs r2, r0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r4
	mov r1, r6
	bl dt_syn_listen
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end dt_syn

	arm_func_start dt_synack
dt_synack: ; 0x022CA308
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r5, r1
	mov r6, r2
	bl find_socket
	movs r4, r0
	beq _022CA330
	ldrb r0, [r4, #8]
	cmp r0, #2
	beq _022CA348
_022CA330:
	mov r0, r7
	mov r1, r5
	mov r2, r6
	mov r3, #0
	bl tcp_send_rst
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022CA348:
	bl OS_YieldThread
	ldrh ip, [r5, #6]
	ldrh r3, [r5, #4]
	mov r0, r5
	mov r1, ip, lsl #8
	mov r2, r3, lsl #8
	orr r3, r2, r3, asr #8
	orr r2, r1, ip, asr #8
	mov r1, r3, lsl #0x10
	mov r2, r2, lsl #0x10
	mov r3, r1, lsr #0x10
	mov r1, r2, lsr #0x10
	orr r1, r1, r3, lsl #16
	add r1, r1, #1
	str r1, [r4, #0x24]
	ldrh lr, [r5, #0xa]
	ldrh ip, [r5, #8]
	mov r1, r4
	mov r2, lr, lsl #8
	mov r3, ip, lsl #8
	orr ip, r3, ip, asr #8
	orr r3, r2, lr, asr #8
	mov r2, ip, lsl #0x10
	mov r3, r3, lsl #0x10
	mov ip, r2, lsr #0x10
	mov r2, r3, lsr #0x10
	orr r2, r2, ip, lsl #16
	str r2, [r4, #0x30]
	ldrh r3, [r5, #0xe]
	mov r2, r3, lsl #8
	orr r2, r2, r3, asr #8
	strh r2, [r4, #0x2c]
	bl parse_mss
	mov r0, r4
	mov r1, #0
	bl tcp_send_ack
	mov r0, #4
	strb r0, [r4, #8]
	ldr r0, [r4, #4]
	cmp r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, #0
	str r0, [r4, #4]
	ldr r0, [r4]
	bl OS_WakeupThreadDirect
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end dt_synack

	arm_func_start dt_ack
dt_ack: ; 0x022CA400
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r4, r0
	mov sb, r1
	mov r8, r2
	bl find_socket
	movs r5, r0
	bne _022CA434
	mov r0, r4
	mov r1, sb
	mov r2, r8
	mov r3, #0
	bl tcp_send_rst
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022CA434:
	ldrh r6, [sb, #0xa]
	ldrh r3, [sb, #8]
	ldr r2, [r5, #0x30]
	mov r0, r6, lsl #8
	mov r1, r3, lsl #8
	orr r3, r1, r3, asr #8
	orr r1, r0, r6, asr #8
	mov r0, r3, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r3, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	orr r1, r0, r3, lsl #16
	sub r0, r1, r2
	ldrb r6, [sb, #0xd]
	cmp r0, #0
	strgt r1, [r5, #0x30]
	ldrh r7, [sb, #6]
	ldrh r3, [sb, #4]
	ldrb r2, [r5, #8]
	mov r0, r7, lsl #8
	mov r1, r3, lsl #8
	orr r3, r1, r3, asr #8
	orr r1, r0, r7, asr #8
	mov r0, r3, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r3, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	cmp r2, #4
	orr r1, r0, r3, lsl #16
	bne _022CA4C8
	ldr r0, [r5, #0x24]
	cmp r0, r1
	beq _022CA4C8
	mov r0, r5
	mov r1, #0
	bl tcp_send_ack
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022CA4C8:
	ldrh r1, [sb, #0xe]
	mov r0, r1, lsl #8
	orr r0, r0, r1, asr #8
	strh r0, [r5, #0x2c]
	ldrb r0, [r5, #8]
	cmp r0, #9
	addls pc, pc, r0, lsl #2
	b _022CA6F4
_022CA4E8: ; jump table
	b _022CA510 ; case 0
	b _022CA6F4 ; case 1
	b _022CA510 ; case 2
	b _022CA528 ; case 3
	b _022CA554 ; case 4
	b _022CA6F4 ; case 5
	b _022CA6D0 ; case 6
	b _022CA65C ; case 7
	b _022CA65C ; case 8
	b _022CA6D0 ; case 9
_022CA510:
	mov r0, r4
	mov r1, sb
	mov r2, r8
	mov r3, #0
	bl tcp_send_rst
	b _022CA710
_022CA528:
	mov r0, #4
	strb r0, [r5, #8]
	ldr r0, [r5, #4]
	cmp r0, #1
	bne _022CA54C
	mov r0, #0
	str r0, [r5, #4]
	ldr r0, [r5]
	bl OS_WakeupThreadDirect
_022CA54C:
	cmp r8, #0
	beq _022CA710
_022CA554:
	ldr r0, [r5, #0x34]
	add r0, r0, #1
	str r0, [r5, #0x34]
	ldr r1, [r5, #0x3c]
	ldr r0, [r5, #0x44]
	sub r0, r1, r0
	cmp r8, r0
	movhi r7, #0
	movhi r8, r0
	movls r7, #1
	cmp r8, #0
	beq _022CA5F0
	bl OS_DisableInterrupts
	ldrb r1, [sb, #0xc]
	ldr ip, [r5, #0x40]
	ldr r3, [r5, #0x44]
	and r2, r1, #0xf0
	mov r1, r2, asr #1
	add r1, r2, r1, lsr #30
	mov r4, r0
	mov r2, r8
	add r0, sb, r1, asr #2
	add r1, ip, r3
	bl MI_CpuCopy8
	ldr r1, [r5, #0x44]
	mov r0, r4
	add r1, r1, r8
	str r1, [r5, #0x44]
	ldr r1, [r5, #0x24]
	add r1, r1, r8
	str r1, [r5, #0x24]
	bl OS_RestoreInterrupts
	ldr r0, [r5, #4]
	cmp r0, #2
	bne _022CA5F0
	mov r0, #0
	str r0, [r5, #4]
	ldr r0, [r5]
	bl OS_WakeupThreadDirect
_022CA5F0:
	cmp r7, #0
	beq _022CA644
	tst r6, #1
	beq _022CA644
	mov r0, #6
	strb r0, [r5, #8]
	ldr r1, [r5, #0x24]
	mov r0, r5
	add r2, r1, #1
	mov r1, #0
	str r2, [r5, #0x24]
	bl tcp_send_finack
	cmp r8, #0
	ldreq r0, [r5, #4]
	cmpeq r0, #2
	bne _022CA710
	mov r0, #0
	str r0, [r5, #4]
	ldr r0, [r5]
	bl OS_WakeupThreadDirect
	b _022CA710
_022CA644:
	cmp r8, #0
	beq _022CA710
	mov r0, r5
	mov r1, #0
	bl tcp_send_ack
	b _022CA710
_022CA65C:
	tst r6, #1
	beq _022CA6A4
	ldr r1, [r5, #0x24]
	add r0, r8, #1
	add r2, r1, r0
	mov r0, r5
	mov r1, #0
	str r2, [r5, #0x24]
	bl tcp_send_ack
	mov r1, #0
	strb r1, [r5, #8]
	ldr r0, [r5, #4]
	cmp r0, #2
	bne _022CA710
	str r1, [r5, #4]
	ldr r0, [r5]
	bl OS_WakeupThreadDirect
	b _022CA710
_022CA6A4:
	cmp r8, #0
	beq _022CA6C4
	ldr r1, [r5, #0x24]
	mov r0, r5
	add r2, r1, r8
	mov r1, #0
	str r2, [r5, #0x24]
	bl tcp_send_ack
_022CA6C4:
	mov r0, #8
	strb r0, [r5, #8]
	b _022CA710
_022CA6D0:
	mov r1, #0
	strb r1, [r5, #8]
	ldr r0, [r5, #4]
	cmp r0, #2
	bne _022CA710
	str r1, [r5, #4]
	ldr r0, [r5]
	bl OS_WakeupThreadDirect
	b _022CA710
_022CA6F4:
	tst r6, #1
	ldrne r0, [r5, #0x24]
	mov r1, #0
	addne r0, r0, #1
	strne r0, [r5, #0x24]
	mov r0, r5
	bl tcp_send_ack
_022CA710:
	bl OS_YieldThread
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end dt_ack

	arm_func_start dt_fin
dt_fin: ; 0x022CA718
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl find_socket
	movs r4, r0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldrb r1, [r4, #8]
	cmp r1, #4
	beq _022CA7AC
	cmp r1, #7
	beq _022CA754
	cmp r1, #8
	beq _022CA774
	b _022CA7CC
_022CA754:
	ldr r2, [r4, #0x24]
	mov r1, #0
	add r2, r2, #1
	str r2, [r4, #0x24]
	bl tcp_send_ack
	mov r0, #9
	strb r0, [r4, #8]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022CA774:
	ldr r2, [r4, #0x24]
	mov r1, #0
	add r2, r2, #1
	str r2, [r4, #0x24]
	bl tcp_send_ack
	mov r1, #0
	strb r1, [r4, #8]
	ldr r0, [r4, #4]
	cmp r0, #2
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	str r1, [r4, #4]
	ldr r0, [r4]
	bl OS_WakeupThreadDirect
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022CA7AC:
	ldr r2, [r4, #0x24]
	mov r1, #0
	add r2, r2, #1
	str r2, [r4, #0x24]
	bl tcp_send_finack
	mov r0, #6
	strb r0, [r4, #8]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022CA7CC:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	mov r3, #0
	bl tcp_send_rst
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end dt_fin

	arm_func_start dt_rst
dt_rst: ; 0x022CA7E4
	stmdb sp!, {r4, lr}
	bl find_socket
	movs r4, r0
	ldmeqia sp!, {r4, pc}
	bl OS_YieldThread
	mov r1, #0
	strb r1, [r4, #8]
	ldr r0, [r4, #4]
	sub r0, r0, #1
	cmp r0, #1
	ldmhiia sp!, {r4, pc}
	str r1, [r4, #4]
	ldr r0, [r4]
	bl OS_WakeupThreadDirect
	ldmia sp!, {r4, pc}
	arm_func_end dt_rst

	arm_func_start dispatch_tcp
dispatch_tcp: ; 0x022CA820
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	mov r0, r5
	mov r1, r4
	mov r2, r6
	mov r3, #6
	bl check_tcpudpsum
	cmp r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	ldrb r0, [r5, #0xc]
	ldrb r2, [r5, #0xd]
	and r1, r0, #0xf0
	mov r0, r1, asr #1
	add r0, r1, r0, lsr #30
	and r1, r2, #0x17
	cmp r1, #0x10
	sub r4, r4, r0, asr #2
	bgt _022CA898
	cmp r1, #0x10
	bge _022CA8F0
	cmp r1, #2
	bgt _022CA918
	cmp r1, #1
	blt _022CA918
	beq _022CA904
	cmp r1, #2
	beq _022CA8B8
	b _022CA918
_022CA898:
	cmp r1, #0x12
	bgt _022CA918
	cmp r1, #0x11
	blt _022CA918
	beq _022CA8F0
	cmp r1, #0x12
	beq _022CA8D4
	b _022CA918
_022CA8B8:
	tst r2, #0x28
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl dt_syn
	ldmia sp!, {r4, r5, r6, pc}
_022CA8D4:
	tst r2, #0x28
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl dt_synack
	ldmia sp!, {r4, r5, r6, pc}
_022CA8F0:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl dt_ack
	ldmia sp!, {r4, r5, r6, pc}
_022CA904:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl dt_fin
	ldmia sp!, {r4, r5, r6, pc}
_022CA918:
	tst r2, #4
	mov r0, r6
	mov r1, r5
	beq _022CA930
	bl dt_rst
	ldmia sp!, {r4, r5, r6, pc}
_022CA930:
	mov r2, r4
	mov r3, #0
	bl tcp_send_rst
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end dispatch_tcp

	arm_func_start dispatch_udp
dispatch_udp: ; 0x022CA940
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r7, r1
	ldrh r1, [r7, #6]
	mov r8, r0
	mov r6, r2
	cmp r1, #0
	beq _022CA978
	mov r0, r7
	mov r1, r6
	mov r2, r8
	mov r3, #0x11
	bl check_tcpudpsum
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022CA978:
	bl OS_DisableInterrupts
	ldr r1, _022CAB48 ; =OSi_ThreadInfo
	mov r5, r0
	ldr r1, [r1, #8]
	cmp r1, #0
	beq _022CAB3C
	mvn ip, #0
_022CA994:
	ldr r4, [r1, #0xa4]
	cmp r4, #0
	ldrne r0, [r4]
	cmpne r0, #0
	beq _022CAB30
	ldrb r0, [r4, #8]
	cmp r0, #0xa
	bne _022CAB30
	ldrh r3, [r7, #2]
	ldrh r2, [r4, #0xa]
	mov r0, r3, lsl #8
	orr r0, r0, r3, asr #8
	mov r0, r0, lsl #0x10
	cmp r2, r0, lsr #16
	bne _022CAB30
	ldrh r3, [r4, #0x18]
	cmp r3, #0
	beq _022CA9F4
	ldrh r2, [r7]
	mov r0, r2, lsl #8
	orr r0, r0, r2, asr #8
	mov r0, r0, lsl #0x10
	cmp r3, r0, lsr #16
	bne _022CAB30
_022CA9F4:
	ldr r0, [r4, #0x1c]
	cmp r0, #0
	cmpne r0, ip
	beq _022CAA38
	ldrh sb, [r8, #0xe]
	ldrh lr, [r8, #0xc]
	mov r2, sb, lsl #8
	mov r3, lr, lsl #8
	orr lr, r3, lr, asr #8
	orr r3, r2, sb, asr #8
	mov r2, lr, lsl #0x10
	mov r3, r3, lsl #0x10
	mov lr, r2, lsr #0x10
	mov r2, r3, lsr #0x10
	orr r2, r2, lr, lsl #16
	cmp r0, r2
	bne _022CAB30
_022CAA38:
	ldrh r3, [r8, #0x12]
	ldrh r2, [r8, #0x10]
	mov r0, r3, lsl #8
	mov r1, r2, lsl #8
	orr r2, r1, r2, asr #8
	orr r1, r0, r3, asr #8
	mov r0, r2, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r2, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	orr r0, r0, r2, lsl #16
	str r0, [r4, #0x14]
	ldr r0, [r4, #0x1c]
	cmp r0, #0
	bne _022CAAB4
	ldrh r3, [r8, #0xe]
	ldrh r2, [r8, #0xc]
	mov r0, r3, lsl #8
	mov r1, r2, lsl #8
	orr r2, r1, r2, asr #8
	orr r1, r0, r3, asr #8
	mov r0, r2, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r2, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	orr r0, r0, r2, lsl #16
	str r0, [r4, #0x1c]
	ldrh r1, [r7]
	mov r0, r1, lsl #8
	orr r0, r0, r1, asr #8
	strh r0, [r4, #0x18]
_022CAAB4:
	ldr r0, [r4, #0x44]
	cmp r0, #0
	bne _022CAB3C
	ldr r1, [r4, #0x3c]
	sub r0, r6, #8
	cmp r0, r1
	strhi r1, [r4, #0x44]
	strls r0, [r4, #0x44]
	ldr r1, [r4, #0x40]
	ldr r2, [r4, #0x44]
	add r0, r7, #8
	bl MI_CpuCopy8
	ldr r0, [r4, #4]
	cmp r0, #3
	bne _022CAB04
	mov r0, #0
	str r0, [r4, #4]
	ldr r0, [r4]
	bl OS_WakeupThreadDirect
	b _022CAB3C
_022CAB04:
	ldr r3, [r4, #0x38]
	cmp r3, #0
	beq _022CAB3C
	ldr r0, [r4, #0x40]
	ldr r1, [r4, #0x44]
	mov r2, r4
	blx r3
	cmp r0, #0
	movne r0, #0
	strne r0, [r4, #0x44]
	b _022CAB3C
_022CAB30:
	ldr r1, [r1, #0x68]
	cmp r1, #0
	bne _022CA994
_022CAB3C:
	mov r0, r5
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022CAB48: .word OSi_ThreadInfo
	arm_func_end dispatch_udp

	arm_func_start check_frag
check_frag: ; 0x022CAB4C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	mov r6, #0
	mov sl, r0
	str r6, [r1]
	ldrh r3, [sl, #6]
	str r1, [sp]
	ldr r2, _022CAE08 ; =0x00003FFF
	mov r1, r3, lsl #8
	orr r1, r1, r3, asr #8
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	str r1, [sp, #8]
	tst r1, r2
	addeq sp, sp, #0xc
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrh r3, [sl, #0xe]
	ldrh r2, [sl, #0xc]
	ldrb r4, [sl]
	mov r0, r3, lsl #8
	mov r1, r2, lsl #8
	orr r2, r1, r2, asr #8
	orr r1, r0, r3, asr #8
	mov r3, r4, lsl #0x1c
	mov r0, r2, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r2, r0, lsr #0x10
	mov r1, r1, lsr #0x10
	ldrh r4, [sl, #4]
	ldr r7, _022CAE0C ; =ov00_023253A0
	mov r0, r6
	mov r5, r3, lsr #0x1a
	orr sb, r1, r2, lsl #16
_022CABD0:
	ldrh r2, [r7, #4]
	cmp r2, #0
	beq _022CABF0
	ldr r1, [r7]
	cmp r1, sb
	ldreqh r1, [r7, #6]
	cmpeq r1, r4
	beq _022CAC0C
_022CABF0:
	add r0, r0, #1
	cmp r2, #0
	cmpeq r6, #0
	moveq r6, r7
	cmp r0, #8
	add r7, r7, #0x38
	blo _022CABD0
_022CAC0C:
	ldrh r2, [sl, #2]
	cmp r0, #8
	ldr r1, _022CAE10 ; =0x00001FFF
	mov r0, r2, lsl #8
	orr r0, r0, r2, asr #8
	mov r0, r0, lsl #0x10
	rsb r0, r5, r0, lsr #16
	str r0, [sp, #4]
	ldr r0, [sp, #8]
	and fp, r0, r1
	ldr r0, [sp, #4]
	add r8, r0, fp, lsl #3
	bne _022CACC8
	cmp r6, #0
	beq _022CAC50
	cmp r8, #0x1000
	bls _022CAC5C
_022CAC50:
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022CAC5C:
	ldr r1, _022CAE14 ; =ov00_02325078
	add r0, r5, #0xe
	ldr r1, [r1, #0x14]
	add r0, r0, #0x1000
	mov r7, r6
	blx r1
	cmp r0, #0
	str r0, [r6, #0x34]
	addeq sp, sp, #0xc
	mov r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	str sb, [r6]
	strh r4, [r6, #6]
	strh r0, [r6, #8]
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	str r0, [r6, #0x2c]
	ldr r1, [r6, #0x34]
	mov r0, sl
	add r1, r1, #0xe
	add r1, r1, r5
	str r1, [r6, #0x30]
	ldr r1, [r6, #0x34]
	mov r2, r5
	add r1, r1, #0xe
	bl MI_CpuCopy8
_022CACC8:
	ldrh r0, [r7, #4]
	cmp r0, #8
	beq _022CACDC
	cmp r8, #0x1000
	bls _022CAD00
_022CACDC:
	ldr r1, _022CAE14 ; =ov00_02325078
	mov r0, #0
	strh r0, [r7, #4]
	ldr r0, [r7, #0x34]
	ldr r1, [r1, #0x40]
	blx r1
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022CAD00:
	ldr r0, [sp, #4]
	ldr r2, [sp, #4]
	add r1, r0, #7
	ldr r0, [sp, #8]
	add r3, fp, r1, lsr #3
	tst r0, #0x2000
	streqh r8, [r7, #0xa]
	streqh r3, [r7, #8]
	ldrh r1, [r7, #4]
	add r0, sl, r5
	add r1, r7, r1, lsl #1
	strh fp, [r1, #0xc]
	ldrh r1, [r7, #4]
	add r1, r7, r1, lsl #1
	strh r3, [r1, #0x1c]
	ldrh r1, [r7, #4]
	add r1, r1, #1
	strh r1, [r7, #4]
	ldr r1, [r7, #0x30]
	add r1, r1, fp, lsl #3
	bl MI_CpuCopy8
	ldrh r4, [r7, #8]
	cmp r4, #0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrh r3, [r7, #4]
	mov r6, #0
	mov r5, r6
	cmp r3, #0
	bls _022CADB0
	mov r0, r6
_022CAD80:
	add r2, r7, r5, lsl #1
	ldrh r1, [r2, #0xc]
	cmp r1, r6
	bhi _022CADA4
	ldrh r1, [r2, #0x1c]
	cmp r6, r1
	movlo r6, r1
	movlo r5, r0
	blo _022CADA8
_022CADA4:
	add r5, r5, #1
_022CADA8:
	cmp r5, r3
	blo _022CAD80
_022CADB0:
	cmp r6, r4
	addlo sp, sp, #0xc
	movlo r0, #0
	ldmloia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r4, [r7, #0x34]
	ldrh r3, [r7, #0xa]
	ldrb r0, [r4, #0xe]
	mov r2, #0
	mov r1, #1
	mov r0, r0, lsl #0x1c
	add r0, r3, r0, lsr #26
	mov r0, r0, lsl #0x10
	mov r3, r0, lsr #0x10
	mov r0, r3, lsl #8
	orr r0, r0, r3, asr #8
	strh r0, [r4, #0x10]
	ldr r0, [sp]
	strh r2, [r7, #4]
	str r1, [r0]
	add r0, r4, #0xe
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022CAE08: .word 0x00003FFF
_022CAE0C: .word ov00_023253A0
_022CAE10: .word 0x00001FFF
_022CAE14: .word ov00_02325078
	arm_func_end check_frag

	arm_func_start dispatch_ip
dispatch_ip: ; 0x022CAE18
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	ldrh r7, [r4, #0xe]
	ldrh r6, [r4, #0xc]
	ldrh lr, [r4, #0x12]
	ldrh r5, [r4, #0x10]
	mov r2, r6, lsl #8
	mov r3, lr, lsl #8
	mov ip, r5, lsl #8
	mov r0, r7, lsl #8
	orr r5, ip, r5, asr #8
	orr lr, r3, lr, asr #8
	orr r3, r2, r6, asr #8
	orr ip, r0, r7, asr #8
	mov r0, r5, lsl #0x10
	mov r2, lr, lsl #0x10
	mov r3, r3, lsl #0x10
	mov ip, ip, lsl #0x10
	mov lr, r0, lsr #0x10
	mov r0, r2, lsr #0x10
	mov r3, r3, lsr #0x10
	mov r2, ip, lsr #0x10
	orr r0, r0, lr, lsl #16
	orr r2, r2, r3, lsl #16
	mov r5, r1
	cmp r0, r2
	beq _022CAF3C
	bl ip_isme
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldrh r1, [r4, #2]
	mov r0, r1, lsl #8
	orr r0, r0, r1, asr #8
	mov r0, r0, lsl #0x10
	cmp r5, r0, lsr #16
	ldmloia sp!, {r3, r4, r5, r6, r7, pc}
	ldrb r1, [r4]
	mov r0, r4
	mov r1, r1, lsl #0x1c
	mov r1, r1, lsr #0x1a
	bl calc_checksum
	ldr r1, _022CAFD4 ; =0x0000FFFF
	cmp r0, r1
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldrh ip, [r4, #0x12]
	ldrh r3, [r4, #0x10]
	ldr r2, _022CAFD8 ; =ov00_02325078
	mov r0, ip, lsl #8
	mov r1, r3, lsl #8
	orr r3, r1, r3, asr #8
	orr r1, r0, ip, asr #8
	mov r0, r3, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r3, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	ldr r1, [r2, #0x50]
	orr r0, r0, r3, lsl #16
	cmp r1, r0
	bne _022CAF3C
	ldrh ip, [r4, #0xe]
	ldrh r3, [r4, #0xc]
	sub r0, r4, #8
	mov r1, ip, lsl #8
	mov r2, r3, lsl #8
	orr r3, r2, r3, asr #8
	orr r2, r1, ip, asr #8
	mov r1, r3, lsl #0x10
	mov r2, r2, lsl #0x10
	mov r3, r1, lsr #0x10
	mov r1, r2, lsr #0x10
	orr r1, r1, r3, lsl #16
	mov r2, #1
	bl reg_arpcache
_022CAF3C:
	add r1, sp, #0
	mov r0, r4
	bl check_frag
	movs r4, r0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldrh r2, [r4, #2]
	ldrb r3, [r4]
	ldrb ip, [r4, #9]
	mov r1, r2, lsl #8
	orr r1, r1, r2, asr #8
	mov r1, r1, lsl #0x10
	mov r3, r3, lsl #0x1c
	mov r2, r1, lsr #0x10
	cmp ip, #0x11
	add r1, r4, r3, lsr #26
	sub r2, r2, r3, lsr #26
	bne _022CAF88
	bl dispatch_udp
	b _022CAFB4
_022CAF88:
	ldr r3, _022CAFD8 ; =ov00_02325078
	ldr r3, [r3, #0x50]
	cmp r3, #0
	beq _022CAFB4
	cmp ip, #1
	bne _022CAFA8
	bl dispatch_icmp
	b _022CAFB4
_022CAFA8:
	cmp ip, #6
	bne _022CAFB4
	bl dispatch_tcp
_022CAFB4:
	ldr r0, [sp]
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _022CAFD8 ; =ov00_02325078
	sub r0, r4, #0xe
	ldr r1, [r1, #0x40]
	blx r1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022CAFD4: .word 0x0000FFFF
_022CAFD8: .word ov00_02325078
	arm_func_end dispatch_ip

	arm_func_start tcpip
tcpip: ; 0x022CAFDC
	stmdb sp!, {r3, r4, r5, lr}
	ldr r5, _022CB048 ; =0x00000806
	add r4, sp, #0
_022CAFE8:
	mov r0, r4
	bl receive_packet
	ldr r3, [sp]
	cmp r3, #0x22
	bls _022CB040
	ldrh r2, [r0, #0xc]
	mov r1, r2, lsl #8
	orr r1, r1, r2, asr #8
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	cmp r1, #0x800
	beq _022CB024
	cmp r1, r5
	beq _022CB034
	b _022CB040
_022CB024:
	add r0, r0, #0xe
	sub r1, r3, #0xe
	bl dispatch_ip
	b _022CB040
_022CB034:
	add r0, r0, #0xe
	sub r1, r3, #0xe
	bl dispatch_arp
_022CB040:
	bl throw_packet
	b _022CAFE8
	.align 2, 0
_022CB048: .word 0x00000806
	arm_func_end tcpip

	arm_func_start CPS_SocGetEport
CPS_SocGetEport: ; 0x022CB04C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r0, _022CB0E8 ; =OSi_ThreadInfo
	ldr r2, _022CB0EC ; =ov00_02325078
	ldr r0, [r0, #8]
	ldr r1, _022CB0F0 ; =0x00001388
	mov r4, #0x400
	mov r3, #1
	mov r5, #0
_022CB06C:
	ldrh ip, [r2, #8]
	mov r6, r5
	add ip, ip, #1
	strh ip, [r2, #8]
	ldrh ip, [r2, #8]
	cmp ip, #0x400
	blo _022CB090
	cmp ip, r1
	blo _022CB094
_022CB090:
	strh r4, [r2, #8]
_022CB094:
	mov r7, r0
	cmp r0, #0
	beq _022CB0D4
	ldrh r8, [r2, #8]
_022CB0A4:
	ldr lr, [r7, #0xa4]
	cmp lr, #0
	ldrne ip, [lr]
	cmpne ip, #0
	beq _022CB0C8
	ldrh ip, [lr, #0xa]
	cmp ip, r8
	moveq r6, r3
	beq _022CB0D4
_022CB0C8:
	ldr r7, [r7, #0x68]
	cmp r7, #0
	bne _022CB0A4
_022CB0D4:
	cmp r6, #0
	bne _022CB06C
	ldr r0, _022CB0EC ; =ov00_02325078
	ldrh r0, [r0, #8]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022CB0E8: .word OSi_ThreadInfo
_022CB0EC: .word ov00_02325078
_022CB0F0: .word 0x00001388
	arm_func_end CPS_SocGetEport

	arm_func_start get_seqno
get_seqno: ; 0x022CB0F4
	stmdb sp!, {r3, lr}
	ldr r1, _022CB134 ; =ov00_02325078
	ldr r3, [r1, #0x70]
	ldr r2, [r1, #0x68]
	ldr r0, [r1, #0x6c]
	umull lr, ip, r3, r2
	mla ip, r3, r0, ip
	ldr r0, [r1, #0x74]
	ldr r3, [r1, #0x78]
	mla ip, r0, r2, ip
	ldr r0, [r1, #0x7c]
	adds r2, r3, lr
	str r2, [r1, #0x68]
	adc r0, r0, ip
	str r0, [r1, #0x6c]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CB134: .word ov00_02325078
	arm_func_end get_seqno

	arm_func_start CPS_SocRegister
CPS_SocRegister: ; 0x022CB138
	ldr r1, _022CB148 ; =OSi_ThreadInfo
	ldr r1, [r1, #4]
	str r0, [r1, #0xa4]
	bx lr
	.align 2, 0
_022CB148: .word OSi_ThreadInfo
	arm_func_end CPS_SocRegister

	arm_func_start CPS_SocUnRegister
CPS_SocUnRegister: ; 0x022CB14C
	ldr r0, _022CB160 ; =OSi_ThreadInfo
	mov r1, #0
	ldr r0, [r0, #4]
	str r1, [r0, #0xa4]
	bx lr
	.align 2, 0
_022CB160: .word OSi_ThreadInfo
	arm_func_end CPS_SocUnRegister

	arm_func_start CPS_SocDatagramMode
CPS_SocDatagramMode: ; 0x022CB164
	ldr r0, _022CB18C ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	ldr r1, [r0, #0xa4]
	cmp r1, #0
	bxeq lr
	mov r0, #0xa
	strb r0, [r1, #8]
	mov r0, #0
	str r0, [r1, #0x44]
	bx lr
	.align 2, 0
_022CB18C: .word OSi_ThreadInfo
	arm_func_end CPS_SocDatagramMode

	arm_func_start CPS_SocBind
CPS_SocBind: ; 0x022CB190
	stmdb sp!, {r4, lr}
	ldr r3, _022CB1E4 ; =OSi_ThreadInfo
	ldr r3, [r3, #4]
	ldr r4, [r3, #0xa4]
	cmp r4, #0
	ldmeqia sp!, {r4, pc}
	ldr r3, _022CB1E8 ; =0x7F000001
	cmp r2, r3
	ldreq r2, _022CB1EC ; =ov00_02325078
	ldreq r2, [r2, #0x50]
	cmp r0, #0
	strh r1, [r4, #0x1a]
	ldrh r1, [r4, #0x1a]
	strh r1, [r4, #0x18]
	str r2, [r4, #0x20]
	str r2, [r4, #0x1c]
	strneh r0, [r4, #0xa]
	ldmneia sp!, {r4, pc}
	bl CPS_SocGetEport
	strh r0, [r4, #0xa]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022CB1E4: .word OSi_ThreadInfo
_022CB1E8: .word 0x7F000001
_022CB1EC: .word ov00_02325078
	arm_func_end CPS_SocBind

	arm_func_start CPS_SocUse
CPS_SocUse: ; 0x022CB1F0
	ldr r0, _022CB220 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	ldr r1, [r0, #0xa4]
	cmp r1, #0
	bxeq lr
	str r0, [r1]
	mov r0, #0
	strb r0, [r1, #8]
	str r0, [r1, #0x44]
	str r0, [r1, #0x60]
	str r0, [r1, #0x38]
	bx lr
	.align 2, 0
_022CB220: .word OSi_ThreadInfo
	arm_func_end CPS_SocUse

	arm_func_start CPS_SocRelease
CPS_SocRelease: ; 0x022CB224
	ldr r0, _022CB240 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	ldr r1, [r0, #0xa4]
	cmp r1, #0
	movne r0, #0
	strne r0, [r1]
	bx lr
	.align 2, 0
_022CB240: .word OSi_ThreadInfo
	arm_func_end CPS_SocRelease

	arm_func_start CPS_SocDup
CPS_SocDup: ; 0x022CB244
	ldr r1, _022CB258 ; =OSi_ThreadInfo
	ldr r1, [r1, #4]
	ldr r1, [r1, #0xa4]
	str r1, [r0, #0xa4]
	bx lr
	.align 2, 0
_022CB258: .word OSi_ThreadInfo
	arm_func_end CPS_SocDup

	arm_func_start CPS_SetUdpCallback
CPS_SetUdpCallback: ; 0x022CB25C
	ldr r1, _022CB274 ; =OSi_ThreadInfo
	ldr r1, [r1, #4]
	ldr r1, [r1, #0xa4]
	cmp r1, #0
	strne r0, [r1, #0x38]
	bx lr
	.align 2, 0
_022CB274: .word OSi_ThreadInfo
	arm_func_end CPS_SetUdpCallback

	arm_func_start CPSi_TcpConnectRaw
CPSi_TcpConnectRaw: ; 0x022CB278
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	bl get_seqno
	mov r6, #2
	ldr r4, _022CB328 ; =ov00_02325078
	mov r8, r0
	mov r7, #0
	mov r5, #1
	mov fp, r6
_022CB29C:
	str r8, [sl, #0x28]
	strb r6, [sl, #8]
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	str r0, [sl, #0x10]
	mov r0, sl
	mov r1, fp
	mov r2, #0x18
	bl tcp_send_handshake
	bl OS_DisableInterrupts
	mov sb, r0
	ldrb r0, [sl, #8]
	cmp r0, #2
	bne _022CB2F0
	ldr r0, [r4, #0x50]
	cmp r0, #0
	beq _022CB2F0
	mov r0, #0
	str r5, [sl, #4]
	bl OS_SleepThread
_022CB2F0:
	mov r0, sb
	bl OS_RestoreInterrupts
	ldrb r0, [sl, #8]
	cmp r0, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x50]
	cmp r0, #0
	beq _022CB320
	add r7, r7, #1
	cmp r7, #3
	blo _022CB29C
_022CB320:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022CB328: .word ov00_02325078
	arm_func_end CPSi_TcpConnectRaw

	arm_func_start CPS_TcpConnect
CPS_TcpConnect: ; 0x022CB32C
	stmdb sp!, {r3, lr}
	ldr r0, _022CB368 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	ldr r0, [r0, #0xa4]
	cmp r0, #0
	beq _022CB360
	ldrb r1, [r0, #9]
	cmp r1, #0
	beq _022CB358
	bl CPSi_SslConnect
	ldmia sp!, {r3, pc}
_022CB358:
	bl CPSi_TcpConnectRaw
	ldmia sp!, {r3, pc}
_022CB360:
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CB368: .word OSi_ThreadInfo
	arm_func_end CPS_TcpConnect

	arm_func_start CPSi_TcpShutdownRaw
CPSi_TcpShutdownRaw: ; 0x022CB36C
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_YieldThread
	ldrb r1, [r4, #8]
	add r0, r1, #0xfd
	and r0, r0, #0xff
	cmp r0, #1
	bhi _022CB3A4
	mov r0, r4
	mov r1, #0x19
	bl tcp_send_finack
	mov r0, #7
	strb r0, [r4, #8]
	ldmia sp!, {r4, pc}
_022CB3A4:
	cmp r1, #0
	ldmeqia sp!, {r4, pc}
	mov r0, r4
	mov r1, #0x1a
	bl tcp_send_ack
	ldmia sp!, {r4, pc}
	arm_func_end CPSi_TcpShutdownRaw

	arm_func_start CPS_TcpShutdown
CPS_TcpShutdown: ; 0x022CB3BC
	stmdb sp!, {r4, lr}
	ldr r0, _022CB3F4 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	ldr r4, [r0, #0xa4]
	cmp r4, #0
	ldmeqia sp!, {r4, pc}
	ldrb r0, [r4, #9]
	cmp r0, #0
	beq _022CB3E8
	mov r0, r4
	bl CPSi_SslShutdown
_022CB3E8:
	mov r0, r4
	bl CPSi_TcpShutdownRaw
	ldmia sp!, {r4, pc}
	.align 2, 0
_022CB3F4: .word OSi_ThreadInfo
	arm_func_end CPS_TcpShutdown

	arm_func_start CPS_TcpClose
CPS_TcpClose: ; 0x022CB3F8
	stmdb sp!, {r4, r5, r6, lr}
	ldr r0, _022CB478 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	ldr r4, [r0, #0xa4]
	cmp r4, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldrb r0, [r4, #9]
	cmp r0, #0
	beq _022CB424
	mov r0, r4
	bl CPSi_SslClose
_022CB424:
	bl OS_GetTick
	mov r6, r0, lsr #0x10
	orr r6, r6, r1, lsl #16
	ldr r5, _022CB47C ; =ov00_02325078
	b _022CB43C
_022CB438:
	bl yield_thread
_022CB43C:
	ldr r0, [r5, #0x48]
	blx r0
	cmp r0, #0
	ldrneb r0, [r4, #8]
	cmpne r0, #0
	beq _022CB46C
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	sub r0, r0, r6
	cmp r0, #0x27
	blt _022CB438
_022CB46C:
	mov r0, #0
	strb r0, [r4, #8]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022CB478: .word OSi_ThreadInfo
_022CB47C: .word ov00_02325078
	arm_func_end CPS_TcpClose

	arm_func_start udp_read_raw
udp_read_raw: ; 0x022CB480
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r8, r1
	mov sb, r0
	bl OS_DisableInterrupts
	ldr r6, [r8, #0x44]
	mov r7, r0
	cmp r6, #0
	bne _022CB4C0
	mov r5, #3
	mov r4, #0
_022CB4A8:
	mov r0, r4
	str r5, [r8, #4]
	bl OS_SleepThread
	ldr r6, [r8, #0x44]
	cmp r6, #0
	beq _022CB4A8
_022CB4C0:
	mov r0, r7
	bl OS_RestoreInterrupts
	str r6, [sb]
	ldr r0, [r8, #0x40]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end udp_read_raw

	arm_func_start CPSi_TcpReadRaw
CPSi_TcpReadRaw: ; 0x022CB4D4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r4, r1
	ldr r1, [r4, #0x44]
	mov r5, r0
	cmp r1, #0
	ldreqb r0, [r4, #8]
	cmpeq r0, #4
	bne _022CB534
	bl OS_DisableInterrupts
	mov r8, r0
	mov r7, #2
	mov r6, #0
	b _022CB514
_022CB508:
	mov r0, r6
	str r7, [r4, #4]
	bl OS_SleepThread
_022CB514:
	ldr r0, [r4, #0x44]
	cmp r0, #0
	ldreqb r0, [r4, #8]
	cmpeq r0, #4
	beq _022CB508
	mov r0, r8
	bl OS_RestoreInterrupts
	b _022CB538
_022CB534:
	bl OS_YieldThread
_022CB538:
	ldr r0, [r4, #0x44]
	str r0, [r5]
	cmp r0, #0
	ldrne r0, [r4, #0x40]
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end CPSi_TcpReadRaw

	arm_func_start CPS_SocRead
CPS_SocRead: ; 0x022CB550
	stmdb sp!, {r3, lr}
	ldr r1, _022CB5B0 ; =OSi_ThreadInfo
	ldr r1, [r1, #4]
	ldr r1, [r1, #0xa4]
	cmp r1, #0
	beq _022CB5A0
	ldrb r2, [r1, #8]
	add r2, r2, #0xf6
	and r2, r2, #0xff
	cmp r2, #1
	bhi _022CB584
	bl udp_read_raw
	ldmia sp!, {r3, pc}
_022CB584:
	ldrb r2, [r1, #9]
	cmp r2, #0
	beq _022CB598
	bl CPSi_SslRead
	ldmia sp!, {r3, pc}
_022CB598:
	bl CPSi_TcpReadRaw
	ldmia sp!, {r3, pc}
_022CB5A0:
	mov r1, #0
	str r1, [r0]
	mov r0, r1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CB5B0: .word OSi_ThreadInfo
	arm_func_end CPS_SocRead

	arm_func_start CPSi_SocConsumeRaw
CPSi_SocConsumeRaw: ; 0x022CB5B4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r1
	mov r7, r0
	bl OS_DisableInterrupts
	ldr r2, [r4, #0x44]
	ldr r1, [r4, #0x3c]
	mov r5, r0
	cmp r2, r1
	mov r6, #0
	bne _022CB5E4
	cmp r7, #0
	movne r6, #1
_022CB5E4:
	cmp r7, r2
	movhs r0, #0
	strhs r0, [r4, #0x44]
	bhs _022CB608
	ldr r0, [r4, #0x40]
	sub r2, r2, r7
	add r1, r0, r7
	str r2, [r4, #0x44]
	bl memmove
_022CB608:
	mov r0, r5
	bl OS_RestoreInterrupts
	ldrb r0, [r4, #8]
	cmp r0, #0xa
	cmpne r0, #0xb
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r4, #0x44]
	cmp r0, #0
	beq _022CB634
	cmp r6, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022CB634:
	mov r0, r4
	mov r1, #0x1b
	bl tcp_send_ack
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end CPSi_SocConsumeRaw

	arm_func_start CPS_SocConsume
CPS_SocConsume: ; 0x022CB644
	stmdb sp!, {r3, lr}
	ldr r1, _022CB678 ; =OSi_ThreadInfo
	ldr r1, [r1, #4]
	ldr r1, [r1, #0xa4]
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	ldrb r2, [r1, #9]
	cmp r2, #0
	beq _022CB670
	bl CPSi_SslConsume
	ldmia sp!, {r3, pc}
_022CB670:
	bl CPSi_SocConsumeRaw
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CB678: .word OSi_ThreadInfo
	arm_func_end CPS_SocConsume

	arm_func_start tcp_write_do
tcp_write_do: ; 0x022CB67C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r8, r2
	ldr r6, [r8, #0x34]
	movs fp, r3
	mov sl, r0
	movne r5, #1
	mov r0, r6, lsl #1
	mov sb, r1
	ldreqh r5, [r8, #0x2c]
	add r7, r0, #4
	b _022CB720
_022CB6A8:
	ldr r0, _022CB73C ; =ov00_02325078
	ldrh r4, [r8, #0x2e]
	ldrh r0, [r0, #2]
	ldr r1, [r8, #0x34]
	cmp r4, r5
	movhs r4, r5
	cmp r0, r4
	movlo r4, r0
	cmp fp, #0
	biceq r4, r4, #1
	cmp sb, r4
	sub r0, r1, r6
	movlo r4, sb
	adds r0, r7, r0
	moveq r4, #0
	mov r6, r1
	sub r7, r0, #1
	cmp r4, #0
	beq _022CB734
	mov r2, #0
	str r2, [sp]
	mov r0, sl
	mov r1, r4
	mov r2, r8
	mov r3, #0x18
	sub r5, r5, r4
	bl send_tcp
	bl OS_YieldThread
	add sl, sl, r4
	sub sb, sb, r4
_022CB720:
	cmp sb, #0
	beq _022CB734
	ldrb r0, [r8, #8]
	cmp r0, #4
	beq _022CB6A8
_022CB734:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022CB73C: .word ov00_02325078
	arm_func_end tcp_write_do

	arm_func_start tcp_write_do2
tcp_write_do2: ; 0x022CB740
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r2
	mov r4, r3
	ldr r2, [sp, #0x10]
	ldr r3, [sp, #0x14]
	bl tcp_write_do
	cmp r0, #0
	cmpne r4, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r2, [sp, #0x10]
	mov r0, r5
	mov r1, r4
	mov r3, #0
	bl tcp_write_do
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end tcp_write_do2

	arm_func_start CPSi_TcpWrite2Raw
CPSi_TcpWrite2Raw: ; 0x022CB77C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	mov r4, #0
	mov fp, r0
	ldr r8, [sp, #0x38]
	mov r0, r4
	str r4, [sp, #0x10]
	mov sl, r1
	mov sb, r2
	str r3, [sp, #8]
	mov r6, r4
	str r0, [r8, #0x34]
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	str r0, [sp, #0xc]
	b _022CB934
_022CB7C0:
	ldr r7, [r8, #0x28]
	ldr r3, [sp, #8]
	str r8, [sp]
	mov r0, fp
	mov r1, sl
	mov r2, sb
	str r6, [sp, #4]
	bl tcp_write_do2
	bl OS_GetTick
	mov r5, r0, lsr #0x10
	ldr r4, _022CB980 ; =ov00_02325078
	orr r5, r5, r1, lsl #16
_022CB7F0:
	bl yield_thread
	ldr r0, [r4, #0x48]
	blx r0
	cmp r0, #0
	beq _022CB848
	ldrb r0, [r8, #8]
	cmp r0, #4
	bne _022CB848
	ldr r1, [r8, #0x28]
	ldr r0, [r8, #0x30]
	cmp r1, r0
	beq _022CB848
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	sub r0, r0, r5
	cmp r0, #0xf
	bge _022CB848
	cmp r6, #0
	ldrneh r0, [r8, #0x2c]
	cmpne r0, #0
	beq _022CB7F0
_022CB848:
	ldr r1, [r8, #0x30]
	ldr r0, [r8, #0x28]
	sub r5, r1, r7
	sub r0, r0, r7
	cmp r5, r0
	movhi r5, #0
	ldr r0, [sp, #0x10]
	cmp r5, #0
	add r0, r0, r5
	str r0, [sp, #0x10]
	beq _022CB884
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	str r0, [sp, #0xc]
_022CB884:
	ldr r0, [r8, #0x30]
	str r0, [r8, #0x28]
	ldrb r0, [r8, #8]
	cmp r0, #4
	ldreqh r0, [r8, #0x2c]
	cmpeq r0, #0
	cmpeq r5, #0
	bne _022CB908
	cmp r6, #0
	bne _022CB90C
	bl OS_GetTick
	mov r7, r0, lsr #0x10
	orr r7, r7, r1, lsl #16
	ldr r4, _022CB980 ; =ov00_02325078
	b _022CB8D0
_022CB8C0:
	bl yield_thread
	ldrh r0, [r8, #0x2c]
	cmp r0, #0
	bne _022CB8F8
_022CB8D0:
	ldr r0, [r4, #0x48]
	blx r0
	cmp r0, #0
	beq _022CB8F8
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	sub r0, r0, r7
	cmp r0, #0xf
	blt _022CB8C0
_022CB8F8:
	ldrh r0, [r8, #0x2c]
	cmp r0, #0
	moveq r6, #1
	b _022CB90C
_022CB908:
	mov r6, #0
_022CB90C:
	cmp r5, sl
	addlo fp, fp, r5
	sublo sl, sl, r5
	blo _022CB934
	sub r1, r5, sl
	ldr r0, [sp, #8]
	add fp, sb, r1
	mov sb, #0
	sub sl, r0, r1
	str sb, [sp, #8]
_022CB934:
	ldr r0, _022CB980 ; =ov00_02325078
	ldr r0, [r0, #0x48]
	blx r0
	cmp r0, #0
	cmpne sl, #0
	beq _022CB974
	ldrb r0, [r8, #8]
	cmp r0, #4
	bne _022CB974
	bl OS_GetTick
	mov r2, r0, lsr #0x10
	ldr r0, [sp, #0xc]
	orr r2, r2, r1, lsl #16
	sub r0, r2, r0
	cmp r0, #0x9f
	blt _022CB7C0
_022CB974:
	ldr r0, [sp, #0x10]
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022CB980: .word ov00_02325078
	arm_func_end CPSi_TcpWrite2Raw

	arm_func_start CPSi_SocWrite2
CPSi_SocWrite2: ; 0x022CB984
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr ip, _022CBA50 ; =OSi_ThreadInfo
	mov r7, r1
	ldr ip, [ip, #4]
	mov r6, r2
	ldr r4, [ip, #0xa4]
	mov r5, r3
	cmp r4, #0
	beq _022CBA48
	ldrb ip, [r4, #8]
	cmp ip, #0xa
	bne _022CB9E4
	cmp r7, #0
	beq _022CB9C4
	mov r2, r4
	bl send_udp
_022CB9C4:
	cmp r5, #0
	beq _022CB9DC
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl send_udp
_022CB9DC:
	add r0, r7, r5
	b _022CBA38
_022CB9E4:
	cmp ip, #0xb
	bne _022CBA1C
	cmp r7, #0
	beq _022CB9FC
	mov r2, r4
	bl send_ping
_022CB9FC:
	cmp r5, #0
	beq _022CBA14
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl send_ping
_022CBA14:
	add r0, r7, r5
	b _022CBA38
_022CBA1C:
	ldrb ip, [r4, #9]
	cmp ip, #0
	str r4, [sp]
	beq _022CBA34
	bl CPSi_SslWrite2
	b _022CBA38
_022CBA34:
	bl CPSi_TcpWrite2Raw
_022CBA38:
	ldr r1, _022CBA54 ; =ov00_02325078
	ldrb r1, [r1]
	cmp r1, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022CBA48:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022CBA50: .word OSi_ThreadInfo
_022CBA54: .word ov00_02325078
	arm_func_end CPSi_SocWrite2

	arm_func_start CPS_SocWrite
CPS_SocWrite: ; 0x022CBA58
	stmdb sp!, {r3, r4, r5, lr}
	ldr r3, _022CBAEC ; =OSi_ThreadInfo
	mov r2, r0
	ldr r4, [r3, #4]
	mov r3, r1
	ldr r5, [r4, #0xa4]
	cmp r5, #0
	beq _022CBAE4
	ldr r4, [r5, #0x60]
	cmp r4, #0
	beq _022CBAD4
	ldr r0, [r5, #0x5c]
	mov r1, r4
	bl CPSi_SocWrite2
	ldr r1, [r5, #0x60]
	mov r4, r0
	cmp r4, r1
	bhs _022CBAC4
	ldr r0, [r5, #0x5c]
	sub r2, r1, r4
	add r1, r0, r4
	bl memmove
	ldr r1, [r5, #0x60]
	mov r0, #0
	sub r1, r1, r4
	str r1, [r5, #0x60]
	ldmia sp!, {r3, r4, r5, pc}
_022CBAC4:
	mov r0, #0
	str r0, [r5, #0x60]
	sub r0, r4, r1
	ldmia sp!, {r3, r4, r5, pc}
_022CBAD4:
	mov r2, #0
	mov r3, r2
	bl CPSi_SocWrite2
	ldmia sp!, {r3, r4, r5, pc}
_022CBAE4:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022CBAEC: .word OSi_ThreadInfo
	arm_func_end CPS_SocWrite

	arm_func_start CPS_SocGetLength
CPS_SocGetLength: ; 0x022CBAF0
	stmdb sp!, {r3, lr}
	ldr r0, _022CBB5C ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	ldr r0, [r0, #0xa4]
	cmp r0, #0
	beq _022CBB54
	ldrb r1, [r0, #9]
	cmp r1, #0
	beq _022CBB1C
	bl CPSi_SslGetLength
	ldmia sp!, {r3, pc}
_022CBB1C:
	ldr r1, [r0, #0x44]
	cmp r1, #0
	bne _022CBB44
	ldrb r0, [r0, #8]
	cmp r0, #4
	beq _022CBB44
	add r0, r0, #0xf6
	and r0, r0, #0xff
	cmp r0, #1
	bhi _022CBB4C
_022CBB44:
	mov r0, r1
	ldmia sp!, {r3, pc}
_022CBB4C:
	mvn r0, #0
	ldmia sp!, {r3, pc}
_022CBB54:
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CBB5C: .word OSi_ThreadInfo
	arm_func_end CPS_SocGetLength

	arm_func_start CPS_SocFlush
CPS_SocFlush: ; 0x022CBB60
	stmdb sp!, {r4, lr}
	ldr r0, _022CBB9C ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	ldr r4, [r0, #0xa4]
	cmp r4, #0
	ldrne r1, [r4, #0x60]
	cmpne r1, #0
	ldmeqia sp!, {r4, pc}
	mov r2, #0
	ldr r0, [r4, #0x5c]
	mov r3, r2
	bl CPSi_SocWrite2
	mov r0, #0
	str r0, [r4, #0x60]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022CBB9C: .word OSi_ThreadInfo
	arm_func_end CPS_SocFlush

	arm_func_start set_fixed_ip
set_fixed_ip: ; 0x022CBBA0
	stmdb sp!, {r4, r5, r6, lr}
	ldr r0, _022CBC3C ; =ov00_02325078
	ldr r0, [r0, #0x18]
	blx r0
	ldr r0, _022CBC3C ; =ov00_02325078
	ldr r0, [r0, #0x50]
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	bl send_arprequest
	mov r0, #0x64
	bl OS_Sleep
	ldr r0, _022CBC3C ; =ov00_02325078
	ldr r0, [r0, #0x50]
	bl send_arprequest
	bl OS_GetTick
	mov r6, r0, lsr #0x10
	orr r6, r6, r1, lsl #16
	mov r5, #0x64
	ldr r4, _022CBC3C ; =ov00_02325078
	b _022CBC10
_022CBBF0:
	ldrb r0, [r4, #1]
	cmp r0, #0
	beq _022CBC08
	mov r0, #4
	bl reset_network_vars
	ldmia sp!, {r4, r5, r6, pc}
_022CBC08:
	mov r0, r5
	bl OS_Sleep
_022CBC10:
	ldr r0, [r4, #0x48]
	blx r0
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	sub r0, r0, r6
	cmp r0, #0x17
	blt _022CBBF0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022CBC3C: .word ov00_02325078
	arm_func_end set_fixed_ip

	arm_func_start scavenger
scavenger: ; 0x022CBC40
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r3, _022CBF90 ; =ov00_02325078
	mov r1, #0
	ldr r0, _022CBF94 ; =ov00_02325158
	mov r2, #0x64
	str r1, [r3, #0x44]
	bl MI_CpuFill8
	ldr r1, _022CBF90 ; =ov00_02325078
	mov r3, #0x180
	ldr r0, _022CBF98 ; =ov00_02325724
	str r3, [r1, #0x11c]
	str r0, [r1, #0x120]
	ldr r2, _022CBF9C ; =ov00_023255A4
	str r3, [r1, #0x128]
	ldr r0, _022CBF94 ; =ov00_02325158
	str r2, [r1, #0x12c]
	bl CPS_SocRegister
	mov sl, #1
	ldr r0, _022CBF90 ; =ov00_02325078
	mov fp, sl
	str sl, [sp]
	str sl, [r0, #0xc]
	mov r4, #0
_022CBC9C:
	mov r0, #0x3e8
	bl OS_Sleep
	ldr r0, _022CBF90 ; =ov00_02325078
	ldr r1, [r0, #0x44]
	cmp r1, #0
	bne _022CBF70
	bl OS_GetTick
	ldr r2, _022CBF90 ; =ov00_02325078
	mov r5, r0, lsr #0x10
	ldr r0, [r2, #0x48]
	orr r5, r5, r1, lsl #16
	blx r0
	cmp r0, #0
	beq _022CBDC8
	ldr r0, [sp]
	subs r0, r0, #1
	str r0, [sp]
	bne _022CBDDC
	ldr r0, _022CBF90 ; =ov00_02325078
	ldr r1, [r0, #0x10]
	tst r1, #1
	beq _022CBD08
	cmp r4, #0
	bne _022CBDDC
	bl set_fixed_ip
	mov r4, #1
	b _022CBDDC
_022CBD08:
	cmp r4, #3
	addls pc, pc, r4, lsl #2
	b _022CBDDC
_022CBD14: ; jump table
	b _022CBD24 ; case 0
	b _022CBD68 ; case 1
	b _022CBD8C ; case 2
	b _022CBDDC ; case 3
_022CBD24:
	cmp fp, #0
	movne r1, #2
	strne r1, [r0, #0xc]
	movne fp, #0
	bl dhcp_discover_server
	cmp r0, #0
	beq _022CBD54
	add r0, sp, #0
	mov r1, #0
	bl dhcp_request_server
	cmp r0, #0
	bne _022CBD60
_022CBD54:
	bl set_fixed_ip
	mov r4, #3
	b _022CBDDC
_022CBD60:
	mov r4, #1
	b _022CBDDC
_022CBD68:
	add r0, sp, #0
	mov r1, #1
	bl dhcp_request_server
	cmp r0, #0
	bne _022CBDDC
	ldr r0, [sp]
	cmp r0, #0x3c
	movlo r4, #2
	b _022CBDDC
_022CBD8C:
	add r0, sp, #0
	mov r1, #2
	bl dhcp_request_server
	cmp r0, #0
	movne r4, #1
	bne _022CBDDC
	ldr r0, [sp]
	cmp r0, #0x3c
	bhs _022CBDDC
	mov r0, #3
	bl reset_network_vars
	mov sl, #1
	str sl, [sp]
	mov r4, #0
	b _022CBDDC
_022CBDC8:
	mov r0, #1
	bl reset_network_vars
	mov sl, #1
	str sl, [sp]
	mov r4, #0
_022CBDDC:
	mov r3, #0
	ldr r6, _022CBFA0 ; =ov00_023250F8
	ldr r1, _022CBFA4 ; =0x000003BD
	mov r2, r3
_022CBDEC:
	ldr r0, [r6]
	cmp r0, #0
	beq _022CBE0C
	ldrh r0, [r6, #0xa]
	sub r0, r5, r0
	mov r0, r0, lsl #0x10
	cmp r1, r0, asr #16
	strlt r2, [r6]
_022CBE0C:
	add r3, r3, #1
	cmp r3, #8
	add r6, r6, #0xc
	blt _022CBDEC
	ldr r0, _022CBF90 ; =ov00_02325078
	ldr r0, [r0, #0x2c]
	cmp r0, #0
	beq _022CBE3C
	subs sl, sl, #1
	bne _022CBE3C
	bl send_arprequest
	mov sl, #0x69
_022CBE3C:
	ldr r0, _022CBFA8 ; =OSi_ThreadInfo
	ldr sb, [r0, #8]
	cmp sb, #0
	beq _022CBF04
	mov r6, #0
	mov r7, r6
	mov r8, #1
_022CBE58:
	ldr r0, [sb, #0xa4]
	cmp r0, #0
	ldrne r1, [r0]
	cmpne r1, #0
	beq _022CBEF8
	ldrb r1, [r0, #8]
	cmp r1, #3
	bne _022CBEA0
	ldr r2, [r0, #0x10]
	sub r2, r5, r2
	cmp r2, #0x27
	ble _022CBEA0
	strb r8, [r0, #8]
	ldrh r1, [r0, #0x1a]
	strh r1, [r0, #0x18]
	ldr r1, [r0, #0x20]
	str r1, [r0, #0x1c]
	b _022CBEF8
_022CBEA0:
	cmp r1, #2
	bne _022CBED8
	ldr r2, [r0, #0x10]
	sub r2, r5, r2
	cmp r2, #0x27
	ble _022CBED8
	ldr r1, [r0, #4]
	cmp r1, #1
	bne _022CBEF8
	strb r7, [r0, #8]
	str r7, [r0, #4]
	ldr r0, [r0]
	bl OS_WakeupThreadDirect
	b _022CBEF8
_022CBED8:
	cmp r1, #4
	beq _022CBEF8
	ldr r1, [r0, #4]
	cmp r1, #2
	bne _022CBEF8
	str r6, [r0, #4]
	ldr r0, [r0]
	bl OS_WakeupThreadDirect
_022CBEF8:
	ldr sb, [sb, #0x68]
	cmp sb, #0
	bne _022CBE58
_022CBF04:
	mov sb, #0
	ldr r8, _022CBFAC ; =ov00_023253A0
	ldr r6, _022CBF90 ; =ov00_02325078
	mov r7, sb
_022CBF14:
	ldrh r0, [r8, #4]
	cmp r0, #0
	beq _022CBF40
	ldr r0, [r8, #0x2c]
	sub r0, r5, r0
	cmp r0, #0xef
	ble _022CBF40
	ldr r0, [r8, #0x34]
	ldr r1, [r6, #0x40]
	blx r1
	strh r7, [r8, #4]
_022CBF40:
	add sb, sb, #1
	cmp sb, #8
	add r8, r8, #0x38
	blt _022CBF14
	mov r0, r5
	bl CPSi_SslPeriodical
	ldr r0, _022CBF90 ; =ov00_02325078
	ldr r0, [r0, #0x3c]
	cmp r0, #0
	beq _022CBC9C
	blx r0
	b _022CBC9C
_022CBF70:
	ldr r0, [r0, #0x10]
	tst r0, #1
	bne _022CBF88
	cmp r4, #3
	beq _022CBF88
	bl dhcp_release_server
_022CBF88:
	bl CPS_SocUnRegister
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022CBF90: .word ov00_02325078
_022CBF94: .word ov00_02325158
_022CBF98: .word ov00_02325724
_022CBF9C: .word ov00_023255A4
_022CBFA0: .word ov00_023250F8
_022CBFA4: .word 0x000003BD
_022CBFA8: .word OSi_ThreadInfo
_022CBFAC: .word ov00_023253A0
	arm_func_end scavenger

	arm_func_start dhcp_setcommon
dhcp_setcommon: ; 0x022CBFB0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r1
	mov r4, r2
	mov r1, #0
	mov r2, #0xec
	mov r6, r0
	bl MI_CpuFill8
	ldr r0, _022CC120 ; =0x00000101
	mov r1, #6
	strh r0, [r6]
	ldr r0, _022CC124 ; =ov00_02325078
	strb r1, [r6, #2]
	ldr r3, [r0, #0x70]
	ldr r2, [r0, #0x68]
	ldr r1, [r0, #0x6c]
	umull lr, ip, r3, r2
	mla ip, r3, r1, ip
	ldr r1, [r0, #0x74]
	ldr r7, [r0, #0x78]
	mla ip, r1, r2, ip
	ldr r3, [r0, #0x7c]
	adds r7, r7, lr
	adc r1, r3, ip
	str r7, [r0, #0x68]
	str r1, [r0, #0x6c]
	mov r0, r1, lsr #0x10
	mov r0, r0, lsl #0x10
	mov r3, r0, lsr #0x10
	cmp r4, #0
	mov r2, r3, lsl #8
	mov r0, r1, lsl #0x10
	strne r1, [r4]
	mov r1, r0, lsr #0x10
	orr r2, r2, r3, asr #8
	mov r0, r1, lsl #8
	strh r2, [r6, #4]
	orr r0, r0, r1, asr #8
	strh r0, [r6, #6]
	ldr r2, _022CC124 ; =ov00_02325078
	ldr r0, _022CC128 ; =ov00_02325560
	ldr r1, [r2, #0x50]
	mov r1, r1, lsr #0x10
	mov r1, r1, lsl #0x10
	mov r3, r1, lsr #0x10
	mov r1, r3, lsl #8
	orr r1, r1, r3, asr #8
	strh r1, [r6, #0xc]
	ldr r2, [r2, #0x50]
	add r1, r6, #0x1c
	mov r2, r2, lsl #0x10
	mov r3, r2, lsr #0x10
	mov r2, r3, lsl #8
	orr r3, r2, r3, asr #8
	mov r2, #6
	strh r3, [r6, #0xe]
	bl MI_CpuCopy8
	ldr r0, _022CC12C ; =0x00008263
	ldr r1, _022CC130 ; =0x00006353
	strh r0, [r6, #0xec]
	strh r1, [r6, #0xee]
	ldr r0, _022CC134 ; =0x00000135
	mov r1, #7
	strh r0, [r6, #0xf0]
	strb r5, [r6, #0xf2]
	mov r0, #0x3d
	strb r0, [r6, #0xf3]
	strb r1, [r6, #0xf4]
	mov r3, #1
	ldr r0, _022CC128 ; =ov00_02325560
	add r1, r6, #0xf6
	mov r2, #6
	strb r3, [r6, #0xf5]
	bl MI_CpuCopy8
	mov r1, #0xc
	strb r1, [r6, #0xfc]
	mov r2, #0xa
	ldr r0, _022CC138 ; =ov00_0231885C
	add r1, r6, #0xfe
	strb r2, [r6, #0xfd]
	bl MI_CpuCopy8
	mov r1, #0x37
	strb r1, [r6, #0x108]
	mov r2, #3
	add r0, r6, #0xd
	strb r2, [r6, #0x109]
	mov r1, #1
	strb r1, [r6, #0x10a]
	strb r2, [r6, #0x10b]
	mov r1, #6
	strb r1, [r6, #0x10c]
	add r0, r0, #0x100
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022CC120: .word 0x00000101
_022CC124: .word ov00_02325078
_022CC128: .word ov00_02325560
_022CC12C: .word 0x00008263
_022CC130: .word 0x00006353
_022CC134: .word 0x00000135
_022CC138: .word ov00_0231885C
	arm_func_end dhcp_setcommon

	arm_func_start pad_mem
pad_mem: ; 0x022CC13C
	stmdb sp!, {r3, r4, r5, lr}
	mov ip, r0
	mov r5, r2
	cmp r3, r1
	bhs _022CC168
	sub r4, r1, r3
	mov r0, r5
	mov r1, ip
	mov r2, r4
	bl MI_CpuFill8
	add r5, r5, r4
_022CC168:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end pad_mem

	arm_func_start dhcp_send_discover
dhcp_send_discover: ; 0x022CC170
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r4, _022CC22C ; =ov00_023255CE
	add r2, sp, #0
	mov r0, r4
	mov r1, #1
	bl dhcp_setcommon
	ldr r1, _022CC230 ; =ov00_02325078
	mov ip, r0
	ldr r0, [r1, #0x34]
	cmp r0, #0
	beq _022CC1F4
	mov r0, #0x32
	strb r0, [ip]
	mov r0, #4
	strb r0, [ip, #1]
	ldr r0, [r1, #0x34]
	mov r0, r0, lsr #0x10
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r0, r0, asr #8
	strb r0, [ip, #2]
	ldr r0, [r1, #0x34]
	mov r0, r0, lsr #0x10
	strb r0, [ip, #3]
	ldr r0, [r1, #0x34]
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r0, r0, asr #8
	strb r0, [ip, #4]
	ldr r0, [r1, #0x34]
	strb r0, [ip, #5]
	add ip, ip, #6
_022CC1F4:
	add r2, ip, #1
	mov lr, #0xff
	sub r3, r2, r4
	mov r0, #0
	mov r1, #0x12c
	strb lr, [ip]
	bl pad_mem
	mov r1, r0
	mov r0, r4
	sub r1, r1, r4
	bl CPS_SocWrite
	ldr r0, [sp]
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022CC22C: .word ov00_023255CE
_022CC230: .word ov00_02325078
	arm_func_end dhcp_send_discover

	arm_func_start dhcp_send_request
dhcp_send_request: ; 0x022CC234
	stmdb sp!, {r3, r4, r5, lr}
	ldr r4, _022CC334 ; =ov00_023255CE
	mov r5, r0
	add r2, sp, #0
	mov r0, r4
	mov r1, #3
	bl dhcp_setcommon
	mov ip, r0
	cmp r5, #0
	bne _022CC300
	mov r0, #0x32
	strb r0, [ip]
	mov r0, #4
	ldr r2, _022CC338 ; =ov00_02325078
	strb r0, [ip, #1]
	ldr r1, [r2, #0x34]
	mov r3, #0x36
	mov r1, r1, lsr #0x10
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	mov r1, r1, asr #8
	strb r1, [ip, #2]
	ldr r1, [r2, #0x34]
	mov r1, r1, lsr #0x10
	strb r1, [ip, #3]
	ldr r1, [r2, #0x34]
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	mov r1, r1, asr #8
	strb r1, [ip, #4]
	ldr r1, [r2, #0x34]
	strb r1, [ip, #5]
	strb r3, [ip, #6]
	strb r0, [ip, #7]
	ldr r0, [r2, #0x20]
	mov r0, r0, lsr #0x10
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r0, r0, asr #8
	strb r0, [ip, #8]
	ldr r0, [r2, #0x20]
	mov r0, r0, lsr #0x10
	strb r0, [ip, #9]
	ldr r0, [r2, #0x20]
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r0, r0, asr #8
	strb r0, [ip, #0xa]
	ldr r0, [r2, #0x20]
	strb r0, [ip, #0xb]
	add ip, ip, #0xc
_022CC300:
	add r2, ip, #1
	mov lr, #0xff
	sub r3, r2, r4
	mov r0, #0
	mov r1, #0x12c
	strb lr, [ip]
	bl pad_mem
	mov r1, r0
	mov r0, r4
	sub r1, r1, r4
	bl CPS_SocWrite
	ldr r0, [sp]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022CC334: .word ov00_023255CE
_022CC338: .word ov00_02325078
	arm_func_end dhcp_send_request

	arm_func_start dhcp_analyze_response
dhcp_analyze_response: ; 0x022CC33C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	add r1, r1, #1
	str r0, [sp]
	rsb fp, r1, r1, lsl #4
	bl OS_GetTick
	mov r4, r0, lsr #0x10
	orr r4, r4, r1, lsl #16
	mov r5, #0
	b _022CC644
_022CC364:
	bl CPS_SocGetLength
	cmp r0, #0
	bne _022CC378
	bl yield_thread
	b _022CC644
_022CC378:
	add r0, sp, #4
	bl CPS_SocRead
	ldr r1, [sp, #4]
	mov r6, r0
	cmp r1, #0xf0
	bls _022CC63C
	ldrb r0, [r6]
	cmp r0, #2
	bne _022CC63C
	ldrh r3, [r6, #6]
	ldrh r2, [r6, #4]
	mov r0, r3, lsl #8
	mov r1, r2, lsl #8
	orr r2, r1, r2, asr #8
	orr r1, r0, r3, asr #8
	mov r0, r2, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r2, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	orr r1, r0, r2, lsl #16
	ldr r0, [sp]
	cmp r0, r1
	bne _022CC63C
	ldr r1, _022CC684 ; =ov00_02325560
	add r0, r6, #0x1c
	bl maccmp
	cmp r0, #0
	bne _022CC63C
	ldrb r3, [r6, #0x10]
	ldrb r2, [r6, #0x11]
	ldrb r1, [r6, #0x12]
	ldrb r0, [r6, #0x13]
	orr r3, r2, r3, lsl #8
	ldrb r2, [r6, #0xec]
	orr r1, r0, r1, lsl #8
	mov r0, r3, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r5, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	cmp r2, #0x63
	orr r2, r0, r5, lsl #16
	ldreqb r0, [r6, #0xed]
	ldr r3, [sp, #4]
	mov r5, #3
	cmpeq r0, #0x82
	ldreqb r0, [r6, #0xee]
	add r1, r6, r3
	cmpeq r0, #0x53
	ldreqb r0, [r6, #0xef]
	addeq r3, r6, #0xf0
	cmpeq r0, #0x63
	bne _022CC63C
	mov r0, #0
	mov sb, #2
	mov sl, #1
	ldr ip, _022CC688 ; =ov00_02325078
	b _022CC628
_022CC45C:
	cmp r6, #0
	beq _022CC628
	cmp r6, #0x33
	bgt _022CC498
	bge _022CC590
	cmp r6, #6
	bgt _022CC61C
	cmp r6, #1
	blt _022CC61C
	beq _022CC4B4
	cmp r6, #3
	beq _022CC4E8
	cmp r6, #6
	beq _022CC51C
	b _022CC61C
_022CC498:
	cmp r6, #0x35
	bgt _022CC4A8
	beq _022CC5C4
	b _022CC61C
_022CC4A8:
	cmp r6, #0x36
	beq _022CC5EC
	b _022CC61C
_022CC4B4:
	ldrb lr, [r3, #1]
	ldrb r8, [r3, #2]
	ldrb r7, [r3, #3]
	ldrb r6, [r3, #4]
	orr r8, r8, lr, lsl #8
	mov r8, r8, lsl #0x10
	orr r6, r6, r7, lsl #8
	mov r6, r6, lsl #0x10
	mov r7, r8, lsr #0x10
	mov r6, r6, lsr #0x10
	orr r6, r6, r7, lsl #16
	str r6, [ip, #0x1c]
	b _022CC61C
_022CC4E8:
	ldrb lr, [r3, #1]
	ldrb r8, [r3, #2]
	ldrb r7, [r3, #3]
	ldrb r6, [r3, #4]
	orr r8, r8, lr, lsl #8
	mov r8, r8, lsl #0x10
	orr r6, r6, r7, lsl #8
	mov r6, r6, lsl #0x10
	mov r7, r8, lsr #0x10
	mov r6, r6, lsr #0x10
	orr r6, r6, r7, lsl #16
	str r6, [ip, #0x2c]
	b _022CC61C
_022CC51C:
	ldrb r6, [r3]
	cmp r6, #8
	strlo r0, [ip, #0x64]
	blo _022CC55C
	ldrb lr, [r3, #5]
	ldrb r8, [r3, #6]
	ldrb r7, [r3, #7]
	ldrb r6, [r3, #8]
	orr r8, r8, lr, lsl #8
	mov r8, r8, lsl #0x10
	orr r6, r6, r7, lsl #8
	mov r6, r6, lsl #0x10
	mov r7, r8, lsr #0x10
	mov r6, r6, lsr #0x10
	orr r6, r6, r7, lsl #16
	str r6, [ip, #0x64]
_022CC55C:
	ldrb lr, [r3, #1]
	ldrb r8, [r3, #2]
	ldrb r7, [r3, #3]
	ldrb r6, [r3, #4]
	orr r8, r8, lr, lsl #8
	mov r8, r8, lsl #0x10
	orr r6, r6, r7, lsl #8
	mov r6, r6, lsl #0x10
	mov r7, r8, lsr #0x10
	mov r6, r6, lsr #0x10
	orr r6, r6, r7, lsl #16
	str r6, [ip, #0x60]
	b _022CC61C
_022CC590:
	ldrb lr, [r3, #1]
	ldrb r8, [r3, #2]
	ldrb r7, [r3, #3]
	ldrb r6, [r3, #4]
	orr r8, r8, lr, lsl #8
	mov r8, r8, lsl #0x10
	orr r6, r6, r7, lsl #8
	mov r6, r6, lsl #0x10
	mov r7, r8, lsr #0x10
	mov r6, r6, lsr #0x10
	orr r6, r6, r7, lsl #16
	str r6, [ip, #0x4c]
	b _022CC61C
_022CC5C4:
	ldrb r6, [r3, #1]
	cmp r6, #2
	beq _022CC5E0
	cmp r6, #5
	moveq r5, sb
	streq r2, [ip, #0x50]
	b _022CC61C
_022CC5E0:
	mov r5, sl
	str r2, [ip, #0x34]
	b _022CC61C
_022CC5EC:
	ldrb r8, [r3, #1]
	ldrb r7, [r3, #2]
	ldrb r6, [r3, #3]
	ldrb lr, [r3, #4]
	orr r7, r7, r8, lsl #8
	mov r7, r7, lsl #0x10
	orr r6, lr, r6, lsl #8
	mov r6, r6, lsl #0x10
	mov r7, r7, lsr #0x10
	mov r6, r6, lsr #0x10
	orr r6, r6, r7, lsl #16
	str r6, [ip, #0x20]
_022CC61C:
	ldrb r6, [r3]
	add r6, r6, #1
	add r3, r3, r6
_022CC628:
	cmp r3, r1
	bhs _022CC63C
	ldrb r6, [r3], #1
	cmp r6, #0xff
	bne _022CC45C
_022CC63C:
	ldr r0, [sp, #4]
	bl CPS_SocConsume
_022CC644:
	ldr r0, _022CC688 ; =ov00_02325078
	ldr r0, [r0, #0x48]
	blx r0
	cmp r0, #0
	beq _022CC678
	cmp r5, #0
	bne _022CC678
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	sub r0, r0, r4
	cmp r0, fp
	blt _022CC364
_022CC678:
	mov r0, r5
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022CC684: .word ov00_02325560
_022CC688: .word ov00_02325078
	arm_func_end dhcp_analyze_response

	arm_func_start dhcp_discover_server
dhcp_discover_server: ; 0x022CC68C
	stmdb sp!, {r3, r4, r5, lr}
	bl CPS_SocUse
	bl CPS_SocDatagramMode
	mov r1, #0x43
	sub r2, r1, #0x44
	mov r0, #0x44
	bl CPS_SocBind
	mov r5, #0
_022CC6AC:
	bl dhcp_send_discover
	mov r1, r5
	bl dhcp_analyze_response
	mov r4, r0
	cmp r4, #1
	beq _022CC6D0
	add r5, r5, #1
	cmp r5, #4
	blt _022CC6AC
_022CC6D0:
	bl CPS_SocRelease
	cmp r4, #1
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end dhcp_discover_server

	arm_func_start dhcp_request_server
dhcp_request_server: ; 0x022CC6E4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r1
	mov r5, r0
	bl CPS_SocUse
	bl CPS_SocDatagramMode
	cmp r4, #1
	mov r0, #0x44
	bne _022CC718
	ldr r1, _022CC7DC ; =ov00_02325078
	ldr r2, [r1, #0x20]
	mov r1, #0x43
	bl CPS_SocBind
	b _022CC724
_022CC718:
	mov r1, #0x43
	sub r2, r1, #0x44
	bl CPS_SocBind
_022CC724:
	mov r7, #0
_022CC728:
	mov r0, r4
	bl dhcp_send_request
	mov r1, r7
	bl dhcp_analyze_response
	movs r6, r0
	bne _022CC74C
	add r7, r7, #1
	cmp r7, #4
	blt _022CC728
_022CC74C:
	bl CPS_SocRelease
	cmp r6, #2
	bne _022CC780
	ldr r1, _022CC7DC ; =ov00_02325078
	mov r0, #1
	ldr r2, [r1, #0x4c]
	mov r2, r2, lsr #1
	str r2, [r5]
	ldr r2, [r1, #0x4c]
	add r2, r2, r2, lsl #1
	mov r2, r2, lsr #3
	str r2, [r1, #0x38]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022CC780:
	ldr r0, _022CC7DC ; =ov00_02325078
	cmp r4, #1
	ldr r1, [r0, #0x38]
	mov r1, r1, lsr #1
	str r1, [r0, #0x38]
	str r1, [r5]
	beq _022CC7A8
	cmp r4, #2
	beq _022CC7C8
	b _022CC7D4
_022CC7A8:
	cmp r1, #0x3c
	bhs _022CC7D4
	mov r1, #1
	str r1, [r5]
	ldr r1, [r0, #0x4c]
	mov r1, r1, lsr #3
	str r1, [r0, #0x38]
	b _022CC7D4
_022CC7C8:
	cmp r1, #0x3c
	movlo r0, #1
	strlo r0, [r5]
_022CC7D4:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022CC7DC: .word ov00_02325078
	arm_func_end dhcp_request_server

	arm_func_start dhcp_release_server
dhcp_release_server: ; 0x022CC7E0
	stmdb sp!, {r4, lr}
	bl CPS_SocUse
	bl CPS_SocDatagramMode
	ldr r1, _022CC844 ; =ov00_02325078
	mov r0, #0x44
	ldr r2, [r1, #0x20]
	mov r1, #0x43
	bl CPS_SocBind
	ldr r4, _022CC848 ; =ov00_023255CE
	mov r1, #7
	mov r0, r4
	mov r2, #0
	bl dhcp_setcommon
	mov r1, #0xff
	add r2, r0, #1
	strb r1, [r0]
	mov r0, #0
	mov r1, #0x12c
	sub r3, r2, r4
	bl pad_mem
	sub r1, r0, r4
	mov r0, r4
	bl CPS_SocWrite
	bl CPS_SocRelease
	ldmia sp!, {r4, pc}
	.align 2, 0
_022CC844: .word ov00_02325078
_022CC848: .word ov00_023255CE
	arm_func_end dhcp_release_server

	arm_func_start dns_skipname
dns_skipname: ; 0x022CC84C
	ldrb r2, [r0], #1
	cmp r2, #0
	bxeq lr
_022CC858:
	and r1, r2, #0xc0
	cmp r1, #0xc0
	addeq r0, r0, #1
	bxeq lr
	add r0, r0, r2
	ldrb r2, [r0], #1
	cmp r2, #0
	bne _022CC858
	bx lr
	arm_func_end dns_skipname

	arm_func_start resolve_common
resolve_common: ; 0x022CC87C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x40
	mov sb, r2
	mov r2, sb, lsl #8
	mov sl, r1
	orr r1, r2, sb, asr #8
	strh r1, [sp, #4]
	cmp sl, #0x20
	mov r6, #0
	movne r1, #1
	strneh r1, [sp, #6]
	ldreq r1, _022CCB1C ; =0x00001001
	strh r6, [sp, #0xa]
	streqh r1, [sp, #6]
	mov r1, #0x100
	strh r1, [sp, #8]
	add r1, sp, #0x10
	strh r6, [sp, #0xc]
	strh r6, [sp, #0xe]
	str r6, [sp]
	ldrb r7, [r0], #1
	mov fp, r3
	ldr r8, [sp, #0x68]
	add r2, r1, #1
	cmp r7, #0
	beq _022CC944
	mov r4, r6
	add r5, sp, #4
	mov r3, r6
_022CC8F0:
	cmp r7, #0x2e
	beq _022CC920
	sub r6, r2, r5
	cmp r6, #0x3c
	addge sp, sp, #0x40
	mvnge r0, #0
	ldmgeia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r6, r4, #1
	mov r4, r6
	str r6, [sp]
	strb r7, [r2], #1
	b _022CC938
_022CC920:
	strb r6, [r1]
	mov r1, r2
	mov r4, r3
	mov r6, r3
	str r3, [sp]
	add r2, r2, #1
_022CC938:
	ldrb r7, [r0], #1
	cmp r7, #0
	bne _022CC8F0
_022CC944:
	ldr r0, [sp]
	mov r3, #0
	strb r0, [r1]
	strb r3, [r2]
	mov r0, sl, lsr #8
	strb r0, [r2, #1]
	strb sl, [r2, #2]
	strb r3, [r2, #3]
	mov r3, #1
	add r0, sp, #4
	add r1, r2, #5
	sub r1, r1, r0
	strb r3, [r2, #4]
	bl CPS_SocWrite
	mov r4, #0
	bl OS_GetTick
	mov r5, r0, lsr #0x10
	orr r5, r5, r1, lsl #16
	b _022CCADC
_022CC990:
	bl CPS_SocGetLength
	cmp r0, #0
	bne _022CC9A4
	bl yield_thread
	b _022CCADC
_022CC9A4:
	add r0, sp, #0
	bl CPS_SocRead
	ldr r1, [sp]
	cmp r1, #0xc
	bls _022CCAD4
	ldrh r3, [r0]
	mov r2, r3, lsl #8
	orr r2, r2, r3, asr #8
	mov r2, r2, lsl #0x10
	cmp sb, r2, lsr #16
	bne _022CCAD4
	ldrb r2, [r0, #3]
	and r2, r2, #0xf
	cmp r2, #3
	mvneq r4, #0
	beq _022CCAD4
	cmp r2, #0
	bne _022CCAD4
	ldrb r3, [r0, #4]
	ldrb r2, [r0, #5]
	add r6, r0, r1
	add r0, r0, #0xc
	orr r1, r2, r3, lsl #8
	mov r1, r1, lsl #0x10
	movs r1, r1, lsr #0x10
	sub r7, r1, #1
	beq _022CCA24
_022CCA10:
	bl dns_skipname
	cmp r7, #0
	add r0, r0, #4
	sub r7, r7, #1
	bne _022CCA10
_022CCA24:
	cmp r0, r6
	bhs _022CCAD4
_022CCA2C:
	bl dns_skipname
	ldrb r7, [r0, #8]
	ldrb r1, [r0, #9]
	ldrb r3, [r0]
	ldrb r2, [r0, #1]
	orr r1, r1, r7, lsl #8
	mov r1, r1, lsl #0x10
	orr r2, r2, r3, lsl #8
	mov r2, r2, lsl #0x10
	cmp sl, r2, lsr #16
	mov r2, r1, lsr #0x10
	bne _022CCAC4
	cmp sl, #0xc
	beq _022CCAA4
	add r4, r0, #8
	add r0, r0, #6
	add r6, r4, r2
	add r1, r0, r2
	ldrb r3, [r0, r2]
	ldrb r0, [r1, #1]
	ldrb r2, [r4, r2]
	ldrb r1, [r6, #1]
	orr r0, r0, r3, lsl #8
	mov r0, r0, lsl #0x10
	orr r1, r1, r2, lsl #8
	mov r1, r1, lsl #0x10
	mov r2, r0, lsr #0x10
	mov r0, r1, lsr #0x10
	orr r4, r0, r2, lsl #16
	b _022CCAD4
_022CCAA4:
	cmp r2, r8
	movhi r4, #2
	bhi _022CCAD4
	mov r1, fp
	add r0, r0, #0xa
	bl MI_CpuCopy8
	mov r4, #1
	b _022CCAD4
_022CCAC4:
	add r1, r2, #0xa
	add r0, r0, r1
	cmp r0, r6
	blo _022CCA2C
_022CCAD4:
	ldr r0, [sp]
	bl CPS_SocConsume
_022CCADC:
	ldr r0, _022CCB20 ; =ov00_02325078
	ldr r0, [r0, #0x48]
	blx r0
	cmp r0, #0
	beq _022CCB10
	cmp r4, #0
	bne _022CCB10
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	sub r0, r0, r5
	cmp r0, #0xf
	blt _022CC990
_022CCB10:
	mov r0, r4
	add sp, sp, #0x40
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022CCB1C: .word 0x00001001
_022CCB20: .word ov00_02325078
	arm_func_end resolve_common

	arm_func_start strtol10
strtol10: ; 0x022CCB24
	str r0, [r1]
	mov ip, #0
	mov r2, #0xa
_022CCB30:
	ldrb r3, [r0]
	sub r3, r3, #0x30
	and r3, r3, #0xff
	cmp r3, #9
	mlals ip, r2, ip, r3
	addls r0, r0, #1
	strls r0, [r1]
	bls _022CCB30
	mov r0, ip
	bx lr
	arm_func_end strtol10

	arm_func_start rawip
rawip: ; 0x022CCB58
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	mov r5, #0
	mov r8, r0
	mov r7, r1
	mov r6, r5
	add r4, sp, #0
_022CCB74:
	mov r0, r8
	mov r1, r4
	bl strtol10
	ldr r2, [sp]
	cmp r8, r2
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r8, r2
	cmp r0, #0xff
	bhi _022CCBC8
	cmp r6, #3
	ldrneb r1, [r2]
	addne r8, r2, #1
	cmpne r1, #0x2e
	bne _022CCBC8
	cmp r6, #3
	bne _022CCBD4
	ldrb r1, [r8]
	cmp r1, #0
	beq _022CCBD4
_022CCBC8:
	add sp, sp, #4
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022CCBD4:
	add r6, r6, #1
	cmp r6, #4
	orr r5, r0, r5, lsl #8
	blt _022CCB74
	str r5, [r7]
	mov r0, #1
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	arm_func_end rawip

	arm_func_start resolve_sub
resolve_sub: ; 0x022CCBF4
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	movs r5, r1
	mov r6, r0
	mov r4, r2
	addeq sp, sp, #4
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	bl CPS_SocUse
	bl CPS_SocDatagramMode
	mov r2, r5
	mov r0, #0
	mov r1, #0x35
	bl CPS_SocBind
	mov r0, r6
	mov r2, r4
	mov r3, #0
	str r3, [sp]
	mov r1, #1
	bl resolve_common
	mov r4, r0
	bl CPS_SocRelease
	mov r0, r4
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end resolve_sub

	arm_func_start CPS_Resolve
CPS_Resolve: ; 0x022CCC58
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	ldr r2, _022CCD88 ; =ov00_02325078
	mov r6, #0
	ldr r5, [r2, #0x70]
	ldr r3, [r2, #0x68]
	ldr r1, [r2, #0x6c]
	umull r8, r7, r5, r3
	ldr sb, [r2, #0x78]
	mla r7, r5, r1, r7
	ldr r4, [r2, #0x74]
	adds fp, sb, r8
	mla r7, r4, r3, r7
	ldr r8, [r2, #0x7c]
	umull r3, r1, r5, fp
	adc sl, r8, r7
	mla r1, r5, sl, r1
	str fp, [r2, #0x68]
	mov r7, r6, lsl #0x10
	adds r5, sb, r3
	mla r1, r4, fp, r1
	str sl, [r2, #0x6c]
	orr r7, r7, sl, lsr #16
	adc r4, r8, r1
	mov r3, r6, lsl #0x10
	str r5, [r2, #0x68]
	orr r3, r3, r4, lsr #16
	add r1, sp, #8
	mov sl, r0
	strh r7, [sp, #2]
	str r4, [r2, #0x6c]
	strh r3, [sp, #4]
	bl rawip
	cmp r0, #0
	ldrne r0, [sp, #8]
	addne sp, sp, #0xc
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, #1
	mov fp, r6
	ldr r7, _022CCD8C ; =ov00_023250D8
	strb r0, [sp]
	strb r0, [sp, #1]
	add r6, sp, #2
	mov r5, fp
	mvn r4, #0
_022CCD0C:
	mov r8, #0
	add sb, sp, #0
_022CCD14:
	ldrb r0, [sb]
	cmp r0, #0
	beq _022CCD4C
	mov r0, r8, lsl #1
	ldrh r2, [r6, r0]
	ldr r1, [r7, r8, lsl #2]
	mov r0, sl
	bl resolve_sub
	cmp r0, #0
	str r0, [sp, #8]
	cmpne r0, r4
	bne _022CCD68
	cmp r0, r4
	streqb r5, [sb]
_022CCD4C:
	add r8, r8, #1
	cmp r8, #2
	add sb, sb, #1
	blt _022CCD14
	add fp, fp, #1
	cmp fp, #3
	blt _022CCD0C
_022CCD68:
	ldr r1, [sp, #8]
	mvn r0, #0
	cmp r1, r0
	moveq r0, #0
	streq r0, [sp, #8]
	ldr r0, [sp, #8]
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022CCD88: .word ov00_02325078
_022CCD8C: .word ov00_023250D8
	arm_func_end CPS_Resolve

    ; NitroWiFi: libsoc.a

