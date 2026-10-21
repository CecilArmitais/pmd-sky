	.include "asm/macros.inc"
	.include "include/overlay_00_02306620.inc"

	.text

	arm_func_start GpiFreeInfoCache
GpiFreeInfoCache: ; 0x02306620
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x10]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r0]
	bl gsifree__cfg
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #4]
	bl gsifree__cfg
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #4]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #8]
	bl gsifree__cfg
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #0xc]
	bl gsifree__cfg
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #0x10]
	bl gsifree__cfg
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #0x10]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #0x14]
	bl gsifree__cfg
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #0xc8]
	bl gsifree__cfg
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #0xc8]
	ldr r0, [r4, #0x10]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0x10]
	ldmia sp!, {r4, pc}
	arm_func_end GpiFreeInfoCache

	arm_func_start GpiStatusInfoKeyFree
GpiStatusInfoKeyFree: ; 0x023066EC
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4]
	ldr r0, [r4, #4]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #4]
	ldmia sp!, {r4, pc}
	arm_func_end GpiStatusInfoKeyFree

	arm_func_start GpiStatusInfoKeysInit
GpiStatusInfoKeysInit: ; 0x02306718
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r2, _02306758 ; =GpiStatusInfoKeyFree
	ldr r4, [r5]
	mov r0, #8
	mov r1, #1
	bl ArrayNew
	str r0, [r4, #0x3b4]
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, _0230675C ; =ov00_0231B740
	mov r0, r5
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02306758: .word GpiStatusInfoKeyFree
_0230675C: .word ov00_0231B740
	arm_func_end GpiStatusInfoKeysInit

	arm_func_start GpiStatusInfoKeysDestroy
GpiStatusInfoKeysDestroy: ; 0x02306760
	stmdb sp!, {r4, lr}
	ldr r4, [r0]
	ldr r0, [r4, #0x3b4]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	bl ArrayFree
	mov r0, #0
	str r0, [r4, #0x3b4]
	ldmia sp!, {r4, pc}
	arm_func_end GpiStatusInfoKeysDestroy

	arm_func_start GpiStatusInfoKeyCompFunc
GpiStatusInfoKeyCompFunc: ; 0x02306784
	ldr ip, _02306794 ; =strcmp
	ldr r0, [r0]
	ldr r1, [r1]
	bx ip
	.align 2, 0
_02306794: .word strcmp
	arm_func_end GpiStatusInfoKeyCompFunc

	arm_func_start GpiStatusInfoAddKey
GpiStatusInfoAddKey: ; 0x02306798
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r1
	mov r4, r3
	cmp r2, #0
	bne _023067C4
	ldr r1, _02306814 ; =ov00_0231B750
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_023067C4:
	cmp r4, #0
	bne _023067E0
	ldr r1, _02306818 ; =ov00_0231B764
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_023067E0:
	mov r0, r2
	bl goastrdup
	str r0, [sp]
	mov r0, r4
	bl goastrdup
	str r0, [sp, #4]
	ldr r2, _0230681C ; =GpiStatusInfoKeyCompFunc
	add r1, sp, #0
	mov r0, r5
	bl ArrayInsertSorted
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02306814: .word ov00_0231B750
_02306818: .word ov00_0231B764
_0230681C: .word GpiStatusInfoKeyCompFunc
	arm_func_end GpiStatusInfoAddKey

	arm_func_start GpiStatusInfoSetKey
GpiStatusInfoSetKey: ; 0x02306820
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	mov r6, r1
	mov r5, r3
	cmp r2, #0
	bne _0230684C
	ldr r1, _023068BC ; =ov00_0231B750
	bl gpiSetErrorString
	add sp, sp, #0xc
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, pc}
_0230684C:
	mov r0, r2
	bl goastrdup
	str r0, [sp, #4]
	mov r4, #1
	ldr r2, _023068C0 ; =GpiStatusInfoKeyCompFunc
	add r1, sp, #4
	mov r0, r6
	mov r3, #0
	str r4, [sp]
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _023068A4
	mov r0, r6
	bl ArrayNth
	mov r4, r0
	ldr r0, [r4, #4]
	bl gsifree__cfg
	mov r0, r5
	bl goastrdup
	str r0, [r4, #4]
_023068A4:
	ldr r0, [sp, #4]
	bl gsifree__cfg
	mov r0, #0
	str r0, [sp, #4]
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_023068BC: .word ov00_0231B750
_023068C0: .word GpiStatusInfoKeyCompFunc
	arm_func_end GpiStatusInfoSetKey

	arm_func_start GpiStatusInfoCheckKey
GpiStatusInfoCheckKey: ; 0x023068C4
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0xc
	mov r5, r1
	mov r4, r3
	cmp r2, #0
	bne _023068F0
	ldr r1, _02306950 ; =ov00_0231B750
	bl gpiSetErrorString
	add sp, sp, #0xc
	mov r0, #2
	ldmia sp!, {r4, r5, pc}
_023068F0:
	mov r0, r2
	bl goastrdup
	str r0, [sp, #4]
	mov ip, #1
	ldr r2, _02306954 ; =GpiStatusInfoKeyCompFunc
	add r1, sp, #4
	mov r0, r5
	mov r3, #0
	str ip, [sp]
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _02306938
	mov r0, r5
	bl ArrayNth
	ldr r0, [r0, #4]
	str r0, [r4]
_02306938:
	ldr r0, [sp, #4]
	bl gsifree__cfg
	mov r0, #0
	str r0, [sp, #4]
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_02306950: .word ov00_0231B750
_02306954: .word GpiStatusInfoKeyCompFunc
	arm_func_end GpiStatusInfoCheckKey

	arm_func_start GpiSaveKeysToBuffer
GpiSaveKeysToBuffer: ; 0x02306958
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x48
	ldr fp, [r0]
	str r0, [sp]
	ldr r0, [fp, #0x3b4]
	str r1, [sp, #4]
	mov r8, #0
	bl ArrayLength
	mov r4, r0
	ldr r1, _02306C74 ; =ov00_0231B778
	add r0, sp, #8
	mov r2, r4
	bl OS_SPrintf
	cmp r4, #0
	mov sb, r8
	ble _02306AA4
	ldr r6, _02306C78 ; =0xAAAAAAAB
_0230699C:
	ldr r0, [fp, #0x3b4]
	mov r1, sb
	bl ArrayNth
	mov r7, r0
	ldr sl, [r7]
	mov r0, sl
	bl strlen
	umull r1, r2, r0, r6
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	subs r2, r0, r2
	mov r0, sl
	beq _02306A0C
	bl strlen
	mov r5, r0
	mov r0, sl
	bl strlen
	mov r2, r0, lsl #2
	umull r1, r0, r2, r6
	umull r1, r2, r5, r6
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	sub r2, r5, r2
	rsb r1, r2, #4
	add r5, r1, r0, lsr #1
	b _02306A1C
_02306A0C:
	bl strlen
	mov r1, r0, lsl #2
	umull r0, r5, r1, r6
	mov r5, r5, lsr #1
_02306A1C:
	ldr sl, [r7, #4]
	mov r0, sl
	bl strlen
	umull r1, r2, r0, r6
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	subs r2, r0, r2
	mov r0, sl
	beq _02306A7C
	bl strlen
	mov r7, r0
	mov r0, sl
	bl strlen
	mov r2, r0, lsl #2
	umull r1, r0, r2, r6
	umull r1, r2, r7, r6
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	sub r2, r7, r2
	rsb r1, r2, #4
	add r2, r1, r0, lsr #1
	b _02306A8C
_02306A7C:
	bl strlen
	mov r1, r0, lsl #2
	umull r0, r2, r1, r6
	mov r2, r2, lsr #1
_02306A8C:
	add r0, r5, #2
	add r0, r0, r2
	add sb, sb, #1
	cmp sb, r4
	add r8, r8, r0
	blt _0230699C
_02306AA4:
	add r0, sp, #8
	bl strlen
	add r0, r8, r0
	add r0, r0, #1
	bl gsimalloc__cfg
	ldr r1, [sp, #4]
	cmp r0, #0
	str r0, [r1]
	bne _02306AE0
	ldr r1, _02306C7C ; =ov00_0231B740
	ldr r0, [sp]
	bl gpiSetErrorString
	add sp, sp, #0x48
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02306AE0:
	add r1, sp, #8
	bl OS_SPrintf
	ldr r1, [sp, #4]
	cmp r4, #0
	ldr r1, [r1]
	mov sl, #0
	add r7, r1, r0
	ble _02306C68
	ldr r5, _02306C78 ; =0xAAAAAAAB
_02306B04:
	ldr r0, [fp, #0x3b4]
	mov r1, sl
	bl ArrayNth
	mov r8, r0
	ldr r1, _02306C80 ; =ov00_0231B784
	mov r0, r7
	bl strcat
	ldr r6, [r8]
	add r7, r7, #1
	mov r0, r6
	bl strlen
	mov r2, r0
	mov r0, r6
	mov r1, r7
	mov r3, #2
	bl B64Encode
	ldr sb, [r8]
	mov r0, sb
	bl strlen
	umull r1, r2, r0, r5
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	subs r2, r0, r2
	mov r0, sb
	beq _02306BA8
	bl strlen
	mov r6, r0
	mov r0, sb
	bl strlen
	mov r2, r0, lsl #2
	umull r1, r0, r2, r5
	umull r1, r2, r6, r5
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	sub r2, r6, r2
	rsb r1, r2, #4
	add r0, r1, r0, lsr #1
	add r7, r7, r0
	b _02306BB8
_02306BA8:
	bl strlen
	mov r1, r0, lsl #2
	umull r0, r2, r1, r5
	add r7, r7, r2, lsr #1
_02306BB8:
	ldr r1, _02306C80 ; =ov00_0231B784
	mov r0, r7
	bl strcat
	ldr r6, [r8, #4]
	add r7, r7, #1
	mov r0, r6
	bl strlen
	mov r2, r0
	mov r0, r6
	mov r1, r7
	mov r3, #2
	bl B64Encode
	ldr r8, [r8, #4]
	mov r0, r8
	bl strlen
	umull r1, r2, r0, r5
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	subs r2, r0, r2
	mov r0, r8
	beq _02306C4C
	bl strlen
	mov r6, r0
	mov r0, r8
	bl strlen
	mov r1, r0, lsl #2
	umull r0, r3, r1, r5
	umull r0, r1, r6, r5
	mov r1, r1, lsr #1
	mov r0, #3
	umull r1, r2, r0, r1
	sub r1, r6, r1
	rsb r0, r1, #4
	add r0, r0, r3, lsr #1
	add r7, r7, r0
	b _02306C5C
_02306C4C:
	bl strlen
	mov r1, r0, lsl #2
	umull r0, r2, r1, r5
	add r7, r7, r2, lsr #1
_02306C5C:
	add sl, sl, #1
	cmp sl, r4
	blt _02306B04
_02306C68:
	mov r0, #0
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02306C74: .word ov00_0231B778
_02306C78: .word 0xAAAAAAAB
_02306C7C: .word ov00_0231B740
_02306C80: .word ov00_0231B784
	arm_func_end GpiSaveKeysToBuffer

	arm_func_start GpiFailedOpCallback
GpiFailedOpCallback: ; 0x02306C84
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r6, r1
	ldr r2, [r6, #0xc]
	ldr r1, [r6, #0x10]
	mov r7, r0
	str r2, [sp, #8]
	str r1, [sp, #0xc]
	cmp r2, #0
	ldr r4, [r7]
	beq _02307028
	ldr r0, [r6]
	cmp r0, #6
	addls pc, pc, r0, lsl #2
	b _02307028
_02306CC0: ; jump table
	b _02306CDC ; case 0
	b _02306D68 ; case 1
	b _02306E60 ; case 2
	b _02306ECC ; case 3
	b _02306F54 ; case 4
	b _02306DE4 ; case 5
	b _02306FC0 ; case 6
_02306CDC:
	mov r0, #0x20
	bl gsimalloc__cfg
	movs r5, r0
	bne _02306D04
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306D04:
	mov r1, #0
	mov r2, #0x20
	bl memset
	ldr r1, [r6, #0x1c]
	ldr r0, _02307038 ; =0x00000201
	str r1, [r5]
	ldr r1, [r4, #0x5b8]
	cmp r1, r0
	bne _02306D38
	ldr r1, [r4, #0x1a0]
	mov r0, #0
	str r1, [r5, #4]
	str r0, [r4, #0x1a0]
_02306D38:
	add r1, sp, #8
	mov r0, r7
	mov r3, r5
	str r6, [sp]
	mov r2, #0
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306D68:
	mov r0, #8
	bl gsimalloc__cfg
	movs r3, r0
	bne _02306D90
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306D90:
	mov r2, #0
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	strb r2, [r3, #4]
	strb r2, [r3, #5]
	strb r2, [r3, #6]
	strb r2, [r3, #7]
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r3]
	str r6, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306DE4:
	mov r0, #8
	bl gsimalloc__cfg
	movs r3, r0
	bne _02306E0C
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306E0C:
	mov r2, #0
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	strb r2, [r3, #4]
	strb r2, [r3, #5]
	strb r2, [r3, #6]
	strb r2, [r3, #7]
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r3]
	str r6, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306E60:
	mov r0, #0x204
	bl gsimalloc__cfg
	movs r4, r0
	bne _02306E88
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306E88:
	mov r1, #0
	mov r2, #0x204
	bl memset
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r4]
	mov r0, r7
	mov r3, r4
	str r6, [sp]
	mov r2, #0
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306ECC:
	mov r0, #0x10
	bl gsimalloc__cfg
	movs r3, r0
	bne _02306EF4
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306EF4:
	mov r2, r3
	mov r1, #4
	mov r0, #0
_02306F00:
	strb r0, [r2]
	strb r0, [r2, #1]
	strb r0, [r2, #2]
	strb r0, [r2, #3]
	add r2, r2, #4
	subs r1, r1, #1
	bne _02306F00
	ldr r0, [r6, #0x1c]
	mov r2, #0
	str r0, [r3]
	str r2, [r3, #0xc]
	str r6, [sp]
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306F54:
	mov r0, #4
	bl gsimalloc__cfg
	movs r3, r0
	bne _02306F7C
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306F7C:
	mov r2, #0
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r3]
	str r6, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306FC0:
	mov r0, #4
	bl gsimalloc__cfg
	movs r3, r0
	bne _02306FE8
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306FE8:
	mov r2, #0
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r3]
	str r6, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
_02307028:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02307034: .word ov00_0231B788
_02307038: .word 0x00000201
	arm_func_end GpiFailedOpCallback

