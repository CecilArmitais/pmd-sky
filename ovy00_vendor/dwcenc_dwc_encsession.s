	.include "asm/macros.inc"
	.include "include/dwcenc_dwc_encsession.inc"

	.text

	arm_local_func_start b64size
b64size: ; 0x022EEB04
	ldr r1, _022EEB38 ; =0xAAAAAAAB
	mov r3, #3
	umull r1, r2, r0, r1
	mov r2, r2, lsr #1
	umull r1, r2, r3, r2
	subs r2, r0, r1
	ldr r1, _022EEB38 ; =0xAAAAAAAB
	movne r3, #1
	umull r1, r2, r0, r1
	moveq r3, #0
	add r0, r3, r2, lsr #1
	mov r0, r0, lsl #2
	bx lr
	.align 2, 0
_022EEB38: .word 0xAAAAAAAB
	arm_func_end b64size

	arm_local_func_start my_randinit
my_randinit: ; 0x022EEB3C
	ldr r1, _022EEB4C ; =s_local_seed
	orr r0, r0, r0, lsl #16
	str r0, [r1]
	bx lr
	.align 2, 0
_022EEB4C: .word s_local_seed
	arm_func_end my_randinit

	arm_local_func_start my_rand
my_rand: ; 0x022EEB50
	stmdb sp!, {r3, lr}
	ldr r1, _022EEB88 ; =g_session
	ldr r0, _022EEB8C ; =s_local_seed
	ldr r3, [r1, #0x4c]
	ldr r2, [r1, #0x48]
	ldr r0, [r0]
	ldr r1, [r1, #0x50]
	mla r0, r2, r0, r3
	bl _u32_div_f
	ldr r0, _022EEB8C ; =s_local_seed
	mov r2, r1, asr #0x10
	str r1, [r0]
	and r0, r2, #0xff
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EEB88: .word g_session
_022EEB8C: .word s_local_seed
	arm_func_end my_rand

	arm_local_func_start DWCi_EncValidateKey
DWCi_EncValidateKey: ; 0x022EEB90
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r4, _022EEC80 ; =g_session
	mov ip, #0
	str ip, [r4, #0x10]
	ldr r4, [sp, #0x18]
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl strlen
	cmp r0, #0x20
	movhs r0, #0
	ldmhsia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r7
	bl strlen
	cmp r0, #0x14
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	sub r0, r6, #5
	tst r0, #7
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	tst r5, #1
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r2, #0
	mov r1, r2
_022EEBFC:
	mov r0, r4, lsr r1
	and r0, r0, #1
	cmp r0, #1
	add r1, r1, #1
	addeq r2, r2, #1
	cmp r1, #0x20
	blt _022EEBFC
	cmp r2, #1
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, _022EEC84 ; =g_session + 0x14
	mov r1, r8
	mov r2, #0x20
	bl strncpy
	ldr r3, _022EEC88 ; =g_session + 0x34
	mov r2, #0xa
_022EEC3C:
	ldrb r1, [r7]
	ldrb r0, [r7, #1]
	add r7, r7, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022EEC3C
	ldr r1, _022EEC80 ; =g_session
	ldr r0, [sp, #0x1c]
	str r6, [r1, #0x48]
	str r5, [r1, #0x4c]
	str r4, [r1, #0x50]
	str r0, [r1, #0x54]
	mov r0, #1
	str r0, [r1, #0x10]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022EEC80: .word g_session
_022EEC84: .word g_session + 0x14
_022EEC88: .word g_session + 0x34
	arm_func_end DWCi_EncValidateKey

	arm_local_func_start DWCi_EncSessionValidateResponse
DWCi_EncSessionValidateResponse: ; 0x022EEC8C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x50
	ldr r4, _022EEE30 ; =ov00_02318284
	add r3, sp, #0
	mov r6, r0
	mov r5, r1
	mov r2, #8
_022EECA8:
	ldrb r1, [r4]
	ldrb r0, [r4, #1]
	add r4, r4, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _022EECA8
	ldrb r0, [r4]
	cmp r5, #0x28
	addle sp, sp, #0x50
	strb r0, [r3]
	movle r0, #0
	ldmleia sp!, {r4, r5, r6, r7, r8, pc}
	sub r4, r5, #0x28
	mov r0, r4
	bl b64size
	add r1, r0, #0x29
	mov r0, #7
	bl DWC_Alloc
	movs r7, r0
	addeq sp, sp, #0x50
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r8, _022EEE34 ; =g_session + 0x34
	mov r3, r7
	mov r2, #0xa
_022EED14:
	ldrb r1, [r8]
	ldrb r0, [r8, #1]
	add r8, r8, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022EED14
	mov r0, r6
	mov r2, r4
	add r1, r7, #0x14
	mov r3, #2
	bl B64Encode
	mov r0, r4
	bl b64size
	add r1, r7, #0x14
	ldr r3, _022EEE34 ; =g_session + 0x34
	add r8, r1, r0
	mov r2, #0xa
_022EED60:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r8]
	strb r0, [r8, #1]
	add r8, r8, #2
	bne _022EED60
	mov r0, r4
	bl b64size
	mov r2, r0
	add r0, sp, #0x11
	mov r1, r7
	add r2, r2, #0x28
	bl MATH_CalcSHA1
	mov r1, r7
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	mov r2, #0
	add r3, sp, #0x11
	mov r7, r2
	add r1, sp, #0x25
	add r8, sp, #0
_022EEDC0:
	ldrb ip, [r3], #1
	add r2, r2, #1
	add r0, r1, r7
	mov lr, ip, asr #4
	and ip, ip, #0xf
	ldrsb lr, [r8, lr]
	ldrsb ip, [r8, ip]
	cmp r2, #0x14
	strb lr, [r1, r7]
	strb ip, [r0, #1]
	add r7, r7, #2
	blt _022EEDC0
	sub r0, r5, #0x28
	mov r3, #0
	add r0, r6, r0
	mov r2, #0x28
	strb r3, [sp, #0x4d]
	bl strncmp
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r1, _022EEE38 ; =g_session
	mov r0, #1
	str r6, [r1, #0x6c]
	str r4, [r1, #0x70]
	add sp, sp, #0x50
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022EEE30: .word ov00_02318284
_022EEE34: .word g_session + 0x34
_022EEE38: .word g_session
	arm_func_end DWCi_EncSessionValidateResponse

	arm_local_func_start DWCi_EncSessionProgressCallback
DWCi_EncSessionProgressCallback: ; 0x022EEE3C
	bx lr
	arm_func_end DWCi_EncSessionProgressCallback

	arm_local_func_start DWCi_EncSessionCompleteCallback
DWCi_EncSessionCompleteCallback: ; 0x022EEE40
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x48
	ldr r3, _022EF0B0 ; =g_session
	mvn r4, #0
	str r4, [r3, #0xc]
	ldr ip, [r3, #4]
	mov r5, r0
	cmp ip, #1
	mov r4, r1
	addeq sp, sp, #0x48
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r2, #0
	bne _022EF0A0
	cmp ip, #5
	beq _022EEE8C
	cmp ip, #7
	beq _022EEFB8
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EEE8C:
	cmp r4, #0x20
	bne _022EEFA0
	ldr r0, [r3, #0x5c]
	ldr r3, _022EF0B4 ; =ov00_02318295
	add lr, sp, #0
	add r4, r0, #0x14
	mov r2, #8
_022EEEA8:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [lr]
	strb r0, [lr, #1]
	add lr, lr, #2
	subs r2, r2, #1
	bne _022EEEA8
	ldrb r0, [r3]
	ldr r3, _022EF0B8 ; =g_session + 0x34
	add ip, sp, #0x11
	strb r0, [lr]
	mov r2, #0xa
_022EEEDC:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	subs r2, r2, #1
	bne _022EEEDC
	add r0, sp, #0x25
	mov r1, r5
	mov r2, #0x20
	bl memcpy
	add r1, sp, #0x11
	mov r0, r4
	mov r2, #0x34
	bl MATH_CalcSHA1
	mov r0, #0
	ldr r2, _022EF0B0 ; =g_session
	mov r1, r0
	add lr, sp, #0
_022EEF2C:
	ldrb ip, [r4, r0]
	ldr r3, [r2, #0x5c]
	mov ip, ip, asr #4
	ldrsb ip, [lr, ip]
	strb ip, [r3, r1]
	ldrb ip, [r4, r0]
	ldr r3, [r2, #0x5c]
	add r0, r0, #1
	and ip, ip, #0xf
	ldrsb ip, [lr, ip]
	add r3, r3, r1
	cmp r0, #0x14
	strb ip, [r3, #1]
	add r1, r1, #2
	blt _022EEF2C
	ldr r0, _022EF0BC ; =ov00_0231A368
	bl strlen
	ldr r1, _022EF0B0 ; =g_session
	mov r4, #0x26
	ldr r3, [r1, #0x5c]
	mov r2, #0x29
	strb r4, [r3, -r0]
	ldr r1, [r1, #0x5c]
	ldr r0, _022EF0C0 ; =g_session + 0x78
	bl strncpy
	ldr r0, _022EF0B0 ; =g_session
	mov r1, #6
	str r1, [r0, #4]
	b _022EEFA8
_022EEFA0:
	mov r0, #1
	str r0, [r3, #4]
_022EEFA8:
	mov r0, r5
	bl DWCi_GsFree
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EEFB8:
	ldr r0, _022EF0C4 ; =ov00_0231A370
	bl strlen
	mov r2, r0
	ldr r1, _022EF0C4 ; =ov00_0231A370
	mov r0, r5
	bl strncmp
	cmp r0, #0
	bne _022EEFF4
	mov r0, r5
	bl DWCi_GsFree
	ldr r0, _022EF0B0 ; =g_session
	mov r1, #1
	str r1, [r0, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EEFF4:
	ldr r0, _022EF0B0 ; =g_session
	ldr r0, [r0, #0x64]
	cmp r0, #0
	beq _022EF014
	bl DWCi_GsFree
	ldr r0, _022EF0B0 ; =g_session
	mov r1, #0
	str r1, [r0, #0x64]
_022EF014:
	mov r0, r5
	mov r1, r4
	bl DWCi_EncSessionValidateResponse
	cmp r0, #0
	bne _022EF044
	mov r0, r5
	bl DWCi_GsFree
	ldr r0, _022EF0B0 ; =g_session
	mov r1, #1
	str r1, [r0, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EF044:
	ldr r0, _022EF0B0 ; =g_session
	ldr r2, [r0, #0x74]
	cmp r2, #0
	beq _022EF084
	mov r0, r5
	mov r1, r4
	blx r2
	cmp r0, #0
	bne _022EF084
	mov r0, r5
	bl DWCi_GsFree
	ldr r0, _022EF0B0 ; =g_session
	mov r1, #1
	str r1, [r0, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EF084:
	ldr r0, _022EF0B0 ; =g_session
	mov r1, #8
	str r5, [r0, #0x64]
	str r4, [r0, #0x68]
	str r1, [r0, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EF0A0:
	mov r0, #1
	str r0, [r3, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022EF0B0: .word g_session
_022EF0B4: .word ov00_02318295
_022EF0B8: .word g_session + 0x34
_022EF0BC: .word ov00_0231A368
_022EF0C0: .word g_session + 0x78
_022EF0C4: .word ov00_0231A370
	arm_func_end DWCi_EncSessionCompleteCallback

	arm_local_func_start DWCi_EncSessionEncrypt
DWCi_EncSessionEncrypt: ; 0x022EF0C8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r4, [sp, #0x20]
	mov sb, r2
	add r7, r4, sb
	mov r4, r0
	mov sl, r1
	add r1, r7, #4
	mov r0, #7
	mov r8, r3
	mov r6, #0
	bl DWC_Alloc
	movs r5, r0
	moveq r0, #2
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	cmp sb, #0
	mov r2, r6
	ble _022EF124
_022EF10C:
	ldrb r1, [sl, r2]
	add r0, r5, r2
	add r2, r2, #1
	strb r1, [r0, #4]
	cmp r2, sb
	blt _022EF10C
_022EF124:
	ldr r3, [sp, #0x20]
	mov sl, #0
	cmp r3, #0
	ble _022EF150
	add r2, r5, sb
_022EF138:
	ldrb r1, [r8, sl]
	add r0, r2, sl
	add sl, sl, #1
	strb r1, [r0, #4]
	cmp sl, r3
	blt _022EF138
_022EF150:
	cmp r7, #0
	mov r1, #0
	ble _022EF174
_022EF15C:
	add r0, r5, r1
	ldrb r0, [r0, #4]
	add r1, r1, #1
	cmp r1, r7
	add r6, r6, r0
	blt _022EF15C
_022EF174:
	mov r0, r6
	bl my_randinit
	cmp r7, #0
	mov r8, #0
	ble _022EF1A8
_022EF188:
	bl my_rand
	add r2, r5, r8
	ldrb r1, [r2, #4]
	add r8, r8, #1
	cmp r8, r7
	eor r0, r1, r0
	strb r0, [r2, #4]
	blt _022EF188
_022EF1A8:
	ldr r1, _022EF20C ; =g_session
	mov r0, r5
	ldr r2, [r1, #0x54]
	mov r1, r4
	eor r6, r6, r2
	mov r2, r6, lsr #0x18
	strb r2, [r5]
	mov r2, r6, lsr #0x10
	strb r2, [r5, #1]
	mov r2, r6, lsr #8
	strb r2, [r5, #2]
	add r2, r7, #4
	mov r3, #2
	strb r6, [r5, #3]
	bl B64Encode
	mov r1, r5
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	add r0, r7, #4
	bl b64size
	mov r1, #0
	strb r1, [r4, r0]
	mov r0, r1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022EF20C: .word g_session
	arm_func_end DWCi_EncSessionEncrypt

	arm_func_start DWCi_EncSessionInitialize
DWCi_EncSessionInitialize: ; 0x022EF210
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x28
	mov r5, #0
	add r4, sp, #8
	ldr r2, _022EF370 ; =g_session
	sub r3, r5, #1
	strb r5, [r4]
	strb r5, [r4, #1]
	strb r5, [r4, #2]
	strb r5, [r4, #3]
	strb r5, [r4, #4]
	strb r5, [r4, #5]
	strb r5, [r4, #6]
	strb r5, [r4, #7]
	strb r5, [r4, #8]
	str r3, [r2, #0xc]
	str r5, [r2, #0x58]
	str r5, [r2, #0x5c]
	str r5, [r2, #0x60]
	str r5, [r2, #0x64]
	mov r4, r1
	str r5, [r2, #0x68]
	cmp r0, #0
	beq _022EF288
	cmp r0, #1
	beq _022EF294
	cmp r0, #2
	ldreq r0, _022EF374 ; =ov00_0231A3C4
	streq r0, [r2]
	b _022EF29C
_022EF288:
	ldr r0, _022EF378 ; =ov00_0231A378
	str r0, [r2]
	b _022EF29C
_022EF294:
	ldr r0, _022EF37C ; =ov00_0231A3A0
	str r0, [r2]
_022EF29C:
	add r0, sp, #0x11
	mov r1, r4
	mov r2, #0x14
	bl strncpy
	mov r3, #0
	add r0, sp, #8
	add r1, r4, #0x14
	mov r2, #8
	strb r3, [sp, #0x25]
	bl strncpy
	mov r1, #0
	mov r2, #0x10
	bl strtoul
	mov r7, r0
	add r0, sp, #8
	add r1, r4, #0x1c
	mov r2, #8
	bl strncpy
	mov r1, #0
	mov r2, #0x10
	bl strtoul
	mov r6, r0
	add r0, sp, #8
	add r1, r4, #0x24
	mov r2, #8
	bl strncpy
	mov r1, #0
	mov r2, #0x10
	bl strtoul
	mov r5, r0
	add r0, sp, #8
	add r1, r4, #0x2c
	mov r2, #8
	bl strncpy
	mov r1, #0
	mov r2, #0x10
	bl strtoul
	str r5, [sp]
	str r0, [sp, #4]
	mov r2, r7
	mov r3, r6
	add r0, r4, #0x34
	add r1, sp, #0x11
	bl DWCi_EncValidateKey
	mov r0, #0
	bl DWC_InitGHTTP
	ldr r0, _022EF370 ; =g_session
	mov r2, #3
	mov r1, #1
	str r2, [r0, #4]
	str r1, [r0, #8]
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EF370: .word g_session
_022EF374: .word ov00_0231A3C4
_022EF378: .word ov00_0231A378
_022EF37C: .word ov00_0231A3A0
	arm_func_end DWCi_EncSessionInitialize

	arm_func_start DWCi_EncSessionProcess
DWCi_EncSessionProcess: ; 0x022EF380
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r0, _022EF49C ; =g_session
	ldr r1, [r0, #4]
	cmp r1, #8
	addls pc, pc, r1, lsl #2
	b _022EF48C
_022EF39C: ; jump table
	b _022EF48C ; case 0
	b _022EF3C0 ; case 1
	b _022EF48C ; case 2
	b _022EF48C ; case 3
	b _022EF3DC ; case 4
	b _022EF41C ; case 5
	b _022EF438 ; case 6
	b _022EF478 ; case 7
	b _022EF48C ; case 8
_022EF3C0:
	bl DWCi_IsError
	cmp r0, #0
	bne _022EF48C
	ldr r1, _022EF4A0 ; =0xFFFEA048
	mov r0, #6
	bl DWCi_SetError
	b _022EF48C
_022EF3DC:
	ldr r2, _022EF4A4 ; =DWCi_EncSessionCompleteCallback
	mov r1, #0
	str r2, [sp]
	str r1, [sp, #4]
	ldr r0, [r0, #0x58]
	ldr r3, _022EF4A8 ; =DWCi_EncSessionProgressCallback
	mov r2, r1
	bl DWC_GetGHTTPDataEx
	ldr r1, _022EF49C ; =g_session
	cmp r0, #0
	str r0, [r1, #0xc]
	movge r0, #5
	strge r0, [r1, #4]
	movlt r0, #1
	strlt r0, [r1, #4]
	b _022EF48C
_022EF41C:
	bl DWC_ProcessGHTTP
	cmp r0, #0
	bne _022EF48C
	ldr r0, _022EF49C ; =g_session
	mov r1, #1
	str r1, [r0, #4]
	b _022EF48C
_022EF438:
	ldr r2, _022EF4A4 ; =DWCi_EncSessionCompleteCallback
	mov r1, #0
	str r2, [sp]
	str r1, [sp, #4]
	ldr r0, [r0, #0x58]
	ldr r3, _022EF4A8 ; =DWCi_EncSessionProgressCallback
	mov r2, r1
	bl DWC_GetGHTTPDataEx
	ldr r1, _022EF49C ; =g_session
	cmp r0, #0
	str r0, [r1, #0xc]
	movge r0, #7
	strge r0, [r1, #4]
	movlt r0, #1
	strlt r0, [r1, #4]
	b _022EF48C
_022EF478:
	bl DWC_ProcessGHTTP
	cmp r0, #0
	ldreq r0, _022EF49C ; =g_session
	moveq r1, #1
	streq r1, [r0, #4]
_022EF48C:
	ldr r0, _022EF49C ; =g_session
	ldr r0, [r0, #4]
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EF49C: .word g_session
_022EF4A0: .word 0xFFFEA048
_022EF4A4: .word DWCi_EncSessionCompleteCallback
_022EF4A8: .word DWCi_EncSessionProgressCallback
	arm_func_end DWCi_EncSessionProcess

	arm_func_start DWCi_EncSessionCancel
DWCi_EncSessionCancel: ; 0x022EF4AC
	stmdb sp!, {r3, lr}
	ldr r0, _022EF4D4 ; =g_session
	ldr r0, [r0, #0xc]
	cmp r0, #0
	blt _022EF4C4
	bl DWC_CancelGHTTPRequest
_022EF4C4:
	ldr r0, _022EF4D4 ; =g_session
	mov r1, #0
	str r1, [r0, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EF4D4: .word g_session
	arm_func_end DWCi_EncSessionCancel

	arm_func_start DWCi_EncSessionShutdown
DWCi_EncSessionShutdown: ; 0x022EF4D8
	stmdb sp!, {r3, lr}
	ldr r0, _022EF544 ; =g_session
	ldr r1, [r0, #0x58]
	cmp r1, #0
	beq _022EF504
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	ldr r0, _022EF544 ; =g_session
	mov r1, #0
	str r1, [r0, #0x58]
_022EF504:
	ldr r0, _022EF544 ; =g_session
	ldr r0, [r0, #0x64]
	cmp r0, #0
	beq _022EF528
	bl DWCi_GsFree
	ldr r0, _022EF544 ; =g_session
	mov r1, #0
	str r1, [r0, #0x68]
	str r1, [r0, #0x64]
_022EF528:
	bl DWC_ShutdownGHTTP
	ldr r0, _022EF544 ; =g_session
	mov r1, #2
	str r1, [r0, #4]
	mov r1, #0
	str r1, [r0, #8]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EF544: .word g_session
	arm_func_end DWCi_EncSessionShutdown

	arm_func_start DWCi_EncSessionGetResponse
DWCi_EncSessionGetResponse: ; 0x022EF548
	ldr r1, _022EF55C ; =g_session
	ldr r2, [r1, #0x70]
	str r2, [r0]
	ldr r0, [r1, #0x6c]
	bx lr
	.align 2, 0
_022EF55C: .word g_session
	arm_func_end DWCi_EncSessionGetResponse

	arm_local_func_start DWCi_EncSessionGetPrivateAsync
DWCi_EncSessionGetPrivateAsync: ; 0x022EF560
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x34
	ldr r4, _022EF784 ; =g_session
	mov sl, r0
	ldr r0, [r4, #0x10]
	mov sb, r1
	cmp r0, #1
	str r2, [sp, #0x10]
	mov r8, r3
	addne sp, sp, #0x34
	movne r0, #3
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x58]
	cmp r1, #0
	beq _022EF5B4
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	mov r0, r4
	mov r1, #0
	str r1, [r0, #0x58]
_022EF5B4:
	add r0, r8, #0xc
	bl b64size
	mov r7, r0
	ldr r0, _022EF788 ; =ov00_0231A3EC
	bl strlen
	mov r6, r0
	ldr r0, _022EF78C ; =ov00_0231A368
	bl strlen
	mov r5, r0
	ldr r2, _022EF790 ; =ov00_0231A3F4
	add r0, sp, #0x24
	mov r1, #0x10
	mov r3, sb
	bl snprintf
	mov fp, r0
	ldr r0, _022EF794 ; =ov00_0231A3F8
	bl strlen
	str r0, [sp, #0x14]
	mov r0, sl
	bl strlen
	str r0, [sp, #0x18]
	ldr r0, _022EF784 ; =g_session
	ldr r0, [r0]
	bl strlen
	mov r4, r0
	ldr r0, _022EF798 ; =g_session + 0x14
	bl strlen
	add r1, r4, r0
	ldr r0, [sp, #0x18]
	add r1, r0, r1
	ldr r0, [sp, #0x14]
	add r0, r0, r1
	add r0, fp, r0
	add r0, r5, r0
	add r0, r0, #0x29
	add r0, r6, r0
	add r1, r7, r0
	mov r0, #7
	bl DWC_Alloc
	ldr r1, _022EF784 ; =g_session
	cmp r0, #0
	str r0, [r1, #0x58]
	addeq sp, sp, #0x34
	moveq r0, #2
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	str sl, [sp]
	ldr r3, _022EF79C ; =ov00_0231A41C
	str sb, [sp, #4]
	str r3, [sp, #8]
	ldr r2, _022EF7A0 ; =ov00_0231A448
	ldr r3, _022EF798 ; =g_session + 0x14
	str r2, [sp, #0xc]
	ldr r2, [r1]
	ldr r1, _022EF7A4 ; =ov00_0231A400
	bl sprintf
	ldr r0, _022EF784 ; =g_session
	ldr r4, [r0, #0x58]
	mov r0, r4
	bl strlen
	add r2, r4, r0
	ldr r1, _022EF784 ; =g_session
	ldr r0, _022EF788 ; =ov00_0231A3EC
	str r2, [r1, #0x60]
	bl strlen
	ldr r4, _022EF784 ; =g_session
	ldr r3, [sp, #0x10]
	ldr r5, [r4, #0x60]
	add r1, sp, #0x1c
	sub r0, r5, r0
	sub r0, r0, #0x28
	str r0, [r4, #0x5c]
	str sb, [sp, #0x1c]
	str r8, [sp, #0x20]
	str r8, [sp]
	ldr r0, [r4, #0x60]
	mov r2, #8
	bl DWCi_EncSessionEncrypt
	cmp r0, #2
	bne _022EF71C
	mov r1, r4
	ldr r1, [r1, #0x58]
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	mov r0, r4
	mov r1, #0
	str r1, [r0, #0x58]
	add sp, sp, #0x34
	mov r0, #2
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022EF71C:
	ldr r0, [sp, #0x5c]
	cmp r0, #0
	beq _022EF74C
	mov r0, r4
	ldr r1, _022EF7A8 ; =g_session + 0x78
	ldr r0, [r0, #0x5c]
	mov r2, #0x28
	bl memcpy
	mov r0, r4
	mov r1, #6
	str r1, [r0, #4]
	b _022EF76C
_022EF74C:
	ldr r0, _022EF78C ; =ov00_0231A368
	bl strlen
	mov r1, r4
	ldr r3, [r1, #0x5c]
	mov r4, #0
	mov r2, #4
	strb r4, [r3, -r0]
	str r2, [r1, #4]
_022EF76C:
	ldr r2, [sp, #0x58]
	ldr r1, _022EF784 ; =g_session
	mov r0, #0
	str r2, [r1, #0x74]
	add sp, sp, #0x34
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022EF784: .word g_session
_022EF788: .word ov00_0231A3EC
_022EF78C: .word ov00_0231A368
_022EF790: .word ov00_0231A3F4
_022EF794: .word ov00_0231A3F8
_022EF798: .word g_session + 0x14
_022EF79C: .word ov00_0231A41C
_022EF7A0: .word ov00_0231A448
_022EF7A4: .word ov00_0231A400
_022EF7A8: .word g_session + 0x78
	arm_func_end DWCi_EncSessionGetPrivateAsync

	arm_func_start DWCi_EncSessionGetAsync
DWCi_EncSessionGetAsync: ; 0x022EF7AC
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr lr, [sp, #0x10]
	mov ip, #0
	str lr, [sp]
	str ip, [sp, #4]
	bl DWCi_EncSessionGetPrivateAsync
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	arm_func_end DWCi_EncSessionGetAsync

	.rodata

ov00_02318284:
	.byte 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x61, 0x62, 0x63, 0x64, 0x65, 0x66
	.byte 0x00
ov00_02318295:
	.byte 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x61, 0x62, 0x63, 0x64, 0x65, 0x66
	.byte 0x00, 0x00, 0x00

	.data

g_session:
	.byte 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
ov00_0231A368:
	.byte 0x26, 0x68, 0x61, 0x73, 0x68, 0x3d, 0x00, 0x00
ov00_0231A370:
	.byte 0x65, 0x72, 0x72, 0x6f, 0x72, 0x3a, 0x00, 0x00
ov00_0231A378:
	.byte 0x68, 0x74, 0x74, 0x70, 0x3a, 0x2f, 0x2f, 0x67, 0x61, 0x6d, 0x65, 0x73, 0x74, 0x61, 0x74, 0x73
	.byte 0x32, 0x2e, 0x67, 0x73, 0x2e, 0x6e, 0x69, 0x6e, 0x74, 0x65, 0x6e, 0x64, 0x6f, 0x77, 0x69, 0x66
	.byte 0x69, 0x2e, 0x6e, 0x65, 0x74, 0x2f, 0x00, 0x00
ov00_0231A3A0:
	.byte 0x68, 0x74, 0x74, 0x70, 0x3a, 0x2f, 0x2f, 0x73, 0x64, 0x6b, 0x64, 0x65, 0x76, 0x2e, 0x67, 0x61
	.byte 0x6d, 0x65, 0x73, 0x70, 0x79, 0x2e, 0x63, 0x6f, 0x6d, 0x2f, 0x67, 0x61, 0x6d, 0x65, 0x73, 0x2f
	.byte 0x00, 0x00, 0x00, 0x00
ov00_0231A3C4:
	.byte 0x68, 0x74, 0x74, 0x70, 0x3a, 0x2f, 0x2f, 0x69, 0x73, 0x68, 0x69, 0x6b, 0x61, 0x77, 0x61, 0x2e
	.byte 0x73, 0x65, 0x72, 0x76, 0x65, 0x62, 0x65, 0x65, 0x72, 0x2e, 0x63, 0x6f, 0x6d, 0x2f, 0x67, 0x61
	.byte 0x6d, 0x65, 0x73, 0x2f, 0x00, 0x00, 0x00, 0x00
ov00_0231A3EC:
	.byte 0x26, 0x64, 0x61, 0x74, 0x61, 0x3d, 0x00, 0x00
ov00_0231A3F4:
	.byte 0x25, 0x64, 0x00, 0x00
ov00_0231A3F8:
	.byte 0x3f, 0x70, 0x69, 0x64, 0x3d, 0x00, 0x00, 0x00
ov00_0231A400:
	.byte 0x25, 0x73, 0x25, 0x73, 0x25, 0x73, 0x3f, 0x70, 0x69, 0x64, 0x3d, 0x25, 0x64, 0x26, 0x68, 0x61
	.byte 0x73, 0x68, 0x3d, 0x25, 0x73, 0x26, 0x64, 0x61, 0x74, 0x61, 0x3d, 0x00
ov00_0231A41C:
	.byte 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30
	.byte 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30
	.byte 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x00, 0x00, 0x00, 0x00
ov00_0231A448:
	.byte 0x00, 0x00, 0x00, 0x00

	.bss

s_local_seed:
	.space 0x4
