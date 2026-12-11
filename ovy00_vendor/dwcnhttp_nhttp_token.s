	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_token.inc"

	.text

	arm_func_start NHTTPi_getUrlEncodedSize
NHTTPi_getUrlEncodedSize: ; 0x022F41DC
	ldrsb r2, [r0], #1
	mov r1, #0
	cmp r2, #0
	beq _022F423C
_022F41EC:
	cmp r2, #0x30
	blt _022F41FC
	cmp r2, #0x39
	ble _022F4224
_022F41FC:
	cmp r2, #0x41
	blt _022F420C
	cmp r2, #0x5a
	ble _022F4224
_022F420C:
	cmp r2, #0x61
	blt _022F421C
	cmp r2, #0x7a
	ble _022F4224
_022F421C:
	cmp r2, #0x20
	bne _022F422C
_022F4224:
	add r1, r1, #1
	b _022F4230
_022F422C:
	add r1, r1, #3
_022F4230:
	ldrsb r2, [r0], #1
	cmp r2, #0
	bne _022F41EC
_022F423C:
	mov r0, r1
	bx lr
	arm_func_end NHTTPi_getUrlEncodedSize

	arm_func_start NHTTPi_encodeUrlChar
NHTTPi_encodeUrlChar: ; 0x022F4244
	cmp r1, #0x20
	bne _022F425C
	mov r1, #0x2b
	strb r1, [r0]
	mov r0, #1
	bx lr
_022F425C:
	cmp r1, #0x30
	blt _022F426C
	cmp r1, #0x39
	ble _022F428C
_022F426C:
	cmp r1, #0x41
	blt _022F427C
	cmp r1, #0x5a
	ble _022F428C
_022F427C:
	cmp r1, #0x61
	blt _022F4298
	cmp r1, #0x7a
	bgt _022F4298
_022F428C:
	strb r1, [r0]
	mov r0, #1
	bx lr
