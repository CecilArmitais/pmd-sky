	.include "asm/macros.inc"
	.include "include/gpiInfo.inc"

	.text

	arm_func_start gpiIsValidDate
gpiIsValidDate: ; 0x02304938
	stmdb sp!, {r3, r4, r5, lr}
	cmp r0, #0
	cmpeq r1, #0
	cmpeq r2, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r0, #0
	cmpge r1, #0
	cmpge r2, #0
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	cmp r1, #0xc
	addls pc, pc, r1, lsl #2
	b _02304A40
_02304970: ; jump table
	b _023049A4 ; case 0
	b _023049B4 ; case 1
	b _023049D4 ; case 2
	b _023049B4 ; case 3
	b _023049C4 ; case 4
	b _023049B4 ; case 5
	b _023049C4 ; case 6
	b _023049B4 ; case 7
	b _023049B4 ; case 8
	b _023049C4 ; case 9
	b _023049B4 ; case 10
	b _023049C4 ; case 11
	b _023049B4 ; case 12
_023049A4:
	cmp r0, #0
	beq _02304A48
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_023049B4:
	cmp r0, #0x1f
	ble _02304A48
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_023049C4:
	cmp r0, #0x1e
	ble _02304A48
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_023049D4:
	mov r4, r2, lsr #0x1f
	rsb r3, r4, r2, lsl #30
	adds r3, r4, r3, ror #30
	bne _02304A00
	ldr ip, _02304A90 ; =0x51EB851F
	mov lr, #0x64
	smull r3, r5, ip, r2
	add r5, r4, r5, asr #5
	smull r3, ip, lr, r5
	subs r5, r2, r3
	bne _02304A20
_02304A00:
	ldr lr, _02304A90 ; =0x51EB851F
	mov r3, r2, lsr #0x1f
	smull ip, r4, lr, r2
	add r4, r3, r4, asr #7
	mov lr, #0x190
	smull r3, ip, lr, r4
	subs r4, r2, r3
	bne _02304A30
_02304A20:
	cmp r0, #0x1d
	ble _02304A48
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_02304A30:
	cmp r0, #0x1c
	ble _02304A48
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_02304A40:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_02304A48:
	ldr ip, _02304A94 ; =0x0000076C
	cmp r2, ip
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	add r3, ip, #0xb3
	cmp r2, r3
	movgt r0, #0
	ldmgtia sp!, {r3, r4, r5, pc}
	bne _02304A88
	cmp r1, #6
	movgt r0, #0
	ldmgtia sp!, {r3, r4, r5, pc}
	bne _02304A88
	cmp r0, #6
	movgt r0, #0
	ldmgtia sp!, {r3, r4, r5, pc}
_02304A88:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02304A90: .word 0x51EB851F
_02304A94: .word 0x0000076C
	arm_func_end gpiIsValidDate

	arm_func_start gpiDateToInt
