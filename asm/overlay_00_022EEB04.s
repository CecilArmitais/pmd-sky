	.include "asm/macros.inc"
	.include "overlay_00_022EEB04.inc"

	.text

	arm_func_start b64size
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

	arm_func_start my_randinit
my_randinit: ; 0x022EEB3C
	ldr r1, _022EEB4C ; =ov00_02327720
	orr r0, r0, r0, lsl #16
	str r0, [r1]
	bx lr
	.align 2, 0
_022EEB4C: .word ov00_02327720
	arm_func_end my_randinit

	arm_func_start my_rand
my_rand: ; 0x022EEB50
	stmdb sp!, {r3, lr}
	ldr r1, _022EEB88 ; =ov00_0231A2C4
	ldr r0, _022EEB8C ; =ov00_02327720
	ldr r3, [r1, #0x4c]
	ldr r2, [r1, #0x48]
	ldr r0, [r0]
	ldr r1, [r1, #0x50]
	mla r0, r2, r0, r3
	bl _u32_div_f
	ldr r0, _022EEB8C ; =ov00_02327720
	mov r2, r1, asr #0x10
	str r1, [r0]
	and r0, r2, #0xff
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EEB88: .word ov00_0231A2C4
_022EEB8C: .word ov00_02327720
	arm_func_end my_rand

	arm_func_start Dwci_RankingValidateKey
Dwci_RankingValidateKey: ; 0x022EEB90
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r4, _022EEC80 ; =ov00_0231A2C4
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
	ldr r0, _022EEC84 ; =ov00_0231A2D8
	mov r1, r8
	mov r2, #0x20
	bl strncpy
	ldr r3, _022EEC88 ; =ov00_0231A2F8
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
	ldr r1, _022EEC80 ; =ov00_0231A2C4
	ldr r0, [sp, #0x1c]
	str r6, [r1, #0x48]
	str r5, [r1, #0x4c]
	str r4, [r1, #0x50]
	str r0, [r1, #0x54]
	mov r0, #1
	str r0, [r1, #0x10]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022EEC80: .word ov00_0231A2C4
_022EEC84: .word ov00_0231A2D8
_022EEC88: .word ov00_0231A2F8
	arm_func_end Dwci_RankingValidateKey

	arm_func_start Dwci_RankingSessionCompleteCallback_Helper
Dwci_RankingSessionCompleteCallback_Helper: ; 0x022EEC8C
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
	ldr r8, _022EEE34 ; =ov00_0231A2F8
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
	ldr r3, _022EEE34 ; =ov00_0231A2F8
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
	ldr r1, _022EEE38 ; =ov00_0231A2C4
	mov r0, #1
	str r6, [r1, #0x6c]
	str r4, [r1, #0x70]
	add sp, sp, #0x50
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022EEE30: .word ov00_02318284
_022EEE34: .word ov00_0231A2F8
_022EEE38: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionCompleteCallback_Helper

	arm_func_start Dwci_RankingSessionProgressCallback
Dwci_RankingSessionProgressCallback: ; 0x022EEE3C
	bx lr
	arm_func_end Dwci_RankingSessionProgressCallback

	arm_func_start Dwci_RankingSessionCompleteCallback
Dwci_RankingSessionCompleteCallback: ; 0x022EEE40
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x48
	ldr r3, _022EF0B0 ; =ov00_0231A2C4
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
	ldr r3, _022EF0B8 ; =ov00_0231A2F8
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
	ldr r2, _022EF0B0 ; =ov00_0231A2C4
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
	ldr r1, _022EF0B0 ; =ov00_0231A2C4
	mov r4, #0x26
	ldr r3, [r1, #0x5c]
	mov r2, #0x29
	strb r4, [r3, -r0]
	ldr r1, [r1, #0x5c]
	ldr r0, _022EF0C0 ; =ov00_0231A33C
	bl strncpy
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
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
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	mov r1, #1
	str r1, [r0, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EEFF4:
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	ldr r0, [r0, #0x64]
	cmp r0, #0
	beq _022EF014
	bl DWCi_GsFree
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	mov r1, #0
	str r1, [r0, #0x64]
_022EF014:
	mov r0, r5
	mov r1, r4
	bl Dwci_RankingSessionCompleteCallback_Helper
	cmp r0, #0
	bne _022EF044
	mov r0, r5
	bl DWCi_GsFree
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	mov r1, #1
	str r1, [r0, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EF044:
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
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
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	mov r1, #1
	str r1, [r0, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EF084:
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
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
_022EF0B0: .word ov00_0231A2C4
_022EF0B4: .word ov00_02318295
_022EF0B8: .word ov00_0231A2F8
_022EF0BC: .word ov00_0231A368
_022EF0C0: .word ov00_0231A33C
_022EF0C4: .word ov00_0231A370
	arm_func_end Dwci_RankingSessionCompleteCallback

	arm_func_start Dwci_RankingSessionEncrypt
Dwci_RankingSessionEncrypt: ; 0x022EF0C8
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
	ldr r1, _022EF20C ; =ov00_0231A2C4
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
_022EF20C: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionEncrypt

	arm_func_start Dwci_RankingSessionInitialize
Dwci_RankingSessionInitialize: ; 0x022EF210
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x28
	mov r5, #0
	add r4, sp, #8
	ldr r2, _022EF370 ; =ov00_0231A2C4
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
	bl Dwci_RankingValidateKey
	mov r0, #0
	bl DWC_InitGHTTP
	ldr r0, _022EF370 ; =ov00_0231A2C4
	mov r2, #3
	mov r1, #1
	str r2, [r0, #4]
	str r1, [r0, #8]
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EF370: .word ov00_0231A2C4
_022EF374: .word ov00_0231A3C4
_022EF378: .word ov00_0231A378
_022EF37C: .word ov00_0231A3A0
	arm_func_end Dwci_RankingSessionInitialize

	arm_func_start Dwci_RankingSessionProcess
Dwci_RankingSessionProcess: ; 0x022EF380
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r0, _022EF49C ; =ov00_0231A2C4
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
	ldr r2, _022EF4A4 ; =Dwci_RankingSessionCompleteCallback
	mov r1, #0
	str r2, [sp]
	str r1, [sp, #4]
	ldr r0, [r0, #0x58]
	ldr r3, _022EF4A8 ; =Dwci_RankingSessionProgressCallback
	mov r2, r1
	bl DWC_GetGHTTPDataEx
	ldr r1, _022EF49C ; =ov00_0231A2C4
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
	ldr r0, _022EF49C ; =ov00_0231A2C4
	mov r1, #1
	str r1, [r0, #4]
	b _022EF48C
_022EF438:
	ldr r2, _022EF4A4 ; =Dwci_RankingSessionCompleteCallback
	mov r1, #0
	str r2, [sp]
	str r1, [sp, #4]
	ldr r0, [r0, #0x58]
	ldr r3, _022EF4A8 ; =Dwci_RankingSessionProgressCallback
	mov r2, r1
	bl DWC_GetGHTTPDataEx
	ldr r1, _022EF49C ; =ov00_0231A2C4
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
	ldreq r0, _022EF49C ; =ov00_0231A2C4
	moveq r1, #1
	streq r1, [r0, #4]
_022EF48C:
	ldr r0, _022EF49C ; =ov00_0231A2C4
	ldr r0, [r0, #4]
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EF49C: .word ov00_0231A2C4
_022EF4A0: .word 0xFFFEA048
_022EF4A4: .word Dwci_RankingSessionCompleteCallback
_022EF4A8: .word Dwci_RankingSessionProgressCallback
	arm_func_end Dwci_RankingSessionProcess

	arm_func_start Dwci_RankingSessionCancel
Dwci_RankingSessionCancel: ; 0x022EF4AC
	stmdb sp!, {r3, lr}
	ldr r0, _022EF4D4 ; =ov00_0231A2C4
	ldr r0, [r0, #0xc]
	cmp r0, #0
	blt _022EF4C4
	bl DWC_CancelGHTTPRequest
_022EF4C4:
	ldr r0, _022EF4D4 ; =ov00_0231A2C4
	mov r1, #0
	str r1, [r0, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EF4D4: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionCancel

	arm_func_start Dwci_RankingSessionShutdown
Dwci_RankingSessionShutdown: ; 0x022EF4D8
	stmdb sp!, {r3, lr}
	ldr r0, _022EF544 ; =ov00_0231A2C4
	ldr r1, [r0, #0x58]
	cmp r1, #0
	beq _022EF504
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	ldr r0, _022EF544 ; =ov00_0231A2C4
	mov r1, #0
	str r1, [r0, #0x58]
_022EF504:
	ldr r0, _022EF544 ; =ov00_0231A2C4
	ldr r0, [r0, #0x64]
	cmp r0, #0
	beq _022EF528
	bl DWCi_GsFree
	ldr r0, _022EF544 ; =ov00_0231A2C4
	mov r1, #0
	str r1, [r0, #0x68]
	str r1, [r0, #0x64]
_022EF528:
	bl DWC_ShutdownGHTTP
	ldr r0, _022EF544 ; =ov00_0231A2C4
	mov r1, #2
	str r1, [r0, #4]
	mov r1, #0
	str r1, [r0, #8]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EF544: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionShutdown

	arm_func_start Dwci_RankingSessionGetResponse
Dwci_RankingSessionGetResponse: ; 0x022EF548
	ldr r1, _022EF55C ; =ov00_0231A2C4
	ldr r2, [r1, #0x70]
	str r2, [r0]
	ldr r0, [r1, #0x6c]
	bx lr
	.align 2, 0
_022EF55C: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionGetResponse

	arm_func_start Dwci_RankingSessionPutAsync
Dwci_RankingSessionPutAsync: ; 0x022EF560
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x34
	ldr r4, _022EF784 ; =ov00_0231A2C4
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
	ldr r0, _022EF784 ; =ov00_0231A2C4
	ldr r0, [r0]
	bl strlen
	mov r4, r0
	ldr r0, _022EF798 ; =ov00_0231A2D8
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
	ldr r1, _022EF784 ; =ov00_0231A2C4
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
	ldr r3, _022EF798 ; =ov00_0231A2D8
	str r2, [sp, #0xc]
	ldr r2, [r1]
	ldr r1, _022EF7A4 ; =ov00_0231A400
	bl sprintf
	ldr r0, _022EF784 ; =ov00_0231A2C4
	ldr r4, [r0, #0x58]
	mov r0, r4
	bl strlen
	add r2, r4, r0
	ldr r1, _022EF784 ; =ov00_0231A2C4
	ldr r0, _022EF788 ; =ov00_0231A3EC
	str r2, [r1, #0x60]
	bl strlen
	ldr r4, _022EF784 ; =ov00_0231A2C4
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
	bl Dwci_RankingSessionEncrypt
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
	ldr r1, _022EF7A8 ; =ov00_0231A33C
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
	ldr r1, _022EF784 ; =ov00_0231A2C4
	mov r0, #0
	str r2, [r1, #0x74]
	add sp, sp, #0x34
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022EF784: .word ov00_0231A2C4
_022EF788: .word ov00_0231A3EC
_022EF78C: .word ov00_0231A368
_022EF790: .word ov00_0231A3F4
_022EF794: .word ov00_0231A3F8
_022EF798: .word ov00_0231A2D8
_022EF79C: .word ov00_0231A41C
_022EF7A0: .word ov00_0231A448
_022EF7A4: .word ov00_0231A400
_022EF7A8: .word ov00_0231A33C
	arm_func_end Dwci_RankingSessionPutAsync

	arm_func_start Dwci_RankingSessionGetAsync
Dwci_RankingSessionGetAsync: ; 0x022EF7AC
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr lr, [sp, #0x10]
	mov ip, #0
	str lr, [sp]
	str ip, [sp, #4]
	bl Dwci_RankingSessionPutAsync
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_RankingSessionGetAsync

	arm_func_start Dwci_Ndi_FreeAttr
Dwci_Ndi_FreeAttr: ; 0x022EF7D0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, #0
	ldr r6, _022EF80C ; =ov00_0232774C
	ldr r4, _022EF810 ; =ov00_02327744
	mov r5, r7
_022EF7E4:
	ldr r0, [r6, r7, lsl #2]
	cmp r0, #0
	beq _022EF7FC
	ldr r1, [r4]
	blx r1
	str r5, [r6, r7, lsl #2]
_022EF7FC:
	add r7, r7, #1
	cmp r7, #3
	blt _022EF7E4
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EF80C: .word ov00_0232774C
_022EF810: .word ov00_02327744
	arm_func_end Dwci_Ndi_FreeAttr

	arm_func_start SetAttr_Dwc
SetAttr_Dwc: ; 0x022EF814
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	ldrsb r1, [r6]
	mov r4, r0
	cmp r1, #0
	beq _022EF8D0
	mov r0, r6
	bl Dwci_Ndi_Strlen
	cmp r0, #0xa
	ble _022EF850
	ldr r0, _022EF8D8 ; =ov00_02327740
	mov r1, #7
	str r1, [r0]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022EF850:
	mov r0, r6
	bl Dwci_Ndi_Strlen
	mov r5, r0
	cmp r5, #0xa
	ble _022EF878
	ldr r0, _022EF8D8 ; =ov00_02327740
	mov r1, #7
	str r1, [r0]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022EF878:
	bl Dwci_Ndi_GetEncodeLenBase64
	ldr r1, _022EF8DC ; =ov00_02327730
	add r0, r0, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	ldr r1, _022EF8E0 ; =ov00_0232774C
	cmp r0, #0
	str r0, [r1, r4, lsl #2]
	bne _022EF8B4
	ldr r0, _022EF8D8 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022EF8B4:
	mov r1, r6
	mov r2, r5
	bl Dwci_Ndi_EncodeBase64
	ldr r1, _022EF8E0 ; =ov00_0232774C
	mov r2, #0
	ldr r1, [r1, r4, lsl #2]
	strb r2, [r1, r0]
_022EF8D0:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022EF8D8: .word ov00_02327740
_022EF8DC: .word ov00_02327730
_022EF8E0: .word ov00_0232774C
	arm_func_end SetAttr_Dwc

	arm_func_start DWCi_NdSetAttr
DWCi_NdSetAttr: ; 0x022EF8E4
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl Dwci_Ndi_LockGlobal
	bl Dwci_Ndi_FreeAttr
	mov r1, r6
	mov r0, #0
	bl SetAttr_Dwc
	cmp r0, #0
	beq _022EF944
	mov r1, r5
	mov r0, #1
	bl SetAttr_Dwc
	cmp r0, #0
	beq _022EF944
	mov r1, r4
	mov r0, #2
	bl SetAttr_Dwc
	cmp r0, #0
	beq _022EF944
	bl Dwci_Ndi_UnlockGlobal
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022EF944:
	bl Dwci_Ndi_FreeAttr
	bl Dwci_Ndi_UnlockGlobal
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWCi_NdSetAttr

	arm_func_start GetNChar_Dwc
GetNChar_Dwc: ; 0x022EF954
	stmdb sp!, {r4, lr}
	mov r4, #0
	mov lr, r4
	cmp r2, #0
	ble _022EF994
	mov r3, r4
_022EF96C:
	ldrsb ip, [r1]
	cmp ip, #0
	streqb r3, [r0], #1
	beq _022EF988
	add r4, r4, #1
	add r1, r1, #1
	strb ip, [r0], #1
_022EF988:
	add lr, lr, #1
	cmp lr, r2
	blt _022EF96C
_022EF994:
	mov r0, r4
	ldmia sp!, {r4, pc}
	arm_func_end GetNChar_Dwc

	arm_func_start DecodeChar_Dwc
DecodeChar_Dwc: ; 0x022EF99C
	cmp r0, #0x41
	blo _022EF9B0
	cmp r0, #0x5a
	subls r0, r0, #0x41
	bxls lr
_022EF9B0:
	cmp r0, #0x61
	blo _022EF9C4
	cmp r0, #0x7a
	subls r0, r0, #0x47
	bxls lr
_022EF9C4:
	cmp r0, #0x30
	blo _022EF9D8
	cmp r0, #0x39
	addls r0, r0, #4
	bxls lr
_022EF9D8:
	cmp r0, #0x2e
	moveq r0, #0x3e
	bxeq lr
	cmp r0, #0x2d
	moveq r0, #0x3f
	mvnne r0, #0
	bx lr
	arm_func_end DecodeChar_Dwc

	arm_func_start Dwci_Ndi_GetDecodeLenBase64
Dwci_Ndi_GetDecodeLenBase64: ; 0x022EF9F4
	mov r0, r0, asr #2
	add r0, r0, r0, lsl #1
	bx lr
	arm_func_end Dwci_Ndi_GetDecodeLenBase64

	arm_func_start Dwci_Ndi_GetEncodeLenBase64
Dwci_Ndi_GetEncodeLenBase64: ; 0x022EFA00
	ldr r1, _022EFA18 ; =0x55555556
	add r2, r0, #2
	smull r0, r3, r1, r2
	add r3, r3, r2, lsr #31
	mov r0, r3, lsl #2
	bx lr
	.align 2, 0
_022EFA18: .word 0x55555556
	arm_func_end Dwci_Ndi_GetEncodeLenBase64

	arm_func_start Dwci_Ndi_EncodeBase64
Dwci_Ndi_EncodeBase64: ; 0x022EFA1C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r7, r2
	mov r8, r1
	mov sb, r0
	cmp r7, #3
	movgt r2, #3
	add r0, sp, #0
	mov r1, r8
	mov r6, #0
	bl GetNChar_Dwc
	cmp r0, #0
	ble _022EFB00
	mov r5, #0
	ldr sl, _022EFB10 ; =ov00_023182A8
	mov r4, r5
	mov fp, #0x2a
_022EFA5C:
	cmp r7, #3
	strltb r5, [sp, #2]
	cmp r7, #2
	strltb r4, [sp, #1]
	ldrb r1, [sp, #2]
	ldrb r2, [sp]
	ldrb r3, [sp, #1]
	mov lr, r1, asr #6
	mov ip, r2, asr #2
	orr lr, lr, r3, lsl #2
	mov r3, r3, asr #4
	and ip, ip, #0xff
	orr r2, r3, r2, lsl #4
	ldrsb ip, [sl, ip]
	and r2, r2, #0x3f
	ldrsb r2, [sl, r2]
	strb ip, [sb]
	and ip, lr, #0x3f
	cmp r0, #1
	strb r2, [sb, #1]
	ldrgtsb r2, [sl, ip]
	and r1, r1, #0x3f
	add r8, r8, r0
	movle r2, fp
	cmp r0, #2
	ldrgtsb r1, [sl, r1]
	strb r2, [sb, #2]
	add r6, r6, #4
	movle r1, #0x2a
	strb r1, [sb, #3]
	add sb, sb, #4
	subs r7, r7, r0
	beq _022EFB00
	cmp r7, #3
	movgt r2, #3
	movle r2, r7
	add r0, sp, #0
	mov r1, r8
	bl GetNChar_Dwc
	cmp r0, #0
	bgt _022EFA5C
_022EFB00:
	mov r1, #0
	mov r0, r6
	strb r1, [sb]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022EFB10: .word ov00_023182A8
	arm_func_end Dwci_Ndi_EncodeBase64

	arm_func_start Dwci_Ndi_EecodeBase64
Dwci_Ndi_EecodeBase64: ; 0x022EFB14
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	mov sb, r0
	mov r7, r2
	add r0, sp, #3
	mov r2, #4
	mov r6, #0
	mov r8, r1
	bl GetNChar_Dwc
	mov r5, r0
	mov r4, r6
	b _022EFC20
_022EFB44:
	ldrb r0, [sp, #3]
	mov r1, #0
	strb r1, [sp]
	strb r1, [sp, #1]
	strb r1, [sp, #2]
	bl DecodeChar_Dwc
	movs r4, r0
	bmi _022EFBCC
	ldrb r0, [sp, #4]
	mov r1, r4, lsl #2
	strb r1, [sp]
	bl DecodeChar_Dwc
	movs r4, r0
	bmi _022EFBCC
	ldrsb r2, [sp]
	ldrb r0, [sp, #5]
	mov r1, r4, lsl #4
	orr r2, r2, r4, asr #4
	strb r2, [sp]
	strb r1, [sp, #1]
	bl DecodeChar_Dwc
	movs r4, r0
	bmi _022EFBCC
	ldrsb r2, [sp, #1]
	ldrb r0, [sp, #6]
	mov r1, r4, lsl #6
	orr r2, r2, r4, asr #2
	strb r1, [sp, #2]
	strb r2, [sp, #1]
	bl DecodeChar_Dwc
	movs r4, r0
	ldrplsb r0, [sp, #2]
	orrpl r0, r0, r4
	strplb r0, [sp, #2]
_022EFBCC:
	sub r1, r5, #1
	cmp r1, #0
	mov r2, #0
	ble _022EFBF4
	add r3, sp, #0
_022EFBE0:
	ldrsb r0, [r3], #1
	add r2, r2, #1
	cmp r2, r1
	strb r0, [sb], #1
	blt _022EFBE0
_022EFBF4:
	sub r0, r5, #1
	sub r7, r7, #4
	cmp r7, #0
	add r8, r8, r5
	add r6, r6, r0
	ble _022EFC30
	add r0, sp, #3
	mov r1, r8
	mov r2, #4
	bl GetNChar_Dwc
	mov r5, r0
_022EFC20:
	cmp r5, #0
	ble _022EFC30
	cmp r4, #0
	bge _022EFB44
_022EFC30:
	mov r0, r6
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end Dwci_Ndi_EecodeBase64

	arm_func_start StrAlloc_Dwc
StrAlloc_Dwc: ; 0x022EFC3C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	bl Dwci_Ndi_Strlen
	ldr r1, _022EFC84 ; =ov00_02327724
	mov r4, r0
	ldr r2, [r1, #0xc]
	add r0, r4, #1
	mov r1, #4
	blx r2
	movs r5, r0
	beq _022EFC7C
	mov r1, r6
	mov r2, r4
	bl Dwci_Ndi_Memcpy
	mov r0, #0
	strb r0, [r5, r4]
_022EFC7C:
	mov r0, r5
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022EFC84: .word ov00_02327724
	arm_func_end StrAlloc_Dwc

	arm_func_start DWCi_NdStartup
DWCi_NdStartup: ; 0x022EFC88
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr ip, _022EFE18 ; =ov00_02327724
	mov r5, r0
	mov r4, r1
	str r5, [ip, #0xc]
	mov r1, #0
	ldr r0, [sp, #0x20]
	str r4, [ip, #0x20]
	str r0, [ip, #0x18]
	str r1, [ip, #0x1c]
	str r1, [ip, #0x28]
	str r1, [ip, #0x2c]
	str r1, [ip, #0x30]
	str r1, [ip, #4]
	sub r0, r1, #1
	str r0, [ip, #0x24]
	str r1, [ip, #8]
	ldr r0, _022EFE1C ; =ov00_02327764
	mov r7, r2
	mov r6, r3
	str r1, [ip, #0x10]
	bl Dwci_Ndi_GetMacAddress
	ldr r0, _022EFE20 ; =ov00_023277AC
	bl Dwci_Ndi_GetUserAgent
	mov r0, r7
	bl StrAlloc_Dwc
	ldr r1, _022EFE18 ; =ov00_02327724
	cmp r0, #0
	str r0, [r1, #0x10]
	beq _022EFDD4
	mov r0, r6
	bl StrAlloc_Dwc
	ldr r1, _022EFE18 ; =ov00_02327724
	cmp r0, #0
	str r0, [r1, #8]
	beq _022EFDD4
	ldr r1, [sp, #0x18]
	ldr r0, _022EFE24 ; =ov00_02327758
	mov r2, #4
	bl Dwci_Ndi_EncodeBase64
	ldr r1, _022EFE24 ; =ov00_02327758
	mov r2, #0
	strb r2, [r1, r0]
	ldr r1, [sp, #0x1c]
	ldr r0, _022EFE28 ; =ov00_02327790
	mov r2, #0x10
	bl Dwci_Ndi_EncodeBase64
	ldr r1, _022EFE28 ; =ov00_02327790
	mov r2, #0
	strb r2, [r1, r0]
	bl Dwci_Ndi_InitHttpCallback
	cmp r0, #0
	beq _022EFDA0
	bl Dwci_Ndi_InitLockGlobal
	cmp r0, #0
	beq _022EFDA0
	mov r0, r5
	mov r1, r4
	mov r2, #0xa
	bl Nhttp_Startup
	cmp r0, #0
	beq _022EFD9C
	ldr r0, _022EFE2C ; =ov00_02327778
	bl Dwci_Ndi_GetApInfo
	ldr r1, _022EFE18 ; =ov00_02327724
	str r0, [r1, #4]
	mov r0, #1
	str r0, [r1, #0x14]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022EFD9C:
	bl Dwci_Ndi_ExitLockGlobal
_022EFDA0:
	ldr r1, _022EFE18 ; =ov00_02327724
	ldr r0, [r1, #8]
	ldr r1, [r1, #0x20]
	blx r1
	ldr r1, _022EFE18 ; =ov00_02327724
	ldr r0, [r1, #0x10]
	ldr r1, [r1, #0x20]
	blx r1
	ldr r0, _022EFE18 ; =ov00_02327724
	mov r1, #8
	str r1, [r0, #0x1c]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022EFDD4:
	ldr r1, _022EFE18 ; =ov00_02327724
	ldr r0, [r1, #8]
	cmp r0, #0
	beq _022EFDEC
	ldr r1, [r1, #0x20]
	blx r1
_022EFDEC:
	ldr r1, _022EFE18 ; =ov00_02327724
	ldr r0, [r1, #0x10]
	cmp r0, #0
	beq _022EFE04
	ldr r1, [r1, #0x20]
	blx r1
_022EFE04:
	ldr r0, _022EFE18 ; =ov00_02327724
	mov r1, #1
	str r1, [r0, #0x1c]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EFE18: .word ov00_02327724
_022EFE1C: .word ov00_02327764
_022EFE20: .word ov00_023277AC
_022EFE24: .word ov00_02327758
_022EFE28: .word ov00_02327790
_022EFE2C: .word ov00_02327778
	arm_func_end DWCi_NdStartup

	arm_func_start NhttpCleanupCallback
NhttpCleanupCallback: ; 0x022EFE30
	stmdb sp!, {r3, lr}
	bl Dwci_Ndi_FreeAttr
	bl Dwci_Ndi_ExitLockGlobal
	bl Dwci_Ndi_ExitHttpCallback
	ldr r1, _022EFE70 ; =ov00_02327724
	ldr r0, [r1, #8]
	ldr r1, [r1, #0x20]
	blx r1
	ldr r1, _022EFE70 ; =ov00_02327724
	ldr r0, [r1, #0x10]
	ldr r1, [r1, #0x20]
	blx r1
	ldr r0, _022EFE70 ; =ov00_02327724
	ldr r0, [r0]
	blx r0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EFE70: .word ov00_02327724
	arm_func_end NhttpCleanupCallback

	arm_func_start DWCi_NdCleanupAsync
DWCi_NdCleanupAsync: ; 0x022EFE74
	ldr r1, _022EFE90 ; =ov00_02327724
	mov r2, #0
	str r2, [r1, #0x14]
	str r0, [r1]
	ldr ip, _022EFE94 ; =Nhttp_CleanupAsync
	ldr r0, _022EFE98 ; =NhttpCleanupCallback
	bx ip
	.align 2, 0
_022EFE90: .word ov00_02327724
_022EFE94: .word Nhttp_CleanupAsync
_022EFE98: .word NhttpCleanupCallback
	arm_func_end DWCi_NdCleanupAsync

	arm_func_start DWCi_NdCancelAsync
DWCi_NdCancelAsync: ; 0x022EFE9C
	stmdb sp!, {r4, lr}
	bl Dwci_Ndi_PrepareHttpCallback
	cmp r0, #0
	bne _022EFEC8
	bl Dwci_Ndi_LockGlobal
	ldr r0, _022EFED4 ; =ov00_02327748
	ldr r4, [r0]
	bl Dwci_Ndi_UnlockGlobal
	mov r0, r4
	bl Nhttp_CancelRequestAsync
	ldmia sp!, {r4, pc}
_022EFEC8:
	bl Dwci_Ndi_UnprepareHttpCallback
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EFED4: .word ov00_02327748
	arm_func_end DWCi_NdCancelAsync

	arm_func_start Dwci_Ndi_GetApInfo
Dwci_Ndi_GetApInfo: ; 0x022EFED8
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	ldr ip, _022EFFC8 ; =ov00_023182EC
	add r3, sp, #0
	mov r4, r0
	mov r2, #6
_022EFEF0:
	ldrb r1, [ip]
	ldrb r0, [ip, #1]
	add ip, ip, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _022EFEF0
	ldrb r1, [ip]
	ldr r0, _022EFFCC ; =ov00_023277D0
	strb r1, [r3]
	bl DWC_GetApInfo
	cmp r0, #0
	beq _022EFFBC
	ldr r0, _022EFFD0 ; =ov00_023277D0
	ldr r1, [r0]
	cmp r1, #0
	blt _022EFF48
	cmp r1, #0xa
	addlt r0, r1, #0x30
	strltb r0, [sp, #1]
	blt _022EFF60
_022EFF48:
	cmp r1, #0xa
	blt _022EFF60
	cmp r1, #0x64
	bge _022EFF60
	add r0, sp, #0
	bl Dwci_Ndi_IntToStr
_022EFF60:
	ldr r0, _022EFFD0 ; =ov00_023277D0
	ldr r0, [r0]
	cmp r0, #4
	cmpne r0, #8
	bne _022EFFA0
	ldr r0, _022EFFD0 ; =ov00_023277D0
	ldr r0, [r0, #4]
	cmp r0, #0
	blt _022EFF90
	cmp r0, #0xa
	addlt r0, r0, #0x30
	strltb r0, [sp, #3]
_022EFF90:
	ldr r1, _022EFFD4 ; =ov00_023277D8
	add r0, sp, #4
	mov r2, #9
	bl Dwci_Ndi_Memcpy
_022EFFA0:
	add r1, sp, #0
	mov r0, r4
	mov r2, #0xd
	bl Dwci_Ndi_EncodeBase64
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r4, pc}
_022EFFBC:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EFFC8: .word ov00_023182EC
_022EFFCC: .word ov00_023277D0
_022EFFD0: .word ov00_023277D0
_022EFFD4: .word ov00_023277D8
	arm_func_end Dwci_Ndi_GetApInfo

	arm_func_start Dwci_Ndi_GetDSdesc
Dwci_Ndi_GetDSdesc: ; 0x022EFFD8
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x24
	mov r5, r0
	mov r4, r1
	add r0, sp, #0x10
	mov r1, #0x14
	bl Dwci_Ndi_Memclr
	add r0, sp, #0x10
	bl DWCi_BM_GetWiFiInfo
	ldr r1, [sp, #0x10]
	ldr r2, [sp, #0x14]
	mov r0, #0
	cmp r2, r0
	cmpeq r1, r0
	addeq sp, sp, #0x24
	ldmeqia sp!, {r4, r5, pc}
	add r0, sp, #0
	mov r3, #0xd
	bl Dwci_Ndi_IntToStrFigure
	cmp r0, #0
	addlt sp, sp, #0x24
	movlt r0, #0
	ldmltia sp!, {r4, r5, pc}
	add r1, sp, #0
	mov r0, r4
	mov r2, #0xd
	bl Dwci_Ndi_EncodeBase64
	ldr r1, _022F0060 ; =0x027FFE0C
	mov r0, r5
	mov r2, #4
	bl Dwci_Ndi_EncodeBase64
	mov r0, #1
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_022F0060: .word 0x027FFE0C
	arm_func_end Dwci_Ndi_GetDSdesc

	arm_func_start Dwci_Ndi_GetUserAgent
Dwci_Ndi_GetUserAgent: ; 0x022F0064
	stmdb sp!, {r3, lr}
	ldr r2, _022F0084 ; =ov00_0231A534
	mov ip, #1
	mov r1, #0x21
	mov r3, #3
	str ip, [sp]
	bl OS_SNPrintf
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F0084: .word ov00_0231A534
	arm_func_end Dwci_Ndi_GetUserAgent

	arm_func_start Req_Callback_Dwc
Req_Callback_Dwc: ; 0x022F0088
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	mov sb, r2
	mov sl, r1
	ldr r1, [sb, #8]
	cmp r0, #0
	str r1, [sp, #8]
	ldr r1, [sb, #0xc]
	ldr r5, [sb, #4]
	str r1, [sp, #4]
	mvn r1, #0
	str r1, [sp]
	beq _022F00D0
	cmp r0, #6
	beq _022F02AC
	cmp r0, #8
	beq _022F02A4
	b _022F02B4
_022F00D0:
	ldr r1, _022F03A0 ; =ov00_0231A550
	add r2, sp, #0x14
	mov r0, sl
	bl Nhttp_GetHeaderField
	cmp r0, #3
	movne r4, #3
	bne _022F02B8
	ldr r0, [sp, #0x14]
	mov r1, #3
	bl Dwci_Ndi_StrToInt
	ldr r1, _022F03A4 ; =0x0000012E
	cmp r0, r1
	bne _022F021C
	add r1, sp, #0x10
	mov r0, sl
	mov r8, #0
	bl Nhttp_GetBodyAll
	movs r6, r0
	movmi r4, #3
	bmi _022F02B8
	cmp r6, #0
	mov r7, r8
	ble _022F0208
	ldr r4, _022F03A8 ; =ov00_0231A560
	mov fp, #8
_022F0134:
	ldr r3, [sp, #0x10]
	mov r1, r7
	add r2, r3, r7
	b _022F014C
_022F0144:
	add r2, r2, #1
	add r7, r7, #1
_022F014C:
	ldrsb r0, [r2]
	cmp r0, #0x3d
	beq _022F0160
	cmp r7, r6
	blt _022F0144
_022F0160:
	sub r0, r7, r1
	cmp r0, #8
	add r7, r7, #1
	bne _022F018C
	add r0, r3, r1
	mov r1, r4
	mov r2, fp
	bl Dwci_Ndi_Strncmp
	cmp r0, #0
	moveq r8, #1
	movne r8, #0
_022F018C:
	ldr r1, [sp, #0x10]
	mov r3, r7
	add r2, r1, r7
	b _022F01A4
_022F019C:
	add r2, r2, #1
	add r7, r7, #1
_022F01A4:
	ldrsb r0, [r2]
	cmp r0, #0x26
	cmpne r0, #0xd
	cmpne r0, #0
	beq _022F01C0
	cmp r7, r6
	blt _022F019C
_022F01C0:
	cmp r8, #0
	sub r2, r7, r3
	add r7, r7, #1
	beq _022F0200
	cmp r2, #4
	bne _022F0208
	add r0, sp, #0xc
	add r1, r1, r3
	bl Dwci_Ndi_EecodeBase64
	mov r1, r0
	add r0, sp, #0xc
	mov r2, #0
	strb r2, [r0, r1]
	bl Dwci_Ndi_StrToInt
	str r0, [sp]
	b _022F0208
_022F0200:
	cmp r7, r6
	blt _022F0134
_022F0208:
	ldr r0, [sp]
	cmp r0, #0
	movlt r4, #3
	movge r4, #5
	b _022F02B8
_022F021C:
	cmp r0, #0
	ble _022F022C
	cmp r0, #0xc8
	beq _022F0234
_022F022C:
	mov r4, #3
	b _022F02B8
_022F0234:
	cmp r5, #1
	beq _022F0250
	cmp r5, #2
	beq _022F026C
	cmp r5, #3
	beq _022F0288
	b _022F02B8
_022F0250:
	mov r0, sl
	mov r1, sb
	bl Dwci_Ndi_Response_Count
	cmp r0, #0
	movne r4, #0
	moveq r4, #3
	b _022F02B8
_022F026C:
	mov r0, sl
	mov r1, sb
	bl Dwci_Ndi_Response_List
	cmp r0, #0
	movne r4, #0
	moveq r4, #3
	b _022F02B8
_022F0288:
	mov r0, sl
	mov r1, sb
	bl Dwci_Ndi_Response_Contents
	cmp r0, #0
	movne r4, #0
	moveq r4, #3
	b _022F02B8
_022F02A4:
	mov r4, #6
	b _022F02B8
_022F02AC:
	mov r4, #4
	b _022F02B8
_022F02B4:
	mov r4, #3
_022F02B8:
	cmp r5, #1
	beq _022F0328
	cmp r5, #2
	beq _022F02D4
	cmp r5, #3
	beq _022F0318
	b _022F0328
_022F02D4:
	ldr r0, [sb, #0x20]
	cmp r0, #0
	beq _022F02EC
	ldr r1, _022F03AC ; =ov00_02327744
	ldr r1, [r1]
	blx r1
_022F02EC:
	ldr r0, [sb, #0x1c]
	cmp r0, #0
	beq _022F0304
	ldr r1, _022F03AC ; =ov00_02327744
	ldr r1, [r1]
	blx r1
_022F0304:
	ldr r1, _022F03AC ; =ov00_02327744
	ldr r0, [sb, #0x18]
	ldr r1, [r1]
	blx r1
	b _022F0328
_022F0318:
	ldr r1, _022F03AC ; =ov00_02327744
	ldr r0, [sb, #0x10]
	ldr r1, [r1]
	blx r1
_022F0328:
	bl Dwci_Ndi_LockGlobal
	ldr r0, _022F03B0 ; =ov00_02327748
	mvn r1, #0
	str r1, [r0]
	bl Dwci_Ndi_UnlockGlobal
	mov r0, sl
	bl Nhttp_DestroyResponse
	ldr r1, _022F03AC ; =ov00_02327744
	mov r0, sb
	ldr r1, [r1]
	blx r1
	bl Dwci_Ndi_UnprepareHttpCallback
	cmp r4, #0
	ldrne r0, _022F03B4 ; =ov00_02327740
	strne r4, [r0]
	ldr r0, [sp, #8]
	cmp r0, #0
	beq _022F0384
	ldr r2, [sp]
	ldr r3, [sp, #8]
	mov r0, r5
	mov r1, r4
	blx r3
_022F0384:
	ldr r0, [sp, #4]
	cmp r0, #0
	addeq sp, sp, #0x18
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	bl Dwci_Ndi_KickThread
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F03A0: .word ov00_0231A550
_022F03A4: .word 0x0000012E
_022F03A8: .word ov00_0231A560
_022F03AC: .word ov00_02327744
_022F03B0: .word ov00_02327748
_022F03B4: .word ov00_02327740
	arm_func_end Req_Callback_Dwc

	arm_func_start FreeHttp
FreeHttp: ; 0x022F03B8
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, r1
	bl Nhttp_DestroyRequest
	bl Dwci_Ndi_UnprepareHttpCallback
	ldr r1, _022F03E0 ; =ov00_02327744
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F03E0: .word ov00_02327744
	arm_func_end FreeHttp

	arm_func_start SetupHttp
SetupHttp: ; 0x022F03E4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	mov r8, r0
	mov r7, r1
	ldr r0, _022F0710 ; =ov00_0232780C
	ldr r1, _022F0714 ; =ov00_02327818
	mov r6, r2
	mov r5, r3
	bl Dwci_Ndi_GetDSdesc
	cmp r0, #0
	bne _022F0428
	ldr r0, _022F0718 ; =ov00_02327740
	mov r1, #8
	str r1, [r0]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F0428:
	ldr r1, _022F071C ; =ov00_02327730
	mov r0, #0x24
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs r4, r0
	bne _022F045C
	ldr r0, _022F0718 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F045C:
	ldr r0, _022F0720 ; =ov00_0232773C
	mov r1, #0
	ldr r0, [r0]
	str r0, [r4, #8]
	str r1, [r4, #0xc]
	bl Dwci_Ndi_PrepareHttpCallback
	cmp r0, #0
	bne _022F04A4
	ldr r1, _022F0724 ; =ov00_02327744
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0718 ; =ov00_02327740
	mov r1, #2
	str r1, [r0]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F04A4:
	ldr r1, _022F0728 ; =Req_Callback_Dwc
	ldr r0, _022F072C ; =ov00_02327734
	stmia sp, {r1, r4}
	ldr r0, [r0]
	ldr r3, [sp, #0x20]
	mov r2, r5
	mov r1, #1
	bl Nhttp_CreateRequest
	movs r5, r0
	bne _022F04F8
	bl Dwci_Ndi_UnprepareHttpCallback
	ldr r1, _022F0724 ; =ov00_02327744
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0718 ; =ov00_02327740
	mov r1, #3
	str r1, [r0]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F04F8:
	ldr r1, _022F0730 ; =ov00_0231A54C
	str r4, [r8]
	mov r2, #1
	str r5, [r7]
	bl Nhttp_SetCaChain
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0734 ; =ov00_0231A56C
	ldr r2, _022F0738 ; =ov00_023277AC
	mov r0, r5
	bl Nhttp_AddHeaderField
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F073C ; =ov00_0231A578
	ldr r2, _022F0740 ; =ov00_02327758
	mov r0, r5
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0744 ; =ov00_0231A580
	ldr r2, _022F0710 ; =ov00_0232780C
	mov r0, r5
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0748 ; =ov00_0231A58C
	ldr r2, _022F074C ; =ov00_02327790
	mov r0, r5
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r0, _022F0750 ; =ov00_0232772C
	ldr r1, _022F0754 ; =ov00_0231A594
	ldr r2, [r0]
	mov r0, r5
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0758 ; =ov00_0231A59C
	ldr r2, _022F0714 ; =ov00_02327818
	mov r0, r5
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F075C ; =ov00_0231A5A4
	ldr r2, _022F0760 ; =ov00_02327764
	mov r0, r5
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0764 ; =ov00_0231A5AC
	mov r0, r5
	mov r2, r6
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r0, _022F0768 ; =ov00_0232774C
	ldr r2, [r0]
	cmp r2, #0
	beq _022F05FC
	ldr r1, _022F076C ; =ov00_0231A5B4
	mov r0, r5
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F05FC:
	ldr r0, _022F0768 ; =ov00_0232774C
	ldr r2, [r0, #4]
	cmp r2, #0
	beq _022F0620
	ldr r1, _022F0770 ; =ov00_0231A5BC
	mov r0, r5
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F0620:
	ldr r0, _022F0768 ; =ov00_0232774C
	ldr r2, [r0, #8]
	cmp r2, #0
	beq _022F0644
	ldr r1, _022F0774 ; =ov00_0231A5C4
	mov r0, r5
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F0644:
	ldr r0, _022F0778 ; =ov00_02327728
	ldr r0, [r0]
	cmp r0, #0
	beq _022F066C
	ldr r1, _022F077C ; =ov00_0231A5CC
	ldr r2, _022F0780 ; =ov00_02327778
	mov r0, r5
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F066C:
	ldr r0, [sp, #0x24]
	cmp r0, #0
	beq _022F06E0
	bl Dwci_Ndi_Strlen
	mov r6, r0
	cmp r6, #0x40
	ble _022F06AC
	ldr r2, _022F0718 ; =ov00_02327740
	mov r3, #7
	mov r0, r4
	mov r1, r5
	str r3, [r2]
	bl FreeHttp
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F06AC:
	ldr r0, _022F0784 ; =ov00_02327830
	mov r1, #0x59
	bl Dwci_Ndi_Memclr
	ldr r1, [sp, #0x24]
	ldr r0, _022F0784 ; =ov00_02327830
	mov r2, r6
	bl Dwci_Ndi_EncodeBase64
	ldr r1, _022F0788 ; =ov00_0231A5D4
	ldr r2, _022F0784 ; =ov00_02327830
	mov r0, r5
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F06E0:
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F06EC:
	mov r0, r4
	mov r1, r5
	bl FreeHttp
	ldr r0, _022F0718 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022F0710: .word ov00_0232780C
_022F0714: .word ov00_02327818
_022F0718: .word ov00_02327740
_022F071C: .word ov00_02327730
_022F0720: .word ov00_0232773C
_022F0724: .word ov00_02327744
_022F0728: .word Req_Callback_Dwc
_022F072C: .word ov00_02327734
_022F0730: .word ov00_0231A54C
_022F0734: .word ov00_0231A56C
_022F0738: .word ov00_023277AC
_022F073C: .word ov00_0231A578
_022F0740: .word ov00_02327758
_022F0744: .word ov00_0231A580
_022F0748: .word ov00_0231A58C
_022F074C: .word ov00_02327790
_022F0750: .word ov00_0232772C
_022F0754: .word ov00_0231A594
_022F0758: .word ov00_0231A59C
_022F075C: .word ov00_0231A5A4
_022F0760: .word ov00_02327764
_022F0764: .word ov00_0231A5AC
_022F0768: .word ov00_0232774C
_022F076C: .word ov00_0231A5B4
_022F0770: .word ov00_0231A5BC
_022F0774: .word ov00_0231A5C4
_022F0778: .word ov00_02327728
_022F077C: .word ov00_0231A5CC
_022F0780: .word ov00_02327778
_022F0784: .word ov00_02327830
_022F0788: .word ov00_0231A5D4
	arm_func_end SetupHttp

	arm_func_start RunHttp
RunHttp: ; 0x022F078C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	bl Dwci_Ndi_LockGlobal
	mov r0, r4
	bl Nhttp_SendRequestAsync
	ldr r1, _022F07E4 ; =ov00_02327748
	str r0, [r5]
	str r0, [r1]
	bl Dwci_Ndi_UnlockGlobal
	ldr r0, [r5]
	cmp r0, #0
	movge r0, #1
	ldmgeia sp!, {r3, r4, r5, pc}
	mov r0, r5
	mov r1, r4
	bl FreeHttp
	ldr r0, _022F07E8 ; =ov00_02327740
	mov r1, #3
	str r1, [r0]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F07E4: .word ov00_02327748
_022F07E8: .word ov00_02327740
	arm_func_end RunHttp

	arm_func_start DWCi_NdGetFileListNumAsync
DWCi_NdGetFileListNumAsync: ; 0x022F07EC
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	mov ip, #0x80
	mov r4, r0
	str ip, [sp]
	mov ip, #0
	ldr r2, _022F0860 ; =ov00_023182FC
	ldr r3, _022F0864 ; =ov00_0232788C
	add r0, sp, #0xc
	add r1, sp, #8
	str ip, [sp, #4]
	bl SetupHttp
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [sp, #0xc]
	mov r1, #1
	str r1, [r0, #4]
	ldr r0, [sp, #0xc]
	str r4, [r0, #0x10]
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	bl RunHttp
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F0860: .word ov00_023182FC
_022F0864: .word ov00_0232788C
	arm_func_end DWCi_NdGetFileListNumAsync

	arm_func_start DWCi_NdGetFileListAsync
DWCi_NdGetFileListAsync: ; 0x022F0868
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x1c
	mov r4, r2
	mov r6, r1
	ldr r1, _022F0B14 ; =ov00_02327730
	mov r7, r4, lsl #8
	cmp r7, #0x80
	ldr r2, [r1]
	movlt r7, #0x80
	mov r5, r0
	mov r0, r7
	mov r1, #4
	blx r2
	movs r8, r0
	bne _022F08BC
	ldr r0, _022F0B18 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	add sp, sp, #0x1c
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F08BC:
	add r0, sp, #0x10
	mov r1, r6
	bl Dwci_Ndi_IntToStr
	mov r6, r0
	bl Dwci_Ndi_GetEncodeLenBase64
	ldr r1, _022F0B14 ; =ov00_02327730
	add r0, r0, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs sb, r0
	bne _022F0914
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0B18 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	add sp, sp, #0x1c
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F0914:
	add r1, sp, #0x10
	mov r2, r6
	bl Dwci_Ndi_EncodeBase64
	mov r1, #0
	strb r1, [sb, r0]
	add r0, sp, #0x10
	mov r1, r4
	bl Dwci_Ndi_IntToStr
	mov r6, r0
	bl Dwci_Ndi_GetEncodeLenBase64
	ldr r1, _022F0B14 ; =ov00_02327730
	add r0, r0, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs sl, r0
	bne _022F0990
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sb
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0B18 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	add sp, sp, #0x1c
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F0990:
	add r1, sp, #0x10
	mov r2, r6
	bl Dwci_Ndi_EncodeBase64
	mov r6, #0
	strb r6, [sl, r0]
	str r7, [sp]
	ldr r2, _022F0B20 ; =ov00_02318308
	add r0, sp, #0xc
	add r1, sp, #8
	mov r3, r8
	str r6, [sp, #4]
	bl SetupHttp
	cmp r0, #0
	bne _022F0A04
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sl
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sb
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, r8
	ldr r1, [r1]
	blx r1
	add sp, sp, #0x1c
	mov r0, r6
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F0A04:
	ldr r0, [sp, #8]
	ldr r1, _022F0B24 ; =ov00_0231A5E4
	mov r2, sb
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F0AC0
	ldr r0, [sp, #8]
	ldr r1, _022F0B28 ; =ov00_0231A5EC
	mov r2, sl
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F0AC0
	ldr r0, [sp, #0xc]
	mov r1, #2
	str r1, [r0, #4]
	ldr r0, [sp, #0xc]
	str r5, [r0, #0x10]
	ldr r0, [sp, #0xc]
	str sb, [r0, #0x1c]
	ldr r0, [sp, #0xc]
	str sl, [r0, #0x20]
	ldr r0, [sp, #0xc]
	str r4, [r0, #0x14]
	ldr r0, [sp, #0xc]
	str r8, [r0, #0x18]
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	bl RunHttp
	cmp r0, #0
	addne sp, sp, #0x1c
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sl
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sb
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, r8
	ldr r1, [r1]
	blx r1
	add sp, sp, #0x1c
	mov r0, r6
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F0AC0:
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sl
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sb
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	bl FreeHttp
	ldr r0, _022F0B18 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F0B14: .word ov00_02327730
_022F0B18: .word ov00_02327740
_022F0B1C: .word ov00_02327744
_022F0B20: .word ov00_02318308
_022F0B24: .word ov00_0231A5E4
_022F0B28: .word ov00_0231A5EC
	arm_func_end DWCi_NdGetFileListAsync

	arm_func_start DWCi_NdGetFileAsync
DWCi_NdGetFileAsync: ; 0x022F0B2C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x10
	mov sb, r0
	ldr r4, [sb, #0xac]
	mov r8, r1
	mov r7, r3
	cmp r2, r4
	bhs _022F0B64
	ldr r0, _022F0CDC ; =ov00_02327740
	mov r1, #7
	str r1, [r0]
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F0B64:
	bl Dwci_Ndi_Strlen
	mov r4, r0
	cmp r4, #0x20
	ble _022F0B8C
	ldr r0, _022F0CDC ; =ov00_02327740
	mov r1, #7
	str r1, [r0]
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F0B8C:
	cmp r4, #0
	movle r6, #0
	ble _022F0BA0
	bl Dwci_Ndi_GetEncodeLenBase64
	mov r6, r0
_022F0BA0:
	ldr r1, _022F0CE0 ; =ov00_02327730
	add r0, r6, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs r5, r0
	bne _022F0BD4
	ldr r0, _022F0CDC ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F0BD4:
	ldr r1, [sb, #0xac]
	ldr r2, _022F0CE4 ; =ov00_02318314
	str r1, [sp]
	add r0, sp, #0xc
	add r1, sp, #8
	mov r3, r8
	str r7, [sp, #4]
	bl SetupHttp
	cmp r0, #0
	bne _022F0C18
	ldr r1, _022F0CE8 ; =ov00_02327744
	mov r0, r5
	ldr r1, [r1]
	blx r1
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F0C18:
	cmp r6, #0
	ble _022F0C50
	mov r0, r5
	mov r1, sb
	mov r2, r4
	bl Dwci_Ndi_EncodeBase64
	mov r1, #0
	strb r1, [r5, r0]
	ldr r0, [sp, #8]
	ldr r1, _022F0CEC ; =ov00_0231A5F0
	mov r2, r5
	bl Nhttp_AddPostDataAscii
	cmp r0, #0
	beq _022F0CA8
_022F0C50:
	ldr r0, [sp, #0xc]
	mov r1, #3
	str r1, [r0, #4]
	ldr r0, [sp, #0xc]
	str r5, [r0, #0x10]
	ldr r1, [sb, #0xac]
	ldr r0, [sp, #0xc]
	str r1, [r0, #0x14]
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	bl RunHttp
	cmp r0, #0
	addne sp, sp, #0x10
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldr r1, _022F0CE8 ; =ov00_02327744
	mov r0, r5
	ldr r1, [r1]
	blx r1
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F0CA8:
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	bl FreeHttp
	ldr r1, _022F0CE8 ; =ov00_02327744
	mov r0, r5
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0CDC ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022F0CDC: .word ov00_02327740
_022F0CE0: .word ov00_02327730
_022F0CE4: .word ov00_02318314
_022F0CE8: .word ov00_02327744
_022F0CEC: .word ov00_0231A5F0
	arm_func_end DWCi_NdGetFileAsync

	arm_func_start Dwci_Ndi_Response_Count
Dwci_Ndi_Response_Count: ; 0x022F0CF0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r1
	add r1, sp, #0
	bl Nhttp_GetBodyAll
	movs r1, r0
	bmi _022F0D38
	ldr r0, [sp]
	bl Dwci_Ndi_StrToInt
	ldr r1, [r4, #0x10]
	add sp, sp, #4
	str r0, [r1]
	ldr r0, [r4, #0x10]
	ldr r0, [r0]
	cmp r0, #0
	movge r0, #1
	movlt r0, #0
	ldmia sp!, {r3, r4, pc}
_022F0D38:
	mov r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end Dwci_Ndi_Response_Count

	arm_func_start Dwci_Ndi_Response_Contents
Dwci_Ndi_Response_Contents: ; 0x022F0D44
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r1
	add r1, sp, #0
	bl Nhttp_GetBodyAll
	ldr r1, [r4, #0x14]
	cmp r0, r1
	moveq r0, #1
	movne r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end Dwci_Ndi_Response_Contents

	arm_func_start Dwci_Ndi_Response_List
Dwci_Ndi_Response_List: ; 0x022F0D70
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	ldr r2, [r1, #0x14]
	str r1, [sp]
	mov r1, #0xb0
	mul r1, r2, r1
	mov r4, r0
	ldr r0, [sp]
	mov r2, #0
	ldr r0, [r0, #0x10]
	str r2, [sp, #4]
	bl Dwci_Ndi_Memclr
	ldr r1, _022F0FF0 ; =ov00_0231A5FC
	add r2, sp, #0x10
	mov r0, r4
	bl Nhttp_GetHeaderField
	cmp r0, #0
	ble _022F0DD8
	ldr r1, [sp, #0x10]
	ldrsb r0, [r1]
	cmp r0, #0x30
	ldreqsb r0, [r1, #1]
	cmpeq r0, #0
	addeq sp, sp, #0x18
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F0DD8:
	add r1, sp, #0x14
	mov r0, r4
	bl Nhttp_GetBodyAll
	mov r4, r0
	cmp r4, #0
	ble _022F0FE4
	ldr r0, [sp]
	mov r5, #0
	ldr r0, [r0, #0x14]
	str r5, [sp, #0xc]
	cmp r0, #0
	ble _022F0FE4
	str r5, [sp, #8]
_022F0E0C:
	cmp r5, r4
	movge r0, #1
	strge r0, [sp, #4]
	bge _022F0FE4
	ldr r0, [sp]
	mov r6, #0
	ldr r1, [r0, #0x10]
	ldr r0, [sp, #8]
	mov r7, r5
	mov r2, r6
	str r6, [sp, #4]
	cmp r5, r4
	add r8, r1, r0
	bge _022F0FBC
	mov sl, r6
	mov fp, #1
_022F0E4C:
	ldr r3, [sp, #0x14]
	ldrsb r0, [r3, r5]
	cmp r0, #0xd
	moveq r2, fp
	beq _022F0FB0
	cmp r2, #0
	beq _022F0EB8
	cmp r0, #0xa
	bne _022F0FAC
	cmp r6, #5
	bne _022F0E9C
	sub r0, r5, #1
	sub r1, r0, r7
	cmp r1, #8
	bgt _022F0FE4
	add r0, r3, r7
	bl Dwci_Ndi_StrToInt
	cmp r0, #0
	blt _022F0FE4
	str r0, [r8, #0xac]
_022F0E9C:
	cmp r6, #5
	movge r0, #1
	strge r0, [sp, #4]
	movlt r0, #0
	add r5, r5, #1
	strlt r0, [sp, #4]
	b _022F0FBC
_022F0EB8:
	cmp r0, #9
	bne _022F0FAC
	cmp r6, #5
	addls pc, pc, r6, lsl #2
	b _022F0FA4
_022F0ECC: ; jump table
	b _022F0EE4 ; case 0
	b _022F0F00 ; case 1
	b _022F0F30 ; case 2
	b _022F0F4C ; case 3
	b _022F0F68 ; case 4
	b _022F0F84 ; case 5
_022F0EE4:
	sub r2, r5, r7
	cmp r2, #0x20
	bhi _022F0FE4
	add r1, r3, r7
	mov r0, r8
	bl Dwci_Ndi_Memcpy
	b _022F0FA4
_022F0F00:
	sub sb, r5, r7
	mov r0, sb
	bl Dwci_Ndi_GetDecodeLenBase64
	cmp r0, #0x66
	bhi _022F0FE4
	ldr r0, [sp, #0x14]
	mov r2, sb
	add r1, r0, r7
	add r0, r8, #0x22
	bl Dwci_Ndi_EecodeBase64
	strh sl, [r8, #0x86]
	b _022F0FA4
_022F0F30:
	sub r2, r5, r7
	cmp r2, #0xa
	bhi _022F0FE4
	add r1, r3, r7
	add r0, r8, #0x88
	bl Dwci_Ndi_Memcpy
	b _022F0FA4
_022F0F4C:
	sub r2, r5, r7
	cmp r2, #0xa
	bhi _022F0FE4
	add r1, r3, r7
	add r0, r8, #0x93
	bl Dwci_Ndi_Memcpy
	b _022F0FA4
_022F0F68:
	sub r2, r5, r7
	cmp r2, #0xa
	bhi _022F0FE4
	add r1, r3, r7
	add r0, r8, #0x9e
	bl Dwci_Ndi_Memcpy
	b _022F0FA4
_022F0F84:
	sub r1, r5, r7
	cmp r1, #8
	bgt _022F0FE4
	add r0, r3, r7
	bl Dwci_Ndi_StrToInt
	cmp r0, #0
	blt _022F0FE4
	str r0, [r8, #0xac]
_022F0FA4:
	add r6, r6, #1
	add r7, r5, #1
_022F0FAC:
	mov r2, #0
_022F0FB0:
	add r5, r5, #1
	cmp r5, r4
	blt _022F0E4C
_022F0FBC:
	ldr r0, [sp]
	ldr r1, [r0, #0x14]
	ldr r0, [sp, #0xc]
	add r0, r0, #1
	str r0, [sp, #0xc]
	cmp r0, r1
	ldr r0, [sp, #8]
	add r0, r0, #0xb0
	str r0, [sp, #8]
	blt _022F0E0C
_022F0FE4:
	ldr r0, [sp, #4]
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F0FF0: .word ov00_0231A5FC
	arm_func_end Dwci_Ndi_Response_List

	arm_func_start Dwci_Ndi_InitLockGlobal
Dwci_Ndi_InitLockGlobal: ; 0x022F0FF4
	stmdb sp!, {r3, lr}
	ldr r0, _022F1008 ; =ov00_02327928
	bl OS_InitMutex
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F1008: .word ov00_02327928
	arm_func_end Dwci_Ndi_InitLockGlobal

	arm_func_start Dwci_Ndi_ExitLockGlobal
Dwci_Ndi_ExitLockGlobal: ; 0x022F100C
	bx lr
	arm_func_end Dwci_Ndi_ExitLockGlobal

	arm_func_start Dwci_Ndi_LockGlobal
Dwci_Ndi_LockGlobal: ; 0x022F1010
	ldr ip, _022F101C ; =OS_LockMutex
	ldr r0, _022F1020 ; =ov00_02327928
	bx ip
	.align 2, 0
_022F101C: .word OS_LockMutex
_022F1020: .word ov00_02327928
	arm_func_end Dwci_Ndi_LockGlobal

	arm_func_start Dwci_Ndi_UnlockGlobal
Dwci_Ndi_UnlockGlobal: ; 0x022F1024
	ldr ip, _022F1030 ; =OS_UnlockMutex
	ldr r0, _022F1034 ; =ov00_02327928
	bx ip
	.align 2, 0
_022F1030: .word OS_UnlockMutex
_022F1034: .word ov00_02327928
	arm_func_end Dwci_Ndi_UnlockGlobal

	arm_func_start Dwci_Ndi_InitHttpCallback
Dwci_Ndi_InitHttpCallback: ; 0x022F1038
	stmdb sp!, {r3, lr}
	ldr r0, _022F1058 ; =ov00_02327910
	bl OS_InitMutex
	ldr r0, _022F105C ; =ov00_0232790C
	mov r1, #0
	str r1, [r0]
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F1058: .word ov00_02327910
_022F105C: .word ov00_0232790C
	arm_func_end Dwci_Ndi_InitHttpCallback

	arm_func_start Dwci_Ndi_ExitHttpCallback
Dwci_Ndi_ExitHttpCallback: ; 0x022F1060
	bx lr
	arm_func_end Dwci_Ndi_ExitHttpCallback

	arm_func_start Dwci_Ndi_PrepareHttpCallback
Dwci_Ndi_PrepareHttpCallback: ; 0x022F1064
	stmdb sp!, {r4, lr}
	ldr r0, _022F10A4 ; =ov00_02327910
	bl OS_LockMutex
	ldr r0, _022F10A8 ; =ov00_0232790C
	ldr r0, [r0]
	cmp r0, #0
	moveq r4, #1
	movne r4, #0
	cmp r4, #0
	ldrne r0, _022F10A8 ; =ov00_0232790C
	movne r1, #1
	strne r1, [r0]
	ldr r0, _022F10A4 ; =ov00_02327910
	bl OS_UnlockMutex
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F10A4: .word ov00_02327910
_022F10A8: .word ov00_0232790C
	arm_func_end Dwci_Ndi_PrepareHttpCallback

	arm_func_start Dwci_Ndi_UnprepareHttpCallback
Dwci_Ndi_UnprepareHttpCallback: ; 0x022F10AC
	stmdb sp!, {r3, lr}
	ldr r0, _022F10D0 ; =ov00_02327910
	bl OS_LockMutex
	ldr r1, _022F10D4 ; =ov00_0232790C
	mov r2, #0
	ldr r0, _022F10D0 ; =ov00_02327910
	str r2, [r1]
	bl OS_UnlockMutex
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F10D0: .word ov00_02327910
_022F10D4: .word ov00_0232790C
	arm_func_end Dwci_Ndi_UnprepareHttpCallback

	arm_func_start Dwci_Ndi_KickThread
Dwci_Ndi_KickThread: ; 0x022F10D8
	ldr ip, _022F10E8 ; =OS_SendMessage
	mov r1, #0
	mov r2, r1
	bx ip
	.align 2, 0
_022F10E8: .word OS_SendMessage
	arm_func_end Dwci_Ndi_KickThread

	arm_func_start Dwci_Ndi_GetMacAddress
Dwci_Ndi_GetMacAddress: ; 0x022F10EC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x14
	mov sb, r0
	add r0, sp, #0
	bl OS_GetMacAddress
	mov r6, #0
	add r7, sp, #0
	mov r8, r6
	add r5, sp, #6
	mov r4, #2
_022F1114:
	ldrb r1, [r7], #1
	mov r2, r4
	add r0, r5, r8
	bl Dwci_Ndi_HexToStrFigure
	add r6, r6, #1
	cmp r6, #6
	add r8, r8, #2
	blt _022F1114
	add r1, sp, #6
	mov r0, sb
	mov r2, #0xc
	bl Dwci_Ndi_EncodeBase64
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	arm_func_end Dwci_Ndi_GetMacAddress

	arm_func_start Dwci_Ndi_Strlen
Dwci_Ndi_Strlen: ; 0x022F114C
	ldr ip, _022F1154 ; =STD_GetStringLength
	bx ip
	.align 2, 0
_022F1154: .word STD_GetStringLength
	arm_func_end Dwci_Ndi_Strlen

	arm_func_start Dwci_Ndi_Strncmp
Dwci_Ndi_Strncmp: ; 0x022F1158
	ldr ip, _022F1160 ; =STD_CompareNString
	bx ip
	.align 2, 0
_022F1160: .word STD_CompareNString
	arm_func_end Dwci_Ndi_Strncmp

	arm_func_start Dwci_Ndi_Memclr
Dwci_Ndi_Memclr: ; 0x022F1164
	ldr ip, _022F1174 ; =MI_CpuFill8
	mov r2, r1
	mov r1, #0
	bx ip
	.align 2, 0
_022F1174: .word MI_CpuFill8
	arm_func_end Dwci_Ndi_Memclr

	arm_func_start Dwci_Ndi_Memcpy
Dwci_Ndi_Memcpy: ; 0x022F1178
	ldr ip, _022F118C ; =MI_CpuCopy8
	mov r3, r0
	mov r0, r1
	mov r1, r3
	bx ip
	.align 2, 0
_022F118C: .word MI_CpuCopy8
	arm_func_end Dwci_Ndi_Memcpy

	arm_func_start Dwci_Ndi_StrToInt
Dwci_Ndi_StrToInt: ; 0x022F1190
	ldr ip, _022F1198 ; =Nhttpi_StrToInt
	bx ip
	.align 2, 0
_022F1198: .word Nhttpi_StrToInt
	arm_func_end Dwci_Ndi_StrToInt

	arm_func_start Dwci_Ndi_IntToStr
Dwci_Ndi_IntToStr: ; 0x022F119C
	ldr ip, _022F11A4 ; =Nhttpi_IntToStr
	bx ip
	.align 2, 0
_022F11A4: .word Nhttpi_IntToStr
	arm_func_end Dwci_Ndi_IntToStr

	arm_func_start Dwci_Ndi_IntToStrFigure
Dwci_Ndi_IntToStrFigure: ; 0x022F11A8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r8, r2
	ldr r4, _022F1274 ; =0x01634578
	ldr r2, _022F1278 ; =0x5D8A0000
	mov sb, r1
	cmp r8, r4
	mov sl, r0
	mov fp, r3
	mov r5, #0
	cmpeq sb, r2
	subhs r0, r5, #1
	ldmhsia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r4, r5
	mov r0, r5
_022F11E0:
	ldr r1, _022F127C ; =ov00_02318324
	add r1, r1, r4, lsl #3
	ldr r6, [r1, #4]
	ldr r1, _022F127C ; =ov00_02318324
	cmp r8, r6
	ldr r7, [r1, r4, lsl #3]
	cmpeq sb, r7
	blo _022F1238
	mov r0, sb
	mov r1, r8
	mov r2, r7
	mov r3, r6
	bl _ll_udiv
	umull r3, r2, r0, r7
	mla r2, r0, r6, r2
	add r0, r0, #0x30
	strb r0, [sl, r5]
	subs sb, sb, r3
	sbc r8, r8, r2
	mov r0, #1
	add r5, r5, #1
	b _022F1258
_022F1238:
	cmp r0, #0
	bne _022F124C
	rsb r1, r4, #0x11
	cmp r1, fp
	bgt _022F1258
_022F124C:
	mov r1, #0x30
	strb r1, [sl, r5]
	add r5, r5, #1
_022F1258:
	add r4, r4, #1
	cmp r4, #0x10
	blt _022F11E0
	adds r0, sb, #0x30
	strb r0, [sl, r5]
	add r0, r5, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F1274: .word 0x01634578
_022F1278: .word 0x5D8A0000
_022F127C: .word ov00_02318324
	arm_func_end Dwci_Ndi_IntToStrFigure

	arm_func_start Dwci_Ndi_HexToStrFigure
Dwci_Ndi_HexToStrFigure: ; 0x022F1280
	stmdb sp!, {r3, lr}
	mov lr, #0
	cmp r2, #8
	subgt r0, lr, #1
	ldmgtia sp!, {r3, pc}
	cmp r2, #1
	mov ip, #1
	blt _022F12D0
_022F12A0:
	sub r3, r2, ip
	mov r3, r3, lsl #2
	mov r3, r1, lsr r3
	and r3, r3, #0xf
	cmp r3, #0xa
	addlo r3, r3, #0x30
	addhs r3, r3, #0x57
	add ip, ip, #1
	strb r3, [r0, lr]
	add lr, lr, #1
	cmp ip, r2
	ble _022F12A0
_022F12D0:
	mov r0, lr
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_Ndi_HexToStrFigure

	arm_func_start Nhttp_Startup
Nhttp_Startup: ; 0x022F12D8
	stmdb sp!, {r4, lr}
	ldr r3, _022F139C ; =ov00_02327940
	mov ip, #0
	str r0, [r3, #8]
	str r1, [r3, #0xc]
	str ip, [r3, #4]
	str ip, [r3, #0x1c]
	str ip, [r3, #0x20]
	str ip, [r3, #0x10]
	mov r4, r2
	str ip, [r3, #0x14]
	bl Nhttpi_InitLockReqList
	cmp r0, #0
	bne _022F1324
	ldr r0, _022F139C ; =ov00_02327940
	mov r1, #9
	str r1, [r0, #4]
	mov r0, #0
	ldmia sp!, {r4, pc}
_022F1324:
	ldr r1, _022F139C ; =ov00_02327940
	mov r0, #0x2000
	ldr r2, [r1, #8]
	mov r1, #8
	blx r2
	movs r1, r0
	ldr r0, _022F139C ; =ov00_02327940
	str r1, [r0, #0x18]
	bne _022F135C
	mov r1, #1
	str r1, [r0, #4]
	bl Nhttpi_ExitLockReqList
	mov r0, #0
	ldmia sp!, {r4, pc}
_022F135C:
	mov r0, r4
	bl Nhttpi_CreateCommThread
	cmp r0, #0
	ldrne r1, _022F139C ; =ov00_02327940
	movne r0, #1
	strne r0, [r1]
	ldmneia sp!, {r4, pc}
	ldr r1, _022F139C ; =ov00_02327940
	mov r0, #9
	str r0, [r1, #4]
	ldr r0, [r1, #0x18]
	ldr r1, [r1, #0xc]
	blx r1
	bl Nhttpi_ExitLockReqList
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F139C: .word ov00_02327940
	arm_func_end Nhttp_Startup

	arm_func_start Nhttp_CleanupAsync
Nhttp_CleanupAsync: ; 0x022F13A0
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	mov r2, r0
	mov ip, #0x800
	ldr r0, _022F13DC ; =ov00_02327964
	ldr r1, _022F13E0 ; =Nhttpi_CleanupThreadProc
	ldr r3, _022F13E4 ; =ov00_02328224
	str ip, [sp]
	mov ip, #0x10
	str ip, [sp, #4]
	bl OS_CreateThread
	ldr r0, _022F13DC ; =ov00_02327964
	bl OS_WakeupThreadDirect
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F13DC: .word ov00_02327964
_022F13E0: .word Nhttpi_CleanupThreadProc
_022F13E4: .word ov00_02328224
	arm_func_end Nhttp_CleanupAsync

	arm_func_start Nhttpi_CleanupThreadProc
Nhttpi_CleanupThreadProc: ; 0x022F13E8
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl Nhttpi_CancelAllRequests
	bl Nhttpi_DestroyCommThread
	ldr r1, _022F1420 ; =ov00_02327940
	ldr r0, [r1, #0x18]
	ldr r1, [r1, #0xc]
	blx r1
	bl Nhttpi_ExitLockReqList
	ldr r0, _022F1420 ; =ov00_02327940
	mov r1, #0
	str r1, [r0]
	blx r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F1420: .word ov00_02327940
	arm_func_end Nhttpi_CleanupThreadProc

	arm_func_start AddHdrList_Nhttp
AddHdrList_Nhttp: ; 0x022F1424
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov sb, r0
	ldr sl, [sb]
	mov r8, r1
	mov r7, r2
	mov r6, r3
	cmp sl, #0
	mov r4, #0
	beq _022F14A0
	ldr r1, [sl, #8]
	mov r0, r8
	mov r5, sl
	bl Nhttpi_CompareToken
	cmp r0, #0
	beq _022F149C
	ldr r5, [sl, #4]
	ldr r0, [sb]
	cmp r5, r0
	beq _022F14A0
_022F1470:
	ldr r1, [r5, #8]
	mov r0, r8
	bl Nhttpi_CompareToken
	cmp r0, #0
	moveq r4, #1
	beq _022F14A0
	ldr r5, [r5, #4]
	ldr r0, [sb]
	cmp r5, r0
	bne _022F1470
	b _022F14A0
_022F149C:
	mov r4, #1
_022F14A0:
	cmp r4, #0
	strne r7, [r5, #0xc]
	bne _022F152C
	ldr r1, _022F1534 ; =ov00_02327948
	mov r0, r6
	ldr r2, [r1]
	mov r1, #4
	blx r2
	cmp r0, #0
	bne _022F14DC
	ldr r0, _022F1538 ; =ov00_02327944
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022F14DC:
	str r8, [r0, #8]
	str r7, [r0, #0xc]
	mov r1, #0
	str r1, [r0, #0x10]
	str r1, [r0, #0x14]
	ldr r1, [sb]
	cmp r1, #0
	streq r0, [r0, #4]
	streq r0, [r0]
	streq r0, [sb]
	beq _022F152C
	ldr r1, [r1]
	str r1, [r0]
	ldr r1, [sb]
	str r1, [r0, #4]
	ldr r1, [sb]
	ldr r1, [r1]
	str r0, [r1, #4]
	ldr r1, [sb]
	str r0, [r1]
_022F152C:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F1534: .word ov00_02327948
_022F1538: .word ov00_02327944
	arm_func_end AddHdrList_Nhttp

	arm_func_start Nhttpi_GetHdrFromList
Nhttpi_GetHdrFromList: ; 0x022F153C
	ldr r3, [r0]
	cmp r3, #0
	beq _022F1578
	ldr r2, [r3]
	cmp r3, r2
	moveq r1, #0
	streq r1, [r0]
	beq _022F1578
	ldr r1, [r3, #4]
	str r1, [r2, #4]
	ldr r2, [r3]
	ldr r1, [r3, #4]
	str r2, [r1]
	ldr r1, [r3, #4]
	str r1, [r0]
_022F1578:
	mov r0, r3
	bx lr
	arm_func_end Nhttpi_GetHdrFromList

	arm_func_start IncAscii_Nhttp
IncAscii_Nhttp: ; 0x022F1580
	add r0, r0, #1
	and r0, r0, #0xff
	cmp r0, #0x7b
	moveq r0, #0x30
	beq _022F15A8
	cmp r0, #0x5b
	moveq r0, #0x61
	beq _022F15A8
	cmp r0, #0x3a
	moveq r0, #0x41
_022F15A8:
	mov r0, r0, lsl #0x18
	mov r0, r0, asr #0x18
	bx lr
	arm_func_end IncAscii_Nhttp

	arm_func_start CheckTagPost_Nhttp
CheckTagPost_Nhttp: ; 0x022F15B4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	mov sb, r1
	mov r8, r2
	mov r0, sb
	mov r1, r8
	add r2, sl, #0x46
	mov r3, #0x12
	bl Nhttpi_MemFind
	cmp r0, #0
	movlt r0, #1
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r6, _022F1650 ; =ov00_023183B7
	mov fp, #0x13
	mov r4, #0x12
_022F15F0:
	add r7, sl, fp
	ldrsb r5, [r7, #0x44]
_022F15F8:
	and r0, r5, #0xff
	bl IncAscii_Nhttp
	mov r5, r0
	strb r5, [r7, #0x44]
	ldrsb r0, [r6]
	cmp r5, r0
	beq _022F1638
	mov r0, sb
	mov r1, r8
	mov r3, r4
	add r2, sl, #0x46
	bl Nhttpi_MemFind
	cmp r0, #0
	bge _022F15F8
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F1638:
	sub fp, fp, #1
	cmp fp, #2
	sub r6, r6, #1
	bge _022F15F0
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F1650: .word ov00_023183B7
	arm_func_end CheckTagPost_Nhttp

	arm_func_start Nhttp_AddHeaderField
Nhttp_AddHeaderField: ; 0x022F1654
	stmdb sp!, {r3, lr}
	ldr r3, [r0]
	cmp r3, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	add r0, r0, #0x34
	mov r3, #0x18
	bl AddHdrList_Nhttp
	ldmia sp!, {r3, pc}
	arm_func_end Nhttp_AddHeaderField

	arm_func_start Nhttp_AddPostDataAscii
Nhttp_AddPostDataAscii: ; 0x022F1678
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	ldr r0, [r8]
	mov r7, r1
	mov r6, r2
	mov r5, #0
	cmp r0, #0
	movne r0, r5
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r6
	bl Nhttpi_Strlen
	mov r4, r0
	mov r0, r8
	mov r1, r6
	mov r2, r4
	bl CheckTagPost_Nhttp
	cmp r0, #0
	beq _022F16E4
	mov r1, r7
	mov r2, r6
	add r0, r8, #0x38
	mov r3, #0x18
	bl AddHdrList_Nhttp
	movs r5, r0
	ldrne r0, [r8, #0x38]
	ldrne r0, [r0]
	strne r4, [r0, #0x10]
_022F16E4:
	mov r0, r5
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end Nhttp_AddPostDataAscii

	arm_func_start Nhttp_SetCaChain
Nhttp_SetCaChain: ; 0x022F16EC
	ldr r3, [r0]
	cmp r3, #0
	movne r0, #0
	streq r1, [r0, #0x1c]
	streq r2, [r0, #0x18]
	moveq r0, #1
	bx lr
	arm_func_end Nhttp_SetCaChain

	arm_func_start Nhttpi_SetReqQueue
Nhttpi_SetReqQueue: ; 0x022F1708
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _022F17B0 ; =ov00_02327948
	mov r4, r0
	ldr r2, [r1]
	mov r0, #0x14
	mov r1, #4
	mvn r5, #0
	blx r2
	cmp r0, #0
	beq _022F17A8
	ldr r1, _022F17B4 ; =ov00_02327960
	ldr r2, [r1]
	cmp r2, #0
	streq r0, [r0]
	streq r0, [r0, #4]
	streq r0, [r1]
	beq _022F1770
	ldr r2, [r2]
	str r2, [r0]
	ldr r2, [r1]
	str r2, [r0, #4]
	ldr r2, [r1]
	ldr r2, [r2]
	str r0, [r2, #4]
	ldr r1, [r1]
	str r0, [r1]
_022F1770:
	ldr r1, _022F17B8 ; =ov00_0232795C
	mvn r2, #0
	ldr ip, [r1]
	ldr r3, [r1]
	add r3, r3, #1
	str r3, [r1]
	str ip, [r0, #8]
	str r4, [r0, #0xc]
	str r2, [r0, #0x10]
	ldr r2, [r1]
	ldr r5, [r0, #8]
	cmp r2, #0
	movlt r0, #0
	strlt r0, [r1]
_022F17A8:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F17B0: .word ov00_02327948
_022F17B4: .word ov00_02327960
_022F17B8: .word ov00_0232795C
	arm_func_end Nhttpi_SetReqQueue

	arm_func_start Nhttpi_FindReqQueue
Nhttpi_FindReqQueue: ; 0x022F17BC
	ldr r1, _022F1810 ; =ov00_02327960
	mov r2, #0
	ldr r3, [r1]
	cmp r3, #0
	beq _022F1808
	ldr r1, [r3, #8]
	cmp r1, r0
	moveq r2, r3
	beq _022F1808
	ldr ip, [r3, #4]
	cmp ip, r3
	beq _022F1808
_022F17EC:
	ldr r1, [ip, #8]
	cmp r1, r0
	moveq r2, ip
	beq _022F1808
	ldr ip, [ip, #4]
	cmp ip, r3
	bne _022F17EC
_022F1808:
	mov r0, r2
	bx lr
	.align 2, 0
_022F1810: .word ov00_02327960
	arm_func_end Nhttpi_FindReqQueue

	arm_func_start Nhttpi_FreeReqQueue
Nhttpi_FreeReqQueue: ; 0x022F1814
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, #0
	bl Nhttpi_FindReqQueue
	movs r4, r0
	beq _022F18A4
	ldr r0, _022F18AC ; =ov00_02327960
	ldr r2, [r0]
	ldr r1, [r2]
	cmp r2, r1
	beq _022F1864
	ldmia r4, {r1, r2}
	str r2, [r1, #4]
	ldr r2, [r4]
	ldr r1, [r4, #4]
	str r2, [r1]
	ldr r1, [r0]
	cmp r1, r4
	ldreq r1, [r4, #4]
	streq r1, [r0]
	b _022F186C
_022F1864:
	mov r1, r5
	str r1, [r0]
_022F186C:
	ldr r0, [r4, #0xc]
	ldr r5, [r0, #0x3c]
	ldr r6, [r0, #0x30]
	ldr r7, [r0, #0x2c]
	bl Nhttpi_DestroyRequestObject
	ldr r1, _022F18B0 ; =ov00_0232794C
	mov r0, r4
	ldr r1, [r1]
	blx r1
	mov r1, r6
	mov r2, r7
	mov r0, #8
	blx r5
	mov r5, #1
_022F18A4:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F18AC: .word ov00_02327960
_022F18B0: .word ov00_0232794C
	arm_func_end Nhttpi_FreeReqQueue

	arm_func_start Nhttpi_AllFreeReqQueue
Nhttpi_AllFreeReqQueue: ; 0x022F18B4
	stmdb sp!, {r4, lr}
	ldr r4, _022F18E0 ; =ov00_02327960
	ldr r0, [r4]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
_022F18C8:
	ldr r0, [r0, #8]
	bl Nhttpi_FreeReqQueue
	ldr r0, [r4]
	cmp r0, #0
	bne _022F18C8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F18E0: .word ov00_02327960
	arm_func_end Nhttpi_AllFreeReqQueue

	arm_func_start Nhttpi_GetReqFromReqQueue
Nhttpi_GetReqFromReqQueue: ; 0x022F18E4
	ldr ip, _022F18F0 ; =Nhttpi_GetHdrFromList
	ldr r0, _022F18F4 ; =ov00_02327960
	bx ip
	.align 2, 0
_022F18F0: .word Nhttpi_GetHdrFromList
_022F18F4: .word ov00_02327960
	arm_func_end Nhttpi_GetReqFromReqQueue

	arm_func_start Nhttpi_InitLockReqList
Nhttpi_InitLockReqList: ; 0x022F18F8
	stmdb sp!, {r3, lr}
	ldr r0, _022F190C ; =ov00_02328228
	bl OS_InitMutex
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F190C: .word ov00_02328228
	arm_func_end Nhttpi_InitLockReqList

	arm_func_start Nhttpi_ExitLockReqList
Nhttpi_ExitLockReqList: ; 0x022F1910
	bx lr
	arm_func_end Nhttpi_ExitLockReqList

	arm_func_start Nhttpi_LockReqList
Nhttpi_LockReqList: ; 0x022F1914
	ldr ip, _022F1920 ; =OS_LockMutex
	ldr r0, _022F1924 ; =ov00_02328228
	bx ip
	.align 2, 0
_022F1920: .word OS_LockMutex
_022F1924: .word ov00_02328228
	arm_func_end Nhttpi_LockReqList

	arm_func_start Nhttpi_UnlockReqList
Nhttpi_UnlockReqList: ; 0x022F1928
	ldr ip, _022F1934 ; =OS_UnlockMutex
	ldr r0, _022F1938 ; =ov00_02328228
	bx ip
	.align 2, 0
_022F1934: .word OS_UnlockMutex
_022F1938: .word ov00_02328228
	arm_func_end Nhttpi_UnlockReqList

	arm_func_start Nhttpi_CreateCommThread
Nhttpi_CreateCommThread: ; 0x022F193C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r0
	mov r4, r1
	bl OS_IsThreadAvailable
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, _022F19A4 ; =ov00_02328240
	ldr r1, _022F19A8 ; =ov00_02328224
	mov r2, #1
	bl OS_InitMessageQueue
	mov r0, #0x2000
	str r0, [sp]
	ldr r0, _022F19AC ; =ov00_02328260
	ldr r1, _022F19B0 ; =Nhttpi_CommThreadProc
	add r3, r4, #0x2000
	mov r2, #0
	str r5, [sp, #4]
	bl OS_CreateThread
	ldr r0, _022F19AC ; =ov00_02328260
	bl OS_WakeupThreadDirect
	mov r0, #1
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F19A4: .word ov00_02328240
_022F19A8: .word ov00_02328224
_022F19AC: .word ov00_02328260
_022F19B0: .word Nhttpi_CommThreadProc
	arm_func_end Nhttpi_CreateCommThread

	arm_func_start Nhttpi_DestroyCommThread
Nhttpi_DestroyCommThread: ; 0x022F19B4
	stmdb sp!, {r3, lr}
	ldr r0, _022F19D4 ; =ov00_02327954
	mov r1, #1
	str r1, [r0]
	bl Nhttpi_KickCommThread
	ldr r0, _022F19D8 ; =ov00_02328260
	bl OS_JoinThread
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F19D4: .word ov00_02327954
_022F19D8: .word ov00_02328260
	arm_func_end Nhttpi_DestroyCommThread

	arm_func_start Nhttpi_IdleCommThread
Nhttpi_IdleCommThread: ; 0x022F19DC
	stmdb sp!, {r3, lr}
	ldr r0, _022F19F4 ; =ov00_02328240
	add r1, sp, #0
	mov r2, #1
	bl OS_ReceiveMessage
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F19F4: .word ov00_02328240
	arm_func_end Nhttpi_IdleCommThread

	arm_func_start Nhttpi_KickCommThread
Nhttpi_KickCommThread: ; 0x022F19F8
	ldr ip, _022F1A0C ; =OS_SendMessage
	mov r1, #0
	ldr r0, _022F1A10 ; =ov00_02328240
	mov r2, r1
	bx ip
	.align 2, 0
_022F1A0C: .word OS_SendMessage
_022F1A10: .word ov00_02328240
	arm_func_end Nhttpi_KickCommThread

	arm_func_start SetupGetcharFromHdrRecvBuf
SetupGetcharFromHdrRecvBuf: ; 0x022F1A14
	stmdb sp!, {r3, lr}
	cmp r1, #0x400
	bge _022F1A30
	mov r0, #0
	str r0, [r2]
	str r1, [r3]
	ldmia sp!, {r3, pc}
_022F1A30:
	sub ip, r1, #0x400
	movs ip, ip, asr #9
	sub lr, ip, #1
	ldr ip, [r0, #0x1c]
	beq _022F1A54
_022F1A44:
	cmp lr, #0
	sub lr, lr, #1
	ldr ip, [ip]
	bne _022F1A44
_022F1A54:
	ldr r0, _022F1A6C ; =0x000001FF
	sub r1, r1, #0x400
	str ip, [r2]
	and r0, r1, r0
	str r0, [r3]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F1A6C: .word 0x000001FF
	arm_func_end SetupGetcharFromHdrRecvBuf

	arm_func_start GetcharFromHdrRecvBuf
GetcharFromHdrRecvBuf: ; 0x022F1A70
	ldr r3, [r1]
	cmp r3, #0
	bne _022F1AB0
	ldr r3, [r2]
	cmp r3, #0x400
	bge _022F1A9C
	add r1, r3, #1
	str r1, [r2]
	add r0, r0, r3
	ldrsb r0, [r0, #0x20]
	bx lr
_022F1A9C:
	mov r3, #0
	str r3, [r2]
	ldr r0, [r0, #0x1c]
	str r0, [r1]
	b _022F1AD0
_022F1AB0:
	ldr r0, [r2]
	cmp r0, #0x200
	bne _022F1AD0
	mov r0, #0
	str r0, [r2]
	ldr r0, [r1]
	ldr r0, [r0]
	str r0, [r1]
_022F1AD0:
	ldr r3, [r2]
	add r0, r3, #1
	str r0, [r2]
	ldr r0, [r1]
	add r0, r0, r3
	ldrsb r0, [r0, #4]
	bx lr
	arm_func_end GetcharFromHdrRecvBuf

	arm_func_start Nhttpi_FindNextLineHdrRecvBuf
Nhttpi_FindNextLineHdrRecvBuf: ; 0x022F1AEC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov r6, #0
	movs r7, r3
	mov sl, r0
	subne r0, r6, #1
	mov sb, r1
	mov r8, r2
	strne r0, [r7]
	cmp sb, r8
	bge _022F1BB0
	add r2, sp, #4
	add r3, sp, #0
	mov r0, sl
	mov r1, sb
	bl SetupGetcharFromHdrRecvBuf
	cmp sb, r8
	bge _022F1BB0
	mov fp, #1
	add r5, sp, #4
	add r4, sp, #0
_022F1B40:
	mov r0, sl
	mov r1, r5
	mov r2, r4
	bl GetcharFromHdrRecvBuf
	cmp r0, #0x3a
	bne _022F1B6C
	cmp r7, #0
	beq _022F1B6C
	ldr r1, [r7]
	cmp r1, #0
	strlt sb, [r7]
_022F1B6C:
	cmp r6, #0
	bne _022F1B80
	cmp r0, #0xd
	moveq r6, fp
	b _022F1BA4
_022F1B80:
	cmp r0, #0xa
	bne _022F1BA0
	sub r0, r8, #1
	cmp sb, r0
	moveq r0, #0
	add sp, sp, #8
	addne r0, sb, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F1BA0:
	mov r6, #0
_022F1BA4:
	add sb, sb, #1
	cmp sb, r8
	blt _022F1B40
_022F1BB0:
	mvn r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end Nhttpi_FindNextLineHdrRecvBuf

	arm_func_start Nhttpi_SkipSpaceHdrRecvBuf
Nhttpi_SkipSpaceHdrRecvBuf: ; 0x022F1BBC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	mov r7, r1
	mov r6, r2
	mov r8, r0
	cmp r7, r6
	bge _022F1C20
	add r2, sp, #4
	add r3, sp, #0
	bl SetupGetcharFromHdrRecvBuf
	cmp r7, r6
	bge _022F1C20
	add r5, sp, #4
	add r4, sp, #0
_022F1BF4:
	mov r0, r8
	mov r1, r5
	mov r2, r4
	bl GetcharFromHdrRecvBuf
	cmp r0, #0x20
	addne sp, sp, #8
	movne r0, r7
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	add r7, r7, #1
	cmp r7, r6
	blt _022F1BF4
_022F1C20:
	mvn r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end Nhttpi_SkipSpaceHdrRecvBuf

	arm_func_start Nhttpi_CompareTokenN_HdrRecvBuf
Nhttpi_CompareTokenN_HdrRecvBuf: ; 0x022F1C2C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov sb, r1
	mov r4, r2
	mov sl, r0
	mov r8, r3
	cmp sb, r4
	ldr r7, [sp, #0x30]
	bge _022F1CF0
	add r2, sp, #4
	add r3, sp, #0
	bl SetupGetcharFromHdrRecvBuf
	add r1, sp, #4
	add r2, sp, #0
	mov r0, sl
	bl GetcharFromHdrRecvBuf
	sub r6, r4, #1
	add r5, sp, #4
	add r4, sp, #0
	mov fp, #0
	b _022F1CB4
_022F1C80:
	cmp r2, #0
	cmpne r2, #0x20
	cmpne r2, r7
	cmpne sb, r6
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, sl
	mov r1, r5
	mov r2, r4
	bl GetcharFromHdrRecvBuf
	add sb, sb, #1
	add r8, r8, #1
_022F1CB4:
	ldrsb r2, [r8]
	mov r1, fp
	cmp r2, #0x41
	blt _022F1CCC
	cmp r2, #0x5a
	movle r1, #1
_022F1CCC:
	cmp r1, #0
	addne r1, r2, #0x20
	moveq r1, r2
	cmp r0, #0x41
	blt _022F1CE8
	cmp r0, #0x5a
	addle r0, r0, #0x20
_022F1CE8:
	cmp r0, r1
	beq _022F1C80
_022F1CF0:
	mvn r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end Nhttpi_CompareTokenN_HdrRecvBuf

	arm_func_start Nhttpi_LoadFromHdrRecvBuf
Nhttpi_LoadFromHdrRecvBuf: ; 0x022F1CFC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r4, r0
	mov r7, r2
	mov r6, r3
	ldr r0, [r4]
	add r2, r7, r6
	mov r8, r1
	cmp r2, r0
	bgt _022F1DDC
	cmp r6, #0
	beq _022F1DD4
	cmp r7, #0x400
	bge _022F1D5C
	rsb r5, r7, #0x400
	cmp r6, r5
	movle r5, r6
	add r1, r4, #0x20
	mov r0, r8
	mov r2, r5
	add r1, r1, r7
	bl Nhttpi_Memcpy
	add r7, r7, r5
	sub r6, r6, r5
	add r8, r8, r5
_022F1D5C:
	cmp r6, #0
	beq _022F1DD4
	sub r2, r7, #0x400
	ldr r0, _022F1DE4 ; =0x000001FF
	movs r1, r2, asr #9
	and r7, r2, r0
	sub r0, r1, #1
	ldr r4, [r4, #0x1c]
	beq _022F1D90
_022F1D80:
	cmp r0, #0
	sub r0, r0, #1
	ldr r4, [r4]
	bne _022F1D80
_022F1D90:
	cmp r6, #0
	beq _022F1DD4
	ldr sb, _022F1DE4 ; =0x000001FF
_022F1D9C:
	rsb r5, r7, #0x200
	cmp r6, r5
	movle r5, r6
	add r1, r4, #4
	mov r0, r8
	mov r2, r5
	add r1, r1, r7
	bl Nhttpi_Memcpy
	add r0, r7, r5
	and r7, r0, sb
	subs r6, r6, r5
	add r8, r8, r5
	ldr r4, [r4]
	bne _022F1D9C
_022F1DD4:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F1DDC:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022F1DE4: .word 0x000001FF
	arm_func_end Nhttpi_LoadFromHdrRecvBuf

	arm_func_start Nhttpi_IsRecvBufFull
Nhttpi_IsRecvBufFull: ; 0x022F1DE8
	ldr r0, [r0, #0xc]
	cmp r0, r1
	movls r0, #1
	movhi r0, #0
	bx lr
	arm_func_end Nhttpi_IsRecvBufFull

	arm_func_start Nhttpi_RecvBuf
Nhttpi_RecvBuf: ; 0x022F1DFC
	stmdb sp!, {r3, lr}
	ldr ip, [r0, #0x30]
	mov lr, r2
	str r3, [sp]
	ldr r2, [ip, #0x18]
	ldr r3, [ip, #0xc]
	add r2, r2, lr
	sub r3, r3, lr
	bl Nhttpi_SocRecv
	ldmia sp!, {r3, pc}
	arm_func_end Nhttpi_RecvBuf

	arm_func_start Nhttpi_RecvBufN
Nhttpi_RecvBufN: ; 0x022F1E24
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	mov r8, r0
	ldr r4, [r8, #0x30]
	mov r6, r2
	mov r7, r1
	mov r0, r4
	mov r1, r6
	mov r5, r3
	bl Nhttpi_IsRecvBufFull
	cmp r0, #0
	addne sp, sp, #4
	ldrne r0, _022F1E90 ; =0xFFFFFC15
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r0, [r4, #0xc]
	ldr r1, [sp, #0x20]
	sub r3, r0, r6
	str r1, [sp]
	ldr r2, [r4, #0x18]
	cmp r5, r3
	movle r3, r5
	mov r0, r8
	mov r1, r7
	add r2, r2, r6
	bl Nhttpi_SocRecv
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022F1E90: .word 0xFFFFFC15
	arm_func_end Nhttpi_RecvBufN

	arm_func_start Nhttp_CreateRequest
Nhttp_CreateRequest: ; 0x022F1E94
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov fp, r0
	movs r0, r1
	cmpne r0, #1
	str r1, [sp]
	mov r5, r2
	mov r4, r3
	mov r7, #0
	cmpne r0, #2
	beq _022F1ECC
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #0xb
	str r1, [r0]
	b _022F2358
_022F1ECC:
	cmp r4, #0
	bne _022F1EE4
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #0xb
	str r1, [r0]
	b _022F2358
_022F1EE4:
	ldr r1, _022F23E0 ; =ov00_02327948
	mov r0, #0x58
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs r7, r0
	bne _022F1F10
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #1
	str r1, [r0]
	b _022F2358
_022F1F10:
	mov r1, #0x58
	bl Nhttpi_Memclr
	ldr r1, _022F23E0 ; =ov00_02327948
	mov r0, #0x420
	ldr r2, [r1]
	mov r1, #4
	blx r2
	str r0, [r7, #0x30]
	cmp r0, #0
	bne _022F1F48
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #1
	str r1, [r0]
	b _022F2358
_022F1F48:
	mov r1, #0x420
	bl Nhttpi_Memclr
	ldr r1, [r7, #0x30]
	mov r0, fp
	str r5, [r1, #0x18]
	ldr r1, [r7, #0x30]
	str r4, [r1, #0xc]
	bl Nhttpi_Strlen
	mov r4, r0
	cmp r4, #7
	bgt _022F1F84
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #4
	str r1, [r0]
	b _022F2358
_022F1F84:
	mov r8, #7
	mov r3, #0x50
	ldr r1, _022F23E4 ; =ov00_0231A60C
	mov r0, fp
	mov r2, r8
	str r3, [r7, #0x28]
	bl Nhttpi_Strnicmp
	cmp r0, #0
	beq _022F1FE4
	ldr r1, _022F23E8 ; =ov00_0231A614
	mov r0, fp
	mov r2, #8
	bl Nhttpi_Strnicmp
	cmp r0, #0
	beq _022F1FD0
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #4
	str r1, [r0]
	b _022F2358
_022F1FD0:
	mov r0, #1
	str r0, [r7, #8]
	rsb r0, r0, #0x1bc
	str r0, [r7, #0x28]
	mov r8, #8
_022F1FE4:
	sub r4, r4, r8
	cmp r4, #0
	add r6, fp, r8
	bgt _022F2004
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #4
	str r1, [r0]
	b _022F2358
_022F2004:
	mov r5, #0
	mov sb, r5
	mov sl, r5
	b _022F2078
_022F2014:
	cmp sl, #2
	subeq sl, sl, #1
	beq _022F2074
	cmp sl, #1
	bne _022F2068
	sub r0, r5, #1
	mov r1, #2
	add r0, r6, r0
	bl Nhttpi_StrToHex
	mov r0, r0, lsl #0x18
	movs r0, r0, asr #0x18
	sub sl, sl, #1
	bpl _022F2058
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #4
	str r1, [r0]
	b _022F2358
_022F2058:
	cmp r0, #0x2f
	bne _022F2074
	sub sb, sb, #1
	b _022F208C
_022F2068:
	cmp r0, #0x25
	moveq sl, #2
	addeq sb, sb, #1
_022F2074:
	add r5, r5, #1
_022F2078:
	cmp r5, r4
	bge _022F208C
	ldrsb r0, [r6, r5]
	cmp r0, #0x2f
	bne _022F2014
_022F208C:
	cmp sl, #0
	beq _022F20A4
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #4
	str r1, [r0]
	b _022F2358
_022F20A4:
	ldr r0, _022F23E0 ; =ov00_02327948
	add r1, r8, r4
	sub r1, r1, sb, lsl #1
	ldr r2, [r0]
	add r0, r1, #1
	mov r1, #4
	blx r2
	str r0, [r7, #0x24]
	cmp r0, #0
	bne _022F20DC
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #1
	str r1, [r0]
	b _022F2358
_022F20DC:
	mov r1, fp
	mov r2, r8
	bl Nhttpi_Memcpy
	mov sb, #0
	mov r5, sb
	mov sl, sb
	mov fp, sb
	cmp r4, #0
	ble _022F2180
_022F2100:
	cmp sl, #2
	subeq sl, sl, #1
	beq _022F2174
	cmp sl, #1
	bne _022F214C
	sub r0, sb, #1
	add r0, r6, r0
	mov r1, #2
	bl Nhttpi_StrToHex
	mov r0, r0, lsl #0x18
	mov r1, r0, asr #0x18
	ldr r0, [r7, #0x24]
	cmp r1, #0x2f
	add r0, r8, r0
	add r0, r5, r0
	sub sl, sl, #1
	strb r1, [r0, #-1]
	moveq fp, #1
	b _022F2174
_022F214C:
	ldrsb r1, [r6, sb]
	cmp r1, #0x2f
	moveq fp, #1
	cmp fp, #0
	cmpeq r1, #0x25
	ldrne r0, [r7, #0x24]
	moveq sl, #2
	addne r0, r8, r0
	strneb r1, [r5, r0]
	add r5, r5, #1
_022F2174:
	add sb, sb, #1
	cmp sb, r4
	blt _022F2100
_022F2180:
	ldr r1, [r7, #0x24]
	add r0, r8, r5
	mov r2, #0
	strb r2, [r1, r0]
	ldr r0, [r7, #0x24]
	cmp r5, #0
	add r1, r0, r8
	ble _022F21C4
_022F21A0:
	ldrsb r0, [r1, r2]
	cmp r0, #0x2f
	cmpne r0, #0x3a
	addeq r0, r2, r8
	streq r0, [r7, #0xc]
	beq _022F21C4
	add r2, r2, #1
	cmp r2, r5
	blt _022F21A0
_022F21C4:
	cmp r2, r5
	bne _022F21DC
	add r0, r2, r8
	str r0, [r7, #0xc]
	str r0, [r7, #0x10]
	b _022F2280
_022F21DC:
	ldrsb r0, [r1, r2]
	cmp r0, #0x2f
	ldreq r0, [r7, #0xc]
	streq r0, [r7, #0x10]
	beq _022F2280
	cmp r0, #0x3a
	bne _022F2280
	cmp r2, r5
	bge _022F2220
_022F2200:
	ldrsb r0, [r1, r2]
	cmp r0, #0x2f
	addeq r0, r2, r8
	streq r0, [r7, #0x10]
	beq _022F2220
	add r2, r2, #1
	cmp r2, r5
	blt _022F2200
_022F2220:
	cmp r2, r5
	addeq r0, r2, r8
	streq r0, [r7, #0x10]
	beq _022F2280
	ldr r1, [r7, #0xc]
	ldr r0, [r7, #0x24]
	add r2, r1, #1
	ldr r1, [r7, #0x10]
	add r0, r0, r2
	sub r1, r1, r2
	bl Nhttpi_StrToNum
	cmp r0, #0
	ldrlt r0, [r7, #0x28]
	blt _022F2274
	ldr r1, _022F23EC ; =0x0000FFFF
	cmp r0, r1
	ble _022F2274
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #4
	str r1, [r0]
	b _022F2358
_022F2274:
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	str r0, [r7, #0x28]
_022F2280:
	ldr r0, [r7, #8]
	cmp r0, #0
	beq _022F2328
	ldr r0, _022F23E0 ; =ov00_02327948
	ldr r3, [r7, #0xc]
	ldr r2, [r0]
	mov r0, #0x830
	mov r1, #4
	sub r4, r3, r8
	blx r2
	str r0, [r7, #0x20]
	cmp r0, #0
	bne _022F22C4
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #1
	str r1, [r0]
	b _022F2358
_022F22C4:
	mov r1, #0x830
	bl Nhttpi_Memclr
	ldr r1, _022F23E0 ; =ov00_02327948
	add r0, r4, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	ldr r1, [r7, #0x20]
	str r0, [r1, #0x800]
	ldr r0, [r7, #0x20]
	ldr r0, [r0, #0x800]
	cmp r0, #0
	bne _022F2308
	ldr r0, _022F23DC ; =ov00_02327944
	mov r1, #1
	str r1, [r0]
	b _022F2358
_022F2308:
	ldr r1, [r7, #0x24]
	mov r2, r4
	add r1, r1, r8
	bl Nhttpi_Memcpy
	ldr r0, [r7, #0x20]
	mov r1, #0
	ldr r0, [r0, #0x800]
	strb r1, [r0, r4]
_022F2328:
	ldr r1, _022F23F0 ; =ov00_023183A4
	add r0, r7, #0x44
	mov r2, #0x14
	bl Nhttpi_Memcpy
	ldr r0, [sp, #0x2c]
	ldr r1, [sp, #0x28]
	str r0, [r7, #0x2c]
	ldr r0, [sp]
	str r0, [r7, #0x40]
	mov r0, r7
	str r1, [r7, #0x3c]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F2358:
	cmp r7, #0
	beq _022F23D4
	ldr r0, [r7, #0x20]
	cmp r0, #0
	beq _022F2394
	ldr r0, [r0, #0x800]
	cmp r0, #0
	beq _022F2384
	ldr r1, _022F23F4 ; =ov00_0232794C
	ldr r1, [r1]
	blx r1
_022F2384:
	ldr r1, _022F23F4 ; =ov00_0232794C
	ldr r0, [r7, #0x20]
	ldr r1, [r1]
	blx r1
_022F2394:
	ldr r0, [r7, #0x24]
	cmp r0, #0
	beq _022F23AC
	ldr r1, _022F23F4 ; =ov00_0232794C
	ldr r1, [r1]
	blx r1
_022F23AC:
	ldr r0, [r7, #0x30]
	cmp r0, #0
	beq _022F23C4
	ldr r1, _022F23F4 ; =ov00_0232794C
	ldr r1, [r1]
	blx r1
_022F23C4:
	ldr r1, _022F23F4 ; =ov00_0232794C
	mov r0, r7
	ldr r1, [r1]
	blx r1
_022F23D4:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F23DC: .word ov00_02327944
_022F23E0: .word ov00_02327948
_022F23E4: .word ov00_0231A60C
_022F23E8: .word ov00_0231A614
_022F23EC: .word 0x0000FFFF
_022F23F0: .word ov00_023183A4
_022F23F4: .word ov00_0232794C
	arm_func_end Nhttp_CreateRequest

	arm_func_start Nhttp_DestroyRequest
Nhttp_DestroyRequest: ; 0x022F23F8
	stmdb sp!, {r4, lr}
	ldr r1, _022F241C ; =ov00_0232794C
	mov r4, r0
	ldr r0, [r4, #0x30]
	ldr r1, [r1]
	blx r1
	mov r0, r4
	bl Nhttpi_DestroyRequestObject
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F241C: .word ov00_0232794C
	arm_func_end Nhttp_DestroyRequest

	arm_func_start DeleteStrList
DeleteStrList: ; 0x022F2420
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r7, r0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r4, _022F2470 ; =ov00_0232794C
	mov r5, #0
_022F2434:
	ldr r0, [r7]
	cmp r7, r0
	beq _022F2454
	ldr r6, [r0]
	ldr r1, [r4]
	blx r1
	str r6, [r7]
	b _022F2464
_022F2454:
	ldr r1, [r4]
	mov r0, r7
	blx r1
	mov r7, r5
_022F2464:
	cmp r7, #0
	bne _022F2434
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F2470: .word ov00_0232794C
	arm_func_end DeleteStrList

	arm_func_start Nhttpi_DestroyRequestObject
Nhttpi_DestroyRequestObject: ; 0x022F2474
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x34]
	bl DeleteStrList
	ldr r0, [r4, #0x38]
	bl DeleteStrList
	ldr r0, [r4, #0x20]
	cmp r0, #0
	beq _022F24C0
	ldr r0, [r0, #0x800]
	cmp r0, #0
	beq _022F24B0
	ldr r1, _022F24E8 ; =ov00_0232794C
	ldr r1, [r1]
	blx r1
_022F24B0:
	ldr r1, _022F24E8 ; =ov00_0232794C
	ldr r0, [r4, #0x20]
	ldr r1, [r1]
	blx r1
_022F24C0:
	ldr r1, _022F24E8 ; =ov00_0232794C
	ldr r0, [r4, #0x24]
	ldr r1, [r1]
	blx r1
	ldr r1, _022F24E8 ; =ov00_0232794C
	mov r0, r4
	ldr r1, [r1]
	blx r1
	mov r0, #1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F24E8: .word ov00_0232794C
	arm_func_end Nhttpi_DestroyRequestObject

	arm_func_start Nhttp_SendRequestAsync
Nhttp_SendRequestAsync: ; 0x022F24EC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r0, [r5]
	cmp r0, #0
	beq _022F2514
	ldr r0, _022F2574 ; =ov00_02327944
	mov r1, #0xb
	str r1, [r0]
	sub r0, r1, #0xc
	ldmia sp!, {r3, r4, r5, pc}
_022F2514:
	ldr r0, [r5, #0x40]
	cmp r0, #1
	ldreq r0, [r5, #0x38]
	cmpeq r0, #0
	bne _022F253C
	ldr r0, _022F2574 ; =ov00_02327944
	mov r1, #0xb
	str r1, [r0]
	sub r0, r1, #0xc
	ldmia sp!, {r3, r4, r5, pc}
_022F253C:
	bl Nhttpi_LockReqList
	mov r0, r5
	bl Nhttpi_SetReqQueue
	movs r4, r0
	ldrmi r0, _022F2574 ; =ov00_02327944
	movmi r1, #1
	strmi r1, [r0]
	bmi _022F2568
	mov r0, #1
	str r0, [r5]
	bl Nhttpi_KickCommThread
_022F2568:
	bl Nhttpi_UnlockReqList
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F2574: .word ov00_02327944
	arm_func_end Nhttp_SendRequestAsync

	arm_func_start Nhttp_CancelRequestAsync
Nhttp_CancelRequestAsync: ; 0x022F2578
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	mov r5, #0
	bl Nhttpi_LockReqList
	ldr r0, _022F25F0 ; =ov00_02327950
	ldr r2, [r0]
	cmp r2, #0
	beq _022F25D0
	ldr r1, [r2, #8]
	cmp r1, r4
	ldreq r1, [r2, #0xc]
	ldreq r1, [r1, #4]
	cmpeq r1, #0
	bne _022F25D0
	ldr r1, [r2, #0xc]
	mov r2, #1
	str r2, [r1, #4]
	ldr r1, [r0]
	ldr r0, [r1, #0xc]
	ldr r1, [r1, #0x10]
	bl Nhttpi_SocCancel
	mov r5, #1
_022F25D0:
	cmp r5, #0
	bne _022F25E4
	mov r0, r4
	bl Nhttpi_FreeReqQueue
	mov r5, r0
_022F25E4:
	bl Nhttpi_UnlockReqList
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F25F0: .word ov00_02327950
	arm_func_end Nhttp_CancelRequestAsync

	arm_func_start Nhttpi_CancelAllRequests
Nhttpi_CancelAllRequests: ; 0x022F25F4
	stmdb sp!, {r3, lr}
	bl Nhttpi_LockReqList
	ldr r0, _022F2644 ; =ov00_02327950
	ldr r2, [r0]
	cmp r2, #0
	beq _022F2638
	ldr r1, [r2, #0xc]
	ldr r1, [r1, #4]
	cmp r1, #0
	bne _022F2638
	ldr r1, [r2, #0xc]
	mov r2, #1
	str r2, [r1, #4]
	ldr r1, [r0]
	ldr r0, [r1, #0xc]
	ldr r1, [r1, #0x10]
	bl Nhttpi_SocCancel
_022F2638:
	bl Nhttpi_AllFreeReqQueue
	bl Nhttpi_UnlockReqList
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F2644: .word ov00_02327950
	arm_func_end Nhttpi_CancelAllRequests

	arm_func_start Nhttpi_ResolveHostname
Nhttpi_ResolveHostname: ; 0x022F2648
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r0
	ldr r2, [r5, #0x24]
	ldr r1, [r5, #0xc]
	mov r0, #0
	ldrsb r4, [r2, r1]
	strb r0, [r2, r1]
	ldr r0, [r5, #8]
	ldr r6, [r5, #0x24]
	cmp r0, #0
	movne r7, #8
	moveq r7, #7
	add r1, sp, #0
	add r0, r6, r7
	bl SOC_InetAtoN
	cmp r0, #0
	ldrne r0, [sp]
	bne _022F26D0
	add r0, r6, r7
	bl SOCL_Resolve
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r2, r0, lsr #0x18
	mov r1, r0, lsr #8
	mov r3, r0, lsl #8
	mov ip, r0, lsl #0x18
	and r2, r2, #0xff
	and r0, r1, #0xff00
	and r1, r3, #0xff0000
	orr r0, r2, r0
	and r2, ip, #0xff000000
	orr r0, r1, r0
	orr r0, r2, r0
_022F26D0:
	ldr r2, [r5, #0x24]
	ldr r1, [r5, #0xc]
	strb r4, [r2, r1]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end Nhttpi_ResolveHostname

	arm_func_start Nhttp_DestroyResponse
Nhttp_DestroyResponse: ; 0x022F26E0
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r0
	ldr r0, [r4, #0x1c]
	cmp r0, #0
	beq _022F2710
	ldr r5, _022F2754 ; =ov00_0232794C
_022F26F8:
	ldr r6, [r0]
	ldr r1, [r5]
	blx r1
	movs r0, r6
	str r6, [r4, #0x1c]
	bne _022F26F8
_022F2710:
	ldr r0, [r4, #0x10]
	cmp r0, #0
	beq _022F2728
	ldr r1, _022F2754 ; =ov00_0232794C
	ldr r1, [r1]
	blx r1
_022F2728:
	ldr r0, [r4, #0x14]
	cmp r0, #0
	beq _022F2740
	ldr r1, _022F2754 ; =ov00_0232794C
	ldr r1, [r1]
	blx r1
_022F2740:
	ldr r1, _022F2754 ; =ov00_0232794C
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F2754: .word ov00_0232794C
	arm_func_end Nhttp_DestroyResponse

	arm_func_start Nhttpi_GetHeaderValue
Nhttpi_GetHeaderValue: ; 0x022F2758
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #8
	mov r5, r0
	mov r4, r2
	mov sl, r1
	ldr r2, [r5]
	add r3, sp, #4
	mov r1, #0xc
	bl Nhttpi_FindNextLineHdrRecvBuf
	mov r8, r0
	cmp r8, #0
	ble _022F2858
	mov r6, #0
	add r7, sp, #4
_022F2790:
	ldr r2, [r5]
	mov r0, r5
	mov r1, r8
	mov r3, r7
	bl Nhttpi_FindNextLineHdrRecvBuf
	ldr r2, [sp, #4]
	mov sb, r0
	cmp r2, #0
	ble _022F284C
	mov r0, r5
	mov r1, r8
	mov r3, sl
	str r6, [sp]
	bl Nhttpi_CompareTokenN_HdrRecvBuf
	cmp r0, #0
	bne _022F284C
	ldr r1, [sp, #4]
	ldr r0, [r5]
	add r1, r1, #1
	cmp r1, r0
	bge _022F2840
	ldr r2, [r5]
	mov r0, r5
	mov r3, #0
	bl Nhttpi_FindNextLineHdrRecvBuf
	cmp r0, #0
	ldrle r6, [r5]
	ble _022F2814
	cmp r0, #2
	addlt sp, sp, #8
	mvnlt r0, #0
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	sub r6, r0, #2
_022F2814:
	ldr r1, [sp, #4]
	mov r0, r5
	mov r2, r6
	add r1, r1, #1
	bl Nhttpi_SkipSpaceHdrRecvBuf
	cmp r0, #0
	movlt r0, r6
	str r0, [r4]
	add sp, sp, #8
	sub r0, r6, r0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022F2840:
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022F284C:
	mov r8, sb
	cmp sb, #0
	bgt _022F2790
_022F2858:
	mvn r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end Nhttpi_GetHeaderValue

	arm_func_start Nhttp_GetHeaderField
Nhttp_GetHeaderField: ; 0x022F2864
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	ldr r0, [r7, #8]
	mov r6, r1
	cmp r0, #0
	mov r5, r2
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r7, #0x14]
	cmp r0, #0
	beq _022F28A4
	ldr r1, _022F295C ; =ov00_0232794C
	ldr r1, [r1]
	blx r1
	mov r0, #0
	str r0, [r7, #0x14]
_022F28A4:
	add r2, sp, #0
	mov r0, r7
	mov r1, r6
	bl Nhttpi_GetHeaderValue
	movs r4, r0
	bmi _022F2900
	ldr r1, _022F2960 ; =ov00_02327948
	add r0, r4, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	str r0, [r7, #0x14]
	mov r1, #0
	strb r1, [r0, r4]
	ldr r1, [r7, #0x14]
	ldr r2, [sp]
	mov r0, r7
	mov r3, r4
	bl Nhttpi_LoadFromHdrRecvBuf
	ldr r1, [r7, #0x14]
	mov r0, r4
	str r1, [r5]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F2900:
	ldr r0, _022F2964 ; =ov00_0231A620
	mov r1, r6
	bl Nhttpi_Strcmp
	cmp r0, #0
	mvnne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _022F2960 ; =ov00_02327948
	mov r0, #4
	ldr r2, [r1]
	mov r1, r0
	blx r2
	str r0, [r7, #0x14]
	mov r1, #0
	strb r1, [r0, #3]
	ldr r1, [r7, #0x14]
	mov r0, r7
	mov r2, #9
	mov r3, #3
	bl Nhttpi_LoadFromHdrRecvBuf
	ldr r1, [r7, #0x14]
	mov r0, #3
	str r1, [r5]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F295C: .word ov00_0232794C
_022F2960: .word ov00_02327948
_022F2964: .word ov00_0231A620
	arm_func_end Nhttp_GetHeaderField

	arm_func_start Nhttp_GetBodyAll
Nhttp_GetBodyAll: ; 0x022F2968
	ldr r2, [r0, #8]
	cmp r2, #0
	ldrne r2, [r0, #4]
	cmpne r2, #0
	mvneq r0, #0
	ldrne r2, [r0, #0x18]
	strne r2, [r1]
	ldrne r0, [r0, #4]
	bx lr
	arm_func_end Nhttp_GetBodyAll

	arm_func_start SslAuthCallback
SslAuthCallback: ; 0x022F298C
	tst r0, #0x8000
	bicne r0, r0, #0x8000
	bx lr
	arm_func_end SslAuthCallback

	arm_func_start Nhttpi_SetSslseed
Nhttpi_SetSslseed: ; 0x022F2998
	stmdb sp!, {r3, lr}
	ldr r0, _022F29B4 ; =ov00_02328320
	bl OS_GetLowEntropyData
	ldr r0, _022F29B4 ; =ov00_02328320
	mov r1, #0x20
	bl Cps_SslAddRandomSeed
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F29B4: .word ov00_02328320
	arm_func_end Nhttpi_SetSslseed

	arm_func_start Nhttpi_SocOpen
Nhttpi_SocOpen: ; 0x022F29B8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #2
	mov r1, #1
	mov r2, #0
	bl SOC_Socket
	movs r4, r0
	bmi _022F2A2C
	ldr r0, [r5, #8]
	cmp r0, #0
	beq _022F2A2C
	bl Nhttpi_SetSslseed
	ldr r1, [r5, #0x1c]
	ldr r0, [r5, #0x20]
	ldr r2, _022F2A34 ; =SslAuthCallback
	str r1, [r0, #0x814]
	ldr r3, [r5, #0x18]
	ldr r1, [r5, #0x20]
	mov r0, r4
	str r3, [r1, #0x818]
	ldr r1, [r5, #0x20]
	str r2, [r1, #0x810]
	ldr r1, [r5, #0x20]
	bl SOCL_EnableSsl
	cmp r0, #0
	bge _022F2A2C
	mov r0, r4
	bl SOC_Close
	mvn r4, #0
_022F2A2C:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F2A34: .word SslAuthCallback
	arm_func_end Nhttpi_SocOpen

	arm_func_start Nhttpi_SocClose
Nhttpi_SocClose: ; 0x022F2A38
	ldr ip, _022F2A44 ; =SOC_Close
	mov r0, r1
	bx ip
	.align 2, 0
_022F2A44: .word SOC_Close
	arm_func_end Nhttpi_SocClose

	arm_func_start Nhttpi_SocCloseWait
Nhttpi_SocCloseWait: ; 0x022F2A48
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	mov r0, r6
	bl SOC_Close
	mvn r4, #0x19
	cmp r0, r4
	ldmneia sp!, {r4, r5, r6, pc}
	mov r5, #0x1f4
_022F2A68:
	mov r0, r5
	bl OS_Sleep
	mov r0, r6
	bl SOC_Close
	cmp r0, r4
	beq _022F2A68
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end Nhttpi_SocCloseWait

	arm_func_start Nhttpi_SocConnect
Nhttpi_SocConnect: ; 0x022F2A84
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r3, r3, lsl #0x10
	mov r3, r3, lsr #0x10
	mov ip, r3, asr #8
	mov r4, r0
	mov r5, #8
	mov lr, #2
	mov r3, r3, lsl #8
	mov r0, r1
	and ip, ip, #0xff
	and r1, r3, #0xff00
	orr r3, ip, r1
	add r1, sp, #0
	strb r5, [sp]
	strb lr, [sp, #1]
	strh r3, [sp, #2]
	str r2, [sp, #4]
	bl SOC_Connect
	cmp r0, #0
	bge _022F2AF0
	ldr r0, [r4, #4]
	add sp, sp, #8
	cmp r0, #0
	ldrne r0, _022F2AFC ; =0xFFFFFC16
	mvneq r0, #0x3e8
	ldmia sp!, {r3, r4, r5, pc}
_022F2AF0:
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F2AFC: .word 0xFFFFFC16
	arm_func_end Nhttpi_SocConnect

	arm_func_start Nhttpi_SocRecv
Nhttpi_SocRecv: ; 0x022F2B00
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, r1
	mov r1, r2
	mov r2, r3
	ldr r3, [sp, #8]
	bl SOC_Recv
	cmp r0, #0
	ldmgeia sp!, {r4, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	ldrne r0, _022F2B48 ; =0xFFFFFC16
	ldmneia sp!, {r4, pc}
	mvn r1, #0x37
	cmp r0, r1
	moveq r0, #0
	mvnne r0, #0x3e8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F2B48: .word 0xFFFFFC16
	arm_func_end Nhttpi_SocRecv

	arm_func_start Nhttpi_SocSend
Nhttpi_SocSend: ; 0x022F2B4C
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, r1
	mov r1, r2
	mov r2, r3
	ldr r3, [sp, #8]
	bl SOC_Send
	cmp r0, #0
	ldmgeia sp!, {r4, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	ldrne r0, _022F2B94 ; =0xFFFFFC16
	ldmneia sp!, {r4, pc}
	mvn r1, #0x37
	cmp r0, r1
	moveq r0, #0
	mvnne r0, #0x3e8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F2B94: .word 0xFFFFFC16
	arm_func_end Nhttpi_SocSend

	arm_func_start Nhttpi_SocCancel
Nhttpi_SocCancel: ; 0x022F2B98
	stmdb sp!, {r3, lr}
	cmp r1, #0
	ldmltia sp!, {r3, pc}
	mov r0, r1
	mov r1, #2
	bl SOC_Shutdown
	ldmia sp!, {r3, pc}
	arm_func_end Nhttpi_SocCancel

	arm_func_start Nhttpi_Strcmp
Nhttpi_Strcmp: ; 0x022F2BB4
	ldr ip, _022F2BBC ; =STD_CompareString
	bx ip
	.align 2, 0
_022F2BBC: .word STD_CompareString
	arm_func_end Nhttpi_Strcmp

	arm_func_start Nhttpi_Strnicmp
Nhttpi_Strnicmp: ; 0x022F2BC0
	cmp r2, #0
	ble _022F2C20
_022F2BC8:
	ldrsb ip, [r0], #1
	ldrsb r3, [r1], #1
	cmp ip, #0
	cmpne r3, #0
	bne _022F2BEC
	cmp ip, #0
	cmpeq r3, #0
	moveq r2, #0
	b _022F2C20
_022F2BEC:
	cmp r3, #0x41
	blt _022F2BFC
	cmp r3, #0x5a
	addle r3, r3, #0x20
_022F2BFC:
	cmp ip, #0x41
	blt _022F2C0C
	cmp ip, #0x5a
	addle ip, ip, #0x20
_022F2C0C:
	cmp ip, r3
	bne _022F2C20
	sub r2, r2, #1
	cmp r2, #0
	bgt _022F2BC8
_022F2C20:
	mov r0, r2
	bx lr
	arm_func_end Nhttpi_Strnicmp

	arm_func_start Nhttpi_Strlen
Nhttpi_Strlen: ; 0x022F2C28
	ldr ip, _022F2C30 ; =STD_GetStringLength
	bx ip
	.align 2, 0
_022F2C30: .word STD_GetStringLength
	arm_func_end Nhttpi_Strlen

	arm_func_start Nhttpi_Memclr
Nhttpi_Memclr: ; 0x022F2C34
	ldr ip, _022F2C44 ; =MI_CpuFill8
	mov r2, r1
	mov r1, #0
	bx ip
	.align 2, 0
_022F2C44: .word MI_CpuFill8
	arm_func_end Nhttpi_Memclr

	arm_func_start Nhttpi_Memcpy
Nhttpi_Memcpy: ; 0x022F2C48
	ldr ip, _022F2C5C ; =MI_CpuCopy8
	mov r3, r0
	mov r0, r1
	mov r1, r3
	bx ip
	.align 2, 0
_022F2C5C: .word MI_CpuCopy8
	arm_func_end Nhttpi_Memcpy

	arm_func_start SaveBuf
SaveBuf: ; 0x022F2C60
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r5, [sp, #0x28]
	mov sl, r0
	mov sb, r1
	mov r8, r2
	mov r7, r3
	cmp r5, #0
	ble _022F2D08
	ldr r4, _022F2D10 ; =ov00_02328388
	mov fp, #0
_022F2C88:
	ldr r0, [sl, #4]
	cmp r0, #0
	mvnne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r8]
	mov r1, r7
	rsb r6, r0, #0x400
	cmp r5, r6
	movle r6, r5
	mov r2, r6
	add r0, r4, r0
	bl Nhttpi_Memcpy
	ldr r0, [r8]
	add r7, r7, r6
	add r0, r0, r6
	str r0, [r8]
	cmp r0, #0x400
	sub r5, r5, r6
	bne _022F2D00
	mov r0, sl
	mov r1, sb
	mov r2, r4
	mov r3, #0x400
	str fp, [sp]
	bl Nhttpi_SocSend
	cmp r0, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r8]
	sub r0, r1, r0
	str r0, [r8]
_022F2D00:
	cmp r5, #0
	bgt _022F2C88
_022F2D08:
	ldr r0, [sp, #0x28]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F2D10: .word ov00_02328388
	arm_func_end SaveBuf

	arm_func_start SkipLineBuf
SkipLineBuf: ; 0x022F2D14
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #8
	mov r8, #0
	mov sl, r0
	mov sb, r1
	mov r7, r8
	strb r8, [sp, #4]
	strb r8, [sp, #5]
	mov r6, r8
	mov r5, #1
	add r4, sp, #4
	b _022F2D70
_022F2D44:
	mov r0, sl
	mov r1, sb
	mov r3, r5
	add r2, r4, r2
	str r6, [sp]
	bl Nhttpi_SocRecv
	cmp r0, #0
	addle sp, sp, #8
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add r8, r8, r0
	add r7, r7, #1
_022F2D70:
	and r2, r7, #1
	ldrsb r0, [r4, r2]
	cmp r0, #0xd
	bne _022F2D44
	sub r0, r7, #1
	and r0, r0, #1
	ldrsb r0, [r4, r0]
	cmp r0, #0xa
	bne _022F2D44
	mov r0, r8
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end SkipLineBuf

	arm_func_start FreeSslConnection
FreeSslConnection: ; 0x022F2DA0
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x800]
	cmp r0, #0
	beq _022F2DC4
	ldr r1, _022F2DD8 ; =ov00_0232794C
	ldr r1, [r1]
	blx r1
_022F2DC4:
	ldr r1, _022F2DD8 ; =ov00_0232794C
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F2DD8: .word ov00_0232794C
	arm_func_end FreeSslConnection

	arm_func_start PutSocketToCloseQue
PutSocketToCloseQue: ; 0x022F2DDC
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _022F2E70 ; =ov00_02328340
	mov r6, r0
	ldmia r2, {r0, r2}
	add r0, r0, #1
	and r4, r0, #7
	mov r5, r1
	cmp r4, r2
	bne _022F2E38
	ldr r1, _022F2E74 ; =ov00_02328348
	mov r0, #0
	ldr r1, [r1, r2, lsl #3]
	bl Nhttpi_SocCloseWait
	ldr r0, _022F2E70 ; =ov00_02328340
	ldr r1, _022F2E78 ; =ov00_0232834C
	ldr r0, [r0, #4]
	ldr r0, [r1, r0, lsl #3]
	bl FreeSslConnection
	ldr r0, _022F2E70 ; =ov00_02328340
	ldr r1, [r0, #4]
	add r1, r1, #1
	and r1, r1, #7
	str r1, [r0, #4]
_022F2E38:
	ldr r0, [r5]
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, _022F2E70 ; =ov00_02328340
	ldr r1, _022F2E74 ; =ov00_02328348
	ldr ip, [r0]
	ldr r2, _022F2E78 ; =ov00_0232834C
	str r6, [r1, ip, lsl #3]
	ldr r3, [r5]
	mov r1, #0
	str r3, [r2, ip, lsl #3]
	str r1, [r5]
	str r4, [r0]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F2E70: .word ov00_02328340
_022F2E74: .word ov00_02328348
_022F2E78: .word ov00_0232834C
	arm_func_end PutSocketToCloseQue

	arm_func_start ClearCloseQue
ClearCloseQue: ; 0x022F2E7C
	stmdb sp!, {r4, r5, r6, lr}
	ldr r6, _022F2ED4 ; =ov00_02328340
	ldmia r6, {r0, r1}
	cmp r0, r1
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r4, _022F2ED8 ; =ov00_02328348
	mov r5, #0
_022F2E98:
	ldr r1, [r4, r1, lsl #3]
	mov r0, r5
	bl Nhttpi_SocCloseWait
	ldr r0, [r6, #4]
	add r0, r4, r0, lsl #3
	ldr r0, [r0, #4]
	bl FreeSslConnection
	ldr r0, [r6, #4]
	add r0, r0, #1
	and r1, r0, #7
	str r1, [r6, #4]
	ldr r0, [r6]
	cmp r0, r1
	bne _022F2E98
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F2ED4: .word ov00_02328340
_022F2ED8: .word ov00_02328348
	arm_func_end ClearCloseQue

	arm_func_start Nhttpi_CommThreadProc
Nhttpi_CommThreadProc: ; 0x022F2EDC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x4c
	ldr r2, _022F3DFC ; =ov00_02328340
	mov r0, #0
	str r0, [sp, #0x3c]
	str r0, [r2]
	ldr r1, _022F3E00 ; =ov00_02327954
	mvn r6, #0
	str r0, [r2, #4]
	ldr r1, [r1]
	str r0, [sp, #0x10]
	str r6, [sp, #0x18]
	str r6, [sp, #0x14]
	str r0, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	bne _022F41AC
_022F2F20:
	bl Nhttpi_LockReqList
	bl Nhttpi_GetReqFromReqQueue
	cmp r0, #0
	mvneq r4, #0
	beq _022F2F44
	ldr r4, [r0, #8]
	ldr r8, [r0, #0xc]
	ldr r1, _022F3E04 ; =ov00_02327950
	str r0, [r1]
_022F2F44:
	bl Nhttpi_UnlockReqList
	cmp r4, #0
	bge _022F2F58
	bl Nhttpi_IdleCommThread
	b _022F419C
_022F2F58:
	ldr r0, [r8, #4]
	ldr sb, [r8, #0x30]
	cmp r0, #0
	bne _022F40CC
	mov r0, r8
	bl Nhttpi_ResolveHostname
	str r0, [sp, #0x1c]
	cmp r0, #0
	moveq r0, #4
	streq r0, [sp, #4]
	beq _022F40CC
	mov r1, r0
	ldr r0, [sp, #0x18]
	mov r2, #0
	cmp r1, r0
	ldreq r1, [r8, #0x28]
	ldreq r0, [sp, #0x14]
	add r5, sp, #0x38
	cmpeq r1, r0
	ldreq r1, [r8, #8]
	ldreq r0, [sp, #0xc]
	add r4, sp, #0x40
	cmpeq r1, r0
	ldr r0, [r8, #0x28]
	moveq r2, #1
	str r0, [sp, #0x14]
	ldr r0, [r8, #8]
	str r0, [sp, #0xc]
	ldr r0, [sp, #0x1c]
	str r0, [sp, #0x18]
	ldr r0, [sp, #8]
	and r0, r0, r2
	str r0, [sp, #8]
	mvn r0, #0
	str r0, [sp, #0x20]
_022F2FE4:
	mov r0, #0
	cmp r6, #0
	str r0, [sp, #4]
	blt _022F3034
	mov r0, #9
	strh r0, [sp, #0x2c]
	ldr r2, _022F3E08 ; =0x0000CC8D
	add r0, sp, #0x28
	mov r1, #1
	mov r3, #0
	str r6, [sp, #0x28]
	bl SOC_Poll
	cmp r0, #0
	movle r0, #0
	strle r0, [sp, #8]
	ble _022F3034
	ldrsh r0, [sp, #0x2e]
	tst r0, #0xe0
	movne r0, #0
	strne r0, [sp, #8]
_022F3034:
	ldr r0, [sp, #8]
	cmp r0, #0
	bne _022F30FC
	cmp r6, #0
	blt _022F307C
	mov r0, r8
	mov r1, r6
	bl Nhttpi_SocClose
	cmp r0, #0
	movlt r0, #0xa
	strlt r0, [sp, #4]
	mov r0, r6
	add r1, sp, #0x3c
	bl PutSocketToCloseQue
	ldr r0, [sp, #4]
	ldr r6, [sp, #0x20]
	cmp r0, #0
	bne _022F40CC
_022F307C:
	mov r0, r8
	bl Nhttpi_SocOpen
	movs r6, r0
	movmi r0, #3
	strmi r0, [sp, #4]
	bmi _022F40CC
	ldr r0, [r8, #8]
	cmp r0, #0
	beq _022F30B0
	ldr r0, [r8, #0x20]
	str r0, [sp, #0x3c]
	mov r0, #0
	str r0, [r8, #0x20]
_022F30B0:
	bl Nhttpi_LockReqList
	ldr r0, _022F3E04 ; =ov00_02327950
	ldr r0, [r0]
	str r6, [r0, #0x10]
	bl Nhttpi_UnlockReqList
	ldr r0, [r8, #4]
	cmp r0, #0
	bne _022F40CC
	ldr r2, [sp, #0x1c]
	ldr r3, [r8, #0x28]
	mov r0, r8
	mov r1, r6
	bl Nhttpi_SocConnect
	cmp r0, #0
	movge r0, #1
	strge r0, [sp, #8]
	movlt r0, #0
	strlt r0, [sp, #8]
	b _022F3130
_022F30FC:
	ldr r0, [r8, #8]
	cmp r0, #0
	beq _022F3118
	ldr r0, [r8, #0x20]
	bl FreeSslConnection
	mov r0, #0
	str r0, [r8, #0x20]
_022F3118:
	bl Nhttpi_SetSslseed
	bl Nhttpi_LockReqList
	ldr r0, _022F3E04 ; =ov00_02327950
	ldr r0, [r0]
	str r6, [r0, #0x10]
	bl Nhttpi_UnlockReqList
_022F3130:
	ldr r0, [r8, #4]
	cmp r0, #0
	bne _022F40CC
	ldr r0, [sp, #8]
	cmp r0, #0
	moveq r0, #5
	streq r0, [sp, #4]
	beq _022F40CC
	mov r0, #0
	str r0, [sp, #0x38]
	str r0, [sp, #8]
	ldr r0, [r8, #0x24]
	bl Nhttpi_Strlen
	mov r7, r0
	mov r0, #0xa
	str r0, [sp, #4]
	ldr r0, [r8, #0x40]
	cmp r0, #0
	beq _022F3190
	cmp r0, #1
	beq _022F31BC
	cmp r0, #2
	beq _022F31E8
	b _022F3210
_022F3190:
	mov r0, #4
	str r0, [sp]
	ldr r3, _022F3E0C ; =ov00_0231A630
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	b _022F3210
_022F31BC:
	mov r0, #5
	str r0, [sp]
	ldr r3, _022F3E10 ; =ov00_0231A638
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	b _022F3210
_022F31E8:
	mov r0, #5
	str r0, [sp]
	ldr r3, _022F3E14 ; =ov00_0231A640
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F3210:
	ldr sl, [r8, #0x10]
	cmp r7, sl
	ble _022F3250
	subs r0, r7, sl
	beq _022F3278
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	ldr r3, [r8, #0x24]
	add r3, r3, sl
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	b _022F3278
_022F3250:
	mov r0, #1
	str r0, [sp]
	ldr r3, _022F3E18 ; =ov00_0231A648
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F3278:
	mov r0, #0xb
	str r0, [sp]
	ldr r3, _022F3E1C ; =ov00_0231A64C
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r8, #8]
	ldr r3, _022F3E20 ; =ov00_0231A658
	cmp r0, #0
	movne r0, #8
	moveq r0, #7
	str r0, [sp, #0x34]
	mov r0, #6
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r7, [sp, #0x34]
	ldr r0, [r8, #0xc]
	subs r0, r0, r7
	beq _022F3314
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	ldr r3, [r8, #0x24]
	add r3, r3, r7
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F3314:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	add r0, r8, #0x34
	bl Nhttpi_GetHdrFromList
	movs r7, r0
	beq _022F3424
_022F334C:
	ldr r0, [r7, #8]
	bl Nhttpi_Strlen
	cmp r0, #0
	beq _022F3380
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	ldr r3, [r7, #8]
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F3380:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E28 ; =ov00_0231A664
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r7, #0xc]
	bl Nhttpi_Strlen
	cmp r0, #0
	beq _022F33DC
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	ldr r3, [r7, #0xc]
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F33DC:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r1, _022F3E2C ; =ov00_0232794C
	mov r0, r7
	ldr r1, [r1]
	blx r1
	add r0, r8, #0x34
	bl Nhttpi_GetHdrFromList
	movs r7, r0
	bne _022F334C
_022F3424:
	ldr r0, [r8, #0x40]
	cmp r0, #1
	bne _022F3644
	ldr sl, [r8, #0x38]
	mov r7, #0
	mov r0, r7
	str r0, [sp, #0x10]
	cmp sl, #0
	mov r1, sl
	beq _022F3474
_022F344C:
	ldr r0, [r1, #0x14]
	cmp r0, #0
	movne r0, #1
	strne r0, [sp, #0x10]
	bne _022F3474
	ldr r0, [sl]
	cmp r1, r0
	ldrne r1, [r1, #4]
	cmpne r1, #0
	bne _022F344C
_022F3474:
	ldr r0, [sp, #0x10]
	cmp r0, #0
	beq _022F3550
	cmp sl, #0
	beq _022F34D0
_022F3488:
	ldr r0, [sl, #8]
	add r7, r7, #0x16
	bl Nhttpi_Strlen
	add r0, r0, #0x29
	add r7, r7, r0
	ldr r0, [sl, #0x14]
	ldr r1, [sl, #0x10]
	cmp r0, #0
	ldr r0, [r8, #0x38]
	addne r7, r7, #0x4b
	ldr r0, [r0]
	add r2, r7, #2
	cmp sl, r0
	ldrne sl, [sl, #4]
	add r1, r2, r1
	add r7, r1, #2
	cmpne sl, #0
	bne _022F3488
_022F34D0:
	mov r0, #0x2c
	str r0, [sp]
	ldr r3, _022F3E30 ; =ov00_0231A668
	mov r0, r8
	mov r1, r6
	mov r2, r5
	add r7, r7, #0x18
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	mov r0, #0x12
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	add r3, r8, #0x46
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	b _022F35B8
_022F3550:
	cmp sl, #0
	beq _022F3590
_022F3558:
	ldr r0, [sl, #8]
	bl Nhttpi_GetUrlEncodedSize
	add r0, r7, r0
	add r7, r0, #1
	ldr r0, [sl, #0xc]
	bl Nhttpi_GetUrlEncodedSize
	add r7, r7, r0
	ldr r0, [r8, #0x38]
	ldr r0, [r0]
	cmp sl, r0
	ldrne sl, [sl, #4]
	addne r7, r7, #1
	cmpne sl, #0
	bne _022F3558
_022F3590:
	mov r0, #0x31
	str r0, [sp]
	ldr r3, _022F3E34 ; =ov00_0231A698
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F35B8:
	mov r0, #0x10
	str r0, [sp]
	ldr r3, _022F3E38 ; =ov00_0231A6CC
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	mov r1, r7
	mov r0, r4
	bl Nhttpi_IntToStr
	str r0, [sp, #0x34]
	cmp r0, #0
	beq _022F361C
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F361C:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F3644:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r8, #0x40]
	cmp r0, #1
	bne _022F39C4
	ldr r0, [sp, #0x10]
	cmp r0, #0
	beq _022F3884
	ldr r7, [r8, #0x38]
	cmp r7, #0
	beq _022F3830
_022F3690:
	mov r0, #0x14
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	add r3, r8, #0x44
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	mov r0, #0x26
	str r0, [sp]
	ldr r3, _022F3E3C ; =ov00_023183BC
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r7, #8]
	bl Nhttpi_Strlen
	cmp r0, #0
	beq _022F373C
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	ldr r3, [r7, #8]
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F373C:
	mov r0, #3
	str r0, [sp]
	ldr r3, _022F3E40 ; =ov00_0231A6E0
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r7, #0x14]
	cmp r0, #0
	beq _022F3798
	mov r0, #0x4b
	str r0, [sp]
	ldr r3, _022F3E44 ; =ov00_023183E4
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F3798:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r7, #0x10]
	cmp r0, #0
	beq _022F37F0
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	ldr r3, [r7, #0xc]
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F37F0:
	mov r0, #2
	str r0, [sp]
	ldr r3, _022F3E24 ; =ov00_0231A660
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r0, [r8, #0x38]
	ldr r0, [r0]
	cmp r7, r0
	ldrne r7, [r7, #4]
	cmpne r7, #0
	bne _022F3690
_022F3830:
	mov r0, #0x14
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	add r3, r8, #0x44
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	mov r0, #4
	str r0, [sp]
	ldr r3, _022F3E48 ; =ov00_0231A6E4
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	b _022F39C4
_022F3884:
	ldr sl, [r8, #0x38]
	cmp sl, #0
	beq _022F39C4
_022F3890:
	ldr r1, [sl, #8]
	mov r7, #0
	ldrsb r0, [r1]
	cmp r0, #0
	beq _022F38F4
_022F38A4:
	ldrsb r1, [r1, r7]
	mov r0, r4
	bl Nhttpi_EncodeUrlChar
	str r0, [sp, #0x34]
	cmp r0, #0
	beq _022F38E0
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F38E0:
	add r7, r7, #1
	ldr r1, [sl, #8]
	ldrsb r0, [r1, r7]
	cmp r0, #0
	bne _022F38A4
_022F38F4:
	mov r0, #1
	str r0, [sp]
	ldr r3, _022F3E4C ; =ov00_0231A6EC
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr r1, [sl, #0xc]
	mov r7, #0
	ldrsb r0, [r1]
	cmp r0, #0
	beq _022F3980
_022F3930:
	ldrsb r1, [r1, r7]
	mov r0, r4
	bl Nhttpi_EncodeUrlChar
	str r0, [sp, #0x34]
	cmp r0, #0
	beq _022F396C
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F396C:
	add r7, r7, #1
	ldr r1, [sl, #0xc]
	ldrsb r0, [r1, r7]
	cmp r0, #0
	bne _022F3930
_022F3980:
	ldr r0, [r8, #0x38]
	ldr r0, [r0]
	cmp sl, r0
	beq _022F39C4
	mov r0, #1
	str r0, [sp]
	ldr r3, _022F3E50 ; =ov00_0231A6F0
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl SaveBuf
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
	ldr sl, [sl, #4]
	cmp sl, #0
	bne _022F3890
_022F39C4:
	ldr r3, [sp, #0x38]
	cmp r3, #0
	ble _022F39F4
	mov r0, #0
	str r0, [sp]
	ldr r2, _022F3E54 ; =ov00_02328388
	mov r0, r8
	mov r1, r6
	bl Nhttpi_SocSend
	cmp r0, #0
	blt _022F40CC
	beq _022F2FE4
_022F39F4:
	mov r0, #0
	str r0, [sb]
	strb r0, [sp, #0x40]
	strb r0, [sp, #0x41]
	mov r1, #7
	strb r0, [sp, #0x42]
	strb r0, [sp, #0x43]
	ldr r5, [sb, #0x1c]
	str r1, [sp, #4]
	str r0, [sp, #0x38]
	add sl, sb, #0x20
	add r4, sp, #0x40
_022F3A24:
	ldr r1, [r8, #4]
	cmp r1, #0
	bne _022F40CC
	cmp r0, #0x400
	bge _022F3A6C
	add r2, sl, r0
	mov r0, #0
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r3, #1
	bl Nhttpi_SocRecv
	ldr r3, [sp, #0x38]
	add r1, sb, r3
	ldrsb r2, [r1, #0x20]
	and r1, r3, #3
	strb r2, [r4, r1]
	b _022F3B00
_022F3A6C:
	ldr r1, _022F3E58 ; =0x000001FF
	ands r7, r0, r1
	bne _022F3ACC
	cmp r5, #0
	mov r0, #0x204
	mov r1, #4
	beq _022F3AA0
	ldr r2, _022F3E5C ; =ov00_02327948
	ldr r2, [r2]
	blx r2
	str r0, [r5]
	mov r5, r0
	b _022F3AB4
_022F3AA0:
	ldr r2, _022F3E5C ; =ov00_02327948
	ldr r2, [r2]
	blx r2
	mov r5, r0
	str r5, [sb, #0x1c]
_022F3AB4:
	cmp r5, #0
	moveq r0, #1
	streq r0, [sp, #4]
	beq _022F40CC
	mov r0, #0
	str r0, [r5]
_022F3ACC:
	mov r0, #0
	add r2, r5, #4
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	add r2, r2, r7
	mov r3, #1
	bl Nhttpi_SocRecv
	add r1, r5, r7
	ldrsb r2, [r1, #4]
	ldr r1, [sp, #0x38]
	and r1, r1, #3
	strb r2, [r4, r1]
_022F3B00:
	cmp r0, #0
	movle r0, #0xa
	strle r0, [sp, #4]
	ble _022F40CC
	ldr r1, [sp, #0x38]
	add r0, r1, r0
	str r0, [sp, #0x38]
	sub r1, r0, #4
	and r1, r1, #3
	ldrsb r1, [r4, r1]
	cmp r1, #0xd
	bne _022F3A24
	sub r1, r0, #3
	and r1, r1, #3
	ldrsb r1, [r4, r1]
	cmp r1, #0xa
	bne _022F3A24
	sub r1, r0, #2
	and r1, r1, #3
	ldrsb r1, [r4, r1]
	cmp r1, #0xd
	bne _022F3A24
	sub r1, r0, #1
	and r1, r1, #3
	ldrsb r1, [r4, r1]
	cmp r1, #0xa
	bne _022F3A24
	str r0, [sb]
	ldr r0, [sb]
	cmp r0, #0
	beq _022F40CC
	ldr r1, _022F3E54 ; =ov00_02328388
	mov r0, sb
	mov r2, #0
	mov r3, #0xe
	bl Nhttpi_LoadFromHdrRecvBuf
	cmp r0, #0
	beq _022F40CC
	ldr r0, _022F3E54 ; =ov00_02328388
	ldr r1, _022F3E60 ; =ov00_0231A6F4
	mov r2, #5
	bl Nhttpi_Strnicmp
	cmp r0, #0
	ldreq r0, _022F3E54 ; =ov00_02328388
	ldreqsb r0, [r0, #8]
	cmpeq r0, #0x20
	bne _022F40CC
	ldr r0, _022F3E64 ; =ov00_02328391
	mov r1, #3
	bl Nhttpi_StrToInt
	cmp r0, #0
	blt _022F40CC
	ldr r2, [sb]
	add r3, sp, #0x30
	mov r0, sb
	mov r1, #0xc
	bl Nhttpi_FindNextLineHdrRecvBuf
	cmp r0, #0
	blt _022F40CC
	ldr r1, _022F3E68 ; =ov00_0231A6FC
	add r2, sp, #0x34
	mov r0, sb
	bl Nhttpi_GetHeaderValue
	movs r5, r0
	moveq r0, #0
	streq r0, [sp, #4]
	beq _022F40CC
	cmp r5, #0x400
	bgt _022F40CC
	cmp r5, #0
	ble _022F3C54
	ldr r2, [sp, #0x34]
	ldr r1, _022F3E54 ; =ov00_02328388
	mov r0, sb
	mov r3, r5
	bl Nhttpi_LoadFromHdrRecvBuf
	cmp r0, #0
	beq _022F40CC
	ldr r0, _022F3E54 ; =ov00_02328388
	mov r1, r5
	bl Nhttpi_StrToInt
	movs r5, r0
	bmi _022F40CC
	str r5, [r8, #0x14]
	b _022F3C5C
_022F3C54:
	mvn r0, #0
	str r0, [r8, #0x14]
_022F3C5C:
	ldr r1, _022F3E6C ; =ov00_0231A70C
	add r2, sp, #0x34
	mov r0, sb
	bl Nhttpi_GetHeaderValue
	str r0, [sp, #8]
	cmp r0, #0
	beq _022F40CC
	bge _022F3CBC
	ldr r0, _022F3E54 ; =ov00_02328388
	mov r2, #0
	ldrsb r1, [r0, #5]
	ldrsb r3, [r0, #7]
	add r0, sp, #0x24
	strb r1, [sp, #0x24]
	mov r1, #2
	strb r3, [sp, #0x25]
	strb r2, [sp, #0x26]
	bl Nhttpi_StrToInt
	cmp r0, #0xb
	movge r0, #1
	strge r0, [sp, #8]
	movlt r0, #0
	strlt r0, [sp, #8]
	b _022F3CFC
_022F3CBC:
	cmp r0, #0x400
	mov r0, #0
	strgt r0, [sp, #8]
	bgt _022F3CFC
	ldr r1, [sp, #0x34]
	ldr r2, [sp, #8]
	str r0, [sp]
	ldr r3, _022F3E70 ; =ov00_0231A718
	mov r0, sb
	add r2, r1, r2
	bl Nhttpi_CompareTokenN_HdrRecvBuf
	cmp r0, #0
	moveq r0, #1
	streq r0, [sp, #8]
	movne r0, #0
	strne r0, [sp, #8]
_022F3CFC:
	ldr r1, _022F3E74 ; =ov00_0231A724
	add r2, sp, #0x34
	mov r0, sb
	bl Nhttpi_GetHeaderValue
	cmp r0, #0
	beq _022F40CC
	cmp r0, #0x400
	movgt r1, #0
	bgt _022F3D58
	cmp r0, #0
	ble _022F3D54
	ldr r1, [sp, #0x34]
	ldr r3, _022F3E78 ; =ov00_0231A738
	add r2, r1, r0
	mov r0, #0x3b
	str r0, [sp]
	mov r0, sb
	bl Nhttpi_CompareTokenN_HdrRecvBuf
	cmp r0, #0
	moveq r1, #1
	movne r1, #0
	b _022F3D58
_022F3D54:
	mov r1, #0
_022F3D58:
	ldr r0, [r8, #0x40]
	cmp r0, #2
	beq _022F40CC
	cmp r5, #0
	blt _022F3E7C
	mov r4, #0
	b _022F3DA8
_022F3D74:
	str r4, [sp]
	ldr r2, [sb, #4]
	mov r0, r8
	mov r1, r6
	mov r3, r5
	bl Nhttpi_RecvBufN
	cmp r0, #0
	blt _022F40CC
	beq _022F3DC4
	ldr r1, [sb, #4]
	sub r5, r5, r0
	add r0, r1, r0
	str r0, [sb, #4]
_022F3DA8:
	cmp r5, #0
	ble _022F3DC4
	ldr r1, [sb, #4]
	mov r0, sb
	bl Nhttpi_IsRecvBufFull
	cmp r0, #0
	beq _022F3D74
_022F3DC4:
	cmp r5, #0
	beq _022F3DF0
	ldr r1, [sb, #4]
	mov r0, sb
	bl Nhttpi_IsRecvBufFull
	cmp r0, #0
	movne r0, #6
	strne r0, [sp, #4]
	moveq r0, #0xa
	streq r0, [sp, #4]
	b _022F40CC
_022F3DF0:
	mov r0, #0
	str r0, [sp, #4]
	b _022F40CC
	.align 2, 0
_022F3DFC: .word ov00_02328340
_022F3E00: .word ov00_02327954
_022F3E04: .word ov00_02327950
_022F3E08: .word 0x0000CC8D
_022F3E0C: .word ov00_0231A630
_022F3E10: .word ov00_0231A638
_022F3E14: .word ov00_0231A640
_022F3E18: .word ov00_0231A648
_022F3E1C: .word ov00_0231A64C
_022F3E20: .word ov00_0231A658
_022F3E24: .word ov00_0231A660
_022F3E28: .word ov00_0231A664
_022F3E2C: .word ov00_0232794C
_022F3E30: .word ov00_0231A668
_022F3E34: .word ov00_0231A698
_022F3E38: .word ov00_0231A6CC
_022F3E3C: .word ov00_023183BC
_022F3E40: .word ov00_0231A6E0
_022F3E44: .word ov00_023183E4
_022F3E48: .word ov00_0231A6E4
_022F3E4C: .word ov00_0231A6EC
_022F3E50: .word ov00_0231A6F0
_022F3E54: .word ov00_02328388
_022F3E58: .word 0x000001FF
_022F3E5C: .word ov00_02327948
_022F3E60: .word ov00_0231A6F4
_022F3E64: .word ov00_02328391
_022F3E68: .word ov00_0231A6FC
_022F3E6C: .word ov00_0231A70C
_022F3E70: .word ov00_0231A718
_022F3E74: .word ov00_0231A724
_022F3E78: .word ov00_0231A738
_022F3E7C:
	mov r0, #0xa
	cmp r1, #0
	str r0, [sp, #4]
	beq _022F4020
	mov r7, #0
	ldr r5, _022F3E54 ; =ov00_02328388
	add r4, sp, #0x40
	mov sl, r7
_022F3E9C:
	mov r0, #0
	strb r0, [sp, #0x40]
	strb r0, [sp, #0x41]
	str r0, [sp, #0x38]
_022F3EAC:
	str r7, [sp]
	ldr r2, [sp, #0x38]
	mov r0, r8
	mov r1, r6
	mov r3, #1
	add r2, r5, r2
	bl Nhttpi_SocRecv
	cmp r0, #0
	blt _022F40CC
	ldr r1, [sp, #0x38]
	ldrsb r0, [r5, r1]
	and r2, r1, #1
	strb r0, [r4, r2]
	cmp r0, #0x3b
	beq _022F3F04
	cmp r0, #0xa
	bne _022F3F4C
	sub r2, r1, #1
	and r2, r2, #1
	ldrsb r2, [r4, r2]
	cmp r2, #0xd
	bne _022F3F4C
_022F3F04:
	cmp r0, #0xa
	subeq r0, r1, #1
	streq r0, [sp, #0x34]
	beq _022F3F2C
	str r1, [sp, #0x34]
	mov r0, r8
	mov r1, r6
	bl SkipLineBuf
	cmp r0, #0
	ble _022F40CC
_022F3F2C:
	ldr r1, [sp, #0x34]
	cmp r1, #0
	beq _022F40CC
	mov r0, r5
	bl Nhttpi_StrToHex
	movs fp, r0
	bmi _022F40CC
	b _022F3F60
_022F3F4C:
	ldr r0, [sp, #0x38]
	add r0, r0, #1
	str r0, [sp, #0x38]
	cmp r0, #0x400
	blt _022F3EAC
_022F3F60:
	ldr r0, [sp, #0x38]
	cmp r0, #0x400
	moveq r0, #7
	streq r0, [sp, #4]
	beq _022F40CC
	cmp fp, #0
	ble _022F4008
	ble _022F3E9C
_022F3F80:
	str sl, [sp]
	mov r0, r8
	mov r1, r6
	ldr r2, [sb, #4]
	mov r3, fp
	bl Nhttpi_RecvBufN
	cmp r0, #0
	ble _022F40CC
	ldr r1, [sb, #4]
	subs fp, fp, r0
	add r0, r1, r0
	str r0, [sb, #4]
	bne _022F3FFC
	mov r0, #0
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	mov r3, #1
	bl Nhttpi_SocRecv
	cmp r0, #0
	ble _022F40CC
	mov r0, #0
	str r0, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r5
	mov r3, #1
	bl Nhttpi_SocRecv
	cmp r0, #0
	ble _022F40CC
_022F3FFC:
	cmp fp, #0
	bgt _022F3F80
	b _022F3E9C
_022F4008:
	mov r0, r8
	mov r1, r6
	bl SkipLineBuf
	mov r0, #0
	str r0, [sp, #4]
	b _022F40CC
_022F4020:
	ldr r1, [sb, #4]
	mov r0, sb
	bl Nhttpi_IsRecvBufFull
	cmp r0, #0
	bne _022F40CC
	mov r5, #0
	ldr r4, _022F3E54 ; =ov00_02328388
	mov sl, #1
	mov r7, r5
_022F4044:
	mov r0, r8
	mov r1, r6
	ldr r2, [sb, #4]
	mov r3, r7
	bl Nhttpi_RecvBuf
	cmp r0, #0
	blt _022F40CC
	moveq r0, #0
	streq r0, [sp, #4]
	beq _022F40CC
	ldr r1, [sb, #4]
	add r0, r1, r0
	str r0, [sb, #4]
	mov r0, sb
	ldr r1, [sb, #4]
	bl Nhttpi_IsRecvBufFull
	cmp r0, #0
	beq _022F40B8
	str r5, [sp]
	mov r0, r8
	mov r1, r6
	mov r2, r4
	mov r3, sl
	bl Nhttpi_SocRecv
	cmp r0, #0
	blt _022F40CC
	movne r0, #6
	strne r0, [sp, #4]
	bne _022F40CC
_022F40B8:
	mov r0, sb
	ldr r1, [sb, #4]
	bl Nhttpi_IsRecvBufFull
	cmp r0, #0
	beq _022F4044
_022F40CC:
	bl Nhttpi_LockReqList
	ldr r0, _022F3E04 ; =ov00_02327950
	ldr r1, _022F3E2C ; =ov00_0232794C
	ldr r0, [r0]
	ldr r1, [r1]
	blx r1
	ldr r0, _022F3E04 ; =ov00_02327950
	mov r1, #0
	str r1, [r0]
	bl Nhttpi_UnlockReqList
	ldr r0, [r8, #4]
	cmp r0, #0
	movne r0, #8
	strne r0, [sp, #4]
	cmp r6, #0
	blt _022F4154
	ldr r0, [sp, #8]
	cmp r0, #0
	beq _022F4124
	ldr r0, [sp, #4]
	cmp r0, #0
	beq _022F4154
_022F4124:
	mov r0, r8
	mov r1, r6
	bl Nhttpi_SocClose
	cmp r0, #0
	movlt r0, #0xa
	strlt r0, [sp, #4]
	add r1, sp, #0x3c
	mov r0, r6
	bl PutSocketToCloseQue
	mov r0, #0
	mvn r6, #0
	str r0, [sp, #8]
_022F4154:
	ldr r0, [sp, #4]
	cmp r0, #0
	moveq r0, #1
	streq r0, [sb, #8]
	beq _022F417C
	mov r0, #0
	str r0, [sb, #8]
	ldr r1, _022F41D8 ; =ov00_02327944
	ldr r0, [sp, #4]
	str r0, [r1]
_022F417C:
	ldr r4, [r8, #0x2c]
	mov r0, r8
	ldr r5, [r8, #0x3c]
	bl Nhttpi_DestroyRequestObject
	ldr r0, [sp, #4]
	mov r1, sb
	mov r2, r4
	blx r5
_022F419C:
	ldr r0, _022F3E00 ; =ov00_02327954
	ldr r0, [r0]
	cmp r0, #0
	beq _022F2F20
_022F41AC:
	cmp r6, #0
	blt _022F41CC
	mov r0, r8
	mov r1, r6
	bl Nhttpi_SocClose
	add r1, sp, #0x3c
	mov r0, r6
	bl PutSocketToCloseQue
_022F41CC:
	bl ClearCloseQue
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F41D8: .word ov00_02327944
	arm_func_end Nhttpi_CommThreadProc

	arm_func_start Nhttpi_GetUrlEncodedSize
Nhttpi_GetUrlEncodedSize: ; 0x022F41DC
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
	arm_func_end Nhttpi_GetUrlEncodedSize

	arm_func_start Nhttpi_EncodeUrlChar
Nhttpi_EncodeUrlChar: ; 0x022F4244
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
	arm_func_end Nhttpi_EncodeUrlChar

	arm_func_start Nhttpi_StrToHex
Nhttpi_StrToHex: ; 0x022F42D4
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
	arm_func_end Nhttpi_StrToHex

	arm_func_start Nhttpi_StrToInt
Nhttpi_StrToInt: ; 0x022F43BC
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
	arm_func_end Nhttpi_StrToInt

	arm_func_start Nhttpi_IntToStr
Nhttpi_IntToStr: ; 0x022F4454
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
	arm_func_end Nhttpi_IntToStr

	arm_func_start Nhttpi_CompareToken
Nhttpi_CompareToken: ; 0x022F4510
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
	arm_func_end Nhttpi_CompareToken

	arm_func_start Nhttpi_StrToNum
Nhttpi_StrToNum: ; 0x022F4594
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
	arm_func_end Nhttpi_StrToNum

	arm_func_start Nhttpi_MemFind
Nhttpi_MemFind: ; 0x022F4604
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
	arm_func_end Nhttpi_MemFind
