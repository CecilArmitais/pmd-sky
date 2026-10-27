	.include "asm/macros.inc"
	.include "include/sb_server.inc"

	.text

	arm_func_start RefStringHash
RefStringHash: ; 0x02315090
	ldr ip, _0231509C ; =StringHash
	ldr r0, [r0]
	bx ip
	.align 2, 0
_0231509C: .word StringHash
	arm_func_end RefStringHash

	arm_func_start RefStringCompare
RefStringCompare: ; 0x023150A0
	ldr ip, _023150B0 ; =strcasecmp
	ldr r0, [r0]
	ldr r1, [r1]
	bx ip
	.align 2, 0
_023150B0: .word strcasecmp
	arm_func_end RefStringCompare

	arm_func_start RefStringFree
RefStringFree: ; 0x023150B4
	ldr ip, _023150C0 ; =gsifree
	ldr r0, [r0]
	bx ip
	.align 2, 0
_023150C0: .word gsifree
	arm_func_end RefStringFree

	arm_func_start SBRefStrHash
SBRefStrHash: ; 0x023150C4
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r0, _02315118 ; =ov00_023294F4
	ldr r0, [r0, #4]
	cmp r0, #0
	bne _02315108
	ldr r0, _0231511C ; =RefStringCompare
	ldr ip, _02315120 ; =RefStringFree
	str r0, [sp]
	ldr r3, _02315124 ; =RefStringHash
	mov r0, #8
	mov r1, #0x64
	mov r2, #2
	str ip, [sp, #4]
	bl TableNew2
	ldr r1, _02315118 ; =ov00_023294F4
	str r0, [r1, #4]
_02315108:
	ldr r0, _02315118 ; =ov00_023294F4
	ldr r0, [r0, #4]
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_02315118: .word ov00_023294F4
_0231511C: .word RefStringCompare
_02315120: .word RefStringFree
_02315124: .word RefStringHash
	arm_func_end SBRefStrHash


	arm_func_start SBRefStrHashCleanup
SBRefStrHashCleanup: ; 0x02315128
	stmdb sp!, {r3, lr}
	ldr r0, _02315164 ; =ov00_023294F4
	ldr r0, [r0, #4]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl TableCount
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02315164 ; =ov00_023294F4
	ldr r0, [r0, #4]
	bl TableFree
	ldr r0, _02315164 ; =ov00_023294F4
	mov r1, #0
	str r1, [r0, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02315164: .word ov00_023294F4
	arm_func_end SBRefStrHashCleanup

	arm_func_start SBServerFree
SBServerFree: ; 0x02315168
	stmdb sp!, {r4, lr}
	ldr r4, [r0]
	ldr r0, [r4, #0x18]
	bl TableFree
	mov r1, #0
	mov r0, r4
	str r1, [r4, #0x18]
	bl gsifree
	ldmia sp!, {r4, pc}
	arm_func_end SBServerFree

	arm_func_start SBServerAddKeyValue
SBServerAddKeyValue: ; 0x0231518C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r0
	mov r4, r2
	mov r0, #0
	bl SBRefStr
	str r0, [sp]
	mov r1, r4
	mov r0, #0
	bl SBRefStr
	str r0, [sp, #4]
	ldr r0, [r5, #0x18]
	add r1, sp, #0
	bl TableEnter
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SBServerAddKeyValue

	arm_func_start SBServerAddIntKeyValue
SBServerAddIntKeyValue: ; 0x023151CC
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x14
	mov r4, r1
	mov r5, r0
	ldr r1, _02315200 ; =ov00_0231D3A0
	add r0, sp, #0
	bl OS_SPrintf
	add r2, sp, #0
	mov r0, r5
	mov r1, r4
	bl SBServerAddKeyValue
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_02315200: .word ov00_0231D3A0
	arm_func_end SBServerAddIntKeyValue

	arm_func_start SBServerGetStringValueA
SBServerGetStringValueA: ; 0x02315204
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	cmp r0, #0
	mov r5, r2
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	str r1, [sp]
	ldr r0, [r0, #0x18]
	add r1, sp, #0
	bl TableLookup
	cmp r0, #0
	beq _0231524C
	ldr r4, [r0, #4]
	mov r0, r4
	bl strlen
	cmp r0, #0
	bne _02315258
_0231524C:
	add sp, sp, #8
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
_02315258:
	mov r0, r4
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SBServerGetStringValueA

	arm_func_start SBServerGetIntValueA
SBServerGetIntValueA: ; 0x02315264
	stmdb sp!, {r4, r5, r6, lr}
	movs r6, r0
	mov r4, r2
	mov r5, r1
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, _02315304 ; =ov00_0231D3A4
	mov r0, r5
	bl strcmp
	cmp r0, #0
	mov r0, r6
	bne _0231529C
	bl SBServerGetPing
	ldmia sp!, {r4, r5, r6, pc}
_0231529C:
	mov r1, r5
	mov r2, #0
	bl SBServerGetStringValueA
	cmp r0, #0
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, pc}
	ldrsb r1, [r0]
	cmp r1, #0x2d
	movne r1, r0
	addeq r1, r0, #1
	ldrb r2, [r1]
	cmp r2, #0
	blt _023152D8
	cmp r2, #0x80
	blt _023152E0
_023152D8:
	mov r1, #0
	b _023152F0
_023152E0:
	ldr r1, _02315308 ; =_020AEDB0
	mov r2, r2, lsl #1
	ldrh r1, [r1, r2]
	and r1, r1, #8
_023152F0:
	cmp r1, #0
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, pc}
	bl atoi
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02315304: .word ov00_0231D3A4
_02315308: .word _020AEDB0
	arm_func_end SBServerGetIntValueA

	arm_func_start SBServerGetPublicInetAddress
SBServerGetPublicInetAddress: ; 0x0231530C
	ldr r0, [r0]
	bx lr
	arm_func_end SBServerGetPublicInetAddress

	arm_func_start SBServerGetPublicQueryPort
SBServerGetPublicQueryPort: ; 0x02315314
	ldrh r0, [r0, #4]
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bx lr
	arm_func_end SBServerGetPublicQueryPort

	arm_func_start SBServerGetPublicQueryPortNBO
SBServerGetPublicQueryPortNBO: ; 0x02315338
	ldrh r0, [r0, #4]
	bx lr
	arm_func_end SBServerGetPublicQueryPortNBO

	arm_func_start SBServerHasPrivateAddress
SBServerHasPrivateAddress: ; 0x02315340
	ldrb r0, [r0, #0x15]
	and r0, r0, #2
	cmp r0, #2
	moveq r0, #1
	movne r0, #0
	bx lr
	arm_func_end SBServerHasPrivateAddress

	arm_func_start SBServerGetPrivateInetAddress
SBServerGetPrivateInetAddress: ; 0x02315358
	ldr r0, [r0, #8]
	bx lr
	arm_func_end SBServerGetPrivateInetAddress

	arm_func_start SBServerGetPrivateQueryPort
SBServerGetPrivateQueryPort: ; 0x02315360
	ldrh r0, [r0, #0xc]
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bx lr
	arm_func_end SBServerGetPrivateQueryPort

	arm_func_start SBServerSetNext
SBServerSetNext: ; 0x02315384
	str r1, [r0, #0x24]
	bx lr
	arm_func_end SBServerSetNext

	arm_func_start SBServerGetNext
SBServerGetNext: ; 0x0231538C
	ldr r0, [r0, #0x24]
	bx lr
	arm_func_end SBServerGetNext

	arm_func_start CheckValidKey
CheckValidKey: ; 0x02315394
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	ldr r1, _023153F0 ; =ov00_02318768
	add r4, sp, #0
	ldr r2, [r1]
	ldr r1, [r1, #4]
	mov r6, r0
	str r2, [sp]
	str r1, [sp, #4]
	mov r5, #0
_023153BC:
	ldr r1, [r4, r5, lsl #2]
	mov r0, r6
	bl strcmp
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	add r5, r5, #1
	cmp r5, #2
	blo _023153BC
	mov r0, #1
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_023153F0: .word ov00_02318768
	arm_func_end CheckValidKey

	arm_func_start mytok
mytok: ; 0x023153F4
	cmp r0, #0
	ldrne r2, _02315454 ; =ov00_023294F4
	strne r0, [r2]
	ldr r2, _02315454 ; =ov00_023294F4
	ldr r0, [r2]
	mov ip, r0
	b _02315418
_02315410:
	add ip, ip, #1
	str ip, [r2]
_02315418:
	ldrsb r3, [ip]
	cmp r3, #0
	cmpne r3, r1
	bne _02315410
	cmp ip, r0
	moveq r0, #0
	cmp r3, #0
	bxeq lr
	ldr r1, _02315454 ; =ov00_023294F4
	mov r2, #0
	ldr r3, [r1]
	strb r2, [ip]
	add r2, r3, #1
	str r2, [r1]
	bx lr
	.align 2, 0
_02315454: .word ov00_023294F4
	arm_func_end mytok

	arm_func_start SBServerParseKeyVals
SBServerParseKeyVals: ; 0x02315458
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	add r0, r1, #1
	mov r1, #0x5c
	bl mytok
	movs r8, r0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r4, #0
	mov fp, #0x5c
	ldr r5, _023154E4 ; =ov00_0231D3AC
	mov r7, r4
	mov r6, fp
_02315488:
	mov r0, r7
	mov r1, r6
	bl mytok
	movs sb, r0
	mov r0, r8
	moveq sb, r5
	bl CheckValidKey
	cmp r0, #0
	beq _023154CC
	mov r0, r8
	bl qr2_internal_is_master_only_key
	cmp r0, #0
	bne _023154CC
	mov r0, sl
	mov r1, r8
	mov r2, sb
	bl SBServerAddKeyValue
_023154CC:
	mov r0, r4
	mov r1, fp
	bl mytok
	movs r8, r0
	bne _02315488
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023154E4: .word ov00_0231D3AC
	arm_func_end SBServerParseKeyVals

	arm_func_start SBServerParseQR2FullKeysSingle
SBServerParseQR2FullKeysSingle: ; 0x023154E8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x8c
	mov sl, r1
	ldrsb r1, [sl]
	mov fp, r0
	mov sb, r2
	cmp r1, #0
	beq _0231557C
_02315508:
	mov r0, sl
	mov r1, sb
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x8c
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r4, sl
	sub sb, sb, r0
	add sl, sl, r0
	mov r0, sl
	mov r1, sb
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x8c
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r5, sl
	add sl, sl, r0
	sub sb, sb, r0
	mov r0, r4
	bl qr2_internal_is_master_only_key
	cmp r0, #0
	bne _02315570
	mov r0, fp
	mov r1, r4
	mov r2, r5
	bl SBServerAddKeyValue
_02315570:
	ldrsb r0, [sl]
	cmp r0, #0
	bne _02315508
_0231557C:
	mov r0, #0
	add sl, sl, #1
	sub sb, sb, #1
	str r0, [sp]
_0231558C:
	cmp sb, #2
	addlt sp, sp, #0x8c
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r1, [sl]
	ldrb r0, [sl, #1]
	add r2, sp, #8
	add sl, sl, #2
	strb r1, [r2]
	strb r0, [r2, #1]
	ldrh r0, [sp, #8]
	str sl, [sp, #4]
	sub sb, sb, #2
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #8]
	ldrsb r0, [sl]
	mov r5, #0
	cmp r0, #0
	beq _0231561C
_023155E4:
	mov r0, sl
	mov r1, sb
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x8c
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #0x64
	addgt sp, sp, #0x8c
	ldmgtia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r1, [sl, r0]!
	add r5, r5, #1
	sub sb, sb, r0
	cmp r1, #0
	bne _023155E4
_0231561C:
	ldrh r0, [sp, #8]
	add sl, sl, #1
	sub sb, sb, #1
	cmp r0, #0
	mov r6, #0
	ble _023156B4
_02315634:
	ldr r8, [sp, #4]
	mov r7, #0
	cmp r5, #0
	ble _023156A4
_02315644:
	mov r0, sl
	mov r1, sb
	bl NTSLengthSB
	movs r4, r0
	addmi sp, sp, #0x8c
	ldmmiia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _023156D0 ; =ov00_0231D3B0
	add r0, sp, #0xa
	mov r2, r8
	mov r3, r6
	bl OS_SPrintf
	mov r0, fp
	add r1, sp, #0xa
	mov r2, sl
	bl SBServerAddKeyValue
	mov r0, r8
	add sl, sl, r4
	sub sb, sb, r4
	bl strlen
	add r0, r0, #1
	add r7, r7, #1
	add r8, r8, r0
	cmp r7, r5
	blt _02315644
_023156A4:
	ldrh r0, [sp, #8]
	add r6, r6, #1
	cmp r6, r0
	blt _02315634
_023156B4:
	ldr r0, [sp]
	add r0, r0, #1
	str r0, [sp]
	cmp r0, #2
	blt _0231558C
	add sp, sp, #0x8c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023156D0: .word ov00_0231D3B0
	arm_func_end SBServerParseQR2FullKeysSingle

	arm_func_start SBServerParseQR2FullKeysSplit
SBServerParseQR2FullKeysSplit: ; 0x023156D4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x84
	mov sb, r1
	ldrsb r1, [sb]
	mov sl, r0
	mov r8, r2
	cmp r1, #0
	mov r5, #0
	addeq sp, sp, #0x84
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, sb
	mov r1, r8
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r4, sb
	add sb, sb, r0
	sub r8, r8, r0
	ldr r0, _02315924 ; =ov00_0231D3B8
	bl strlen
	mov r2, r0
	ldr r0, _02315924 ; =ov00_0231D3B8
	mov r1, r4
	bl _msl_strnicmp__0208E248
	cmp r0, #0
	addne sp, sp, #0x84
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r8, #1
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r2, [sb], #1
	sub r8, r8, #1
	and r0, r2, #0x80
	cmp r0, #0x80
	eoreq r2, r2, #0x80
	moveq r5, #1
	cmp r2, #7
	addhi sp, sp, #0x84
	ldmhiia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r5, #1
	ldrneb r1, [sl, #0x28]
	movne r0, #1
	orrne r0, r1, r0, lsl r2
	bne _0231579C
	mov r0, #0xff
	mov r0, r0, lsl r2
	ldrb r1, [sl, #0x28]
	mov r0, r0, lsl #0x18
	orr r0, r1, r0, asr #24
_0231579C:
	cmp r8, #1
	addlt sp, sp, #0x84
	strb r0, [sl, #0x28]
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r8, #0
	addle sp, sp, #0x84
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023157B8:
	ldrsb r0, [sb], #1
	sub r8, r8, #1
	str r0, [sp]
	cmp r0, #0
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #2
	addgt sp, sp, #0x84
	ldmgtia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r0, [sb]
	cmp r0, #0
	beq _023158F8
	ldr fp, _02315928 ; =ov00_0231D3B0
	add r4, sp, #4
_023157F0:
	mov r0, sb
	mov r1, r8
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sp]
	mov r6, sb
	cmp r1, #0
	add sb, sb, r0
	sub r8, r8, r0
	bne _02315868
	mov r0, sb
	mov r1, r8
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r5, sb
	add sb, sb, r0
	sub r8, r8, r0
	mov r0, r6
	bl qr2_internal_is_master_only_key
	cmp r0, #0
	bne _023158EC
	mov r0, sl
	mov r1, r6
	mov r2, r5
	bl SBServerAddKeyValue
	b _023158EC
_02315868:
	cmp r8, #1
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r5, [sb]
	ldrsb r0, [sb, #1]!
	sub r8, r8, #1
	cmp r0, #0
	beq _023158E0
_02315888:
	mov r0, sb
	mov r1, r8
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r7, sb
	mov r1, fp
	mov r2, r6
	mov r3, r5
	add sb, sb, r0
	sub r8, r8, r0
	mov r0, r4
	bl OS_SPrintf
	mov r2, r7
	mov r0, sl
	mov r1, r4
	bl SBServerAddKeyValue
	add r5, r5, #1
	ldrsb r0, [sb]
	cmp r0, #0
	bne _02315888
_023158E0:
	cmp r8, #0
	addgt sb, sb, #1
	subgt r8, r8, #1
_023158EC:
	ldrsb r0, [sb]
	cmp r0, #0
	bne _023157F0
_023158F8:
	cmp r8, #0
	ble _02315914
	cmp r0, #0
	addne sp, sp, #0x84
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add sb, sb, #1
	sub r8, r8, #1
_02315914:
	cmp r8, #0
	bgt _023157B8
	add sp, sp, #0x84
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02315924: .word ov00_0231D3B8
_02315928: .word ov00_0231D3B0
	arm_func_end SBServerParseQR2FullKeysSplit

	arm_func_start StringHash
StringHash: ; 0x0231592C
	stmdb sp!, {r3, lr}
	ldrsb lr, [r0]
	mov ip, #0
	cmp lr, #0
	beq _0231596C
	ldr r3, _0231597C ; =__lower_mapC
	ldr r2, _02315980 ; =0x9CCF9319
_02315948:
	cmp lr, #0
	blt _0231595C
	cmp lr, #0x80
	bge _0231595C
	ldrb lr, [r3, lr]
_0231595C:
	mla ip, r2, ip, lr
	ldrsb lr, [r0, #1]!
	cmp lr, #0
	bne _02315948
_0231596C:
	mov r0, ip
	bl _u32_div_f
	mov r0, r1
	ldmia sp!, {r3, pc}
	.align 2, 0
_0231597C: .word __lower_mapC
_02315980: .word 0x9CCF9319
	arm_func_end StringHash

	arm_func_start KeyValFree
KeyValFree: ; 0x02315984
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r1, [r4]
	mov r0, #0
	bl SBReleaseStr
	ldr r1, [r4, #4]
	mov r0, #0
	bl SBReleaseStr
	ldmia sp!, {r4, pc}
	arm_func_end KeyValFree

	arm_func_start KeyValHashKey
KeyValHashKey: ; 0x023159A8
	ldr ip, _023159B4 ; =StringHash
	ldr r0, [r0]
	bx ip
	.align 2, 0
_023159B4: .word StringHash
	arm_func_end KeyValHashKey

	arm_func_start KeyValCompareKey
KeyValCompareKey: ; 0x023159B8
	stmdb sp!, {r3, lr}
	ldr r0, [r0]
	cmp r0, #0
	ldrne r1, [r1]
	cmpne r1, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl strcasecmp
	ldmia sp!, {r3, pc}
	arm_func_end KeyValCompareKey

	arm_func_start SBServerGetPing
SBServerGetPing: ; 0x023159DC
	ldr r0, [r0, #0x1c]
	bx lr
	arm_func_end SBServerGetPing

	arm_func_start SBAllocServer
SBAllocServer: ; 0x023159E4
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	mov r0, #0x2c
	mov r6, r1
	mov r5, r2
	bl gsimalloc
	movs r4, r0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, _02315A84 ; =KeyValCompareKey
	ldr ip, _02315A88 ; =KeyValFree
	str r1, [sp]
	mov r0, #8
	ldr r3, _02315A8C ; =KeyValHashKey
	mov r1, r0
	mov r2, #4
	str ip, [sp, #4]
	bl TableNew2
	str r0, [r4, #0x18]
	cmp r0, #0
	bne _02315A50
	mov r0, r4
	bl gsifree
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_02315A50:
	mov r1, #0
	strb r1, [r4, #0x14]
	strb r1, [r4, #0x15]
	str r1, [r4, #0x24]
	str r1, [r4, #0x1c]
	str r1, [r4, #0x10]
	str r6, [r4]
	strh r5, [r4, #4]
	str r1, [r4, #8]
	mov r0, r4
	strh r1, [r4, #0xc]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02315A84: .word KeyValCompareKey
_02315A88: .word KeyValFree
_02315A8C: .word KeyValHashKey
	arm_func_end SBAllocServer

	arm_func_start SBServerSetFlags
SBServerSetFlags: ; 0x02315A90
	strb r1, [r0, #0x15]
	bx lr
	arm_func_end SBServerSetFlags

	arm_func_start SBServerSetPrivateAddr
SBServerSetPrivateAddr: ; 0x02315A98
	str r1, [r0, #8]
	strh r2, [r0, #0xc]
	bx lr
	arm_func_end SBServerSetPrivateAddr

	arm_func_start SBServerSetICMPIP
SBServerSetICMPIP: ; 0x02315AA4
	str r1, [r0, #0x10]
	bx lr
	arm_func_end SBServerSetICMPIP

	arm_func_start SBServerSetState
SBServerSetState: ; 0x02315AAC
	strb r1, [r0, #0x14]
	bx lr
	arm_func_end SBServerSetState

	arm_func_start SBServerGetState
SBServerGetState: ; 0x02315AB4
	ldrb r0, [r0, #0x14]
	bx lr
	arm_func_end SBServerGetState


	arm_func_start SBIsNullServer
SBIsNullServer: ; 0x02315ABC
	ldr r1, _02315AD4 ; =ov00_023294F4
	ldr r1, [r1, #8]
	cmp r0, r1
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_02315AD4: .word ov00_023294F4
	arm_func_end SBIsNullServer

