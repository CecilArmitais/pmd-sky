	.include "asm/macros.inc"
	.include "include/dwcauth_dwc_nastime.inc"

	.text

	arm_func_start DWC_Auth_SetNasTimeDiff
DWC_Auth_SetNasTimeDiff: ; 0x022DF6F4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x3c
	mov r6, r0
	bl strlen
	mov r4, r0
	ldr r0, _022DF900 ; =ov00_02319298
	bl strlen
	cmp r4, r0
	ldreqsb r0, [r6, #7]
	cmpeq r0, #0x20
	ldreqsb r0, [r6, #0xb]
	cmpeq r0, #0x20
	ldreqsb r0, [r6, #0x10]
	cmpeq r0, #0x20
	ldreqsb r0, [r6, #0x13]
	cmpeq r0, #0x3a
	ldreqsb r0, [r6, #0x16]
	cmpeq r0, #0x3a
	ldreqsb r0, [r6, #0x19]
	cmpeq r0, #0x20
	bne _022DF8F4
	add r0, sp, #0x2c
	add r1, sp, #0x20
	bl RTC_GetDateTime
	cmp r0, #0
	bne _022DF8F4
	add r0, sp, #0x2c
	add r1, sp, #0x20
	bl RTC_ConvertDateTimeToSecond
	mov r4, r0
	mov r5, r1
	mvn r0, #0
	cmp r5, r0
	cmpeq r4, r0
	beq _022DF8F4
	add r0, sp, #0
	mov r1, r6
	bl strcpy
	mov r2, #0
	ldr r1, _022DF904 ; =_022BCA70
	add r0, sp, #0xc
	strb r2, [sp, #7]
	strb r2, [sp, #0xb]
	strb r2, [sp, #0x10]
	strb r2, [sp, #0x13]
	strb r2, [sp, #0x16]
	strb r2, [sp, #0x19]
	str r2, [r1]
	bl atoi
	ldr r1, _022DF904 ; =_022BCA70
	str r0, [sp, #0x2c]
	ldr r1, [r1]
	cmp r1, #0x22
	beq _022DF8F4
	sub r1, r0, #0x7d0
	mov r0, #0xd
	ldr r7, _022DF908 ; =ov00_02319268
	str r1, [sp, #0x2c]
	str r0, [sp, #0x30]
	mov r8, #0
	add r6, sp, #8
_022DF7E8:
	ldr r0, [r7, r8, lsl #2]
	mov r1, r6
	bl strcmp
	cmp r0, #0
	addeq r0, r8, #1
	streq r0, [sp, #0x30]
	beq _022DF810
	add r8, r8, #1
	cmp r8, #0xc
	blt _022DF7E8
_022DF810:
	ldr r0, [sp, #0x30]
	cmp r0, #0xc
	bhi _022DF8F4
	ldr r1, _022DF904 ; =_022BCA70
	mov r2, #0
	add r0, sp, #5
	str r2, [r1]
	bl atoi
	ldr r1, _022DF904 ; =_022BCA70
	str r0, [sp, #0x34]
	ldr r0, [r1]
	cmp r0, #0x22
	beq _022DF8F4
	mov r2, #0
	add r0, sp, #0x11
	str r2, [r1]
	bl atoi
	ldr r1, _022DF904 ; =_022BCA70
	str r0, [sp, #0x20]
	ldr r0, [r1]
	cmp r0, #0x22
	beq _022DF8F4
	mov r2, #0
	add r0, sp, #0x14
	str r2, [r1]
	bl atoi
	ldr r1, _022DF904 ; =_022BCA70
	str r0, [sp, #0x24]
	ldr r0, [r1]
	cmp r0, #0x22
	beq _022DF8F4
	mov r2, #0
	add r0, sp, #0x17
	str r2, [r1]
	bl atoi
	ldr r1, _022DF904 ; =_022BCA70
	str r0, [sp, #0x28]
	ldr r0, [r1]
	cmp r0, #0x22
	beq _022DF8F4
	add r0, sp, #0x2c
	add r1, sp, #0x20
	bl RTC_ConvertDateTimeToSecond
	mvn r2, #0
	cmp r1, r2
	cmpeq r0, r2
	beq _022DF8F4
	ldr r2, _022DF90C ; =ov00_02326D54
	subs r0, r4, r0
	str r0, [r2, #0xc]
	sbc r0, r5, r1
	str r0, [r2, #0x10]
	stmib r2, {r4, r5}
	mov r0, #1
	str r0, [r2]
	add sp, sp, #0x3c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022DF8F4:
	mov r0, #0
	add sp, sp, #0x3c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022DF900: .word ov00_02319298
_022DF904: .word _022BCA70
_022DF908: .word ov00_02319268
_022DF90C: .word ov00_02326D54
	arm_func_end DWC_Auth_SetNasTimeDiff