gpiDateToInt: ; 0x02304A98
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov lr, r1, asr #0x18
	mov ip, r1, asr #0x10
	mov r1, r1, lsl #0x10
	and r5, ip, #0xff
	and r4, lr, #0xff
	mov sb, r0
	mov r6, r1, lsr #0x10
	mov r8, r2
	mov r0, r4
	mov r1, r5
	mov r2, r6
	mov r7, r3
	bl gpiIsValidDate
	cmp r0, #0
	bne _02304AEC
	ldr r1, _02304B04 ; =ov00_0231B458
	mov r0, sb
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_02304AEC:
	str r4, [r8]
	ldr r0, [sp, #0x20]
	str r5, [r7]
	str r6, [r0]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_02304B04: .word ov00_0231B458
	arm_func_end gpiDateToInt

	arm_func_start gpiInfoCacheToArg
gpiInfoCacheToArg: ; 0x02304B08
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	ldr r1, [r5]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #8]
	beq _02304B34
	add r0, r4, #8
	mov r2, #0x1f
	bl strzcpy
_02304B34:
	ldr r1, [r5, #4]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #0x27]
	beq _02304B54
	add r0, r4, #0x27
	mov r2, #0x15
	bl strzcpy
_02304B54:
	ldr r1, [r5, #8]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #0x3c]
	beq _02304B74
	add r0, r4, #0x3c
	mov r2, #0x33
	bl strzcpy
_02304B74:
	ldr r1, [r5, #0xc]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #0x6f]
	beq _02304B94
	add r0, r4, #0x6f
	mov r2, #0x1f
	bl strzcpy
_02304B94:
	ldr r1, [r5, #0x10]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #0x8e]
	beq _02304BB4
	add r0, r4, #0x8e
	mov r2, #0x1f
	bl strzcpy
_02304BB4:
	ldr r1, [r5, #0x14]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #0xad]
	beq _02304BD4
	add r0, r4, #0xad
	mov r2, #0x4c
	bl strzcpy
_02304BD4:
	ldr r3, [r5, #0x18]
	add r0, r4, #0x100
	add r1, r5, #0x1c
	mov r2, #0xb
	str r3, [r4, #0xfc]
	bl strzcpy
	add r0, r4, #0xb
	add r0, r0, #0x100
	add r1, r5, #0x27
	mov r2, #3
	bl strzcpy
	ldr r0, [r5, #0x2c]
	adds r1, r5, #0x34
	str r0, [r4, #0x110]
	ldr r0, [r5, #0x30]
	str r0, [r4, #0x114]
	moveq r0, #0
	streqb r0, [r4, #0x118]
	beq _02304C2C
	add r0, r4, #0x118
	mov r2, #0x80
	bl strzcpy
_02304C2C:
	ldr r0, [r5, #0xb4]
	str r0, [r4, #0x198]
	ldr r0, [r5, #0xb8]
	str r0, [r4, #0x19c]
	ldr r0, [r5, #0xbc]
	str r0, [r4, #0x1a0]
	ldr r0, [r5, #0xc0]
	str r0, [r4, #0x1a4]
	ldr r0, [r5, #0xc4]
	str r0, [r4, #0x1a8]
	ldr r1, [r5, #0xc8]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #0x1ac]
	beq _02304C74
	add r0, r4, #0x1ac
	mov r2, #0x33
	bl strzcpy
_02304C74:
	ldr r0, [r5, #0x18]
	str r0, [r4, #0xfc]
	ldr r0, [r5, #0x2c]
	str r0, [r4, #0x110]
	ldr r0, [r5, #0x30]
	str r0, [r4, #0x114]
	ldr r0, [r5, #0xb4]
	str r0, [r4, #0x198]
	ldr r0, [r5, #0xb8]
	str r0, [r4, #0x19c]
	ldr r0, [r5, #0xbc]
	str r0, [r4, #0x1a0]
	ldr r0, [r5, #0xc0]
	str r0, [r4, #0x1a4]
	ldr r0, [r5, #0xc4]
	str r0, [r4, #0x1a8]
	ldr r0, [r5, #0xcc]
	str r0, [r4, #0x1e0]
	ldr r0, [r5, #0xd0]
	str r0, [r4, #0x1e4]
	ldr r0, [r5, #0xd4]
	str r0, [r4, #0x1e8]
	ldr r0, [r5, #0xd8]
	str r0, [r4, #0x1ec]
	ldr r0, [r5, #0xdc]
	str r0, [r4, #0x1f0]
	ldr r0, [r5, #0xe0]
	str r0, [r4, #0x1f4]
	ldr r0, [r5, #0xe4]
	str r0, [r4, #0x1f8]
	ldr r0, [r5, #0xe8]
	str r0, [r4, #0x1fc]
	ldr r0, [r5, #0xec]
	str r0, [r4, #0x200]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gpiInfoCacheToArg

	arm_func_start gpiProcessGetInfo
gpiProcessGetInfo: ; 0x02304D00
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x268
	mov r4, r2
	mov sl, r0
	mov fp, r1
	mov r1, r4
	mov r2, #1
	ldr r6, [sl]
	bl gpiCheckForError
	cmp r0, #0
	addne sp, sp, #0x268
	movne r0, #4
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230546C ; =ov00_0231B468
	mov r0, r4
	mov r2, #4
	bl strncmp
	cmp r0, #0
	beq _02304D78
	ldr r2, _02305470 ; =ov00_0231B470
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x268
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02304D78:
	ldr r1, _02305474 ; =ov00_0231B4A0
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	bne _02304DC0
	ldr r2, _02305470 ; =ov00_0231B470
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x268
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02304DC0:
	add r0, sp, #0xec
	bl atoi
	mov sb, r0
	add r2, sp, #0x10
	mov r0, sl
	mov r1, sb
	bl gpiGetProfile
	mov r0, #0
	add r7, sp, #0x178
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r5, #7
_02304DF4:
	stmia r7!, {r0, r1, r2, r3}
	stmia r7!, {r0, r1, r2, r3}
	subs r5, r5, #1
	bne _02304DF4
	stmia r7!, {r0, r1, r2, r3}
	add r3, sp, #0xb8
	add r1, sp, #0x66
	add r2, sp, #0xcd
	add r5, sp, #0x85
	add r0, sp, #0x47
	str r3, [sp, #0x17c]
	add r3, sp, #0x12c
	str r1, [sp, #0x184]
	str r5, [sp, #0x180]
	add r5, sp, #0x14
	str r0, [sp, #0x188]
	str r3, [sp, #0x18c]
	ldr r1, _02305478 ; =ov00_0231B4AC
	mov r0, r4
	mov r3, #0x1f
	str r2, [sp, #0x178]
	str r5, [sp, #0x240]
	bl gpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x178]
	moveq r1, #0
	streqb r1, [r0]
	ldr r2, [sp, #0x17c]
	ldr r1, _0230547C ; =ov00_0231B4B4
	mov r0, r4
	mov r3, #0x15
	bl gpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x17c]
	moveq r1, #0
	streqb r1, [r0]
	ldr r2, [sp, #0x180]
	ldr r1, _02305480 ; =ov00_0231B4C4
	mov r0, r4
	mov r3, #0x33
	bl gpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x180]
	moveq r1, #0
	streqb r1, [r0]
	ldr r2, [sp, #0x184]
	ldr r1, _02305484 ; =ov00_0231B4CC
	mov r0, r4
	mov r3, #0x1f
	bl gpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x184]
	moveq r1, #0
	streqb r1, [r0]
	ldr r2, [sp, #0x188]
	ldr r1, _02305488 ; =ov00_0231B4D8
	mov r0, r4
	mov r3, #0x1f
	bl gpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x188]
	moveq r1, #0
	streqb r1, [r0]
	ldr r1, _0230548C ; =ov00_0231B4E4
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	mvneq r0, #0
	streq r0, [sp, #0x190]
	beq _02304F20
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x190]
_02304F20:
	ldr r2, [sp, #0x18c]
	ldr r1, _02305490 ; =ov00_0231B4F0
	mov r0, r4
	mov r3, #0x4c
	bl gpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x18c]
	moveq r1, #0
	streqb r1, [r0]
	ldr r1, _02305494 ; =ov00_0231B4FC
	add r2, sp, #0x194
	mov r0, r4
	mov r3, #0xb
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	add r2, sp, #0x100
	streqb r0, [sp, #0x194]
	ldr r1, _02305498 ; =ov00_0231B508
	add r2, r2, #0x9f
	mov r0, r4
	mov r3, #3
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streqb r0, [sp, #0x19f]
	ldr r1, _0230549C ; =ov00_0231B518
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x1a4]
	beq _02304FBC
	add r0, sp, #0xec
	bl atof
	bl _d2f
	str r0, [sp, #0x1a4]
_02304FBC:
	ldr r1, _023054A0 ; =ov00_0231B520
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x1a8]
	beq _02304FF0
	add r0, sp, #0xec
	bl atof
	bl _d2f
	str r0, [sp, #0x1a8]
_02304FF0:
	ldr r1, _023054A4 ; =ov00_0231B528
	add r2, sp, #0x1ac
	mov r0, r4
	mov r3, #0x80
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streqb r0, [sp, #0x1ac]
	ldr r1, _023054A8 ; =ov00_0231B530
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	bne _02305040
	mov r0, #0
	str r0, [sp, #0x22c]
	str r0, [sp, #0x230]
	str r0, [sp, #0x234]
	b _02305070
_02305040:
	add r0, sp, #0xec
	bl atoi
	add r5, sp, #0x234
	mov r1, r0
	add r2, sp, #0x22c
	add r3, sp, #0x230
	mov r0, sl
	str r5, [sp]
	bl gpiDateToInt
	cmp r0, #0
	addne sp, sp, #0x268
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02305070:
	ldr r1, _023054AC ; =ov00_0231B53C
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	ldreq r0, _023054B0 ; =0x00000502
	streq r0, [sp, #0x238]
	beq _023050BC
	ldrsb r0, [sp, #0xec]
	cmp r0, #0x30
	moveq r0, #0x500
	streq r0, [sp, #0x238]
	beq _023050BC
	cmp r0, #0x31
	ldreq r0, _023054B4 ; =0x00000501
	streq r0, [sp, #0x238]
	ldrne r0, _023054B0 ; =0x00000502
	strne r0, [sp, #0x238]
_023050BC:
	ldr r1, _023054B8 ; =ov00_0231B544
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	mvneq r0, #0
	streq r0, [sp, #0x23c]
	beq _023050EC
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x23c]
_023050EC:
	ldr r2, [sp, #0x240]
	ldr r1, _023054BC ; =ov00_0231B54C
	mov r0, r4
	mov r3, #0x33
	bl gpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x240]
	moveq r1, #0
	streqb r1, [r0]
	ldr r1, _023054C0 ; =ov00_0231B554
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x244]
	beq _02305140
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x244]
_02305140:
	ldr r1, _023054C4 ; =ov00_0231B55C
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x248]
	beq _02305170
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x248]
_02305170:
	ldr r1, _023054C8 ; =ov00_0231B564
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x24c]
	beq _023051A0
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x24c]
_023051A0:
	ldr r1, _023054CC ; =ov00_0231B56C
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x250]
	beq _023051D0
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x250]
_023051D0:
	ldr r1, _023054D0 ; =ov00_0231B574
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x254]
	beq _02305200
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x254]
_02305200:
	ldr r1, _023054D4 ; =ov00_0231B57C
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x258]
	beq _02305230
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x258]
_02305230:
	ldr r1, _023054D8 ; =ov00_0231B584
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x25c]
	beq _02305260
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x25c]
_02305260:
	ldr r1, _023054DC ; =ov00_0231B58C
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x260]
	beq _02305290
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x260]
_02305290:
	ldr r1, _023054E0 ; =ov00_0231B594
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x264]
	beq _023052C0
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x264]
_023052C0:
	ldr r1, _023054E4 ; =ov00_0231B59C
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl gpiValueForKey
	cmp r0, #0
	bne _02305308
	ldr r2, _02305470 ; =ov00_0231B470
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x268
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02305308:
	ldr r7, [r6, #0x5d4]
	ldr r8, [r6, #0x100]
	cmp r7, #0
	beq _02305364
	mov r5, #0x66
	mov r4, #1
_02305320:
	ldr r0, [r7, #0x10]
	cmp r0, sb
	ldreq r0, [r7]
	cmpeq r0, #0x65
	bne _02305358
	ldr r0, [sp, #0x10]
	cmp r0, #0
	bne _02305350
	mov r0, sl
	mov r1, sb
	bl gpiProfileListAdd
	str r0, [sp, #0x10]
_02305350:
	mov r8, r4
	str r5, [r7]
_02305358:
	ldr r7, [r7, #0x4c]
	cmp r7, #0
	bne _02305320
_02305364:
	ldr r0, [sp, #0x10]
	cmp r0, #0
	bne _0230538C
	ldr r0, [r6, #0x100]
	cmp r0, #0
	beq _0230538C
	mov r0, sl
	mov r1, sb
	bl gpiProfileListAdd
	str r0, [sp, #0x10]
_0230538C:
	cmp r8, #0
	beq _023053BC
	ldr r0, [sp, #0x10]
	ldr r0, [r0, #0x1c]
	bl gsifree
	ldr r1, [sp, #0x10]
	mov r2, #0
	add r0, sp, #0xec
	str r2, [r1, #0x1c]
	bl goastrdup
	ldr r1, [sp, #0x10]
	str r0, [r1, #0x1c]
_023053BC:
	ldr r0, [r6, #0x100]
	cmp r0, #0
	beq _023053D8
	ldr r1, [sp, #0x10]
	add r2, sp, #0x178
	mov r0, sl
	bl gpiSetInfoCache
_023053D8:
	ldr r1, [fp, #0xc]
	ldr r0, [fp, #0x10]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	beq _02305454
	mov r0, #0x204
	bl gsimalloc
	movs r4, r0
	bne _02305418
	ldr r1, _023054E8 ; =ov00_0231B5A4
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0x268
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02305418:
	add r0, sp, #0x178
	mov r1, r4
	bl gpiInfoCacheToArg
	mov r2, #0
	stmia r4, {r2, sb}
	str fp, [sp]
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, sl
	mov r3, r4
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x268
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02305454:
	mov r0, sl
	mov r1, fp
	bl gpiRemoveOperation
	mov r0, #0
	add sp, sp, #0x268
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0230546C: .word ov00_0231B468
_02305470: .word ov00_0231B470
_02305474: .word ov00_0231B4A0
_02305478: .word ov00_0231B4AC
_0230547C: .word ov00_0231B4B4
_02305480: .word ov00_0231B4C4
_02305484: .word ov00_0231B4CC
_02305488: .word ov00_0231B4D8
_0230548C: .word ov00_0231B4E4
_02305490: .word ov00_0231B4F0
_02305494: .word ov00_0231B4FC
_02305498: .word ov00_0231B508
_0230549C: .word ov00_0231B518
_023054A0: .word ov00_0231B520
_023054A4: .word ov00_0231B528
_023054A8: .word ov00_0231B530
_023054AC: .word ov00_0231B53C
_023054B0: .word 0x00000502
_023054B4: .word 0x00000501
_023054B8: .word ov00_0231B544
_023054BC: .word ov00_0231B54C
_023054C0: .word ov00_0231B554
_023054C4: .word ov00_0231B55C
_023054C8: .word ov00_0231B564
_023054CC: .word ov00_0231B56C
_023054D0: .word ov00_0231B574
_023054D4: .word ov00_0231B57C
_023054D8: .word ov00_0231B584
_023054DC: .word ov00_0231B58C
_023054E0: .word ov00_0231B594
_023054E4: .word ov00_0231B59C
_023054E8: .word ov00_0231B5A4
	arm_func_end gpiProcessGetInfo

	arm_func_start gpiAddLocalInfo
gpiAddLocalInfo: ; 0x023054EC
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r4, [r6]
	mov r5, r1
	ldr r2, [r4, #0x5e8]
	cmp r2, #0
	ble _02305568
	ldr r2, _023055C4 ; =ov00_0231B5B4
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r6
	mov r1, r5
	bl gpiAppendIntToBuffer
	ldr r2, [r4, #0x5e0]
	mov r0, r6
	mov r1, r5
	bl gpiAppendStringToBuffer
	ldr r2, _023055C8 ; =ov00_0231B5CC
	mov r0, r6
	mov r1, r5
	bl gpiAppendStringToBuffer
	mov r0, r6
	mov r1, r5
	ldr r2, [r4, #0x1a4]
	bl gpiAppendIntToBuffer
	mov r0, r6
	mov r1, r5
	ldr r2, _023055CC ; =ov00_0231B5D8
	bl gpiAppendStringToBuffer
	mov r0, #0
	str r0, [r4, #0x5e8]
_02305568:
	ldr r0, [r4, #0x5f8]
	cmp r0, #0
	ble _023055BC
	ldr r2, _023055D0 ; =ov00_0231B5E0
	mov r0, r6
	mov r1, r5
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r6
	mov r1, r5
	bl gpiAppendIntToBuffer
	ldr r2, [r4, #0x5f0]
	mov r0, r6
	mov r1, r5
	bl gpiAppendStringToBuffer
	ldr r2, _023055CC ; =ov00_0231B5D8
	mov r0, r6
	mov r1, r5
	bl gpiAppendStringToBuffer
	mov r0, #0
	str r0, [r4, #0x5f8]
_023055BC:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_023055C4: .word ov00_0231B5B4
_023055C8: .word ov00_0231B5CC
_023055CC: .word ov00_0231B5D8
_023055D0: .word ov00_0231B5E0
	arm_func_end gpiAddLocalInfo

	arm_func_start gpiSendLocalInfo
gpiSendLocalInfo: ; 0x023055D4
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r4, [r6]
	mov r5, r2
	mov r2, r1
	add r1, r4, #0x5e0
	bl gpiAppendStringToBuffer
	cmp r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r2, r5
	add r1, r4, #0x5e0
	bl gpiAppendStringToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gpiSendLocalInfo

	arm_func_start gpiSendUserInfo
gpiSendUserInfo: ; 0x02305614
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r4, [r6]
	mov r5, r2
	mov r2, r1
	add r1, r4, #0x5f0
	bl gpiAppendStringToBuffer
	cmp r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r2, r5
	add r1, r4, #0x5f0
	bl gpiAppendStringToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gpiSendUserInfo

	arm_func_start gpiSetInfoi
gpiSetInfoi: ; 0x02305654
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	sub r1, r1, #6
	sub r1, r1, #0x700
	mov r4, r0
	cmp r1, #0x18
	addls pc, pc, r1, lsl #2
	b _02305A98
_02305674: ; jump table
	b _023057AC ; case 0
	b _02305A98 ; case 1
	b _023056D8 ; case 2
	b _02305A98 ; case 3
	b _02305A98 ; case 4
	b _02305720 ; case 5
	b _023057D8 ; case 6
	b _02305804 ; case 7
	b _02305830 ; case 8
	b _02305A98 ; case 9
	b _02305868 ; case 10
	b _02305A98 ; case 11
	b _023058A0 ; case 12
	b _023058D8 ; case 13
	b _02305904 ; case 14
	b _02305930 ; case 15
	b _02305A98 ; case 16
	b _02305A98 ; case 17
	b _02305964 ; case 18
	b _02305990 ; case 19
	b _023059BC ; case 20
	b _023059E8 ; case 21
	b _02305A14 ; case 22
	b _02305A40 ; case 23
	b _02305A6C ; case 24
_023056D8:
	cmp r2, #0
	bge _023056F4
	ldr r1, _02305ABC ; =ov00_0231B5F4
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #2
	ldmia sp!, {r4, pc}
_023056F4:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305AC4 ; =ov00_0231B4FC
	add r2, sp, #0
	mov r0, r4
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305720:
	cmp r2, #0x500
	beq _02305744
	ldr r1, _02305AC8 ; =0x00000501
	cmp r2, r1
	beq _02305760
	add r1, r1, #1
	cmp r2, r1
	beq _0230577C
	b _02305798
_02305744:
	ldr r1, _02305ACC ; =ov00_0231B53C
	ldr r2, _02305AD0 ; =ov00_0231B60C
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305760:
	ldr r1, _02305ACC ; =ov00_0231B53C
	ldr r2, _02305AD4 ; =ov00_0231B610
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_0230577C:
	ldr r1, _02305ACC ; =ov00_0231B53C
	ldr r2, _02305AD8 ; =ov00_0231B614
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305798:
	ldr r1, _02305ADC ; =ov00_0231B618
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #2
	ldmia sp!, {r4, pc}
_023057AC:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305AE0 ; =ov00_0231B4E4
	add r2, sp, #0
	mov r0, r4
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_023057D8:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305AE4 ; =ov00_0231B628
	add r2, sp, #0
	mov r0, r4
	bl gpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305804:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305AE8 ; =ov00_0231B638
	add r2, sp, #0
	mov r0, r4
	bl gpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305830:
	mov r0, r2, asr #3
	add r2, r2, r0, lsr #28
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	mov r2, r2, asr #4
	bl OS_SPrintf
	ldr r1, _02305AEC ; =ov00_0231B644
	add r2, sp, #0
	mov r0, r4
	bl gpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305868:
	mov r0, r2, asr #1
	add r2, r2, r0, lsr #30
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	mov r2, r2, asr #2
	bl OS_SPrintf
	ldr r1, _02305AF0 ; =ov00_0231B650
	add r2, sp, #0
	mov r0, r4
	bl gpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_023058A0:
	mov r0, r2, asr #1
	add r2, r2, r0, lsr #30
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	mov r2, r2, asr #2
	bl OS_SPrintf
	ldr r1, _02305AF4 ; =ov00_0231B660
	add r2, sp, #0
	mov r0, r4
	bl gpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_023058D8:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305AF8 ; =ov00_0231B670
	add r2, sp, #0
	mov r0, r4
	bl gpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305904:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305AFC ; =ov00_0231B680
	add r2, sp, #0
	mov r0, r4
	bl gpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305930:
	ldr r1, _02305AC0 ; =ov00_0231B608
	cmp r2, #0
	movne r2, #1
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B00 ; =ov00_0231B694
	add r2, sp, #0
	mov r0, r4
	bl gpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305964:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B04 ; =ov00_0231B554
	add r2, sp, #0
	mov r0, r4
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305990:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B08 ; =ov00_0231B55C
	add r2, sp, #0
	mov r0, r4
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_023059BC:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B0C ; =ov00_0231B564
	add r2, sp, #0
	mov r0, r4
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_023059E8:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B10 ; =ov00_0231B56C
	add r2, sp, #0
	mov r0, r4
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305A14:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B14 ; =ov00_0231B574
	add r2, sp, #0
	mov r0, r4
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305A40:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B18 ; =ov00_0231B57C
	add r2, sp, #0
	mov r0, r4
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305A6C:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B1C ; =ov00_0231B584
	add r2, sp, #0
	mov r0, r4
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305A98:
	ldr r1, _02305B20 ; =ov00_0231B6A4
	mov r0, r4
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #2
	ldmia sp!, {r4, pc}
_02305AB0:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_02305ABC: .word ov00_0231B5F4
_02305AC0: .word ov00_0231B608
_02305AC4: .word ov00_0231B4FC
_02305AC8: .word 0x00000501
_02305ACC: .word ov00_0231B53C
_02305AD0: .word ov00_0231B60C
_02305AD4: .word ov00_0231B610
_02305AD8: .word ov00_0231B614
_02305ADC: .word ov00_0231B618
_02305AE0: .word ov00_0231B4E4
_02305AE4: .word ov00_0231B628
_02305AE8: .word ov00_0231B638
_02305AEC: .word ov00_0231B644
_02305AF0: .word ov00_0231B650
_02305AF4: .word ov00_0231B660
_02305AF8: .word ov00_0231B670
_02305AFC: .word ov00_0231B680
_02305B00: .word ov00_0231B694
_02305B04: .word ov00_0231B554
_02305B08: .word ov00_0231B55C
_02305B0C: .word ov00_0231B564
_02305B10: .word ov00_0231B56C
_02305B14: .word ov00_0231B574
_02305B18: .word ov00_0231B57C
_02305B1C: .word ov00_0231B584
_02305B20: .word ov00_0231B6A4
	arm_func_end gpiSetInfoi

	arm_func_start gpiSetInfos
gpiSetInfos: ; 0x02305B24
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x130
	mov r6, r0
	movs r5, r2
	ldr r4, [r6]
	bne _02305B50
	ldr r1, _02306284 ; =ov00_0231B6B4
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02305B50:
	sub r1, r1, #0x700
	cmp r1, #0x1e
	addls pc, pc, r1, lsl #2
	b _02306260
_02305B60: ; jump table
	b _02305BDC ; case 0
	b _02305C3C ; case 1
	b _02305CA0 ; case 2
	b _02305D08 ; case 3
	b _02305D7C ; case 4
	b _02305DAC ; case 5
	b _02305F30 ; case 6
	b _02305DDC ; case 7
	b _02305E0C ; case 8
	b _02305E3C ; case 9
	b _02306260 ; case 10
	b _02305E94 ; case 11
	b _02306260 ; case 12
	b _02305F60 ; case 13
	b _02305F88 ; case 14
	b _02305FB0 ; case 15
	b _02305FE0 ; case 16
	b _02306008 ; case 17
	b _02306038 ; case 18
	b _02306260 ; case 19
	b _02306060 ; case 20
	b _02306088 ; case 21
	b _023060B0 ; case 22
	b _023060E0 ; case 23
	b _02306110 ; case 24
	b _02306140 ; case 25
	b _02306170 ; case 26
	b _023061A0 ; case 27
	b _023061D0 ; case 28
	b _02306200 ; case 29
	b _02306230 ; case 30
_02305BDC:
	ldrsb r1, [r5]
	cmp r1, #0
	bne _02305BFC
	ldr r1, _02306284 ; =ov00_0231B6B4
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02305BFC:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy
	add r1, sp, #0x2d
	add r0, r4, #0x110
	mov r2, #0x1f
	bl strzcpy
	ldr r1, _02306288 ; =ov00_0231B4AC
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305C3C:
	ldrsb r1, [r5]
	cmp r1, #0
	bne _02305C5C
	ldr r1, _02306284 ; =ov00_0231B6B4
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02305C5C:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x15
	bl strzcpy
	add r0, r4, #0x2f
	add r1, sp, #0x2d
	add r0, r0, #0x100
	mov r2, #0x15
	bl strzcpy
	ldr r1, _0230628C ; =ov00_0231B4B4
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305CA0:
	ldrsb r1, [r5]
	cmp r1, #0
	bne _02305CC0
	ldr r1, _02306284 ; =ov00_0231B6B4
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02305CC0:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x33
	bl strzcpy
	add r0, sp, #0x2d
	bl _strlwr
	add r1, sp, #0x2d
	add r0, r4, #0x144
	mov r2, #0x33
	bl strzcpy
	ldr r1, _02306290 ; =ov00_0231B4C4
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendUserInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305D08:
	ldrsb r1, [r5]
	cmp r1, #0
	bne _02305D28
	ldr r1, _02306284 ; =ov00_0231B6B4
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02305D28:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy
	add r0, r4, #0x77
	add r1, sp, #0x2d
	add r0, r0, #0x100
	mov r2, #0x1f
	bl strzcpy
	add r0, r4, #0x77
	add r1, sp, #0
	add r0, r0, #0x100
	bl gpiEncodeString
	ldr r1, _02306294 ; =ov00_0231B6C4
	add r2, sp, #0
	mov r0, r6
	bl gpiSendUserInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305D7C:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy
	ldr r1, _02306298 ; =ov00_0231B4CC
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305DAC:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy
	ldr r1, _0230629C ; =ov00_0231B4D8
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305DDC:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x4c
	bl strzcpy
	ldr r1, _023062A0 ; =ov00_0231B4F0
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305E0C:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0xb
	bl strzcpy
	ldr r1, _023062A4 ; =ov00_0231B4FC
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305E3C:
	mov r0, r5
	bl strlen
	cmp r0, #2
	beq _02305E64
	ldr r1, _023062A8 ; =ov00_0231B6D4
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02305E64:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #3
	bl strzcpy
	ldr r1, _023062AC ; =ov00_0231B508
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305E94:
	ldrsb r1, [r5]
	cmp r1, #0
	blt _02305EB0
	cmp r1, #0x80
	bge _02305EB0
	ldr r0, _023062B0 ; =_020AED30
	ldrb r1, [r0, r1]
_02305EB0:
	mov r0, r1, lsl #0x18
	mov r0, r0, asr #0x18
	cmp r0, #0x4d
	add r2, sp, #0x2d
	bne _02305EDC
	ldr r0, _023062B4 ; =ov00_0231B60C
	ldrb r1, [r0]
	ldrb r0, [r0, #1]
	strb r1, [r2]
	strb r0, [r2, #1]
	b _02305F10
_02305EDC:
	cmp r0, #0x46
	bne _02305EFC
	ldr r0, _023062B8 ; =ov00_0231B610
	ldrb r1, [r0]
	ldrb r0, [r0, #1]
	strb r1, [r2]
	strb r0, [r2, #1]
	b _02305F10
_02305EFC:
	ldr r0, _023062BC ; =ov00_0231B614
	ldrb r1, [r0]
	ldrb r0, [r0, #1]
	strb r1, [r2]
	strb r0, [r2, #1]
_02305F10:
	ldr r1, _023062C0 ; =ov00_0231B53C
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305F30:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	ldr r1, _023062C4 ; =ov00_0231B4E4
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305F60:
	mov r0, r5
	bl atoi
	mov r2, r0
	ldr r1, _023062C8 ; =0x0000070D
	mov r0, r6
	bl gpiSetInfoi
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305F88:
	mov r0, r5
	bl atoi
	mov r2, r0
	ldr r1, _023062CC ; =0x0000070E
	mov r0, r6
	bl gpiSetInfoi
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305FB0:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	ldr r1, _023062D0 ; =ov00_0231B6EC
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305FE0:
	mov r0, r5
	bl atoi
	mov r2, r0
	mov r0, r6
	mov r1, #0x710
	bl gpiSetInfoi
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306008:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	ldr r1, _023062D4 ; =ov00_0231B700
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306038:
	mov r0, r5
	bl atoi
	mov r2, r0
	ldr r1, _023062D8 ; =0x00000712
	mov r0, r6
	bl gpiSetInfoi
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306060:
	mov r0, r5
	bl atoi
	mov r2, r0
	ldr r1, _023062DC ; =0x00000714
	mov r0, r6
	bl gpiSetInfoi
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306088:
	mov r0, r5
	bl atoi
	mov r2, r0
	ldr r1, _023062E0 ; =0x00000715
	mov r0, r6
	bl gpiSetInfoi
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_023060B0:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	ldr r1, _023062E4 ; =ov00_0231B714
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_023060E0:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x33
	bl strzcpy
	ldr r1, _023062E8 ; =ov00_0231B54C
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306110:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	ldr r1, _023062EC ; =ov00_0231B554
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306140:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	ldr r1, _023062F0 ; =ov00_0231B55C
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306170:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	ldr r1, _023062F4 ; =ov00_0231B564
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_023061A0:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	ldr r1, _023062F8 ; =ov00_0231B56C
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_023061D0:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	ldr r1, _023062FC ; =ov00_0231B574
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306200:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	ldr r1, _02306300 ; =ov00_0231B57C
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306230:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	ldr r1, _02306304 ; =ov00_0231B584
	add r2, sp, #0x2d
	mov r0, r6
	bl gpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306260:
	ldr r1, _02306308 ; =ov00_0231B6A4
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02306278:
	mov r0, #0
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02306284: .word ov00_0231B6B4
_02306288: .word ov00_0231B4AC
_0230628C: .word ov00_0231B4B4
_02306290: .word ov00_0231B4C4
_02306294: .word ov00_0231B6C4
_02306298: .word ov00_0231B4CC
_0230629C: .word ov00_0231B4D8
_023062A0: .word ov00_0231B4F0
_023062A4: .word ov00_0231B4FC
_023062A8: .word ov00_0231B6D4
_023062AC: .word ov00_0231B508
_023062B0: .word _020AED30
_023062B4: .word ov00_0231B60C
_023062B8: .word ov00_0231B610
_023062BC: .word ov00_0231B614
_023062C0: .word ov00_0231B53C
_023062C4: .word ov00_0231B4E4
_023062C8: .word 0x0000070D
_023062CC: .word 0x0000070E
_023062D0: .word ov00_0231B6EC
_023062D4: .word ov00_0231B700
_023062D8: .word 0x00000712
_023062DC: .word 0x00000714
_023062E0: .word 0x00000715
_023062E4: .word ov00_0231B714
_023062E8: .word ov00_0231B54C
_023062EC: .word ov00_0231B554
_023062F0: .word ov00_0231B55C
_023062F4: .word ov00_0231B564
_023062F8: .word ov00_0231B56C
_023062FC: .word ov00_0231B574
_02306300: .word ov00_0231B57C
_02306304: .word ov00_0231B584
_02306308: .word ov00_0231B6A4
	arm_func_end gpiSetInfos

	arm_func_start gpiSendGetInfo
gpiSendGetInfo: ; 0x0230630C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	ldr r4, [r7]
	mov r5, r2
	mov r6, r1
	ldr r2, _02306394 ; =ov00_0231B720
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02306398 ; =ov00_0231B4A0
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r2, r6
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	mov r0, r7
	add r1, r4, #0x210
	ldr r2, _0230639C ; =ov00_0231B738
	bl gpiAppendStringToBuffer
	mov r2, r5
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	mov r0, r7
	add r1, r4, #0x210
	ldr r2, _023063A0 ; =ov00_0231B5D8
	bl gpiAppendStringToBuffer
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02306394: .word ov00_0231B720
_02306398: .word ov00_0231B4A0
_0230639C: .word ov00_0231B738
_023063A0: .word ov00_0231B5D8
	arm_func_end gpiSendGetInfo

	arm_func_start gpiGetInfo
gpiGetInfo: ; 0x023063A4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x1c
	mov r8, r0
	ldr r0, [r8]
	mov r4, #0
	str r4, [sp, #0x14]
	ldr r0, [r0, #0x100]
	cmp r2, #1
	moveq r4, #1
	cmp r0, #0
	ldr r5, [sp, #0x38]
	moveq r4, #0
	cmp r5, #0
	mov r7, r1
	mov r6, r3
	cmpne r4, #0
	beq _023064C4
	add r2, sp, #0x18
	mov r0, r8
	mov r1, r7
	bl gpiGetProfile
	cmp r0, #0
	ldrne r0, [sp, #0x18]
	ldrne r0, [r0, #0x10]
	cmpne r0, #0
	beq _023064C4
	mov r0, #0x204
	bl gsimalloc
	movs r4, r0
	bne _02306434
	ldr r1, _02306544 ; =ov00_0231B5A4
	mov r0, r8
	bl gpiSetErrorString
	add sp, sp, #0x1c
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02306434:
	ldr r0, [sp, #0x18]
	mov r1, r4
	ldr r0, [r0, #0x10]
	bl gpiInfoCacheToArg
	mov r2, #0
	ldr ip, [sp, #0x3c]
	stmia r4, {r2, r7}
	mov r0, #1
	stmia sp, {r0, r5}
	add r3, sp, #0x14
	mov r0, r8
	mov r1, #2
	str r5, [sp, #0xc]
	str ip, [sp, #0x10]
	str ip, [sp, #8]
	bl gpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r2, [sp, #0x14]
	add r1, sp, #0xc
	ldr r5, [r2, #0x18]
	mov r0, r8
	str r2, [sp]
	mov r2, #0
	str r2, [sp, #4]
	mov r3, r4
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r1, [sp, #0x14]
	mov r0, r8
	bl gpiRemoveOperation
	b _02306518
_023064C4:
	str r6, [sp]
	ldr r4, [sp, #0x3c]
	str r5, [sp, #4]
	add r3, sp, #0x14
	mov r0, r8
	mov r1, #2
	mov r2, #0
	str r4, [sp, #8]
	bl gpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r1, [sp, #0x14]
	mov r0, r8
	ldr r5, [r1, #0x18]
	mov r1, r7
	mov r2, r5
	bl gpiSendGetInfo
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02306518:
	cmp r6, #0
	beq _02306538
	mov r0, r8
	mov r1, r5
	bl gpiProcess
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02306538:
	mov r0, #0
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02306544: .word ov00_0231B5A4
	arm_func_end gpiGetInfo

	arm_func_start gpiSetInfoCache
gpiSetInfoCache: ; 0x02306548
	stmdb sp!, {r4, r5, r6, lr}
	ldr r0, [r0]
	mov r5, r1
	ldr r0, [r0, #0x100]
	mov r4, r2
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, r5
	bl gpiFreeInfoCache
	mov r0, #0xf0
	bl gsimalloc
	movs r6, r0
	str r0, [r5, #0x10]
	beq _0230660C
	mov lr, r4
	mov ip, #0xf
_0230658C:
	ldmia lr!, {r0, r1, r2, r3}
	stmia r6!, {r0, r1, r2, r3}
	subs ip, ip, #1
	bne _0230658C
	ldr r0, [r4]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1]
	ldr r0, [r4, #4]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1, #4]
	ldr r0, [r4, #8]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1, #8]
	ldr r0, [r4, #0xc]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1, #0xc]
	ldr r0, [r4, #0x10]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1, #0x10]
	ldr r0, [r4, #0x14]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1, #0x14]
	ldr r0, [r4, #0xc8]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1, #0xc8]
_0230660C:
	ldr r0, [r5, #0x10]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gpiSetInfoCache

	arm_func_start gpiFreeInfoCache
gpiFreeInfoCache: ; 0x02306620
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x10]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r0]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #4]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #4]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #8]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #0x10]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #0x10]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #0x14]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #0xc8]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #0xc8]
	ldr r0, [r4, #0x10]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x10]
	ldmia sp!, {r4, pc}
	arm_func_end gpiFreeInfoCache
