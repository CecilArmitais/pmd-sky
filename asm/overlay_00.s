	.include "asm/macros.inc"
	.include "overlay_00.inc"

	.text

; https://decomp.me/scratch/rqTSp
	arm_func_start ov00_022BCA80
ov00_022BCA80: ; 0x022BCA80
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _022BCB9C ; =ov00_023187A0
	mov r5, r0
	ldr r0, [r1, #8]
	cmp r0, #0
	addgt r0, r0, #1
	strgt r0, [r1, #8]
	movgt r0, #0
	ldmgtia sp!, {r4, r5, r6, pc}
	bl OS_InitAlarm
	mov r0, #0x720
	mov r1, #8
	bl MemAlloc
	mov r6, r0
	add r0, r6, #0x1f
	bic r0, r0, #0x1f
	bl DWC_Init
	mov r4, r0
	mov r0, r6
	bl MemFree
	mov r0, #0x40000
	mov r1, #8
	bl MemAlloc
	ldr r3, _022BCB9C ; =ov00_023187A0
	add r1, r0, #0x1f
	str r0, [r3, #0x10]
	bic r1, r1, #0x1f
	str r1, [r3, #0x20]
	mov r2, #0
	str r2, [r1]
	ldr ip, [r3, #0x20]
	ldr r1, [r3, #0x10]
	ldr r0, _022BCBA0 ; =0x0003FFE0
	sub r1, ip, r1
	sub r0, r0, r1
	mov r0, r0, lsr #5
	str r0, [ip, #4]
	ldr r1, [r3, #0x20]
	sub ip, r2, #1
	str ip, [r1, #8]
	ldr lr, [r3, #0x20]
	ldr r0, _022BCBA4 ; =ov00_022BDE30
	ldr ip, [lr, #4]
	ldr r1, _022BCBA8 ; =ov00_022BDF1C
	add ip, lr, ip, lsl #5
	add ip, ip, #0x20
	str ip, [r3, #0x18]
	str r2, [r3, #0x14]
	bl DWC_SetMemFunc
	ldr r0, _022BCB9C ; =ov00_023187A0
	cmp r4, #3
	str r5, [r0, #0xc]
	ldr r1, [r0, #8]
	add r1, r1, #1
	str r1, [r0, #8]
	addls pc, pc, r4, lsl #2
	b _022BCB94
_022BCB64: ; jump table
	b _022BCB74 ; case 0
	b _022BCB7C ; case 1
	b _022BCB84 ; case 2
	b _022BCB8C ; case 3
_022BCB74:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022BCB7C:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022BCB84:
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_022BCB8C:
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_022BCB94:
	mov r0, #4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022BCB9C: .word ov00_023187A0
_022BCBA0: .word 0x0003FFE0
_022BCBA4: .word ov00_022BDE30
_022BCBA8: .word ov00_022BDF1C
	arm_func_end ov00_022BCA80

	arm_func_start ov00_022BCBAC
ov00_022BCBAC: ; 0x022BCBAC
	stmdb sp!, {r3, lr}
	cmp r0, #0
	beq _022BCBF0
	ldr r0, _022BCC2C ; =ov00_023187A0
	ldr r0, [r0, #0x10]
	cmp r0, #0
	beq _022BCBE0
	bl MemFree
	ldr r0, _022BCC2C ; =ov00_023187A0
	mov r1, #0
	str r1, [r0, #0x10]
	str r1, [r0, #0x20]
	str r1, [r0, #0x18]
_022BCBE0:
	ldr r0, _022BCC2C ; =ov00_023187A0
	mov r1, #0
	str r1, [r0, #8]
	ldmia sp!, {r3, pc}
_022BCBF0:
	ldr r0, _022BCC2C ; =ov00_023187A0
	ldr r1, [r0, #8]
	cmp r1, #0
	ldmleia sp!, {r3, pc}
	subs r1, r1, #1
	str r1, [r0, #8]
	ldmneia sp!, {r3, pc}
	ldr r0, [r0, #0x10]
	bl MemFree
	ldr r0, _022BCC2C ; =ov00_023187A0
	mov r1, #0
	str r1, [r0, #0x10]
	str r1, [r0, #0x20]
	str r1, [r0, #0x18]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BCC2C: .word ov00_023187A0
	arm_func_end ov00_022BCBAC

	arm_func_start ov00_022BCC30
ov00_022BCC30: ; 0x022BCC30
	stmdb sp!, {r3, lr}
	cmp r0, #0
	bne _022BCC64
	ldr r0, _022BCC88 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
	bl DWC_CheckUserData
	cmp r0, #0
	beq _022BCC64
	ldr r0, _022BCC88 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
	bl DWC_ReportUserData
	mov r0, #1
	ldmia sp!, {r3, pc}
_022BCC64:
#ifdef EUROPE
	bl GetLanguage
	ldr r1, _022BCC88 ; =ov00_023187A0
	mov r3, r0
	ldr r2, _022BD5D8 ; =ov00_02318758_EU
	ldr r0, [r1, #0xc]
	ldr r1, [r2, r3, lsl #2]
#else
	ldr r0, _022BCC88 ; =ov00_023187A0
	ldr r1, _022BCC8C ; =0x59465945
	ldr r0, [r0, #0xc]
#endif
	bl DWC_CreateUserData
	ldr r0, _022BCC88 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
	bl DWC_ReportUserData
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BCC88: .word ov00_023187A0
#if defined(EUROPE)
_022BD5D8: .word ov00_02318758_EU
#elif defined(JAPAN)
_022BCC8C: .word 0x5946594A
#else
_022BCC8C: .word 0x59465945
#endif
	arm_func_end ov00_022BCC30

	arm_func_start ov00_022BCC90
ov00_022BCC90: ; 0x022BCC90
	stmdb sp!, {r3, lr}
	ldr r0, _022BCCA8 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
	bl DWC_CheckDirtyFlag
	and r0, r0, #0xff
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BCCA8: .word ov00_023187A0
	arm_func_end ov00_022BCC90

	arm_func_start ov00_022BCCAC
ov00_022BCCAC: ; 0x022BCCAC
	stmdb sp!, {r3, lr}
	ldr r0, _022BCCC4 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
	bl DWC_CheckHasProfile
	and r0, r0, #0xff
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BCCC4: .word ov00_023187A0
	arm_func_end ov00_022BCCAC

	arm_func_start ov00_022BCCC8
ov00_022BCCC8: ; 0x022BCCC8
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	add r0, sp, #0
	bl ov00_022BCD4C
	ldr r0, _022BCCF0 ; =ov00_023187A0
	add r1, sp, #0
	ldr r0, [r0, #0xc]
	bl DWC_GetGsProfileId
	add sp, sp, #0xc
	ldmia sp!, {pc}
	.align 2, 0
_022BCCF0: .word ov00_023187A0
	arm_func_end ov00_022BCCC8

	arm_func_start ov00_022BCCF4
ov00_022BCCF4: ; 0x022BCCF4
	stmdb sp!, {r3, lr}
	ldr r0, _022BCD0C ; =ov00_023187A0
	ldr r0, [r0, #0xc]
	bl DWC_CheckValidConsole
	and r0, r0, #0xff
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BCD0C: .word ov00_023187A0
	arm_func_end ov00_022BCCF4

	arm_func_start ov00_022BCD10
ov00_022BCD10: ; 0x022BCD10
	ldr r1, _022BCD24 ; =ov00_023187A0
	ldr ip, _022BCD28 ; =MemcpySimple
	mov r2, #0x40
	ldr r1, [r1, #0xc]
	bx ip
	.align 2, 0
_022BCD24: .word ov00_023187A0
_022BCD28: .word MemcpySimple
	arm_func_end ov00_022BCD10

	arm_func_start ov00_022BCD2C
ov00_022BCD2C: ; 0x022BCD2C
	ldr r2, _022BCD44 ; =ov00_023187A0
	ldr ip, _022BCD48 ; =MemcpySimple
	mov r1, r0
	ldr r0, [r2, #0xc]
	mov r2, #0x40
	bx ip
	.align 2, 0
_022BCD44: .word ov00_023187A0
_022BCD48: .word MemcpySimple
	arm_func_end ov00_022BCD2C

	arm_func_start ov00_022BCD4C
ov00_022BCD4C: ; 0x022BCD4C
	stmdb sp!, {r4, lr}
	ldr r1, _022BCDA0 ; =ov00_023187A0
	mov r4, r0
	ldr r0, [r1, #0xc]
	bl DWC_CheckHasProfile
	tst r0, #0xff
	bne _022BCD7C
	ldr r0, _022BCDA0 ; =ov00_023187A0
	mov r1, r4
	ldr r0, [r0, #0xc]
	bl DWC_CreateExchangeToken
	ldmia sp!, {r4, pc}
_022BCD7C:
	ldr r0, _022BCDA0 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
	bl DWC_CreateFriendKeyLegacy
	mov r3, r0
	mov r2, r1
	mov r0, r4
	mov r1, r3
	bl DWC_CreateFriendKeyToken
	ldmia sp!, {r4, pc}
	.align 2, 0
_022BCDA0: .word ov00_023187A0
	arm_func_end ov00_022BCD4C

	arm_func_start ov00_022BCDA4
ov00_022BCDA4: ; 0x022BCDA4
	ldr r0, _022BCDB4 ; =ov00_023187A0
	ldr ip, _022BCDB8 ; =DWC_CreateFriendKeyLegacy
	ldr r0, [r0, #0xc]
	bx ip
	.align 2, 0
_022BCDB4: .word ov00_023187A0
_022BCDB8: .word DWC_CreateFriendKeyLegacy
	arm_func_end ov00_022BCDA4

	arm_func_start ov00_022BCDBC
ov00_022BCDBC: ; 0x022BCDBC
#ifdef JAPAN
#define OV00_022BCDBC_OFFSET -0x50
#else
#define OV00_022BCDBC_OFFSET 0
#endif
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x10
	movs sl, r0
	mov sb, r1
	str r2, [sp]
	moveq r0, #4
	beq _022BCF08
	bl DWC_IsValidFriendData
	cmp r0, #0
	moveq r0, #4
	beq _022BCF08
	add r0, sp, #4
	bl ov00_022BCD4C
	add r1, sp, #4
	mov r0, sl
	bl DWC_IsEqualFriendData
	cmp r0, #0
	movne r0, #1
	bne _022BCF08
	ldr r0, _022BCF10 ; =ov00_023187A0
	mov r1, sl
	ldr r0, [r0, #0xc]
	bl DWC_GetGsProfileId
	mov r5, #0
	mov r7, r0
	sub r6, r5, #1
	mvn fp, #0
	b _022BCEB0
_022BCE2C:
	mov r0, #0xc
	mul r8, r5, r0
	ldr r0, _022BCF10 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
	add r0, r0, #0xe0 + OV00_022BCDBC_OFFSET
	add r0, r0, r8
	bl DWC_IsValidFriendData
	cmp r0, #0
	beq _022BCEA4
	ldr r0, _022BCF10 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
	add r1, r0, #0xe0 + OV00_022BCDBC_OFFSET
	add r1, r1, r8
	bl DWC_GetGsProfileId
	ldr r1, _022BCF10 ; =ov00_023187A0
	mov r4, r0
	ldr r1, [r1, #0xc]
	add r0, r1, #0xe0 + OV00_022BCDBC_OFFSET
	add r1, r0, r8
	mov r0, sl
	bl DWC_IsEqualFriendData
	cmp r0, #0
	bne _022BCE9C
	cmp r4, #0
	cmpgt r7, #0
	ble _022BCEAC
	cmp r4, r7
	bne _022BCEAC
_022BCE9C:
	mov r0, #2
	b _022BCF08
_022BCEA4:
	cmp r6, fp
	moveq r6, r5
_022BCEAC:
	add r5, r5, #1
_022BCEB0:
	cmp r5, #0x10
	blt _022BCE2C
	cmp r6, #0
	blt _022BCF04
	ldr r0, [sp]
	cmp r0, #0
	beq _022BCEFC
	cmp sb, #0
	moveq r0, #4
	beq _022BCF08
	mov r0, r6, lsl #0x10
	mov r1, sl
	mov r2, sb
	mov r0, r0, lsr #0x10
	bl ov00_022BCF6C
	mov r0, r6, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0
	bl ov00_022BD2A4
_022BCEFC:
	mov r0, #0
	b _022BCF08
_022BCF04:
	mov r0, #3
_022BCF08:
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022BCF10: .word ov00_023187A0
	arm_func_end ov00_022BCDBC

	arm_func_start ov00_022BCF14
ov00_022BCF14: ; 0x022BCF14
	stmdb sp!, {r4, lr}
#ifdef JAPAN
	mov r4, r1
	cmp r0, #0x10
	mov lr, r2
	movhs r0, #0
	ldmhsia sp!, {r4, pc}
	ldr r2, _022BCF68 ; =ov00_023187A0
	mov r1, #0xc
	ldr ip, [r2, #0xc]
	add r3, r0, r0, lsl #2
	mla r1, r0, r1, ip
	add r0, r1, #0x90
	ldmia r0, {r0, r1, r2}
	stmia r4, {r0, r1, r2}
	add r1, ip, #0x40
	mov r0, lr
	add r1, r1, r3
	mov r2, #5
#else
	mov r4, r0
	cmp r4, #0x10
	mov lr, r1
	mov ip, r2
	movhs r0, #0
	ldmhsia sp!, {r4, pc}
	ldr r1, _022BCF68 ; =ov00_023187A0
	mov r0, #0xc
	ldr r3, [r1, #0xc]
	mla r0, r4, r0, r3
	add r0, r0, #0xe0
	ldmia r0, {r0, r1, r2}
	stmia lr, {r0, r1, r2}
	add r0, r3, #0x40
	mov r2, #0xa
	mla r1, r4, r2, r0
	mov r0, ip
#endif
	bl MemcpySimple
	mov r0, #1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022BCF68: .word ov00_023187A0
	arm_func_end ov00_022BCF14

	arm_func_start ov00_022BCF6C
ov00_022BCF6C: ; 0x022BCF6C
	stmdb sp!, {r4, lr}
#ifdef JAPAN
	mov r4, r2
	cmp r0, #0x10
	movhs r0, #0
	ldmhsia sp!, {r4, pc}
	cmp r4, #0
	cmpne r1, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r3, _022BCFCC ; =ov00_023187A0
	mov r2, #0xc
	ldr lr, [r3, #0xc]
	add r3, r0, r0, lsl #2
	mla r2, r0, r2, lr
	add ip, r2, #0x90
	ldmia r1, {r0, r1, r2}
	stmia ip, {r0, r1, r2}
	add r0, lr, #0x40
	mov r1, r4
	add r0, r0, r3
	mov r2, #5
#else
	mov r4, r0
	cmp r4, #0x10
	mov lr, r2
	movhs r0, #0
	ldmhsia sp!, {r4, pc}
	cmp lr, #0
	cmpne r1, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, _022BCFCC ; =ov00_023187A0
	mov r3, #0xc
	ldr ip, [r0, #0xc]
	ldmia r1, {r0, r1, r2}
	mla r3, r4, r3, ip
	add r3, r3, #0xe0
	stmia r3, {r0, r1, r2}
	add r0, ip, #0x40
	mov r2, #0xa
	mla r0, r4, r2, r0
	mov r1, lr
#endif
	bl MemcpySimple
	mov r0, #1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022BCFCC: .word ov00_023187A0
	arm_func_end ov00_022BCF6C

	arm_func_start ov00_022BCFD0
ov00_022BCFD0: ; 0x022BCFD0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	cmp r5, #0x10
	mov r4, r1
	movhs r0, #0
	ldmhsia sp!, {r3, r4, r5, pc}
	cmp r4, #0
	beq _022BCFFC
	bl ov00_022BD0A0
	cmp r0, #0
	bne _022BD004
_022BCFFC:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022BD004:
	ldr r0, _022BD028 ; =ov00_023187A0
#ifdef JAPAN
	add r2, r5, r5, lsl #2
#else
	mov r2, #0xa
#endif
	ldr r0, [r0, #0xc]
	mov r1, r4
	add r0, r0, #0x40
#ifdef JAPAN
	add r0, r0, r2
	mov r2, #5
#else
	mla r0, r5, r2, r0
#endif
	bl MemcpySimple
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022BD028: .word ov00_023187A0
	arm_func_end ov00_022BCFD0

	arm_func_start ov00_022BD02C
ov00_022BD02C: ; 0x022BD02C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r6, r0
	mov r4, #0
	ldr r8, _022BD09C ; =ov00_023187A0
	mov r7, #0xc
	b _022BD08C
_022BD044:
	ldr r0, [r8, #0xc]
	smulbb r5, r4, r7
#ifdef JAPAN
	add r0, r0, #0x90
#else
	add r0, r0, #0xe0
#endif
	add r0, r0, r5
	bl DWC_IsValidFriendData
	cmp r0, #0
	beq _022BD080
	ldr r1, [r8, #0xc]
	mov r0, r6
#ifdef JAPAN
	add r1, r1, #0x90
#else
	add r1, r1, #0xe0
#endif
	add r1, r1, r5
	bl DWC_IsEqualFriendData
	cmp r0, #0
	movne r0, r4
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
_022BD080:
	add r0, r4, #1
	mov r0, r0, lsl #0x10
	mov r4, r0, asr #0x10
_022BD08C:
	cmp r4, #0x10
	blt _022BD044
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022BD09C: .word ov00_023187A0
	arm_func_end ov00_022BD02C

	arm_func_start ov00_022BD0A0
ov00_022BD0A0: ; 0x022BD0A0
	stmdb sp!, {r3, lr}
	cmp r0, #0x10
	movhs r0, #0
	ldmhsia sp!, {r3, pc}
	ldr r2, _022BD0D0 ; =ov00_023187A0
	mov r1, #0xc
	ldr r2, [r2, #0xc]
#ifdef JAPAN
	add r2, r2, #0x90
#else
	add r2, r2, #0xe0
#endif
	mla r0, r1, r0, r2
	bl DWC_IsValidFriendData
	and r0, r0, #0xff
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BD0D0: .word ov00_023187A0
	arm_func_end ov00_022BD0A0

	arm_func_start ov00_022BD0D4
ov00_022BD0D4: ; 0x022BD0D4
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl ov00_022BD0A0
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
#ifdef JAPAN
	ldr r0, _022BD104 ; =ov00_023187A0
	add r1, r4, r4, lsl #2
	ldr r0, [r0, #0xc]
	add r0, r0, #0x40
	add r0, r0, r1
#else
	ldr r1, _022BD104 ; =ov00_023187A0
	mov r0, #0xa
	ldr r1, [r1, #0xc]
	add r1, r1, #0x40
	mla r0, r4, r0, r1
#endif
	ldmia sp!, {r4, pc}
	.align 2, 0
_022BD104: .word ov00_023187A0
	arm_func_end ov00_022BD0D4

	arm_func_start ov00_022BD108
ov00_022BD108: ; 0x022BD108
	stmdb sp!, {r3, lr}
	cmp r0, #0x10
	movhs r0, #0
	movhs r1, r0
	ldmhsia sp!, {r3, pc}
	ldr r2, _022BD138 ; =ov00_023187A0
	mov r1, #0xc
	ldr r2, [r2, #0xc]
#ifdef JAPAN
	add r2, r2, #0x90
#else
	add r2, r2, #0xe0
#endif
	mla r0, r1, r0, r2
	bl DWC_GetFriendKey
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BD138: .word ov00_023187A0
	arm_func_end ov00_022BD108

	arm_func_start ov00_022BD13C
ov00_022BD13C: ; 0x022BD13C
	stmdb sp!, {r3, lr}
	mov r3, r0
	cmp r3, #0x10
	movhs r0, #0
	ldmhsia sp!, {r3, pc}
	ldr r0, _022BD16C ; =ov00_023187A0
	mov r1, #0xc
	ldr r0, [r0, #0xc]
#ifdef JAPAN
	add r2, r0, #0x90
#else
	add r2, r0, #0xe0
#endif
	mla r1, r3, r1, r2
	bl DWC_GetGsProfileId
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BD16C: .word ov00_023187A0
	arm_func_end ov00_022BD13C

	arm_func_start ov00_022BD170
ov00_022BD170: ; 0x022BD170
	stmdb sp!, {r3, lr}
	cmp r0, #0x10
	movhs r0, #0
	ldmhsia sp!, {r3, pc}
	ldr r2, _022BD19C ; =ov00_023187A0
	mov r1, #0xc
	ldr r2, [r2, #0xc]
#ifdef JAPAN
	add r2, r2, #0x90
#else
	add r2, r2, #0xe0
#endif
	mla r0, r1, r0, r2
	bl DWC_GetFriendDataType
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BD19C: .word ov00_023187A0
	arm_func_end ov00_022BD170

	arm_func_start ov00_022BD1A0
ov00_022BD1A0: ; 0x022BD1A0
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, #0
	b _022BD1C8
_022BD1B4:
	mov r0, r4, lsl #0x10
	mov r0, r0, lsr #0x10
	bl ov00_022BD170
	str r0, [r6, r4, lsl #2]
	add r4, r4, #1
_022BD1C8:
	cmp r4, r5
	blt _022BD1B4
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end ov00_022BD1A0

	arm_func_start ov00_022BD1D4
ov00_022BD1D4: ; 0x022BD1D4
	stmdb sp!, {r3, lr}
	cmp r2, #0
	movlt r2, #0
	blt _022BD1EC
	cmp r2, #0x10
	movgt r2, #0x10
_022BD1EC:
	mov lr, #0
	b _022BD20C
_022BD1F4:
	ldrb ip, [r0, lr]
	ldrb r3, [r1, lr]
	cmp ip, r3
	movne r0, #0
	ldmneia sp!, {r3, pc}
	add lr, lr, #1
_022BD20C:
	cmp lr, r2
	blt _022BD1F4
	mov r0, #1
	ldmia sp!, {r3, pc}
	arm_func_end ov00_022BD1D4

	arm_func_start ov00_022BD21C
ov00_022BD21C: ; 0x022BD21C
	stmdb sp!, {r3, lr}
	cmp r2, #0
	movlt r2, #0
	blt _022BD234
	cmp r2, #0x10
	movgt r2, #0x10
_022BD234:
	mov lr, #0
	b _022BD254
_022BD23C:
	ldr ip, [r0, lr, lsl #2]
	ldr r3, [r1, lr, lsl #2]
	cmp ip, r3
	movne r0, #0
	ldmneia sp!, {r3, pc}
	add lr, lr, #1
_022BD254:
	cmp lr, r2
	blt _022BD23C
	mov r0, #1
	ldmia sp!, {r3, pc}
	arm_func_end ov00_022BD21C

	arm_func_start ov00_022BD264
ov00_022BD264: ; 0x022BD264
	ldr r1, _022BD270 ; =ov00_023187A0
	strb r0, [r1]
	bx lr
	.align 2, 0
_022BD270: .word ov00_023187A0
	arm_func_end ov00_022BD264

	arm_func_start ov00_022BD274
ov00_022BD274: ; 0x022BD274
	ldr r0, _022BD280 ; =ov00_023187A0
	ldrb r0, [r0]
	bx lr
	.align 2, 0
_022BD280: .word ov00_023187A0
	arm_func_end ov00_022BD274

	arm_func_start ov00_022BD284
ov00_022BD284: ; 0x022BD284
	cmp r0, #0x10
	ldrlo r1, _022BD2A0 ; =ov00_023187A0
	movhs r0, #0
	ldrlo r1, [r1, #0xc]
	addlo r0, r1, r0
#ifdef JAPAN
	ldrlob r0, [r0, #0x150]
#else
	ldrlob r0, [r0, #0x1a0]
#endif
	bx lr
	.align 2, 0
_022BD2A0: .word ov00_023187A0
	arm_func_end ov00_022BD284

	arm_func_start ov00_022BD2A4
ov00_022BD2A4: ; 0x022BD2A4
	cmp r0, #0x10
	ldrlo r2, _022BD2BC ; =ov00_023187A0
	ldrlo r2, [r2, #0xc]
	addlo r0, r2, r0
#ifdef JAPAN
	strlob r1, [r0, #0x150]
#else
	strlob r1, [r0, #0x1a0]
#endif
	bx lr
	.align 2, 0
_022BD2BC: .word ov00_023187A0
	arm_func_end ov00_022BD2A4

	arm_func_start ov00_022BD2C0
ov00_022BD2C0: ; 0x022BD2C0
	stmdb sp!, {r3, lr}
	cmp r0, #0x10
	movhs r0, #0
	ldmhsia sp!, {r3, pc}
	ldr r2, _022BD2F0 ; =ov00_023187A0
	mov r1, #0xc
	ldr r2, [r2, #0xc]
#ifdef JAPAN
	add r2, r2, #0x90
#else
	add r2, r2, #0xe0
#endif
	mla r0, r1, r0, r2
	bl DWC_IsBuddyFriendData
	and r0, r0, #0xff
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BD2F0: .word ov00_023187A0
	arm_func_end ov00_022BD2C0

	arm_func_start ov00_022BD2F4
ov00_022BD2F4: ; 0x022BD2F4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, #0
	ldr r5, _022BD334 ; =ov00_023187A0
	mov r6, r7
	mov r4, #0xc
_022BD308:
	ldr r0, [r5, #0xc]
#ifdef JAPAN
	add r0, r0, #0x90
#else
	add r0, r0, #0xe0
#endif
	mla r0, r6, r4, r0
	bl DWC_IsValidFriendData
	cmp r0, #0
	add r6, r6, #1
	addne r7, r7, #1
	cmp r6, #0x10
	blt _022BD308
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022BD334: .word ov00_023187A0
	arm_func_end ov00_022BD2F4

	arm_func_start ov00_022BD338
ov00_022BD338: ; 0x022BD338
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r5, #0
	ldr r8, _022BD394 ; =ov00_023187A0
	mov r4, r5
	mov r7, #0xc
_022BD34C:
	mul r6, r4, r7
	ldr r0, [r8, #0xc]
#ifdef JAPAN
	add r0, r0, #0x90
#else
	add r0, r0, #0xe0
#endif
	add r0, r0, r6
	bl DWC_IsValidFriendData
	cmp r0, #0
	beq _022BD380
	ldr r0, [r8, #0xc]
#ifdef JAPAN
	add r0, r0, #0x90
#else
	add r0, r0, #0xe0
#endif
	add r0, r0, r6
	bl DWC_IsBuddyFriendData
	cmp r0, #0
	addne r5, r5, #1
_022BD380:
	add r4, r4, #1
	cmp r4, #0x10
	blt _022BD34C
	mov r0, r5
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022BD394: .word ov00_023187A0
	arm_func_end ov00_022BD338

	arm_func_start ov00_022BD398
ov00_022BD398: ; 0x022BD398
	stmdb sp!, {r3, lr}
	bl ov00_022BD2F4
	cmp r0, #0x10
	movlt r0, #1
	movge r0, #0
	and r0, r0, #0xff
	ldmia sp!, {r3, pc}
	arm_func_end ov00_022BD398

	arm_func_start ov00_022BD3B4
ov00_022BD3B4: ; 0x022BD3B4
	stmdb sp!, {r4, lr}
	ldr r1, _022BD3F0 ; =ov00_023187A0
	mov r4, r0
#ifdef JAPAN
	ldr r1, [r1, #0xc]
	add r0, r4, r4, lsl #2
	add r1, r1, #0x40
	add r0, r1, r0
	mov r1, #5
#else
	ldr r0, [r1, #0xc]
	mov r1, #0xa
	add r0, r0, #0x40
	mla r0, r4, r1, r0
#endif
	bl MemZero
	ldr r1, _022BD3F0 ; =ov00_023187A0
	mov r0, #0xc
	ldr r1, [r1, #0xc]
#ifdef JAPAN
	add r1, r1, #0x90
#else
	add r1, r1, #0xe0
#endif
	mla r0, r4, r0, r1
	bl DWC_DeleteBuddyFriendData
	ldmia sp!, {r4, pc}
	.align 2, 0
_022BD3F0: .word ov00_023187A0
	arm_func_end ov00_022BD3B4

	arm_func_start ov00_022BD3F4
ov00_022BD3F4: ; 0x022BD3F4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r5, _022BD438 ; =ov00_023187A0
	mov r6, #0
	mov r4, #0xc
_022BD404:
	ldr r0, [r5, #0xc]
#ifdef JAPAN
	add r0, r0, #0x90
#else
	add r0, r0, #0xe0
#endif
	mla r0, r6, r4, r0
	bl DWC_IsValidFriendData
	cmp r0, #0
	beq _022BD428
	mov r0, r6, lsl #0x10
	mov r0, r0, lsr #0x10
	bl ov00_022BD3B4
_022BD428:
	add r6, r6, #1
	cmp r6, #0x10
	blt _022BD404
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022BD438: .word ov00_023187A0
	arm_func_end ov00_022BD3F4

	arm_func_start ov00_022BD43C
ov00_022BD43C: ; 0x022BD43C
	stmdb sp!, {r4, r5, r6, lr}
	ldr r3, _022BD47C ; =ov00_023187A0
	mov r6, r0
	ldr r0, [r3, #0xc]
	mov r5, r1
	mov r4, r2
	bl DWC_CheckFriendKeyLegacy
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl DWC_CreateFriendKeyToken
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022BD47C: .word ov00_023187A0
	arm_func_end ov00_022BD43C

	arm_func_start ov00_022BD480
ov00_022BD480: ; 0x022BD480
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	ldr r2, _022BD4CC ; =ov00_0231D420
	mov r1, #0
	strb r1, [r2, #2]
	ldr r0, _022BD4D0 ; =ov00_022BE058
	strb r1, [r2]
	bl DWC_SetBuddyFriendCallback
	mov r0, #0
	ldr r1, _022BD4D4 ; =ov00_022BE044
	mov r2, r0
	stmia sp, {r0, r1}
	ldr r1, _022BD4D8 ; =ov00_022BE020
	mov r3, r0
	str r0, [sp, #8]
	bl DWC_UpdateServersAsync
	and r0, r0, #0xff
	add sp, sp, #0xc
	ldmia sp!, {pc}
	.align 2, 0
_022BD4CC: .word ov00_0231D420
_022BD4D0: .word ov00_022BE058
_022BD4D4: .word ov00_022BE044
_022BD4D8: .word ov00_022BE020
	arm_func_end ov00_022BD480

	arm_func_start ov00_022BD4DC
ov00_022BD4DC: ; 0x022BD4DC
	ldr r0, _022BD4E8 ; =ov00_0231D420
	ldrb r0, [r0, #2]
	bx lr
	.align 2, 0
_022BD4E8: .word ov00_0231D420
	arm_func_end ov00_022BD4DC

	arm_func_start ov00_022BD4EC
ov00_022BD4EC: ; 0x022BD4EC
#ifdef JAPAN
#define OV00_022BD4EC_OFFSET -0x50
#else
#define OV00_022BD4EC_OFFSET 0
#endif
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022BD570 ; =ov00_023187A0
	mov r1, #0x36
	ldr r0, [r0, #0xc]
	add r0, r0, #0x1b0 + OV00_022BD4EC_OFFSET
	bl MemZero
	ldr r1, _022BD570 ; =ov00_023187A0
	ldr r3, _022BD574 ; =0x00003FFF
	ldr r0, [r1, #0xc]
	mov r4, #0
	add r0, r0, #0x100
	strh r3, [r0, #0xe6 + OV00_022BD4EC_OFFSET]
	ldr r0, [r1, #0xc]
	mov r2, #1
	add r0, r0, #0x100
	strh r3, [r0, #0xe8 + OV00_022BD4EC_OFFSET]
	ldr r0, [r1, #0xc]
	mov r5, r4
	strb r2, [r0, #0x1ea + OV00_022BD4EC_OFFSET]
	ldr r0, [r1, #0xc]
	strb r2, [r0, #0x1eb + OV00_022BD4EC_OFFSET]
	ldr r0, [r1, #0xc]
	strb r2, [r0, #0x1ec + OV00_022BD4EC_OFFSET]
	ldr r0, [r1, #0xc]
	strb r4, [r0, #0x1ed + OV00_022BD4EC_OFFSET]
_022BD550:
	mov r0, r4, lsl #0x10
	mov r1, r5
	mov r0, r0, lsr #0x10
	bl ov00_022BD2A4
	add r4, r4, #1
	cmp r4, #0x10
	blt _022BD550
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022BD570: .word ov00_023187A0
_022BD574: .word 0x00003FFF
	arm_func_end ov00_022BD4EC

#ifndef EUROPE
	arm_func_start ov00_022BD578
ov00_022BD578: ; 0x022BD578
	ldr r1, _022BD59C ; =ov00_023187A0
	mov r2, #0x27
	ldr r1, [r1, #0xc]
#ifdef JAPAN
	add r3, r1, #0x150
#else
	add r3, r1, #0x1a0
#endif
_022BD588:
	ldrh r1, [r3], #2
	subs r2, r2, #1
	strh r1, [r0], #2
	bne _022BD588
	bx lr
	.align 2, 0
_022BD59C: .word ov00_023187A0
	arm_func_end ov00_022BD578

	arm_func_start ov00_022BD5A0
ov00_022BD5A0: ; 0x022BD5A0
	ldr r1, _022BD5C4 ; =ov00_023187A0
	mov r2, #0x27
	ldr r1, [r1, #0xc]
#ifdef JAPAN
	add r3, r1, #0x150
#else
	add r3, r1, #0x1a0
#endif
_022BD5B0:
	ldrh r1, [r0], #2
	subs r2, r2, #1
	strh r1, [r3], #2
	bne _022BD5B0
	bx lr
	.align 2, 0
_022BD5C4: .word ov00_023187A0
	arm_func_end ov00_022BD5A0
#endif

	arm_func_start ov00_022BD5C8
ov00_022BD5C8: ; 0x022BD5C8
	ldr r0, _022BD5E8 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
#ifdef JAPAN
	ldrb r0, [r0, #0x160]
#else
	ldrb r0, [r0, #0x1b0]
#endif
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	and r0, r0, #0xff
	bx lr
	.align 2, 0
_022BD5E8: .word ov00_023187A0
	arm_func_end ov00_022BD5C8

	arm_func_start ov00_022BD5EC
ov00_022BD5EC: ; 0x022BD5EC
	ldr r0, _022BD5FC ; =ov00_023187A0
	ldr r0, [r0, #0xc]
#ifdef JAPAN
	add r0, r0, #0x160
#else
	add r0, r0, #0x1b0
#endif
	bx lr
	.align 2, 0
_022BD5FC: .word ov00_023187A0
	arm_func_end ov00_022BD5EC

#ifndef EUROPE
	arm_func_start ov00_022BD600
ov00_022BD600: ; 0x022BD600
	ldr r0, _022BD628 ; =ov00_023187A0
	ldr r1, _022BD62C ; =0x00002710
	ldr r0, [r0, #0xc]
	add r0, r0, #0x100
#ifdef JAPAN
	ldrh r0, [r0, #0x96]
#else
	ldrh r0, [r0, #0xe6]
#endif
	cmp r0, r1
	movlo r0, #1
	movhs r0, #0
	and r0, r0, #0xff
	bx lr
	.align 2, 0
_022BD628: .word ov00_023187A0
_022BD62C: .word 0x00002710
	arm_func_end ov00_022BD600

	arm_func_start ov00_022BD630
ov00_022BD630: ; 0x022BD630
	ldr r0, _022BD644 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
	add r0, r0, #0x100
#ifdef JAPAN
	ldrh r0, [r0, #0x96]
#else
	ldrh r0, [r0, #0xe6]
#endif
	bx lr
	.align 2, 0
_022BD644: .word ov00_023187A0
	arm_func_end ov00_022BD630

	arm_func_start ov00_022BD648
ov00_022BD648: ; 0x022BD648
	ldr r1, _022BD65C ; =ov00_023187A0
	ldr r1, [r1, #0xc]
	add r1, r1, #0x100
#ifdef JAPAN
	strh r0, [r1, #0x96]
#else
	strh r0, [r1, #0xe6]
#endif
	bx lr
	.align 2, 0
_022BD65C: .word ov00_023187A0
	arm_func_end ov00_022BD648
#endif

	arm_func_start ov00_022BD660
ov00_022BD660: ; 0x022BD660
	ldr r0, _022BD688 ; =ov00_023187A0
	ldr r1, _022BD68C ; =0x00002710
	ldr r0, [r0, #0xc]
	add r0, r0, #0x100
#ifdef JAPAN
	ldrh r0, [r0, #0x98]
#else
	ldrh r0, [r0, #0xe8]
#endif
	cmp r0, r1
	movlo r0, #1
	movhs r0, #0
	and r0, r0, #0xff
	bx lr
	.align 2, 0
_022BD688: .word ov00_023187A0
_022BD68C: .word 0x00002710
	arm_func_end ov00_022BD660

	arm_func_start ov00_022BD690
ov00_022BD690: ; 0x022BD690
	ldr r0, _022BD6A4 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
	add r0, r0, #0x100
#ifdef JAPAN
	ldrh r0, [r0, #0x98]
#else
	ldrh r0, [r0, #0xe8]
#endif
	bx lr
	.align 2, 0
_022BD6A4: .word ov00_023187A0
	arm_func_end ov00_022BD690

#ifndef EUROPE
	arm_func_start ov00_022BD6A8
ov00_022BD6A8: ; 0x022BD6A8
	ldr r1, _022BD6BC ; =ov00_023187A0
	ldr r1, [r1, #0xc]
	add r1, r1, #0x100
#ifdef JAPAN
	strh r0, [r1, #0x98]
#else
	strh r0, [r1, #0xe8]
#endif
	bx lr
	.align 2, 0
_022BD6BC: .word ov00_023187A0
	arm_func_end ov00_022BD6A8

	arm_func_start ov00_022BD6C0
ov00_022BD6C0: ; 0x022BD6C0
	ldr r0, _022BD6D8 ; =ov00_023187A0
	ldr r1, _022BD6DC ; =0x00003FFF
	ldr r0, [r0, #0xc]
	add r0, r0, #0x100
#ifdef JAPAN
	strh r1, [r0, #0x98]
#else
	strh r1, [r0, #0xe8]
#endif
	bx lr
	.align 2, 0
_022BD6D8: .word ov00_023187A0
_022BD6DC: .word 0x00003FFF
	arm_func_end ov00_022BD6C0
#endif

	arm_func_start ov00_022BD6E0
ov00_022BD6E0: ; 0x022BD6E0
	ldr r0, _022BD6F0 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
#ifdef JAPAN
	ldrb r0, [r0, #0x19a]
#else
	ldrb r0, [r0, #0x1ea]
#endif
	bx lr
	.align 2, 0
_022BD6F0: .word ov00_023187A0
	arm_func_end ov00_022BD6E0

	arm_func_start ov00_022BD6F4
ov00_022BD6F4: ; 0x022BD6F4
	ldr r0, _022BD704 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
#ifdef JAPAN
	ldrb r0, [r0, #0x19b]
#else
	ldrb r0, [r0, #0x1eb]
#endif
	bx lr
	.align 2, 0
_022BD704: .word ov00_023187A0
	arm_func_end ov00_022BD6F4

	arm_func_start ov00_022BD708
ov00_022BD708: ; 0x022BD708
	ldr r0, _022BD718 ; =ov00_023187A0
	ldr r0, [r0, #0xc]
#ifdef JAPAN
	ldrb r0, [r0, #0x19c]
#else
	ldrb r0, [r0, #0x1ec]
#endif
	bx lr
	.align 2, 0
_022BD718: .word ov00_023187A0
	arm_func_end ov00_022BD708

	arm_func_start ov00_022BD71C
ov00_022BD71C: ; 0x022BD71C
	ldr r0, _022BD72C ; =ov00_023187A0
	ldr r0, [r0, #0xc]
#ifdef JAPAN
	ldrb r0, [r0, #0x19d]
#else
	ldrb r0, [r0, #0x1ed]
#endif
	bx lr
	.align 2, 0
_022BD72C: .word ov00_023187A0
	arm_func_end ov00_022BD71C

#ifndef EUROPE
	arm_func_start ov00_022BD730
ov00_022BD730: ; 0x022BD730
	ldr r1, _022BD740 ; =ov00_023187A0
	ldr r1, [r1, #0xc]
#ifdef JAPAN
	strb r0, [r1, #0x19a]
#else
	strb r0, [r1, #0x1ea]
#endif
	bx lr
	.align 2, 0
_022BD740: .word ov00_023187A0
	arm_func_end ov00_022BD730

	arm_func_start ov00_022BD744
ov00_022BD744: ; 0x022BD744
	ldr r1, _022BD754 ; =ov00_023187A0
	ldr r1, [r1, #0xc]
#ifdef JAPAN
	strb r0, [r1, #0x19b]
#else
	strb r0, [r1, #0x1eb]
#endif
	bx lr
	.align 2, 0
_022BD754: .word ov00_023187A0
	arm_func_end ov00_022BD744

	arm_func_start ov00_022BD758
ov00_022BD758: ; 0x022BD758
	ldr r1, _022BD768 ; =ov00_023187A0
	ldr r1, [r1, #0xc]
#ifdef JAPAN
	strb r0, [r1, #0x19c]
#else
	strb r0, [r1, #0x1ec]
#endif
	bx lr
	.align 2, 0
_022BD768: .word ov00_023187A0
	arm_func_end ov00_022BD758

	arm_func_start ov00_022BD76C
ov00_022BD76C: ; 0x022BD76C
	ldr r1, _022BD77C ; =ov00_023187A0
	ldr r1, [r1, #0xc]
#ifdef JAPAN
	strb r0, [r1, #0x19d]
#else
	strb r0, [r1, #0x1ed]
#endif
	bx lr
	.align 2, 0
_022BD77C: .word ov00_023187A0
	arm_func_end ov00_022BD76C
#endif

	arm_func_start ov00_022BD780
ov00_022BD780: ; 0x022BD780
	ldr r0, _022BD790 ; =ov00_023187A0
	ldr ip, _022BD794 ; =DWC_ClearDirtyFlag
	ldr r0, [r0, #0xc]
	bx ip
	.align 2, 0
_022BD790: .word ov00_023187A0
_022BD794: .word DWC_ClearDirtyFlag
	arm_func_end ov00_022BD780

	arm_func_start ov00_022BD798
ov00_022BD798: ; 0x022BD798
	stmdb sp!, {r3, lr}
	ldr r0, _022BD7B4 ; =ov00_0231D42C
	bl DWC_InitInet
	mov r0, #2
	bl DWC_SetAuthServer
	bl DWC_ConnectInetAsync
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BD7B4: .word ov00_0231D42C
	arm_func_end ov00_022BD798

	arm_func_start ov00_022BD7B8
ov00_022BD7B8: ; 0x022BD7B8
	stmdb sp!, {r3, lr}
	bl DWC_ProcessInet
	bl DWC_CheckInet
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	and r0, r0, #0xff
	ldmia sp!, {r3, pc}
	arm_func_end ov00_022BD7B8

	arm_func_start ov00_022BD7D8
ov00_022BD7D8: ; 0x022BD7D8
	stmdb sp!, {r3, lr}
	bl DWC_CleanupInetAsync
	and r0, r0, #0xff
	ldmia sp!, {r3, pc}
	arm_func_end ov00_022BD7D8

	arm_func_start ov00_022BD7E8
ov00_022BD7E8: ; 0x022BD7E8
	stmdb sp!, {r3, lr}
	bl DWC_GetInetStatus
	cmp r0, #8
	addls pc, pc, r0, lsl #2
	b _022BD868
_022BD7FC: ; jump table
	b _022BD820 ; case 0
	b _022BD828 ; case 1
	b _022BD830 ; case 2
	b _022BD838 ; case 3
	b _022BD840 ; case 4
	b _022BD848 ; case 5
	b _022BD850 ; case 6
	b _022BD858 ; case 7
	b _022BD860 ; case 8
_022BD820:
	mov r0, #0
	ldmia sp!, {r3, pc}
_022BD828:
	mov r0, #1
	ldmia sp!, {r3, pc}
_022BD830:
	mov r0, #2
	ldmia sp!, {r3, pc}
_022BD838:
	mov r0, #3
	ldmia sp!, {r3, pc}
_022BD840:
	mov r0, #4
	ldmia sp!, {r3, pc}
_022BD848:
	mov r0, #5
	ldmia sp!, {r3, pc}
_022BD850:
	mov r0, #6
	ldmia sp!, {r3, pc}
_022BD858:
	mov r0, #7
	ldmia sp!, {r3, pc}
_022BD860:
	mov r0, #8
	ldmia sp!, {r3, pc}
_022BD868:
	mov r0, #9
	ldmia sp!, {r3, pc}
	arm_func_end ov00_022BD7E8

	arm_func_start ov00_022BD870
ov00_022BD870: ; 0x022BD870
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	ldr r1, _022BD8E0 ; =ov00_023187A0
	mov r4, r0
	ldr r1, [r1, #0xc]
	ldr r2, _022BD8E4 ; =ov00_02317F54
	mov r0, #0
	str r2, [sp]
	str r0, [sp, #4]
	str r0, [sp, #8]
#ifdef JAPAN
	add ip, r1, #0x90
#else
	add ip, r1, #0xe0
#endif
	ldr r0, _022BD8E8 ; =ov00_0231D490
	ldr r2, _022BD8EC ; =0x00002B1A
	ldr r3, _022BD8F0 ; =ov00_02317F44
	str ip, [sp, #0xc]
	mov ip, #0x10
	str ip, [sp, #0x10]
	bl DWC_InitFriendsMatch
	mov r1, #0
	ldr ip, _022BD8F4 ; =ov00_0231D420
	ldr r2, _022BD8F8 ; =ov00_022BE008
	mov r0, r4
	mov r3, r1
	strb r1, [ip, #1]
	bl DWC_LoginAsync
	and r0, r0, #0xff
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022BD8E0: .word ov00_023187A0
_022BD8E4: .word ov00_02317F54
_022BD8E8: .word ov00_0231D490
_022BD8EC: .word 0x00002B1A
_022BD8F0: .word ov00_02317F44
_022BD8F4: .word ov00_0231D420
_022BD8F8: .word ov00_022BE008
	arm_func_end ov00_022BD870

	arm_func_start ov00_022BD8FC
ov00_022BD8FC: ; 0x022BD8FC
	ldr ip, _022BD904 ; =DWC_ProcessFriendsMatch
	bx ip
	.align 2, 0
_022BD904: .word DWC_ProcessFriendsMatch
	arm_func_end ov00_022BD8FC

	arm_func_start ov00_022BD908
ov00_022BD908: ; 0x022BD908
	ldr r0, _022BD914 ; =ov00_0231D420
	ldrb r0, [r0, #1]
	bx lr
	.align 2, 0
_022BD914: .word ov00_0231D420
	arm_func_end ov00_022BD908

	arm_func_start ov00_022BD918
ov00_022BD918: ; 0x022BD918
	stmdb sp!, {r3, lr}
	bl DWC_GetIngamesnCheckResult
	cmp r0, #0
	beq _022BD93C
	cmp r0, #1
	beq _022BD944
	cmp r0, #2
	beq _022BD94C
	b _022BD954
_022BD93C:
	mov r0, #0
	ldmia sp!, {r3, pc}
_022BD944:
	mov r0, #1
	ldmia sp!, {r3, pc}
_022BD94C:
	mov r0, #2
	ldmia sp!, {r3, pc}
_022BD954:
	mov r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end ov00_022BD918

	arm_func_start ov00_022BD95C
ov00_022BD95C: ; 0x022BD95C
	ldr ip, _022BD964 ; =DWC_ShutdownFriendsMatch
	bx ip
	.align 2, 0
_022BD964: .word DWC_ShutdownFriendsMatch
	arm_func_end ov00_022BD95C

	arm_func_start ov00_022BD968
ov00_022BD968: ; 0x022BD968
	ldr ip, _022BD978 ; =Dwci_RankingSessionInitialize
	ldr r1, _022BD97C ; =ov00_02317F5C
	mov r0, #0
	bx ip
	.align 2, 0
_022BD978: .word Dwci_RankingSessionInitialize
_022BD97C: .word ov00_02317F5C
	arm_func_end ov00_022BD968

	arm_func_start ov00_022BD980
ov00_022BD980: ; 0x022BD980
	stmdb sp!, {r3, lr}
	bl Dwci_RankingSessionShutdown
	ldr r0, _022BD998 ; =ov00_023187A0
	mov r1, #0
	strb r1, [r0, #1]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BD998: .word ov00_023187A0
	arm_func_end ov00_022BD980

	arm_func_start ov00_022BD99C
ov00_022BD99C: ; 0x022BD99C
	stmdb sp!, {r3, lr}
	ldr ip, [sp, #8]
	str ip, [sp]
	bl Dwci_RankingSessionGetAsync
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _022BD9E0
_022BD9B8: ; jump table
	b _022BD9E0 ; case 0
	b _022BD9C8 ; case 1
	b _022BD9D0 ; case 2
	b _022BD9D8 ; case 3
_022BD9C8:
	mov r0, #1
	ldmia sp!, {r3, pc}
_022BD9D0:
	mov r0, #2
	ldmia sp!, {r3, pc}
_022BD9D8:
	mov r0, #3
	ldmia sp!, {r3, pc}
_022BD9E0:
	mov r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end ov00_022BD99C

	arm_func_start ov00_022BD9E8
ov00_022BD9E8: ; 0x022BD9E8
	stmdb sp!, {r3, lr}
	bl Dwci_RankingSessionProcess
	cmp r0, #8
	addls pc, pc, r0, lsl #2
	b _022BDA60
_022BD9FC: ; jump table
	b _022BDA20 ; case 0
	b _022BDA28 ; case 1
	b _022BDA30 ; case 2
	b _022BDA38 ; case 3
	b _022BDA40 ; case 4
	b _022BDA48 ; case 5
	b _022BDA50 ; case 6
	b _022BDA58 ; case 7
	b _022BDA60 ; case 8
_022BDA20:
	mov r0, #0
	ldmia sp!, {r3, pc}
_022BDA28:
	mov r0, #1
	ldmia sp!, {r3, pc}
_022BDA30:
	mov r0, #2
	ldmia sp!, {r3, pc}
_022BDA38:
	mov r0, #3
	ldmia sp!, {r3, pc}
_022BDA40:
	mov r0, #4
	ldmia sp!, {r3, pc}
_022BDA48:
	mov r0, #5
	ldmia sp!, {r3, pc}
_022BDA50:
	mov r0, #6
	ldmia sp!, {r3, pc}
_022BDA58:
	mov r0, #7
	ldmia sp!, {r3, pc}
_022BDA60:
	mov r0, #8
	ldmia sp!, {r3, pc}
	arm_func_end ov00_022BD9E8

	arm_func_start ov00_022BDA68
ov00_022BDA68: ; 0x022BDA68
	ldr ip, _022BDA70 ; =Dwci_RankingSessionGetResponse
	bx ip
	.align 2, 0
_022BDA70: .word Dwci_RankingSessionGetResponse
	arm_func_end ov00_022BDA68

	arm_func_start ov00_022BDA74
ov00_022BDA74: ; 0x022BDA74
	stmdb sp!, {r3, lr}
	ldr r0, _022BDA90 ; =ov00_023187A0
	ldrb r0, [r0, #1]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl Dwci_RankingSessionCancel
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BDA90: .word ov00_023187A0
	arm_func_end ov00_022BDA74

	arm_func_start ov00_022BDA94
ov00_022BDA94: ; 0x022BDA94
	stmdb sp!, {r3, lr}
	ldr r0, _022BDABC ; =ov00_022BE06C
	ldr r1, _022BDAC0 ; =ov00_023187D0
	ldr r2, _022BDAC4 ; =ov00_023187D8
	bl DWC_NdInitAsync
	ldr r0, _022BDAC8 ; =ov00_0231D420
	mov r1, #0
	str r1, [r0, #4]
	str r1, [r0, #8]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BDABC: .word ov00_022BE06C
_022BDAC0: .word ov00_023187D0
_022BDAC4: .word ov00_023187D8
_022BDAC8: .word ov00_0231D420
	arm_func_end ov00_022BDA94

	arm_func_start ov00_022BDACC
ov00_022BDACC: ; 0x022BDACC
	ldr r0, _022BDAD8 ; =ov00_0231D420
	ldr r0, [r0, #8]
	bx lr
	.align 2, 0
_022BDAD8: .word ov00_0231D420
	arm_func_end ov00_022BDACC

	arm_func_start ov00_022BDADC
ov00_022BDADC: ; 0x022BDADC
	stmdb sp!, {r3, lr}
	movs r2, r0
	ldreq r2, _022BDB00 ; =ov00_023187C4
	ldmia r2, {r0, r1, r2}
	bl DWC_NdSetAttr
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BDB00: .word ov00_023187C4
	arm_func_end ov00_022BDADC

	arm_func_start ov00_022BDB04
ov00_022BDB04: ; 0x022BDB04
	stmdb sp!, {r3, lr}
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWC_NdGetFileListNumAsync
	cmp r0, #0
	ldrne r0, _022BDB34 ; =ov00_0231D420
	movne r1, #0
	strne r1, [r0, #8]
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BDB34: .word ov00_0231D420
	arm_func_end ov00_022BDB04

	arm_func_start ov00_022BDB38
ov00_022BDB38: ; 0x022BDB38
	stmdb sp!, {r3, lr}
	cmp r2, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWC_NdGetFileListAsync
	cmp r0, #0
	ldrne r0, _022BDB68 ; =ov00_0231D420
	movne r1, #0
	strne r1, [r0, #8]
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BDB68: .word ov00_0231D420
	arm_func_end ov00_022BDB38

	arm_func_start ov00_022BDB6C
ov00_022BDB6C: ; 0x022BDB6C
	stmdb sp!, {r3, lr}
	cmp r0, #0
	cmpne r1, #0
	cmpne r2, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWC_NdGetFileAsync
	cmp r0, #0
	ldrne r0, _022BDBA4 ; =ov00_0231D420
	movne r1, #0
	strne r1, [r0, #8]
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BDBA4: .word ov00_0231D420
	arm_func_end ov00_022BDB6C

	arm_func_start ov00_022BDBA8
ov00_022BDBA8: ; 0x022BDBA8
	stmdb sp!, {r3, lr}
	ldr r0, _022BDBE0 ; =ov00_0231D420
	ldr r0, [r0, #8]
	cmp r0, #1
	beq _022BDBD8
	bl DWC_NdCancelAsync
	cmp r0, #0
	ldrne r1, _022BDBE0 ; =ov00_0231D420
	movne r0, #1
	strne r0, [r1, #8]
	moveq r0, #0
	ldmia sp!, {r3, pc}
_022BDBD8:
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BDBE0: .word ov00_0231D420
	arm_func_end ov00_022BDBA8

	arm_func_start ov00_022BDBE4
ov00_022BDBE4: ; 0x022BDBE4
	stmdb sp!, {r3, lr}
	ldr r0, _022BDC54 ; =ov00_0231D420
	ldr r1, [r0, #8]
	cmp r1, #1
	movne r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _022BDC1C
	cmp r0, #1
	beq _022BDC4C
	cmp r0, #2
	beq _022BDC44
	b _022BDC4C
_022BDC1C:
	ldr r0, _022BDC58 ; =ov00_022BE080
	bl DWC_NdCleanupAsync
	cmp r0, #0
	beq _022BDC4C
	ldr r0, _022BDC54 ; =ov00_0231D420
	ldr r1, [r0, #4]
	cmp r1, #0
	moveq r1, #1
	streq r1, [r0, #4]
	b _022BDC4C
_022BDC44:
	mov r0, #1
	ldmia sp!, {r3, pc}
_022BDC4C:
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BDC54: .word ov00_0231D420
_022BDC58: .word ov00_022BE080
	arm_func_end ov00_022BDBE4

	arm_func_start ov00_022BDC5C
ov00_022BDC5C: ; 0x022BDC5C
	ldr ip, _022BDC68 ; =DWC_SetAuthServer
	mov r0, #2
	bx ip
	.align 2, 0
_022BDC68: .word DWC_SetAuthServer
	arm_func_end ov00_022BDC5C

	arm_func_start ov00_022BDC6C
ov00_022BDC6C: ; 0x022BDC6C
	stmdb sp!, {r3, lr}
	bl DWC_GetLinkLevel
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _022BDCB0
_022BDC80: ; jump table
	b _022BDC90 ; case 0
	b _022BDC98 ; case 1
	b _022BDCA0 ; case 2
	b _022BDCA8 ; case 3
_022BDC90:
	mov r0, #0
	ldmia sp!, {r3, pc}
_022BDC98:
	mov r0, #1
	ldmia sp!, {r3, pc}
_022BDCA0:
	mov r0, #2
	ldmia sp!, {r3, pc}
_022BDCA8:
	mov r0, #3
	ldmia sp!, {r3, pc}
_022BDCB0:
	mvn r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end ov00_022BDC6C

	arm_func_start ov00_022BDCB8
ov00_022BDCB8: ; 0x022BDCB8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r1
	add r1, sp, #0
	bl DWC_GetLastErrorEx
	ldr r1, [sp]
	cmp r1, #7
	addls pc, pc, r1, lsl #2
	b _022BDD34
_022BDCDC: ; jump table
	b _022BDD34 ; case 0
	b _022BDCFC ; case 1
	b _022BDD04 ; case 2
	b _022BDD0C ; case 3
	b _022BDD14 ; case 4
	b _022BDD1C ; case 5
	b _022BDD24 ; case 6
	b _022BDD2C ; case 7
_022BDCFC:
	mov r1, #1
	b _022BDD38
_022BDD04:
	mov r1, #2
	b _022BDD38
_022BDD0C:
	mov r1, #3
	b _022BDD38
_022BDD14:
	mov r1, #4
	b _022BDD38
_022BDD1C:
	mov r1, #5
	b _022BDD38
_022BDD24:
	mov r1, #6
	b _022BDD38
_022BDD2C:
	mov r1, #7
	b _022BDD38
_022BDD34:
	mov r1, #0
_022BDD38:
	str r1, [r4]
	cmp r0, #0x11
	addls pc, pc, r0, lsl #2
	b _022BDE18
_022BDD48: ; jump table
	b _022BDE18 ; case 0
	b _022BDD90 ; case 1
	b _022BDD98 ; case 2
	b _022BDDA0 ; case 3
	b _022BDDA8 ; case 4
	b _022BDDB0 ; case 5
	b _022BDDB8 ; case 6
	b _022BDDC0 ; case 7
	b _022BDDC8 ; case 8
	b _022BDDD0 ; case 9
	b _022BDDD8 ; case 10
	b _022BDDE0 ; case 11
	b _022BDDE8 ; case 12
	b _022BDDF0 ; case 13
	b _022BDDF8 ; case 14
	b _022BDE00 ; case 15
	b _022BDE08 ; case 16
	b _022BDE10 ; case 17
_022BDD90:
	mov r0, #1
	b _022BDE1C
_022BDD98:
	mov r0, #2
	b _022BDE1C
_022BDDA0:
	mov r0, #3
	b _022BDE1C
_022BDDA8:
	mov r0, #4
	b _022BDE1C
_022BDDB0:
	mov r0, #5
	b _022BDE1C
_022BDDB8:
	mov r0, #6
	b _022BDE1C
_022BDDC0:
	mov r0, #7
	b _022BDE1C
_022BDDC8:
	mov r0, #8
	b _022BDE1C
_022BDDD0:
	mov r0, #9
	b _022BDE1C
_022BDDD8:
	mov r0, #0xa
	b _022BDE1C
_022BDDE0:
	mov r0, #0xb
	b _022BDE1C
_022BDDE8:
	mov r0, #0xc
	b _022BDE1C
_022BDDF0:
	mov r0, #0xd
	b _022BDE1C
_022BDDF8:
	mov r0, #0xe
	b _022BDE1C
_022BDE00:
	mov r0, #0xf
	b _022BDE1C
_022BDE08:
	mov r0, #0x10
	b _022BDE1C
_022BDE10:
	mov r0, #0x11
	b _022BDE1C
_022BDE18:
	mov r0, #0
_022BDE1C:
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end ov00_022BDCB8

	arm_func_start ov00_022BDE24
ov00_022BDE24: ; 0x022BDE24
	ldr ip, _022BDE2C ; =DWC_ClearError
	bx ip
	.align 2, 0
_022BDE2C: .word DWC_ClearError
	arm_func_end ov00_022BDE24

	arm_func_start ov00_022BDE30
ov00_022BDE30: ; 0x022BDE30
	stmdb sp!, {r4, r5, r6, lr}
	ldr r0, _022BDF18 ; =ov00_023187A0
	add r2, r1, #0x1f
	ldr r5, [r0, #0x20]
	mov r6, r2, lsr #5
	mov r4, #0
	cmp r1, #0
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, pc}
	bl OS_DisableInterrupts
	ldr r1, _022BDF18 ; =ov00_023187A0
	ldr r1, [r1, #0x18]
	b _022BDEE4
_022BDE64:
	ldr r2, [r5]
	cmp r2, #0
	bne _022BDED8
	ldr r2, [r5, #4]
	cmp r6, r2
	bhs _022BDEC8
	add r2, r5, r6, lsl #5
	mov r1, #0
	str r1, [r2, #0x20]
	ldr r1, [r5, #4]
	add r3, r2, #0x20
	sub r1, r1, r6
	sub r1, r1, #1
	stmib r3, {r1, r6}
	ldr r2, [r3, #4]
	ldr r1, _022BDF18 ; =ov00_023187A0
	add r3, r3, r2, lsl #5
	ldr r1, [r1, #0x18]
	add r3, r3, #0x20
	cmp r3, r1
	strlo r2, [r3, #8]
	mov r1, #1
	stmia r5, {r1, r6}
	add r4, r5, #0x20
	b _022BDEEC
_022BDEC8:
	moveq r1, #1
	streq r1, [r5]
	addeq r4, r5, #0x20
	beq _022BDEEC
_022BDED8:
	ldr r2, [r5, #4]
	add r2, r5, r2, lsl #5
	add r5, r2, #0x20
_022BDEE4:
	cmp r5, r1
	blo _022BDE64
_022BDEEC:
	bl OS_RestoreInterrupts
	ldr r0, _022BDF18 ; =ov00_023187A0
	add r1, r6, #1
	ldr r2, [r0, #0x14]
	add r2, r2, r1
	str r2, [r0, #0x14]
	ldr r1, [r0, #4]
	cmp r2, r1
	strgt r2, [r0, #4]
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022BDF18: .word ov00_023187A0
	arm_func_end ov00_022BDE30

	arm_func_start ov00_022BDF1C
ov00_022BDF1C: ; 0x022BDF1C
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, #0
	movs r6, r1
	mov r5, r4
	ldmeqia sp!, {r4, r5, r6, pc}
	bl OS_DisableInterrupts
	sub r1, r6, #0x20
	ldr r2, _022BE004 ; =ov00_023187A0
	ldr r3, [r1, #4]
	ldr ip, [r2, #0x14]
	add r3, r3, #1
	sub r3, ip, r3
	str r3, [r2, #0x14]
	mov r2, r4
	str r2, [r6, #-0x20]
	ldr r2, [r1, #8]
	ldr r3, [r1, #4]
	cmp r2, #0
	subge r2, r1, r2, lsl #5
	subge r5, r2, #0x20
	ldr r2, _022BE004 ; =ov00_023187A0
	add r3, r1, r3, lsl #5
	ldr r2, [r2, #0x18]
	add r3, r3, #0x20
	cmp r3, r2
	movlo r4, r3
	cmp r5, #0
	beq _022BDFBC
	ldr r2, [r5]
	cmp r2, #0
	bne _022BDFBC
	ldr r1, [r1, #4]
	ldr r2, [r5, #4]
	add r1, r1, #1
	add r1, r2, r1
	str r1, [r5, #4]
	cmp r4, #0
	ldrne r1, [r5, #4]
	strne r1, [r4, #8]
	mov r1, r5
_022BDFBC:
	cmp r4, #0
	beq _022BDFFC
	ldr r2, [r4]
	cmp r2, #0
	bne _022BDFFC
	ldr r2, [r4, #4]
	ldr r3, [r1, #4]
	add r2, r2, #1
	add r4, r3, r2
	ldr r2, _022BE004 ; =ov00_023187A0
	add r3, r1, r4, lsl #5
	str r4, [r1, #4]
	ldr r1, [r2, #0x18]
	add r2, r3, #0x20
	cmp r2, r1
	strlo r4, [r2, #8]
_022BDFFC:
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022BE004: .word ov00_023187A0
	arm_func_end ov00_022BDF1C

	arm_func_start ov00_022BE008
ov00_022BE008: ; 0x022BE008
	cmp r0, #0
	ldreq r0, _022BE01C ; =ov00_0231D420
	moveq r1, #1
	streqb r1, [r0, #1]
	bx lr
	.align 2, 0
_022BE01C: .word ov00_0231D420
	arm_func_end ov00_022BE008

	arm_func_start ov00_022BE020
ov00_022BE020: ; 0x022BE020
	cmp r0, #0
	bxne lr
	ldr r0, _022BE040 ; =ov00_0231D420
	mov r2, #1
	strb r2, [r0, #2]
	cmp r1, #0
	strneb r2, [r0]
	bx lr
	.align 2, 0
_022BE040: .word ov00_0231D420
	arm_func_end ov00_022BE020

	arm_func_start ov00_022BE044
ov00_022BE044: ; 0x022BE044
	ldr r0, _022BE054 ; =ov00_0231D420
	mov r1, #1
	strb r1, [r0]
	bx lr
	.align 2, 0
_022BE054: .word ov00_0231D420
	arm_func_end ov00_022BE044

	arm_func_start ov00_022BE058
ov00_022BE058: ; 0x022BE058
	ldr r0, _022BE068 ; =ov00_0231D420
	mov r1, #1
	strb r1, [r0]
	bx lr
	.align 2, 0
_022BE068: .word ov00_0231D420
	arm_func_end ov00_022BE058

	arm_func_start ov00_022BE06C
ov00_022BE06C: ; 0x022BE06C
	ldr r0, _022BE07C ; =ov00_0231D420
	mov r1, #1
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022BE07C: .word ov00_0231D420
	arm_func_end ov00_022BE06C

	arm_func_start ov00_022BE080
ov00_022BE080: ; 0x022BE080
	ldr r0, _022BE090 ; =ov00_0231D420
	mov r1, #2
	str r1, [r0, #4]
	bx lr
	.align 2, 0
_022BE090: .word ov00_0231D420
	arm_func_end ov00_022BE080

	arm_func_start ov00_022BE094
ov00_022BE094: ; 0x022BE094
	stmdb sp!, {r3, lr}
	ldr r0, _022BE0B0 ; =ov00_02317FA0
	bl InitMenu
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl ov01_0232F3F4
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BE0B0: .word ov00_02317FA0
	arm_func_end ov00_022BE094

	arm_func_start ov00_022BE0B4
ov00_022BE0B4: ; 0x022BE0B4
	ldr ip, _022BE0C0 ; =InitMenu
	ldr r0, _022BE0C4 ; =ov00_02317FB0
	bx ip
	.align 2, 0
_022BE0C0: .word InitMenu
_022BE0C4: .word ov00_02317FB0
	arm_func_end ov00_022BE0B4

	arm_func_start ov00_022BE0C8
ov00_022BE0C8: ; 0x022BE0C8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x130
	mov sl, r0
	cmp sl, #3
	bne _022BE108
	bl sub_0204A1CC
	bl ov00_022BCA80
	mov r0, #1
	bl ov00_022BCC30
	bl ov00_022BD3F4
	bl ov00_022BD4EC
	bl ov00_022BD780
	mov r0, #1
	bl ov00_022BCBAC
	mov r0, #2
	b _022BE3B0
_022BE108:
	cmp sl, #4
	bne _022BE134
	bl sub_0204A1CC
	bl ov00_022BCA80
	mov r4, r0
	mov r0, #1
	bl ov00_022BCBAC
	cmp r4, #3
	beq _022BE184
	mov r0, #0x16
	b _022BE3B0
_022BE134:
	bl sub_0204A1CC
	bl ov00_022BCA80
	mov r0, #0
	bl ov00_022BCC30
	cmp r0, #0
	bne _022BE17C
	bl ov00_022BD3F4
	bl sub_0205B80C
	mov r0, #0
	bl sub_0205B77C
	mov r1, #0
	str r1, [r0, #0xc]
	str r1, [r0, #0x10]
	mov r0, r1
	bl sub_020590DC
	bl ov00_022BD4EC
	cmp sl, #0
	moveq sl, #5
_022BE17C:
	mov r0, #1
	bl ov00_022BCBAC
_022BE184:
	ldr r0, _022BE3B8 ; =ov00_0231E2A0
	mov r1, #1
	str r1, [r0, #4]
	mov r1, #0
	str r1, [r0]
	bl sub_02028E2C
	bl InitAudioCooldowns
	mov r0, #2
	bl PlayBgmByIdVeneer
	bl sub_020519D0
	bl sub_0201DC90
	bl ov00_022BE4D8
	bl ov01_0232E768
	ldr r1, _022BE3BC ; =ov00_023187EC
	mov r2, #1
	ldr r0, _022BE3C0 ; =ov00_022BE3CC
	strb r2, [r1]
	bl sub_0200383C
	mov r6, #0
	ldr r7, _022BE3C4 ; =ov00_022BE4C8
	ldr r4, _022BE3B8 ; =ov00_0231E2A0
	mov fp, r6
	mov r5, r6
	mov r8, #3
	mov sb, #2
_022BE1E8:
	bl sub_020038E8
	ldr r0, [r4, #4]
	cmp r0, #0
	beq _022BE2AC
	cmp r0, #1
	streq sb, [r4, #4]
	beq _022BE304
	cmp r0, #2
	bne _022BE234
	bl SelectRandomBackground
	cmp sl, #1
	bne _022BE224
	mov r0, #0
	bl ov00_022BE57C
	b _022BE22C
_022BE224:
	mov r0, #0x1e
	bl ov00_022BE57C
_022BE22C:
	str r8, [r4, #4]
	b _022BE304
_022BE234:
	bl ov00_022BE680
	cmp r0, #0
	bne _022BE304
	bl ov00_022BE6AC
	cmp r0, #0
	bne _022BE304
	ldr r0, [r4, #4]
	cmp r0, #3
	bne _022BE320
	cmp sl, #4
	bne _022BE268
	bl ov01_0233AE64
	b _022BE2A4
_022BE268:
	cmp sl, #2
	bne _022BE278
	bl ov01_02337914
	b _022BE2A4
_022BE278:
	cmp sl, #5
	bne _022BE29C
#ifdef JAPAN
	ldr r0, _022BFB70 ; =0x000004D9
#else
	mov r0, #0x248
#endif
	mov r1, #0x100
	add r2, sp, #0x98
	str r7, [sp, #0x11c]
	str r6, [sp, #0x120]
	bl sub_02046804
	b _022BE2A4
_022BE29C:
	mov r0, #0
	bl ov01_023310B8
_022BE2A4:
	str r5, [r4, #4]
	b _022BE304
_022BE2AC:
	ldr r0, [r4]
	cmp r0, #0
	beq _022BE304
	cmp r0, #0x14
	beq _022BE320
	cmp r0, #8
	bne _022BE2E4
	str r7, [sp, #0x84]
	str fp, [sp, #0x88]
	mov r0, #0x100
	add r1, sp, #0
	str fp, [r4]
	bl sub_02049A40
	b _022BE304
_022BE2E4:
	mov r0, #0x1e
	bl FadeOutAllAudio
	mov r0, #0x1e
	bl ov00_022BE5C8
	mov r0, #0x1e
	bl ov00_022BE630
	mov r0, #4
	str r0, [r4, #4]
_022BE304:
	bl sub_02006E14
	bl ov01_0232EA30
	bl sub_020039E4
	bl ov01_0232EC30
	bl HandleMenus
	bl sub_02028848
	b _022BE1E8
_022BE320:
	mov r0, #0
	bl sub_0200383C
	bl ov01_0232E7E8
	bl sub_02034710
	bl ov01_0232E7C0
	bl ov00_022BE51C
	bl sub_0201DCD0
	bl sub_02051B44
	ldr r0, _022BE3B8 ; =ov00_0231E2A0
	ldr r0, [r0]
	cmp r0, #0x15
	bne _022BE398
	mov r0, #4
	bl UnloadOverlay
	mov r0, #5
	bl LoadOverlay
	bl SuspendSoundDriverVeneer
	bl sub_020024B0
	bl InitWfcSettingsOverlay
	ldr r2, _022BE3C8 ; =0x04000208
	mov r0, #1
	ldrh r1, [r2]
	strh r0, [r2]
	bl sub_020024C0
	bl ResumeSoundDriverVeneer
	mov r0, #3
	bl sub_02002448
	mov r0, #3
	bl sub_02002448
	b _022BE3A8
_022BE398:
	cmp r0, #3
	bne _022BE3A8
	mov r0, #5
	bl sub_02002448
_022BE3A8:
	ldr r0, _022BE3B8 ; =ov00_0231E2A0
	ldr r0, [r0]
_022BE3B0:
	add sp, sp, #0x130
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022BE3B8: .word ov00_0231E2A0
_022BE3BC: .word ov00_023187EC
_022BE3C0: .word ov00_022BE3CC
_022BE3C4: .word ov00_022BE4C8
#ifdef JAPAN
_022BFB70: .word 0x000004D9
#endif
_022BE3C8: .word 0x04000208
	arm_func_end ov00_022BE0C8

	arm_func_start ov00_022BE3CC
ov00_022BE3CC: ; 0x022BE3CC
	stmdb sp!, {r4, lr}
	bl sub_0201BF64
	bl sub_02028E40
	bl Sys_IsMailboxPending
	cmp r0, #0
	beq _022BE3EC
	bl ov00_022BE6D0
	bl Task_AbortSync
_022BE3EC:
	bl ov01_0232BE98
	bl ov01_0233103C
	bl ov01_0232ED5C
	bl ov00_022BE774
	bl ov01_0232C244
	bl ov01_0232C4D8
	bl sub_0201DD48
	bl sub_0201F464
	ldr r0, _022BE4A4 ; =ov00_023187EC
	ldrb r0, [r0]
	cmp r0, #0
	bne _022BE420
	bl sub_0201DDFC
_022BE420:
	bl sub_02008F84
	bl sub_0201BE28
	bl UpdateAudioCooldowns
	bl Sys_WaitForVBlank
	ldr r1, _022BE4A4 ; =ov00_023187EC
	mov r4, r0
	ldrb r0, [r1]
	cmp r0, #0
	beq _022BE464
	mov r0, #0
	bl GraphicsEngine_SetState
	mov r0, #0
	mov r1, #2
	bl sub_02008F64
	mov r0, #1
	mov r1, #2
	bl sub_02008F64
_022BE464:
	bl ov01_0232ED84
	mov r0, r4
	bl sub_02028A64
	bl GroupOamAttributesBothScreens
	bl sub_0201BE84
	bl G3X_Reset
	bl sub_0201DE10
	bl sub_02028E88
	bl sub_02051C24
	bl sub_0201BF4C
	bl GraphicsEngine_ApplyState
	ldr r1, _022BE4A4 ; =ov00_023187EC
	mov r2, #0
	mov r0, r4
	strb r2, [r1]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022BE4A4: .word ov00_023187EC
	arm_func_end ov00_022BE3CC

	arm_func_start ov00_022BE4A8
ov00_022BE4A8: ; 0x022BE4A8
	ldr r1, _022BE4C4 ; =ov00_0231E2A0
	ldr r2, [r1]
	cmp r2, #0
	streq r0, [r1]
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_022BE4C4: .word ov00_0231E2A0
	arm_func_end ov00_022BE4A8

	arm_func_start ov00_022BE4C8
ov00_022BE4C8: ; 0x022BE4C8
	ldr ip, _022BE4D4 ; =ov01_023310B8
	mov r0, #0
	bx ip
	.align 2, 0
_022BE4D4: .word ov01_023310B8
	arm_func_end ov00_022BE4C8

	arm_func_start ov00_022BE4D8
ov00_022BE4D8: ; 0x022BE4D8
	stmdb sp!, {r3, lr}
	ldr r0, _022BE514 ; =ov00_0231E2FC
	mov r1, #1
	bl sub_0200B894
	ldr r0, _022BE518 ; =ov00_0231E2B8
	mov r1, #1
	bl sub_0200B894
	bl ov00_022BE53C
	ldr r0, _022BE518 ; =ov00_0231E2B8
	mov r1, #1
	bl sub_0200B8D4
	ldr r0, _022BE518 ; =ov00_0231E2B8
	ldrsh r0, [r0, #0x14]
	bl ov00_022BE868
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BE514: .word ov00_0231E2FC
_022BE518: .word ov00_0231E2B8
	arm_func_end ov00_022BE4D8

	arm_func_start ov00_022BE51C
ov00_022BE51C: ; 0x022BE51C
	stmdb sp!, {r3, lr}
	ldr r0, _022BE534 ; =ov00_0231E2FC
	bl sub_0200B8B8
	ldr r0, _022BE538 ; =ov00_0231E2B8
	bl sub_0200B8B8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BE534: .word ov00_0231E2FC
_022BE538: .word ov00_0231E2B8
	arm_func_end ov00_022BE51C

	arm_func_start ov00_022BE53C
ov00_022BE53C: ; 0x022BE53C
	stmdb sp!, {r3, lr}
	ldr r2, _022BE574 ; =ov00_0231E2A8
	mov r1, #0
	strb r1, [r2]
	str r1, [r2, #0xc]
	ldr r0, _022BE578 ; =ov00_0231E2FC
	str r1, [r2, #8]
	mov r1, #1
	strb r1, [r2, #1]
	bl sub_0200B8D4
	ldr r0, _022BE578 ; =ov00_0231E2FC
	ldrsh r0, [r0, #0x14]
	bl ov00_022BE868
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BE574: .word ov00_0231E2A8
_022BE578: .word ov00_0231E2FC
	arm_func_end ov00_022BE53C

	arm_func_start ov00_022BE57C
ov00_022BE57C: ; 0x022BE57C
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #2
	bl sub_02002878
	cmp r0, #0
	ldreq r0, _022BE5C0 ; =ov00_0231E2A8
	moveq r1, #1
	streq r1, [r0, #8]
	streq r4, [r0, #4]
	beq _022BE5B8
	ldr r0, _022BE5C4 ; =ov00_0231E2FC
	mov r1, r4
	bl sub_0200BB60
	ldr r0, _022BE5C0 ; =ov00_0231E2A8
	mov r1, #1
_022BE5B8:
	strb r1, [r0, #1]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022BE5C0: .word ov00_0231E2A8
_022BE5C4: .word ov00_0231E2FC
	arm_func_end ov00_022BE57C

	arm_func_start ov00_022BE5C8
ov00_022BE5C8: ; 0x022BE5C8
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #2
	bl sub_02002878
	cmp r0, #0
	ldreq r0, _022BE610 ; =ov00_0231E2A8
	moveq r1, #2
	streq r1, [r0, #8]
	streq r4, [r0, #4]
	beq _022BE604
	ldr r0, _022BE614 ; =ov00_0231E2FC
	mov r2, r4
	mov r1, #1
	bl sub_0200BB74
	ldr r0, _022BE610 ; =ov00_0231E2A8
_022BE604:
	mov r1, #1
	strb r1, [r0, #1]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022BE610: .word ov00_0231E2A8
_022BE614: .word ov00_0231E2FC
	arm_func_end ov00_022BE5C8

	arm_func_start ov00_022BE618
ov00_022BE618: ; 0x022BE618
	ldr ip, _022BE628 ; =sub_0200BB60
	mov r1, r0
	ldr r0, _022BE62C ; =ov00_0231E2B8
	bx ip
	.align 2, 0
_022BE628: .word sub_0200BB60
_022BE62C: .word ov00_0231E2B8
	arm_func_end ov00_022BE618

	arm_func_start ov00_022BE630
ov00_022BE630: ; 0x022BE630
	ldr ip, _022BE644 ; =sub_0200BB74
	mov r2, r0
	ldr r0, _022BE648 ; =ov00_0231E2B8
	mov r1, #1
	bx ip
	.align 2, 0
_022BE644: .word sub_0200BB74
_022BE648: .word ov00_0231E2B8
	arm_func_end ov00_022BE630

	arm_func_start ov00_022BE64C
ov00_022BE64C: ; 0x022BE64C
	stmdb sp!, {r3, lr}
	mov r2, r0
	ldr r0, _022BE67C ; =ov00_0231E2B8
	ldrsh r1, [r0, #0x14]
	cmp r1, #0
	ble _022BE670
	mov r1, #2
	bl sub_0200BB74
	ldmia sp!, {r3, pc}
_022BE670:
	mov r1, #1
	bl sub_0200BB74
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BE67C: .word ov00_0231E2B8
	arm_func_end ov00_022BE64C

	arm_func_start ov00_022BE680
ov00_022BE680: ; 0x022BE680
	stmdb sp!, {r3, lr}
	ldr r0, _022BE6A4 ; =ov00_0231E2A8
	ldrb r0, [r0]
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r3, pc}
	ldr r0, _022BE6A8 ; =ov00_0231E2FC
	bl sub_0200BD14
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BE6A4: .word ov00_0231E2A8
_022BE6A8: .word ov00_0231E2FC
	arm_func_end ov00_022BE680

	arm_func_start ov00_022BE6AC
ov00_022BE6AC: ; 0x022BE6AC
	ldr ip, _022BE6B8 ; =sub_0200BD14
	ldr r0, _022BE6BC ; =ov00_0231E2B8
	bx ip
	.align 2, 0
_022BE6B8: .word sub_0200BD14
_022BE6BC: .word ov00_0231E2B8
	arm_func_end ov00_022BE6AC

	arm_func_start ov00_022BE6C0
ov00_022BE6C0: ; 0x022BE6C0
	ldr r0, _022BE6CC ; =ov00_0231E2B8
	ldrsh r0, [r0, #0x14]
	bx lr
	.align 2, 0
_022BE6CC: .word ov00_0231E2B8
	arm_func_end ov00_022BE6C0

	arm_func_start ov00_022BE6D0
ov00_022BE6D0: ; 0x022BE6D0
	stmdb sp!, {r3, lr}
	ldr r0, _022BE76C ; =ov00_0231E2A8
	ldr r1, [r0, #8]
	cmp r1, #0
	beq _022BE74C
	cmp r1, #1
	beq _022BE700
	cmp r1, #2
	beq _022BE710
	cmp r1, #3
	beq _022BE724
	b _022BE734
_022BE700:
	ldr r1, [r0, #4]
	ldr r0, _022BE770 ; =ov00_0231E2FC
	bl sub_0200BB60
	b _022BE734
_022BE710:
	ldr r2, [r0, #4]
	ldr r0, _022BE770 ; =ov00_0231E2FC
	mov r1, #1
	bl sub_0200BB74
	b _022BE734
_022BE724:
	ldr r2, [r0, #4]
	ldr r0, _022BE770 ; =ov00_0231E2FC
	mov r1, #2
	bl sub_0200BB74
_022BE734:
	ldr r0, _022BE76C ; =ov00_0231E2A8
	mov r1, #0
	str r1, [r0, #8]
	mov r1, #1
	strb r1, [r0, #1]
	ldmia sp!, {r3, pc}
_022BE74C:
	ldr r0, _022BE770 ; =ov00_0231E2FC
	ldr r0, [r0, #4]
	cmp r0, #0
	movne r1, #1
	ldr r0, _022BE76C ; =ov00_0231E2A8
	moveq r1, #0
	strb r1, [r0, #1]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BE76C: .word ov00_0231E2A8
_022BE770: .word ov00_0231E2FC
	arm_func_end ov00_022BE6D0

	arm_func_start ov00_022BE774
ov00_022BE774: ; 0x022BE774
	stmdb sp!, {r4, lr}
	ldr r0, _022BE85C ; =ov00_0231E2A8
	mov r4, #1
	ldrb r0, [r0]
	cmp r0, #0
	beq _022BE830
	ldr r0, _022BE860 ; =ov00_0231E2FC
	bl GetFadeStatus
	cmp r0, #0
	bne _022BE7B8
	ldr r1, _022BE85C ; =ov00_0231E2A8
	ldr r0, _022BE860 ; =ov00_0231E2FC
	ldr r2, [r1, #0xc]
	mov r1, r4
	bl sub_0200BB74
	mov r4, #0
	b _022BE7C8
_022BE7B8:
	ldr r0, _022BE860 ; =ov00_0231E2FC
	bl HandleFadesVeneer
	cmp r0, #0
	movne r4, #0
_022BE7C8:
	ldr r0, _022BE860 ; =ov00_0231E2FC
	ldrsh r0, [r0, #0x14]
	bl ov00_022BE868
	ldr r0, _022BE864 ; =ov00_0231E2B8
	bl GetFadeStatus
	cmp r0, #0
	bne _022BE800
	ldr r1, _022BE85C ; =ov00_0231E2A8
	ldr r0, _022BE864 ; =ov00_0231E2B8
	ldr r2, [r1, #0xc]
	mov r1, #1
	bl sub_0200BB74
	mov r4, #0
	b _022BE810
_022BE800:
	ldr r0, _022BE864 ; =ov00_0231E2B8
	bl HandleFadesVeneer
	cmp r0, #0
	movne r4, #0
_022BE810:
	ldr r0, _022BE864 ; =ov00_0231E2B8
	ldrsh r0, [r0, #0x14]
	bl ov00_022BE89C
	cmp r4, #0
	ldrne r0, _022BE85C ; =ov00_0231E2A8
	movne r1, #0
	strneb r1, [r0]
	ldmia sp!, {r4, pc}
_022BE830:
	ldr r0, _022BE860 ; =ov00_0231E2FC
	bl HandleFadesVeneer
	ldr r0, _022BE860 ; =ov00_0231E2FC
	ldrsh r0, [r0, #0x14]
	bl ov00_022BE868
	ldr r0, _022BE864 ; =ov00_0231E2B8
	bl HandleFadesVeneer
	ldr r0, _022BE864 ; =ov00_0231E2B8
	ldrsh r0, [r0, #0x14]
	bl ov00_022BE89C
	ldmia sp!, {r4, pc}
	.align 2, 0
_022BE85C: .word ov00_0231E2A8
_022BE860: .word ov00_0231E2FC
_022BE864: .word ov00_0231E2B8
	arm_func_end ov00_022BE774

	arm_func_start ov00_022BE868
ov00_022BE868: ; 0x022BE868
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #1
	bl Debug_GetDebugFlag
	cmp r0, #0
	mov r0, #0
	beq _022BE890
	mov r1, r0
	bl sub_02008F3C
	ldmia sp!, {r4, pc}
_022BE890:
	mov r1, r4
	bl sub_02008F3C
	ldmia sp!, {r4, pc}
	arm_func_end ov00_022BE868

	arm_func_start ov00_022BE89C
ov00_022BE89C: ; 0x022BE89C
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #1
	bl Debug_GetDebugFlag
	cmp r0, #0
	mov r0, #1
	beq _022BE8C4
	mov r1, #0
	bl sub_02008F3C
	ldmia sp!, {r4, pc}
_022BE8C4:
	mov r1, r4
	bl sub_02008F3C
	ldmia sp!, {r4, pc}
	arm_func_end ov00_022BE89C

	arm_func_start ov00_022BE8D0
ov00_022BE8D0: ; 0x022BE8D0
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r0, _022BE910 ; =ov00_023187F0
	mov r1, #0
	ldr r3, [r0]
	mov r2, #1
	str r3, [r0]
	str r2, [sp]
	ldr r0, _022BE914 ; =ov00_023187F4
	str r1, [sp, #4]
	ldr r0, [r0, r3, lsl #2]
	mov r2, r1
	mov r3, r1
	bl sub_02052060
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BE910: .word ov00_023187F0
_022BE914: .word ov00_023187F4
	arm_func_end ov00_022BE8D0

	arm_func_start SelectRandomBackground
SelectRandomBackground: ; 0x022BE918
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	mov r0, #7
	bl RandInt
	mov r1, #0
	ldr r2, _022BE95C ; =ov00_023187F0
	mov r3, #1
	str r0, [r2]
	str r3, [sp]
	ldr r2, _022BE960 ; =ov00_023187F4
	str r1, [sp, #4]
	ldr r0, [r2, r0, lsl #2]
	mov r2, r1
	mov r3, r1
	bl sub_02052060
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022BE95C: .word ov00_023187F0
_022BE960: .word ov00_023187F4
	arm_func_end SelectRandomBackground
