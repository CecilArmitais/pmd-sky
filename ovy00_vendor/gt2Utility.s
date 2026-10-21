	.include "asm/macros.inc"
	.include "include/gt2Utility.inc"

	.text

	arm_func_start gt2AddressToString
gt2AddressToString: ; 0x02310BF4
	stmdb sp!, {r3, r4, r5, lr}
	movs r4, r2
	mov r5, r1
	bne _02310C20
	ldr r2, _02310C90 ; =ov00_02328E1C
	ldr r3, _02310C94 ; =ov00_02328E20
	ldr ip, [r2]
	mov r1, #0x16
	eor ip, ip, #1
	arm_func_end gt2AddressToString

	arm_func_start ov00_02310C18
ov00_02310C18: ; 0x02310C18
	mla r4, ip, r1, r3
	str ip, [r2]
_02310C20:
	cmp r0, #0
	beq _02310C68
	str r0, [sp]
	cmp r5, #0
	beq _02310C50
	bl SOC_InetNtoA
	mov r2, r0
	ldr r1, _02310C98 ; =ov00_0231BF04
	mov r0, r4
	mov r3, r5
	bl OS_SPrintf
	b _02310C88
_02310C50:
	bl SOC_InetNtoA
	mov r2, r0
	ldr r1, _02310C9C ; =ov00_0231BF0C
	mov r0, r4
	bl OS_SPrintf
	b _02310C88
_02310C68:
	cmp r5, #0
	moveq r0, #0
	streqb r0, [r4]
	beq _02310C88
	ldr r1, _02310CA0 ; =ov00_0231BF10
	mov r0, r4
	mov r2, r5
	bl OS_SPrintf
_02310C88:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02310C90: .word ov00_02328E1C
_02310C94: .word ov00_02328E20
_02310C98: .word ov00_0231BF04
_02310C9C: .word ov00_0231BF0C
_02310CA0: .word ov00_0231BF10
	arm_func_end ov00_02310C18

	arm_func_start gt2StringToAddress
gt2StringToAddress: ; 0x02310CA4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x104
	movs r8, r0
	mov r7, r1
	ldrnesb r1, [r8]
	mov r4, #0
	mov r6, r2
	cmpne r1, #0
	moveq r4, #0
	moveq r5, r4
	beq _02310DDC
	mov r1, #0x3a
	bl strchr
	movs r5, r0
	moveq r5, r4
	beq _02310D98
	cmp r5, r8
	moveq r8, r4
	beq _02310D10
	sub sb, r5, r8
	add r0, sp, #0
	mov r1, r8
	mov r2, sb
	bl memcpy
	add r8, sp, #0
	mov r0, r4
	strb r0, [r8, sb]
_02310D10:
	ldrsb r0, [r5, #1]
	add r3, r5, #1
	cmp r0, #0
	beq _02310D68
	ldr r1, _02310DF8 ; =_020AEDB0
	mov r2, #0
_02310D28:
	cmp r0, #0
	blt _02310D38
	cmp r0, #0x80
	blt _02310D40
_02310D38:
	mov r0, r2
	b _02310D4C
_02310D40:
	mov r0, r0, lsl #1
	ldrh r0, [r1, r0]
	and r0, r0, #8
_02310D4C:
	cmp r0, #0
	addeq sp, sp, #0x104
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldrsb r0, [r3, #1]!
	cmp r0, #0
	bne _02310D28
_02310D68:
	add r0, r5, #1
	bl atoi
	cmp r0, #0
	blt _02310D84
	ldr r1, _02310DFC ; =0x0000FFFF
	cmp r0, r1
	ble _02310D90
_02310D84:
	add sp, sp, #0x104
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02310D90:
	mov r0, r0, lsl #0x10
	mov r5, r0, lsr #0x10
_02310D98:
	cmp r8, #0
	beq _02310DDC
	mov r0, r8
	bl inet_addr
	mov r4, r0
	mvn r0, #0
	cmp r4, r0
	bne _02310DDC
	mov r0, r8
	bl SOC_GetHostByName
	cmp r0, #0
	addeq sp, sp, #0x104
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r0, [r0, #0xc]
	ldr r0, [r0]
	ldr r4, [r0]
_02310DDC:
	cmp r7, #0
	strne r4, [r7]
	cmp r6, #0
	strneh r5, [r6]
	mov r0, #1
	add sp, sp, #0x104
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_02310DF8: .word _020AEDB0
_02310DFC: .word 0x0000FFFF
	arm_func_end gt2StringToAddress

	arm_func_start gti2MessageCheck
gti2MessageCheck: ; 0x02310E00
	stmdb sp!, {r4, lr}
	ldr r2, [r0]
	mov r4, r1
	cmp r2, #0
	bne _02310E28
	ldr r2, _02310E4C ; =ov00_0231BF14
	mov r1, #0
	str r2, [r0]
	str r1, [r4]
	ldmia sp!, {r4, pc}
_02310E28:
	ldr r1, [r4]
	mvn r0, #0
	cmp r1, r0
	ldmneia sp!, {r4, pc}
	mov r0, r2
	bl strlen
	add r0, r0, #1
	str r0, [r4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_02310E4C: .word ov00_0231BF14
	arm_func_end gti2MessageCheck

