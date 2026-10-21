	.include "asm/macros.inc"
	.include "include/overlay_00_02305B24.inc"

	.text

	arm_func_start GpiSetInfos
GpiSetInfos: ; 0x02305B24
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
	bl PasswordEncryptString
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
	arm_func_end GpiSetInfos

	arm_func_start GpiSendGetInfo
GpiSendGetInfo: ; 0x0230630C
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
	arm_func_end GpiSendGetInfo

	arm_func_start GpiGetInfo
GpiGetInfo: ; 0x023063A4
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
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp, #0x18]
	ldrne r0, [r0, #0x10]
	cmpne r0, #0
	beq _023064C4
	mov r0, #0x204
	bl gsimalloc__cfg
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
	bl GpiAddOperation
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
	bl GpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r1, [sp, #0x14]
	mov r0, r8
	ldr r5, [r1, #0x18]
	mov r1, r7
	mov r2, r5
	bl GpiSendGetInfo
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
	arm_func_end GpiGetInfo

	arm_func_start GpiSetInfoCache
GpiSetInfoCache: ; 0x02306548
	stmdb sp!, {r4, r5, r6, lr}
	ldr r0, [r0]
	mov r5, r1
	ldr r0, [r0, #0x100]
	mov r4, r2
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, r5
	bl GpiFreeInfoCache
	mov r0, #0xf0
	bl gsimalloc__cfg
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
	arm_func_end GpiSetInfoCache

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

	arm_func_start GpiAddOperation
GpiAddOperation: ; 0x0230703C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r0, #0x24
	mov r7, r1
	mov r6, r2
	mov r5, r3
	ldr r4, [r8]
	bl gsimalloc__cfg
	cmp r0, #0
	bne _02307078
	ldr r1, _023070F0 ; =ov00_0231B788
	mov r0, r8
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02307078:
	str r7, [r0]
	ldr r1, [sp, #0x18]
	str r6, [r0, #4]
	str r1, [r0, #8]
	mov r1, #0
	str r1, [r0, #0x14]
	cmp r7, #0
	moveq r1, #1
	streq r1, [r0, #0x18]
	beq _023070C0
	ldr r2, [r4, #0x234]
	add r1, r2, #1
	str r1, [r4, #0x234]
	str r2, [r0, #0x18]
	ldr r1, [r4, #0x234]
	cmp r1, #2
	movlt r1, #2
	strlt r1, [r4, #0x234]
_023070C0:
	mov r3, #0
	ldr r2, [sp, #0x1c]
	str r3, [r0, #0x1c]
	ldr r1, [sp, #0x20]
	str r2, [r0, #0xc]
	str r1, [r0, #0x10]
	ldr r1, [r4, #0x5c4]
	str r1, [r0, #0x20]
	str r0, [r4, #0x5c4]
	str r0, [r5]
	mov r0, r3
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_023070F0: .word ov00_0231B788
	arm_func_end GpiAddOperation

	arm_func_start GpiDestroyOperation
GpiDestroyOperation: ; 0x023070F4
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	ldr r1, [r4]
	ldr r2, [r0]
	cmp r1, #3
	bne _02307150
	ldr r0, [r2, #0x238]
	ldr r5, [r4, #4]
	sub r0, r0, #1
	str r0, [r2, #0x238]
	ldr r0, [r5, #4]
	mov r1, #2
	bl shutdown
	ldr r0, [r5, #4]
	bl closesocket
	ldr r0, [r5, #0x18]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5, #0x18]
	ldr r0, [r5, #8]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5, #8]
_02307150:
	ldr r0, [r4, #4]
	bl gsifree__cfg
	mov r1, #0
	mov r0, r4
	str r1, [r4, #4]
	bl gsifree__cfg
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GpiDestroyOperation

	arm_func_start gpiRemoveOperation
gpiRemoveOperation: ; 0x0230716C
	stmdb sp!, {r3, lr}
	ldr r3, [r0]
	mov ip, #0
	ldr r2, [r3, #0x5c4]
	cmp r2, #0
	ldmeqia sp!, {r3, pc}
_02307184:
	cmp r2, r1
	bne _023071A8
	cmp ip, #0
	ldreq r2, [r2, #0x20]
	streq r2, [r3, #0x5c4]
	ldrne r2, [r1, #0x20]
	strne r2, [ip, #0x20]
	bl GpiDestroyOperation
	ldmia sp!, {r3, pc}
_023071A8:
	mov ip, r2
	ldr r2, [r2, #0x20]
	cmp r2, #0
	bne _02307184
	ldmia sp!, {r3, pc}
	arm_func_end gpiRemoveOperation

	arm_func_start GpiFindOperationByID
GpiFindOperationByID: ; 0x023071BC
	ldr r0, [r0]
	ldr r3, [r0, #0x5c4]
	cmp r3, #0
	beq _023071F4
_023071CC:
	ldr r0, [r3, #0x18]
	cmp r0, r2
	bne _023071E8
	cmp r1, #0
	strne r3, [r1]
	mov r0, #1
	bx lr
_023071E8:
	ldr r3, [r3, #0x20]
	cmp r3, #0
	bne _023071CC
_023071F4:
	cmp r1, #0
	movne r0, #0
	strne r0, [r1]
	mov r0, #0
	bx lr
	arm_func_end GpiFindOperationByID

	arm_func_start GpiOperationsAreBlocking
GpiOperationsAreBlocking: ; 0x02307208
	ldr r0, [r0]
	ldr r1, [r0, #0x5c4]
	cmp r1, #0
	beq _0230723C
_02307218:
	ldr r0, [r1, #8]
	cmp r0, #0
	ldrne r0, [r1]
	cmpne r0, #3
	movne r0, #1
	bxne lr
	ldr r1, [r1, #0x20]
	cmp r1, #0
	bne _02307218
_0230723C:
	mov r0, #0
	bx lr
	arm_func_end GpiOperationsAreBlocking

	arm_func_start GpiProcessOperation
GpiProcessOperation: ; 0x02307244
	stmdb sp!, {r4, lr}
	mov r4, r1
	ldr r3, [r4]
	mov ip, #0
	cmp r3, #6
	addls pc, pc, r3, lsl #2
	b _023072C0
_02307260: ; jump table
	b _0230727C ; case 0
	b _02307288 ; case 1
	b _023072A0 ; case 2
	b _023072C0 ; case 3
	b _023072AC ; case 4
	b _02307294 ; case 5
	b _023072B8 ; case 6
_0230727C:
	bl GpiProcessConnect
	mov ip, r0
	b _023072C0
_02307288:
	bl gpiProcessNewProfile
	mov ip, r0
	b _023072C0
_02307294:
	bl GpiProcessDeleteProfle
	mov ip, r0
	b _023072C0
_023072A0:
	bl GpiProcessGetInfo
	mov ip, r0
	b _023072C0
_023072AC:
	bl GpiProcessRegisterUniqueNick
	mov ip, r0
	b _023072C0
_023072B8:
	bl GpiProcessRegisterCdKey
	mov ip, r0
_023072C0:
	cmp ip, #0
	strne ip, [r4, #0x1c]
	mov r0, ip
	ldmia sp!, {r4, pc}
	arm_func_end GpiProcessOperation

	arm_func_start GpiProcessPeerInitiatingConnection
GpiProcessPeerInitiatingConnection: ; 0x023072D0
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x14
	mov r7, r0
	ldr r4, [r7]
	movs r6, r1
	addeq sp, sp, #0x14
	mov r3, #0
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	ldr r2, [r6]
	cmp r2, #0x6a
	cmpne r2, #0x64
	addeq sp, sp, #0x14
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	sub r2, r2, #0x65
	cmp r2, #3
	addls pc, pc, r2, lsl #2
	b _02307568
_0230731C: ; jump table
	b _02307568 ; case 0
	b _0230732C ; case 1
	b _02307340 ; case 2
	b _0230749C ; case 3
_0230732C:
	bl GpiPeerStartConnect
	cmp r0, #0
	beq _02307568
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307340:
	ldrh r1, [r6, #0xc]
	ldr r0, [r6, #8]
	add r2, sp, #8
	bl GsUdpEngineGetPeerState
	ldr r0, [sp, #8]
	cmp r0, #1
	bne _02307568
	ldr r1, [r6, #0x10]
	add r2, sp, #0xc
	mov r0, r7
	mov r5, #1
	bl GpiGetProfile
	cmp r0, #0
	bne _02307390
	ldr r1, _023075B8 ; =ov00_0231B798
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307390:
	ldr r2, _023075BC ; =ov00_0231B7B4
	mov r0, r7
	add r1, r6, #0x2c
	bl gpiAppendStringToBuffer
	ldr r2, _023075C0 ; =ov00_0231B7BC
	mov r0, r7
	add r1, r6, #0x2c
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x1a0]
	mov r0, r7
	add r1, r6, #0x2c
	bl gpiAppendIntToBuffer
	ldr r2, _023075C4 ; =ov00_0231B7C4
	mov r0, r7
	add r1, r6, #0x2c
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r6, #0x2c
	add r2, r4, #0x110
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r6, #0x2c
	ldr r2, _023075C8 ; =ov00_0231B7CC
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r6, #0x2c
	ldr r2, [sp, #0xc]
	ldr r2, [r2, #0x1c]
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r6, #0x2c
	ldr r2, _023075CC ; =ov00_0231B7D4
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x5d4]
	cmp r2, #0
	beq _02307454
	ldr r3, [r6, #0x10]
	mov r0, #0
_02307428:
	ldr r1, [r2, #0x10]
	cmp r1, r3
	bne _02307448
	cmp r2, r6
	beq _02307448
	ldr r1, [r2]
	cmp r1, #0x67
	movle r5, r0
_02307448:
	ldr r2, [r2, #0x4c]
	cmp r2, #0
	bne _02307428
_02307454:
	cmp r5, #0
	beq _02307490
	ldr r0, [sp, #0xc]
	ldr r0, [r0, #0x1c]
	bl gsifree__cfg
	ldr r0, [sp, #0xc]
	mov r1, #0
	str r1, [r0, #0x1c]
	ldr r0, [sp, #0xc]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _02307490
	ldr r1, [sp, #0xc]
	mov r0, r7
	bl GpiRemoveProfile
_02307490:
	mov r0, #0x68
	str r0, [r6]
	b _02307568
_0230749C:
	ldr r0, [r6, #0x1c]
	cmp r0, #0
	beq _023074B4
	ldr r1, _023075CC ; =ov00_0231B7D4
	bl strstr
	mov r3, r0
_023074B4:
	cmp r3, #0
	beq _02307568
	mov r0, #0
	strb r0, [r3]
	ldr r4, [r6, #0x1c]
	ldr r1, _023075D0 ; =ov00_0231B7DC
	mov r0, r4
	mov r2, #7
	bl strncmp
	cmp r0, #0
	bne _02307528
	ldr r0, [r6, #0x18]
	add r0, r0, #1
	str r0, [r6, #0x18]
	cmp r0, #1
	ble _0230750C
	ldr r1, _023075D4 ; =ov00_0231B7E4
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, pc}
_0230750C:
	mov r0, r7
	mov r1, r6
	bl GpiPeerGetSig
	cmp r0, #0
	beq _02307558
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307528:
	ldr r1, _023075D8 ; =ov00_0231B808
	mov r0, r4
	mov r2, #6
	bl strncmp
	cmp r0, #0
	beq _02307558
	ldr r1, _023075DC ; =ov00_0231B810
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307558:
	mov r0, #0x69
	str r0, [r6]
	mov r0, #0
	str r0, [r6, #0x24]
_02307568:
	ldr r0, [r6, #0x34]
	cmp r0, #0
	ble _023075AC
	add r1, sp, #0x10
	mov r0, #1
	str r1, [sp]
	str r0, [sp, #4]
	ldrh r2, [r6, #0xc]
	ldr r1, [r6, #8]
	mov r0, r7
	add r3, r6, #0x2c
	bl GpiSendBufferToPeer
	ldr r1, [sp, #0x10]
	cmp r1, #0
	cmpeq r0, #0
	movne r0, #0x6a
	strne r0, [r6]
_023075AC:
	mov r0, #0
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_023075B8: .word ov00_0231B798
_023075BC: .word ov00_0231B7B4
_023075C0: .word ov00_0231B7BC
_023075C4: .word ov00_0231B7C4
_023075C8: .word ov00_0231B7CC
_023075CC: .word ov00_0231B7D4
_023075D0: .word ov00_0231B7DC
_023075D4: .word ov00_0231B7E4
_023075D8: .word ov00_0231B808
_023075DC: .word ov00_0231B810
	arm_func_end GpiProcessPeerInitiatingConnection

	arm_func_start GpiProcessPeerAcceptingConnection
GpiProcessPeerAcceptingConnection: ; 0x023075E0
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x184
	mov r4, r1
	ldr r1, [r4]
	mov r5, r0
	cmp r1, #0x68
	ldr r7, [r5]
	addne sp, sp, #0x184
	movne r0, #3
	ldmneia sp!, {r4, r5, r6, r7, pc}
	ldrh r1, [r4, #0xc]
	ldr r0, [r4, #8]
	add r2, sp, #0xc
	bl GsUdpEngineGetPeerState
	ldr r0, [sp, #0xc]
	cmp r0, #3
	bne _02307638
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307638:
	ldr r0, [r4, #0x1c]
	ldr r1, _02307804 ; =ov00_0231B7D4
	bl strstr
	cmp r0, #0
	beq _023077F8
	mov r1, #0
	strb r1, [r0]
	ldr r6, [r4, #0x1c]
	ldr r1, _02307808 ; =ov00_0231B7B4
	mov r0, r6
	mov r2, #6
	bl strncmp
	cmp r0, #0
	bne _023077DC
	ldr r1, _0230780C ; =ov00_0231B7BC
	add r2, sp, #0x71
	mov r0, r6
	mov r3, #0x10
	bl gpiValueForKey
	cmp r0, #0
	bne _023076A0
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_023076A0:
	add r0, sp, #0x71
	bl atoi
	mov r6, r0
	ldr r0, [r4, #0x1c]
	ldr r1, _02307810 ; =ov00_0231B7C4
	add r2, sp, #0x52
	mov r3, #0x1f
	bl gpiValueForKey
	cmp r0, #0
	bne _023076DC
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_023076DC:
	ldr r0, [r4, #0x1c]
	ldr r1, _02307814 ; =ov00_0231B7CC
	add r2, sp, #0x31
	mov r3, #0x21
	bl gpiValueForKey
	cmp r0, #0
	bne _0230770C
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_0230770C:
	str r6, [sp]
	add r2, r7, #0x77
	ldr r3, [r7, #0x1a0]
	ldr r1, _02307818 ; =ov00_0231B830
	add r0, sp, #0x81
	add r2, r2, #0x100
	bl OS_SPrintf
	add r0, sp, #0x81
	bl strlen
	mov r1, r0
	add r0, sp, #0x81
	add r2, sp, #0x10
	bl MD5Digest
	add r0, sp, #0x31
	add r1, sp, #0x10
	bl strcmp
	cmp r0, #0
	beq _023077AC
	ldr r2, _0230781C ; =ov00_0231B7DC
	mov r0, r5
	add r1, r4, #0x2c
	bl gpiAppendStringToBuffer
	ldr r2, _02307804 ; =ov00_0231B7D4
	mov r0, r5
	add r1, r4, #0x2c
	bl gpiAppendStringToBuffer
	add r1, sp, #8
	mov r0, #1
	str r1, [sp]
	str r0, [sp, #4]
	ldrh r2, [r4, #0xc]
	ldr r1, [r4, #8]
	mov r0, r5
	add r3, r4, #0x2c
	bl GpiSendBufferToPeer
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_023077AC:
	ldr r2, _02307820 ; =ov00_0231B808
	mov r0, r5
	add r1, r4, #0x2c
	bl gpiAppendStringToBuffer
	ldr r2, _02307804 ; =ov00_0231B7D4
	mov r0, r5
	add r1, r4, #0x2c
	bl gpiAppendStringToBuffer
	mov r0, #0x69
	str r0, [r4]
	str r6, [r4, #0x10]
	b _023077F0
_023077DC:
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_023077F0:
	mov r0, #0
	str r0, [r4, #0x24]
_023077F8:
	mov r0, #0
	add sp, sp, #0x184
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_02307804: .word ov00_0231B7D4
_02307808: .word ov00_0231B7B4
_0230780C: .word ov00_0231B7BC
_02307810: .word ov00_0231B7C4
_02307814: .word ov00_0231B7CC
_02307818: .word ov00_0231B830
_0230781C: .word ov00_0231B7DC
_02307820: .word ov00_0231B808
	arm_func_end GpiProcessPeerAcceptingConnection

	arm_func_start GpiPeerSendMessages
GpiPeerSendMessages: ; 0x02307824
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0xc
	movs r8, r1
	mov sb, r0
	addeq sp, sp, #0xc
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [r8, #0x34]
	cmp r0, #0
	addne sp, sp, #0xc
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [r8, #0x3c]
	bl ArrayLength
	cmp r0, #0
	beq _023078F0
	mov sl, #0
	mov r7, sl
	add r5, sp, #8
	mov r4, sl
_02307874:
	ldr r0, [r8, #0x3c]
	mov r1, r7
	bl ArrayNth
	mov r6, r0
	str r5, [sp]
	str r4, [sp, #4]
	ldrh r2, [r8, #0xc]
	ldr r1, [r8, #8]
	mov r0, sb
	mov r3, r6
	bl GpiSendBufferToPeer
	ldr r1, [sp, #8]
	cmp r1, #0
	cmpeq r0, #0
	beq _023078C4
	mov r0, #0x6a
	str r0, [r8]
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_023078C4:
	ldr r1, [r6, #0xc]
	ldr r0, [r6, #8]
	cmp r1, r0
	bne _023078F0
	ldr r0, [r8, #0x3c]
	mov r1, sl
	bl ArrayDeleteAt
	ldr r0, [r8, #0x3c]
	bl ArrayLength
	cmp r0, #0
	bne _02307874
_023078F0:
	mov r0, #0
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end GpiPeerSendMessages

	arm_func_start GpiProcessPeerConnected
GpiProcessPeerConnected: ; 0x023078FC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x2c
	mov r7, r0
	ldr r5, [r7]
	movs r6, r1
	addeq sp, sp, #0x2c
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r6, #0x34]
	cmp r1, #0
	beq _0230796C
	add r2, sp, #0x24
	mov r1, #1
	str r2, [sp]
	str r1, [sp, #4]
	ldrh r2, [r6, #0xc]
	ldr r1, [r6, #8]
	add r3, r6, #0x2c
	bl GpiSendBufferToPeer
	ldr r1, [sp, #0x24]
	cmp r1, #0
	cmpeq r0, #0
	beq _0230796C
	mov r0, #0x6a
	str r0, [r6]
	add sp, sp, #0x2c
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230796C:
	ldr r0, [r6, #0x34]
	cmp r0, #0
	bne _023079A4
	mov r0, r7
	mov r1, r6
	bl GpiPeerSendMessages
	cmp r0, #0
	addne sp, sp, #0x2c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r6]
	cmp r0, #0x6a
	addeq sp, sp, #0x2c
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023079A4:
	ldr r0, [r6, #0x24]
	cmp r0, #0
	ble _023079C4
	mov r0, #0
	bl time_gsi
	add r0, r0, #0x710
	add r0, r0, #0x2000
	str r0, [r6, #0x14]
_023079C4:
	mov sb, #0
	mov sl, #2
	add fp, sp, #0x1c
	add r4, sp, #0x10
_023079D4:
	mov r0, r7
	add r1, r6, #0x1c
	add r2, sp, #0x18
	add r3, sp, #0x14
	str r4, [sp]
	bl gpiReadMessageFromBuffer
	cmp r0, #0
	addne sp, sp, #0x2c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [sp, #0x18]
	cmp r2, #0
	beq _02307C38
	ldr r1, [sp, #0x14]
	cmp r1, #0x69
	bgt _02307A54
	cmp r1, #0x68
	blt _02307A28
	beq _02307BD4
	cmp r1, #0x69
	beq _02307BF0
	b _02307C2C
_02307A28:
	cmp r1, #5
	bgt _02307A48
	cmp r1, #1
	blt _02307C2C
	beq _02307A98
	cmp r1, #5
	beq _02307B1C
	b _02307C2C
_02307A48:
	cmp r1, #0x66
	beq _02307BB0
	b _02307C2C
_02307A54:
	cmp r1, #0xc9
	bgt _02307A6C
	bge _02307C0C
	cmp r1, #0xc8
	beq _02307C0C
	b _02307C2C
_02307A6C:
	sub r0, r1, #0xca
	cmp r0, #6
	addls pc, pc, r0, lsl #2
	b _02307C2C
_02307A7C: ; jump table
	b _02307C0C ; case 0
	b _02307C0C ; case 1
	b _02307C0C ; case 2
	b _02307C0C ; case 3
	b _02307C0C ; case 4
	b _02307C0C ; case 5
	b _02307C0C ; case 6
_02307A98:
	ldr r1, [r5, #0x1c0]
	ldr r0, [r5, #0x1c4]
	str r1, [sp, #0x1c]
	str r0, [sp, #0x20]
	cmp r1, #0
	beq _02307C2C
	mov r0, #0xc
	bl gsimalloc__cfg
	movs r8, r0
	bne _02307AD8
	ldr r1, _02307C70 ; =ov00_0231B838
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x2c
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307AD8:
	ldr r0, [r6, #0x10]
	str r0, [r8]
	ldr r0, [sp, #0x18]
	bl goastrdup
	str r0, [r8, #8]
	mov r0, #0
	bl time_gsi
	str r0, [r8, #4]
	mov r3, r8
	mov r0, r7
	stmia sp, {sb, sl}
	ldmia fp, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307B1C:
	ldr r1, [r5, #0x1c8]
	ldr r0, [r5, #0x1cc]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	beq _02307C2C
	mov r0, #0xc
	bl gsimalloc__cfg
	movs r8, r0
	bne _02307B5C
	ldr r1, _02307C70 ; =ov00_0231B838
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x2c
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307B5C:
	ldr r0, [r6, #0x10]
	str r0, [r8]
	ldr r0, [sp, #0x18]
	bl goastrdup
	str r0, [r8, #8]
	mov r0, #0
	bl time_gsi
	str r0, [r8, #4]
	mov r0, #0
	str r0, [sp]
	mov r0, #2
	str r0, [sp, #4]
	add r1, sp, #8
	mov r3, r8
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307BB0:
	mov r0, #0
	str r0, [sp]
	str r0, [sp, #4]
	ldr r1, [r6, #0x10]
	ldr r3, _02307C74 ; =ov00_0231B848
	mov r0, r7
	mov r2, #0x67
	bl GpiSendBuddyMessage
	b _02307C2C
_02307BD4:
	mov r0, r7
	mov r1, r6
	bl GpiBuddyHandleKeyRequest
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307BF0:
	mov r0, r7
	mov r1, r6
	bl GpiBuddyHandleKeyReply
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307C0C:
	str r2, [sp]
	mov r2, r1
	ldr r1, [sp, #0x10]
	mov r0, r7
	str r1, [sp, #4]
	mov r1, r6
	ldr r3, [r6, #0x1c]
	bl gpiHandleTransferMessage
_02307C2C:
	mov r0, r7
	add r1, r6, #0x1c
	bl gpiClipBufferToPosition
_02307C38:
	ldr r0, [sp, #0x18]
	cmp r0, #0
	bne _023079D4
	ldrh r1, [r6, #0xc]
	ldr r0, [r6, #8]
	add r2, sp, #0x28
	bl GsUdpEngineGetPeerState
	ldr r0, [sp, #0x28]
	cmp r0, #3
	moveq r0, #0x6a
	streq r0, [r6]
	mov r0, #0
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02307C70: .word ov00_0231B838
_02307C74: .word ov00_0231B848
	arm_func_end GpiProcessPeerConnected

	arm_func_start GpiCheckTimedOutPeerOperations
GpiCheckTimedOutPeerOperations: ; 0x02307C78
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x10
	movs r7, r1
	ldr r6, [r7, #0x44]
	mov r8, r0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	mov r5, #0x10
	mov r4, #0
	add sb, sp, #8
	b _02307D28
_02307CA4:
	ldr r0, [r6]
	cmp r0, #2
	beq _02307D24
	bl current_time
	ldr r1, [r6, #0x14]
	cmp r0, r1
	bls _02307D24
	ldr r0, [r6, #8]
	cmp r0, #0
	beq _02307D24
	ldr r0, [r6, #0x10]
	cmp r0, #0x68
	bne _02307D18
	mov r0, r5
	bl gsimalloc__cfg
	ldmib r6, {r1, r2}
	mov r3, r0
	str r4, [r3, #4]
	str r4, [r3, #0xc]
	str r4, [r3, #8]
	ldr r0, [r7, #0x10]
	str r2, [sp, #8]
	str r0, [r3]
	str r4, [sp]
	str r1, [sp, #0xc]
	mov r0, r8
	str r4, [sp, #4]
	ldmia sb, {r1, r2}
	bl gpiAddCallback
_02307D18:
	mov r0, r7
	mov r1, r6
	bl GpiPeerRemoveOp
_02307D24:
	ldr r6, [r6, #0xc]
_02307D28:
	cmp r6, #0
	ldrne r0, [r7, #0x48]
	cmpne r6, r0
	bne _02307CA4
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GpiCheckTimedOutPeerOperations

	arm_func_start GpiProcessPeer
GpiProcessPeer: ; 0x02307D40
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r1
	ldr r2, [r5]
	mov r6, r0
	cmp r2, #0x64
	mov r4, #0
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, pc}
	cmp r2, #0x69
	beq _02307D88
	ldr r2, [r5, #4]
	cmp r2, #0
	beq _02307D80
	bl GpiProcessPeerInitiatingConnection
	mov r4, r0
	b _02307D88
_02307D80:
	bl GpiProcessPeerAcceptingConnection
	mov r4, r0
_02307D88:
	cmp r4, #0
	ldreq r0, [r5]
	cmpeq r0, #0x69
	bne _02307DB4
	mov r0, r6
	mov r1, r5
	bl GpiProcessPeerConnected
	mov r4, r0
	mov r0, r6
	mov r1, r5
	bl GpiCheckTimedOutPeerOperations
_02307DB4:
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GpiProcessPeer

	arm_func_start GpiDestroyPeer
GpiDestroyPeer: ; 0x02307DBC
	stmdb sp!, {r4, lr}
	mov r4, r1
	ldr r0, [r4, #0x1c]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0x1c]
	ldr r0, [r4, #0x2c]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0x2c]
	ldr r0, [r4, #0x3c]
	cmp r0, #0
	beq _02307DFC
	bl ArrayFree
	mov r0, #0
	str r0, [r4, #0x3c]
_02307DFC:
	mov r0, r4
	bl gsifree__cfg
	ldmia sp!, {r4, pc}
	arm_func_end GpiDestroyPeer

	arm_func_start GpiRemovePeer
GpiRemovePeer: ; 0x02307E08
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r0
	movs r4, r1
	ldr r1, [r5]
	ldrne r2, [r1, #0x5d4]
	cmpne r2, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r2, r4
	ldreq r0, [r4, #0x4c]
	streq r0, [r1, #0x5d4]
	beq _02307E60
	ldr r0, [r2, #0x4c]
	cmp r0, r4
	beq _02307E58
_02307E40:
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r2, r0
	ldr r0, [r0, #0x4c]
	cmp r0, r4
	bne _02307E40
_02307E58:
	ldr r0, [r4, #0x4c]
	str r0, [r2, #0x4c]
_02307E60:
	ldr r0, [r4, #0x3c]
	bl ArrayLength
	cmp r0, #0
	beq _02307EC4
	mov r6, #0
	mov r7, r6
_02307E78:
	ldr r0, [r4, #0x3c]
	mov r1, r7
	bl ArrayNth
	ldr r2, [r0, #0x10]
	cmp r2, #0x64
	bge _02307EA8
	ldr ip, [r0]
	ldr r3, [r0, #0x14]
	ldr r1, [r4, #0x10]
	mov r0, r5
	add r3, ip, r3
	bl GpiSendServerBuddyMessage
_02307EA8:
	ldr r0, [r4, #0x3c]
	mov r1, r6
	bl ArrayDeleteAt
	ldr r0, [r4, #0x3c]
	bl ArrayLength
	cmp r0, #0
	bne _02307E78
_02307EC4:
	mov r0, r5
	mov r1, r4
	bl GpiDestroyPeer
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GpiRemovePeer

	arm_func_start GpiProcessPeers
GpiProcessPeers: ; 0x02307ED4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	ldr r5, [r4]
	bl GsUdpEngineThink
	ldr r7, [r5, #0x5d4]
	cmp r7, #0
	beq _02307F58
	mov r5, #0
_02307EF4:
	ldr r0, [r7]
	ldr r6, [r7, #0x4c]
	cmp r0, #0x6a
	mov r0, r4
	mov r1, r7
	bne _02307F14
	bl GpiRemovePeer
	b _02307F4C
_02307F14:
	bl GpiProcessPeer
	ldr r1, [r7]
	cmp r1, #0x6a
	beq _02307F40
	cmp r0, #0
	bne _02307F40
	mov r0, r5
	bl time_gsi
	ldr r1, [r7, #0x14]
	cmp r0, r1
	ble _02307F4C
_02307F40:
	mov r0, r4
	mov r1, r7
	bl GpiRemovePeer
_02307F4C:
	mov r7, r6
	cmp r6, #0
	bne _02307EF4
_02307F58:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GpiProcessPeers

	arm_func_start GpiGetPeerByProfile
GpiGetPeerByProfile: ; 0x02307F60
	ldr r0, [r0]
	ldr r0, [r0, #0x5d4]
	cmp r0, #0
	beq _02307F88
_02307F70:
	ldr r2, [r0, #0x10]
	cmp r2, r1
	bxeq lr
	ldr r0, [r0, #0x4c]
	cmp r0, #0
	bne _02307F70
_02307F88:
	mov r0, #0
	bx lr
	arm_func_end GpiGetPeerByProfile

	arm_func_start GpiGetPeerByAddr
GpiGetPeerByAddr: ; 0x02307F90
	ldr r0, [r0]
	cmp r1, #0
	cmpeq r2, #0
	moveq r0, #0
	bxeq lr
	ldr r0, [r0, #0x5d4]
	cmp r0, #0
	beq _02307FD0
_02307FB0:
	ldr r3, [r0, #8]
	cmp r3, r1
	ldreqh r3, [r0, #0xc]
	cmpeq r3, r2
	bxeq lr
	ldr r0, [r0, #0x4c]
	cmp r0, #0
	bne _02307FB0
_02307FD0:
	mov r0, #0
	bx lr
	arm_func_end GpiGetPeerByAddr