_022F4298:
	mov r2, r1, asr #4
	and r3, r2, #0xf
	mov r2, #0x25
	strb r2, [r0]
	cmp r3, #0xa
	addlt r2, r3, #0x30
	addge r2, r3, #0x37
	and r1, r1, #0xf
	cmp r1, #0xa
	addlt r1, r1, #0x30
	strb r2, [r0, #1]
	addge r1, r1, #0x37
	strb r1, [r0, #2]
	mov r0, #3
	bx lr
	arm_func_end NHTTPi_encodeUrlChar

	arm_func_start NHTTPi_strToHex
NHTTPi_strToHex: ; 0x022F42D4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	cmp r1, #8
	mvngt r0, #0
	ldmgtia sp!, {r4, r5, r6, r7, r8, pc}
	bne _022F42F8
	ldrsb r2, [r0]
	cmp r2, #0x37
	mvngt r0, #0
	ldmgtia sp!, {r4, r5, r6, r7, r8, pc}
_022F42F8:
	mov r5, #0
	mov r6, r5
	mov r7, r5
	cmp r1, #0
	ble _022F43B4
	mov lr, #1
	mov r3, lr
	mov ip, lr
	mov r4, r5
_022F431C:
	ldrsb r8, [r0, r5]
	mov r2, r4
	cmp r8, #0x41
	blt _022F4334
	cmp r8, #0x5a
	movle r2, lr
_022F4334:
	cmp r2, #0
	addne r8, r8, #0x20
	mov r2, r8, lsl #0x18
	mov r2, r2, asr #0x18
	cmp r2, #0x30
	blt _022F4364
	cmp r2, #0x39
	bgt _022F4364
	add r2, r2, r6, lsl #4
	mov r7, ip
	sub r6, r2, #0x30
	b _022F43A8
_022F4364:
	cmp r2, #0x61
	blt _022F4384
	cmp r2, #0x66
	bgt _022F4384
	add r2, r2, r6, lsl #4
	mov r7, r3
	sub r6, r2, #0x57
	b _022F43A8
_022F4384:
	cmp r7, #0
	beq _022F4398
	cmp r2, #0x20
	cmpne r2, #0
	beq _022F43B4
_022F4398:
	cmp r7, #0
	cmpeq r2, #0x20
	mvnne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
_022F43A8:
	add r5, r5, #1
	cmp r5, r1
	blt _022F431C
_022F43B4:
	mov r0, r6
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end NHTTPi_strToHex

	arm_func_start NHTTPi_strToInt
NHTTPi_strToInt: ; 0x022F43BC
	stmdb sp!, {r3, r4, r5, lr}
	cmp r1, #0xa
	mvngt r0, #0
	ldmgtia sp!, {r3, r4, r5, pc}
	mov lr, #0
	mov r4, lr
	mov r3, lr
	cmp r1, #0
	ble _022F444C
	mov ip, #1
	mov r2, #0xa
_022F43E8:
	cmp r3, #0
	ldrsb r5, [r0, lr]
	beq _022F4400
	cmp r5, #0x20
	cmpne r5, #0
	beq _022F444C
_022F4400:
	cmp r3, #0
	cmpeq r5, #0x20
	beq _022F4440
	cmp r5, #0x30
	blt _022F441C
	cmp r5, #0x39
	ble _022F4424
_022F441C:
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022F4424:
	mla r3, r4, r2, r5
	mov r5, r4
	sub r4, r3, #0x30
	cmp r5, r4
	mov r3, ip
	mvngt r0, #0
	ldmgtia sp!, {r3, r4, r5, pc}
_022F4440:
	add lr, lr, #1
	cmp lr, r1
	blt _022F43E8
_022F444C:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end NHTTPi_strToInt

	arm_func_start NHTTPi_intToStr
NHTTPi_intToStr: ; 0x022F4454
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x24
	ldr r6, _022F450C ; =ov00_02318430
	add r4, sp, #0
	mov sl, r0
	mov sb, r1
	ldmia r6!, {r0, r1, r2, r3}
	mov r5, r4
	stmia r4!, {r0, r1, r2, r3}
	ldmia r6!, {r0, r1, r2, r3}
	stmia r4!, {r0, r1, r2, r3}
	ldr r0, [r6]
	mov r7, #0
	str r0, [r4]
	mov r6, r7
	mov r1, r7
	mov fp, #1
	mov r4, #0x30
_022F449C:
	ldr r8, [r5, r6, lsl #2]
	cmp sb, r8
	blo _022F44D4
	mov r0, sb
	mov r1, r8
	bl _u32_div_f
	mul r2, r0, r8
	cmp sl, #0
	addne r0, r0, #0x30
	strneb r0, [sl, r7]
	mov r1, fp
	sub sb, sb, r2
	add r7, r7, #1
	b _022F44E8
_022F44D4:
	cmp r1, #0
	beq _022F44E8
	cmp sl, #0
	strneb r4, [sl, r7]
	add r7, r7, #1
_022F44E8:
	add r6, r6, #1
	cmp r6, #9
	blt _022F449C
	cmp sl, #0
	addne r0, sb, #0x30
	strneb r0, [sl, r7]
	add r0, r7, #1
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F450C: .word ov00_02318430
	arm_func_end NHTTPi_intToStr

	arm_func_start NHTTPi_compareToken
NHTTPi_compareToken: ; 0x022F4510
	stmdb sp!, {r4, r5, r6, lr}
	mov ip, #1
	mov r3, #0
	mov r2, ip
	mov lr, r3
	b _022F4540
_022F4528:
	cmp r5, #0
	cmpne r5, #0x20
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	add r0, r0, #1
	add r1, r1, #1
_022F4540:
	ldrsb r6, [r1]
	mov r4, lr
	cmp r6, #0x41
	blt _022F4558
	cmp r6, #0x5a
	movle r4, ip
_022F4558:
	ldrsb r5, [r0]
	cmp r4, #0
	addne r6, r6, #0x20
	mov r4, r3
	cmp r5, #0x41
	blt _022F4578
	cmp r5, #0x5a
	movle r4, r2
_022F4578:
	cmp r4, #0
	addne r4, r5, #0x20
	moveq r4, r5
	cmp r4, r6
	beq _022F4528
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end NHTTPi_compareToken

	arm_func_start NHTTPi_strtonum
NHTTPi_strtonum: ; 0x022F4594
	stmdb sp!, {r3, lr}
	mov ip, #0
	cmp r1, #0
	mov lr, ip
	sub r1, r1, #1
	beq _022F45F4
	mov r2, #0xa
_022F45B0:
	ldrsb r3, [r0]
	cmp r3, #0x20
	beq _022F45E4
	cmp r3, #0x30
	blt _022F45E4
	cmp r3, #0x39
	bgt _022F45E4
	mla r3, lr, r2, r3
	add ip, ip, #1
	cmp ip, #9
	sub lr, r3, #0x30
	mvngt r0, #0
	ldmgtia sp!, {r3, pc}
_022F45E4:
	cmp r1, #0
	add r0, r0, #1
	sub r1, r1, #1
	bne _022F45B0
_022F45F4:
	cmp ip, #0
	mvneq lr, #0
	mov r0, lr
	ldmia sp!, {r3, pc}
	arm_func_end NHTTPi_strtonum

	arm_func_start NHTTPi_memfind
NHTTPi_memfind: ; 0x022F4604
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	cmp r1, r3
	mvnlt r0, #0
	ldmltia sp!, {r4, r5, r6, r7, r8, pc}
	sub r1, r1, r3
	add r8, r1, #1
	cmp r8, #0
	mov r4, #0
	ble _022F4680
	ldrsb r7, [r2]
	mov lr, #1
_022F4630:
	ldrsb r1, [r0, r4]
	cmp r7, r1
	bne _022F4674
	mov r5, lr
	cmp r3, #1
	add r6, r0, r4
	ble _022F4668
_022F464C:
	ldrsb ip, [r6, r5]
	ldrsb r1, [r2, r5]
	cmp ip, r1
	bne _022F4668
	add r5, r5, #1
	cmp r5, r3
	blt _022F464C
_022F4668:
	cmp r5, r3
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
_022F4674:
	add r4, r4, #1
	cmp r4, r8
	blt _022F4630
_022F4680:
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end NHTTPi_memfind

	.rodata
ov00_02318430:
	.byte 0x00, 0xca, 0x9a, 0x3b, 0x00, 0xe1, 0xf5, 0x05, 0x80, 0x96, 0x98, 0x00, 0x40, 0x42, 0x0f, 0x00
	.byte 0xa0, 0x86, 0x01, 0x00, 0x10, 0x27, 0x00, 0x00, 0xe8, 0x03, 0x00, 0x00, 0x64, 0x00, 0x00, 0x00
	.byte 0x0a, 0x00, 0x00, 0x00
