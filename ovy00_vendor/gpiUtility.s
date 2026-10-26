	.include "asm/macros.inc"
	.include "include/gpiUtility.inc"

	.text

	arm_func_start strzcpy
strzcpy: ; 0x0230B930
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r2
	bl strncpy
	add r0, r5, r4
	mov r1, #0
	strb r1, [r0, #-1]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end strzcpy


	arm_func_start gpiCheckForError
gpiCheckForError: ; 0x0230B950
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r6, r1
	mov r7, r0
	mov r5, r2
	ldr r1, _0230BA18 ; =ov00_0231BD70
	mov r0, r6
	mov r2, #7
	ldr r4, [r7]
	bl strncmp
	cmp r0, #0
	bne _0230BA0C
	ldr r1, _0230BA1C ; =ov00_0231BD78
	add r2, sp, #0
	mov r0, r6
	mov r3, #0x10
	bl gpiValueForKey
	cmp r0, #0
	beq _0230B9A8
	add r0, sp, #0
	bl atoi
	str r0, [r4, #0x5b8]
_0230B9A8:
	ldr r1, _0230BA20 ; =ov00_0231BD80
	mov r0, r6
	mov r2, r4
	mov r3, #0x100
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streqb r0, [r4]
	cmp r5, #0
	beq _0230BA00
	ldr r1, _0230BA24 ; =ov00_0231BD8C
	mov r0, r6
	bl strstr
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	cmp r0, #0
	movne r2, #1
	moveq r2, #0
	mov r0, r7
	mov r1, #4
	bl gpiCallErrorCallback
_0230BA00:
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230BA0C:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0230BA18: .word ov00_0231BD70
_0230BA1C: .word ov00_0231BD78
_0230BA20: .word ov00_0231BD80
_0230BA24: .word ov00_0231BD8C
	arm_func_end gpiCheckForError

	arm_func_start gpiValueForKey
gpiValueForKey: ; 0x0230BA28
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r1
	ldrsb r6, [r8]
	mov r4, r2
	mov r7, r3
	bl strstr
	movs r5, r0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r8
	bl strlen
	add r1, r5, r0
	mov r3, #0
	sub r0, r7, #1
	b _0230BA6C
_0230BA64:
	strb r2, [r4, r3]
	add r3, r3, #1
_0230BA6C:
	cmp r3, r0
	bge _0230BA84
	ldrsb r2, [r1, r3]
	cmp r2, #0
	cmpne r2, r6
	bne _0230BA64
_0230BA84:
	mov r0, #0
	strb r0, [r4, r3]
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end gpiValueForKey

	arm_func_start gpiCheckSocketConnect
gpiCheckSocketConnect: ; 0x0230BA94
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov ip, #0
	mov r4, r2
	mov r5, r0
	mov r0, r1
	add r2, sp, #4
	add r3, sp, #0
	mov r1, ip
	str ip, [sp, #4]
	str ip, [sp]
	bl GSISocketSelect
	mvn r1, #0
	cmp r0, r1
	bne _0230BAFC
	ldr r2, _0230BB54 ; =ov00_0231BD94
	mov r0, r5
	mov r1, #5
	bl gpiSetError
	mov r0, r5
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r3, r4, r5, pc}
_0230BAFC:
	cmp r0, #0
	ble _0230BB44
	ldr r0, [sp]
	cmp r0, #0
	beq _0230BB24
	mov r0, #4
	str r0, [r4]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_0230BB24:
	ldr r0, [sp, #4]
	cmp r0, #0
	beq _0230BB44
	mov r0, #3
	str r0, [r4]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_0230BB44:
	mov r0, #0
	str r0, [r4]
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0230BB54: .word ov00_0231BD94
	arm_func_end gpiCheckSocketConnect

	arm_func_start gpiReadKeyAndValue
gpiReadKeyAndValue: ; 0x0230BB58
	stmdb sp!, {r4, r5, r6, lr}
	ldr ip, [r2]
	mov r4, r0
	ldrsb lr, [r1, ip]
	add r6, r1, ip
	ldr ip, [sp, #0x10]
	cmp lr, #0x5c
	beq _0230BB9C
	ldr r2, _0230BCA0 ; =ov00_0231BDCC
	mov r1, #1
	bl gpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_0230BB9C:
	ldrsb lr, [r6, #1]
	add r1, r6, #2
	mov r5, #0
	cmp lr, #0x5c
	beq _0230BC28
	ldr r0, _0230BCA4 ; =0x000001FF
_0230BBB4:
	cmp lr, #0
	bne _0230BBE4
	ldr r2, _0230BCA0 ; =ov00_0231BDCC
	mov r0, r4
	mov r1, #1
	bl gpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_0230BBE4:
	cmp r5, r0
	bne _0230BC14
	ldr r2, _0230BCA0 ; =ov00_0231BDCC
	mov r0, r4
	mov r1, #1
	bl gpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_0230BC14:
	strb lr, [r3], #1
	ldrsb lr, [r1], #1
	add r5, r5, #1
	cmp lr, #0x5c
	bne _0230BBB4
_0230BC28:
	mov r5, #0
	strb r5, [r3]
	ldr r0, _0230BCA4 ; =0x000001FF
	b _0230BC70
_0230BC38:
	cmp r5, r0
	bne _0230BC68
	ldr r2, _0230BCA0 ; =ov00_0231BDCC
	mov r0, r4
	mov r1, #1
	bl gpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_0230BC68:
	strb r3, [ip], #1
	add r5, r5, #1
_0230BC70:
	ldrsb r3, [r1], #1
	cmp r3, #0x5c
	cmpne r3, #0
	bne _0230BC38
	mov r0, #0
	strb r0, [ip]
	sub r1, r1, r6
	ldr r3, [r2]
	sub r1, r1, #1
	add r1, r3, r1
	str r1, [r2]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0230BCA0: .word ov00_0231BDCC
_0230BCA4: .word 0x000001FF
	arm_func_end gpiReadKeyAndValue

	arm_func_start gpiSetError
gpiSetError: ; 0x0230BCA8
	stmdb sp!, {r3, r4, r5, lr}
	ldr r4, [r0]
	mov r5, r1
	mov r1, r2
	mov r0, r4
	mov r2, #0x100
	bl strzcpy
	str r5, [r4, #0x5b8]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gpiSetError

	arm_func_start gpiSetErrorString
gpiSetErrorString: ; 0x0230BCCC
	ldr ip, _0230BCDC ; =strzcpy
	ldr r0, [r0]
	mov r2, #0x100
	bx ip
	.align 2, 0
_0230BCDC: .word strzcpy
	arm_func_end gpiSetErrorString


	arm_func_start gpiEncodeString
gpiEncodeString: ; 0x0230BCE0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x20
	mov sl, r0
	mov sb, r1
	bl strlen
	mov r7, r0
	ldr r0, _0230BD64 ; =0x79707367
	bl Util_RandSeed
	cmp r7, #0
	mov r6, #0
	bls _0230BD40
	add r8, sp, #0
	mov r5, r6
	mov r4, #0xff
_0230BD18:
	mov r0, r5
	mov r1, r4
	bl Util_RandInt
	ldrsb r1, [sl, r6]
	mov r0, r0, lsl #0x18
	add r6, r6, #1
	eor r0, r1, r0, asr #24
	cmp r6, r7
	strb r0, [r8], #1
	blo _0230BD18
_0230BD40:
	add r0, sp, #0
	mov r4, #0
	mov r1, sb
	mov r2, r7
	mov r3, #1
	strb r4, [r0, r6]
	bl B64Encode
	add sp, sp, #0x20
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0230BD64: .word 0x79707367
	arm_func_end gpiEncodeString
