	.include "asm/macros.inc"
	.include "include/overlay_00_0230B930.inc"

	.text

	arm_func_start strzcpy_gsi
strzcpy_gsi: ; 0x0230B930
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r2
	bl strncpy
	add r0, r5, r4
	mov r1, #0
	strb r1, [r0, #-1]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end strzcpy_gsi

	arm_func_start GpiCheckForError
GpiCheckForError: ; 0x0230B950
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
	bl GpiValueForKey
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
	bl GpiValueForKey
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
	bl GpiCallErrorCallback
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
	arm_func_end GpiCheckForError

	arm_func_start GpiValueForKey
GpiValueForKey: ; 0x0230BA28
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
	arm_func_end GpiValueForKey

	arm_func_start GpiCheckSocketConnect
GpiCheckSocketConnect: ; 0x0230BA94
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
	bl GpiSetError
	mov r0, r5
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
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
	arm_func_end GpiCheckSocketConnect

	arm_func_start GpiReadKeyAndValue
GpiReadKeyAndValue: ; 0x0230BB58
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
	bl GpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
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
	bl GpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_0230BBE4:
	cmp r5, r0
	bne _0230BC14
	ldr r2, _0230BCA0 ; =ov00_0231BDCC
	mov r0, r4
	mov r1, #1
	bl GpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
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
	bl GpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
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
	arm_func_end GpiReadKeyAndValue

	arm_func_start GpiSetError
GpiSetError: ; 0x0230BCA8
	stmdb sp!, {r3, r4, r5, lr}
	ldr r4, [r0]
	mov r5, r1
	mov r1, r2
	mov r0, r4
	mov r2, #0x100
	bl strzcpy_gsi
	str r5, [r4, #0x5b8]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GpiSetError

	arm_func_start gpiSetErrorString
gpiSetErrorString: ; 0x0230BCCC
	ldr ip, _0230BCDC ; =strzcpy_gsi
	ldr r0, [r0]
	mov r2, #0x100
	bx ip
	.align 2, 0
_0230BCDC: .word strzcpy_gsi
	arm_func_end gpiSetErrorString

	arm_func_start PasswordEncryptString
PasswordEncryptString: ; 0x0230BCE0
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
	arm_func_end PasswordEncryptString

	arm_func_start BucketNew
BucketNew: ; 0x0230BD68
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x14
	movs r7, r0
	ldreq r0, _0230BDD8 ; =ov00_023289D8
	mov r6, r1
	ldreq r7, [r0]
	mov r0, r6
	mov r5, r2
	mov r4, r3
	bl goastrdup
	mov r3, #0
	mov r2, #1
	str r0, [sp]
	add r0, sp, #0
	mov r1, r4
	str r5, [sp, #4]
	str r3, [sp, #0xc]
	str r2, [sp, #8]
	bl DoSet
	ldr r0, [r7]
	add r1, sp, #0
	bl TableEnter_Gsi
	mov r0, r7
	mov r1, r6
	bl DoFind_Gsi
	bl DoGet
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0230BDD8: .word ov00_023289D8
	arm_func_end BucketNew

	arm_func_start BucketSet
BucketSet: ; 0x0230BDDC
	stmdb sp!, {r4, lr}
	mov r4, r2
	bl DoFind_Gsi
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	mov r2, #0
	mov r1, r4
	str r2, [r0, #8]
	bl DoSet
	ldmia sp!, {r4, pc}
	arm_func_end BucketSet

	arm_func_start BucketAdd
BucketAdd: ; 0x0230BE08
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl DoFind_Gsi
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	bne _0230BE58
	bl DoGet
	ldr r1, [r5]
	ldr r0, [r0]
	add r0, r1, r0
	bl bint
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230BE58:
	cmp r1, #1
	bne _0230BE88
	bl DoGet
	mov r3, r0
	ldmia r5, {r0, r1}
	ldmia r3, {r2, r3}
	bl _dadd
	bl bfloat
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230BE88:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl BucketConcat_Gsi
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end BucketAdd

	arm_func_start BucketSub
BucketSub: ; 0x0230BE9C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r2
	bl DoFind_Gsi
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	bne _0230BEE4
	bl DoGet
	ldr r1, [r0]
	ldr r0, [r5]
	sub r0, r1, r0
	bl bint
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, pc}
_0230BEE4:
	cmp r1, #1
	bne _0230BF18
	bl DoGet
	ldr ip, [r0]
	ldr r1, [r0, #4]
	mov r0, ip
	ldmia r5, {r2, r3}
	bl _dsub
	bl bfloat
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, pc}
_0230BF18:
	bl DoGet
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end BucketSub

	arm_func_start BucketMult
BucketMult: ; 0x0230BF20
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r2
	bl DoFind_Gsi
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	bne _0230BF68
	bl DoGet
	ldr r1, [r5]
	ldr r0, [r0]
	mul r0, r1, r0
	bl bint
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, pc}
_0230BF68:
	cmp r1, #1
	bne _0230BF98
	bl DoGet
	mov r3, r0
	ldmia r5, {r0, r1}
	ldmia r3, {r2, r3}
	bl _dmul
	bl bfloat
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, pc}
_0230BF98:
	bl DoGet
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end BucketMult

	arm_func_start BucketDiv
BucketDiv: ; 0x0230BFA0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r2
	bl DoFind_Gsi
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	bne _0230BFE8
	bl DoGet
	ldr r0, [r0]
	ldr r1, [r5]
	bl _s32_div_f
	bl bint
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, pc}
_0230BFE8:
	cmp r1, #1
	bne _0230C01C
	bl DoGet
	ldr ip, [r0]
	ldr r1, [r0, #4]
	mov r0, ip
	ldmia r5, {r2, r3}
	bl _ddiv
	bl bfloat
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, pc}
_0230C01C:
	bl DoGet
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end BucketDiv

	arm_func_start BucketConcat_Gsi
BucketConcat_Gsi: ; 0x0230C024
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r2
	bl DoFind_Gsi
	movs r6, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DoGet
	mov r5, r0
	bl strlen
	mov r4, r0
	mov r0, r7
	bl strlen
	add r0, r4, r0
	add r0, r0, #1
	bl gsimalloc
	mov r4, r0
	mov r1, r5
	bl strcpy
	mov r0, r4
	mov r1, r7
	bl strcat
	mov r0, r6
	mov r1, r4
	bl DoSet
	mov r0, r4
	bl gsifree
	mov r0, r6
	bl DoGet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end BucketConcat_Gsi

	arm_func_start BucketAvg
BucketAvg: ; 0x0230C098
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r2
	bl DoFind_Gsi
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	bne _0230C0F0
	bl DoGet
	ldr r1, [r4, #8]
	add r1, r1, #1
	str r1, [r4, #8]
	ldr r2, [r7]
	ldr r0, [r0]
	mla r0, r1, r0, r2
	bl _s32_div_f
	bl bint
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230C0F0:
	cmp r1, #1
	bne _0230C164
	bl DoGet
	ldr r1, [r4, #8]
	mov r5, r0
	add r6, r1, #1
	mov r0, r6
	str r6, [r4, #8]
	bl _dflt
	ldmia r5, {r2, r3}
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldmia r7, {r0, r1}
	bl _dadd
	mov r5, r0
	mov r0, r6
	mov r6, r1
	bl _dflt
	mov r2, r0
	mov r3, r1
	mov r0, r5
	mov r1, r6
	bl _ddiv
	bl bfloat
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230C164:
	bl DoGet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end BucketAvg

	arm_func_start bint
bint: ; 0x0230C16C
	ldr r1, _0230C17C ; =ov00_023289D8
	str r0, [r1, #4]
	ldr r0, _0230C180 ; =ov00_023289DC
	bx lr
	.align 2, 0
_0230C17C: .word ov00_023289D8
_0230C180: .word ov00_023289DC
	arm_func_end bint

	arm_func_start bfloat
bfloat: ; 0x0230C184
	ldr r2, _0230C198 ; =ov00_023289D8
	str r0, [r2, #8]
	ldr r0, _0230C19C ; =ov00_023289E0
	str r1, [r2, #0xc]
	bx lr
	.align 2, 0
_0230C198: .word ov00_023289D8
_0230C19C: .word ov00_023289E0
	arm_func_end bfloat

	arm_func_start DumpMap_Gsi
DumpMap_Gsi: ; 0x0230C1A0
	ldrsb r3, [r0]
	mov r2, r0
	cmp r3, #0
	beq _0230C1C8
	mov r1, #0x2f
_0230C1B4:
	cmp r3, #0x5c
	streqb r1, [r0]
	ldrsb r3, [r0, #1]!
	cmp r3, #0
	bne _0230C1B4
_0230C1C8:
	mov r0, r2
	bx lr
	arm_func_end DumpMap_Gsi

	arm_func_start DoSet
DoSet: ; 0x0230C1D0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r0, [r5, #4]
	mov r4, r1
	cmp r0, #0
	ldreq r0, [r4]
	streq r0, [r5, #0xc]
	beq _0230C240
	cmp r0, #1
	bne _0230C20C
	ldr r1, [r4]
	ldr r0, [r4, #4]
	str r1, [r5, #0xc]
	str r0, [r5, #0x10]
	b _0230C240
_0230C20C:
	cmp r0, #2
	bne _0230C240
	ldr r0, [r5, #0xc]
	cmp r0, #0
	beq _0230C224
	bl gsifree
_0230C224:
	cmp r4, #0
	moveq r0, #0
	beq _0230C23C
	mov r0, r4
	bl goastrdup
	bl DumpMap_Gsi
_0230C23C:
	str r0, [r5, #0xc]
_0230C240:
	mov r0, r5
	bl DoGet
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DoSet

	arm_func_start DoGet
DoGet: ; 0x0230C24C
	cmp r0, #0
	moveq r0, #0
	bxeq lr
	ldr r1, [r0, #4]
	cmp r1, #2
	ldreq r0, [r0, #0xc]
	addne r0, r0, #0xc
	bx lr
	arm_func_end DoGet

	arm_func_start DoFind_Gsi
DoFind_Gsi: ; 0x0230C26C
	stmdb sp!, {lr}
	sub sp, sp, #0x14
	cmp r0, #0
	ldreq r0, _0230C298 ; =ov00_023289D8
	str r1, [sp]
	ldreq r0, [r0]
	add r1, sp, #0
	ldr r0, [r0]
	bl TableLookup_Gsi
	add sp, sp, #0x14
	ldmia sp!, {pc}
	.align 2, 0
_0230C298: .word ov00_023289D8
	arm_func_end DoFind_Gsi

	arm_func_start CloseStatsConnection
CloseStatsConnection: ; 0x0230C29C
	stmdb sp!, {r3, lr}
	ldr r0, _0230C304 ; =ov00_0231BDDC
	mvn r1, #0
	ldr r0, [r0, #4]
	cmp r0, r1
	beq _0230C2C8
	mov r1, #2
	bl shutdown
	ldr r0, _0230C304 ; =ov00_0231BDDC
	ldr r0, [r0, #4]
	bl SocketClose
_0230C2C8:
	ldr r0, _0230C304 ; =ov00_0231BDDC
	mvn r1, #0
	str r1, [r0, #4]
	bl ClosePendingCallbacks
	ldr r0, _0230C308 ; =ov00_023289E8
	ldr r0, [r0, #0x28]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl gsifree
	ldr r0, _0230C308 ; =ov00_023289E8
	mov r1, #0
	str r1, [r0, #0x28]
	str r1, [r0, #0x18]
	str r1, [r0, #8]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0230C304: .word ov00_0231BDDC
_0230C308: .word ov00_023289E8
	arm_func_end CloseStatsConnection

	arm_func_start IsStatsConnected
IsStatsConnected: ; 0x0230C30C
	ldr r1, _0230C328 ; =ov00_0231BDDC
	mvn r0, #0
	ldr r1, [r1, #4]
	cmp r1, r0
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_0230C328: .word ov00_0231BDDC
	arm_func_end IsStatsConnected

	arm_func_start PersistThink
PersistThink: ; 0x0230C32C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r0, _0230C474 ; =ov00_0231BDDC
	mvn r1, #0
	ldr r0, [r0, #4]
	cmp r0, r1
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, _0230C478 ; =ov00_023289E8
	ldr r1, [r1, #0x2c]
	cmp r1, #5
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	bl SocketReadable
	cmp r0, #0
	beq _0230C458
	mov r7, #0
	ldr sl, _0230C478 ; =ov00_023289E8
	ldr sb, _0230C474 ; =ov00_0231BDDC
	mov r8, #0x100
	mov r6, r7
	mov r4, r7
_0230C380:
	ldr r1, [sl, #0x18]
	ldr r0, [sl, #8]
	sub r0, r1, r0
	cmp r0, #0x80
	bge _0230C3C4
	cmp r1, #0x100
	strlt r8, [sl, #0x18]
	movge r0, r1, lsl #1
	strge r0, [sl, #0x18]
	ldr r1, [sl, #0x18]
	ldr r0, [sl, #0x28]
	add r1, r1, #1
	bl gsirealloc
	str r0, [sl, #0x28]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0230C3C4:
	ldr r5, [sl, #8]
	ldr r1, [sl, #0x28]
	ldr r2, [sl, #0x18]
	ldr r0, [sb, #4]
	mov r3, r7
	add r1, r1, r5
	sub r2, r2, r5
	bl SocketRecv
	cmp r0, #0
	bgt _0230C3F8
	bl CloseStatsConnection
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0230C3F8:
	ldr r1, [sl, #8]
	add r1, r1, r0
	str r1, [sl, #8]
	ldr r0, [sl, #0x28]
	strb r6, [r0, r1]
	ldr r0, [sl, #0x28]
	ldr r1, [sl, #8]
	bl ProcessInBuffer
	ldr r1, [sl, #8]
	mov r5, r0
	cmp r5, r1
	streq r4, [sl, #8]
	beq _0230C448
	ldr r0, [sl, #0x28]
	sub r2, r1, r5
	add r1, r0, r5
	bl memmove
	ldr r0, [sl, #8]
	sub r0, r0, r5
	str r0, [sl, #8]
_0230C448:
	ldr r0, [sb, #4]
	bl SocketReadable
	cmp r0, #0
	bne _0230C380
_0230C458:
	ldr r1, _0230C474 ; =ov00_0231BDDC
	mvn r0, #0
	ldr r1, [r1, #4]
	cmp r1, r0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0230C474: .word ov00_0231BDDC
_0230C478: .word ov00_023289E8
	arm_func_end PersistThink

	arm_func_start xcode_buf
xcode_buf: ; 0x0230C47C
	stmdb sp!, {r4, lr}
	ldr r2, _0230C4C0 ; =ov00_0231BDDC
	cmp r1, #0
	ldr r4, [r2]
	mov lr, #0
	ldmleia sp!, {r4, pc}
_0230C494:
	ldrsb ip, [r0, lr]
	ldrsb r3, [r4]
	eor r3, ip, r3
	strb r3, [r0, lr]
	ldrsb r3, [r4, #1]!
	add lr, lr, #1
	cmp r3, #0
	ldreq r4, [r2]
	cmp lr, r1
	blt _0230C494
	ldmia sp!, {r4, pc}
	.align 2, 0
_0230C4C0: .word ov00_0231BDDC
	arm_func_end xcode_buf

	arm_func_start value_for_key
value_for_key: ; 0x0230C4C4
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x100
	ldr lr, _0230C588 ; =ov00_02318660
	add ip, sp, #0
	mov r4, r0
	mov r3, #0x80
_0230C4DC:
	ldrb r2, [lr]
	ldrb r0, [lr, #1]
	add lr, lr, #2
	strb r2, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	subs r3, r3, #1
	bne _0230C4DC
	ldr r2, _0230C58C ; =ov00_023289E8
	add r0, sp, #0
	ldr r3, [r2, #0x20]
	eor r3, r3, #1
	str r3, [r2, #0x20]
	bl strcat
	ldr r1, _0230C590 ; =ov00_0231BE4C
	add r0, sp, #0
	bl strcat
	add r1, sp, #0
	mov r0, r4
	bl strstr
	movs r4, r0
	addeq sp, sp, #0x100
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	add r0, sp, #0
	bl strlen
	ldr r1, _0230C58C ; =ov00_023289E8
	ldr r2, _0230C594 ; =ov00_02328C18
	ldr r1, [r1, #0x20]
	add r3, r4, r0
	add r0, r2, r1, lsl #8
	mov r2, r0
	b _0230C568
_0230C560:
	ldrsb r1, [r3], #1
	strb r1, [r2], #1
_0230C568:
	ldrsb r1, [r3]
	cmp r1, #0
	cmpne r1, #0x5c
	bne _0230C560
	mov r1, #0
	strb r1, [r2]
	add sp, sp, #0x100
	ldmia sp!, {r4, pc}
	.align 2, 0
_0230C588: .word ov00_02318660
_0230C58C: .word ov00_023289E8
_0230C590: .word ov00_0231BE4C
_0230C594: .word ov00_02328C18
	arm_func_end value_for_key

	arm_func_start value_for_key_safe
value_for_key_safe: ; 0x0230C598
	stmdb sp!, {r3, lr}
	bl value_for_key
	cmp r0, #0
	ldreq r0, _0230C5AC ; =ov00_0231BE48
	ldmia sp!, {r3, pc}
	.align 2, 0
_0230C5AC: .word ov00_0231BE48
	arm_func_end value_for_key_safe

	arm_func_start SocketReadable
SocketReadable: ; 0x0230C5B0
	ldr ip, _0230C5B8 ; =CanReceiveOnSocket
	bx ip
	.align 2, 0
_0230C5B8: .word CanReceiveOnSocket
	arm_func_end SocketReadable

	arm_func_start FindFinal
FindFinal: ; 0x0230C5BC
	sub r3, r1, #6
	mov r2, r0
	cmp r3, #0
	ble _0230C61C
_0230C5CC:
	ldrsb r1, [r2]
	cmp r1, #0x5c
	ldreqsb r1, [r2, #1]
	cmpeq r1, #0x66
	ldreqsb r1, [r2, #2]
	cmpeq r1, #0x69
	ldreqsb r1, [r2, #3]
	cmpeq r1, #0x6e
	ldreqsb r1, [r2, #4]
	cmpeq r1, #0x61
	ldreqsb r1, [r2, #5]
	cmpeq r1, #0x6c
	ldreqsb r1, [r2, #6]
	cmpeq r1, #0x5c
	moveq r0, r2
	bxeq lr
	add r2, r2, #1
	sub r1, r2, r0
	cmp r1, r3
	blt _0230C5CC
_0230C61C:
	mov r0, #0
	bx lr
	arm_func_end FindFinal

	arm_func_start FindRequest
FindRequest: ; 0x0230C624
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r3, _0230C6A4 ; =ov00_023289E8
	mov r7, r0
	ldr r0, [r3, #0x14]
	mov r6, r1
	cmp r0, #0
	mov r5, r2
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r4, #0
	bl ArrayLength
	cmp r0, #0
	ble _0230C69C
	ldr r8, _0230C6A4 ; =ov00_023289E8
_0230C65C:
	ldr r0, [r8, #0x14]
	mov r1, r4
	bl ArrayNth_Gsi
	ldr r1, [r0]
	cmp r1, r7
	ldreq r1, [r0, #4]
	cmpeq r1, r6
	ldreq r0, [r0, #8]
	cmpeq r0, r5
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, [r8, #0x14]
	add r4, r4, #1
	bl ArrayLength
	cmp r4, r0
	blt _0230C65C
_0230C69C:
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0230C6A4: .word ov00_023289E8
	arm_func_end FindRequest

	arm_func_start ProcessPlayerAuth
ProcessPlayerAuth: ; 0x0230C6A8
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	ldr r1, _0230C748 ; =ov00_0231BE50
	mov r6, r0
	bl value_for_key_safe
	bl atoi
	mov r5, r0
	ldr r1, _0230C74C ; =ov00_0231BE58
	mov r0, r6
	bl value_for_key_safe
	bl atoi
	mov r4, r0
	ldr r1, _0230C750 ; =ov00_0231BE5C
	mov r0, r6
	bl value_for_key_safe
	mov r6, r0
	mov r0, #0
	mov r1, r4
	mov r2, r0
	bl FindRequest
	mov r4, r0
	mvn r0, #0
	cmp r4, r0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, _0230C754 ; =ov00_023289E8
	mov r1, r4
	ldr r0, [r0, #0x14]
	bl ArrayNth_Gsi
	cmp r5, #0
	movgt r1, #1
	str r5, [r0, #8]
	mov r2, #0
	movle r1, #0
	mov r0, r4
	mov r3, r6
	str r2, [sp]
	bl CallReqCallback
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_0230C748: .word ov00_0231BE50
_0230C74C: .word ov00_0231BE58
_0230C750: .word ov00_0231BE5C
_0230C754: .word ov00_023289E8
	arm_func_end ProcessPlayerAuth

	arm_func_start ProcessGetPid
ProcessGetPid: ; 0x0230C758
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _0230C7D8 ; =ov00_0231BE64
	mov r5, r0
	bl value_for_key_safe
	bl atoi
	mov r4, r0
	ldr r1, _0230C7DC ; =ov00_0231BE58
	mov r0, r5
	bl value_for_key_safe
	bl atoi
	mov r1, r0
	mov r0, #3
	mov r2, #0
	bl FindRequest
	mov r5, r0
	mvn r0, #0
	cmp r5, r0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, _0230C7E0 ; =ov00_023289E8
	mov r1, r5
	ldr r0, [r0, #0x14]
	bl ArrayNth_Gsi
	cmp r4, #0
	movgt r1, #1
	mov r2, #0
	str r4, [r0, #8]
	movle r1, #0
	mov r0, r5
	mov r3, r2
	str r2, [sp]
	bl CallReqCallback
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0230C7D8: .word ov00_0231BE64
_0230C7DC: .word ov00_0231BE58
_0230C7E0: .word ov00_023289E8
	arm_func_end ProcessGetPid

	arm_func_start ProcessGetData
ProcessGetData: ; 0x0230C7E4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	ldr r1, _0230C8AC ; =ov00_0231BE6C
	mov r4, r0
	bl value_for_key_safe
	bl atoi
	mov r7, r0
	ldr r1, _0230C8B0 ; =ov00_0231BE58
	mov r0, r4
	bl value_for_key_safe
	bl atoi
	mov r6, r0
	ldr r1, _0230C8B4 ; =ov00_0231BE74
	mov r0, r4
	bl value_for_key_safe
	bl atoi
	mov r5, r0
	ldr r1, _0230C8B8 ; =ov00_0231BE78
	mov r0, r4
	bl value_for_key_safe
	bl atoi
	mov r8, r0
	mov r1, r6
	mov r2, r5
	mov r0, #1
	bl FindRequest
	mov r5, r0
	mvn r0, #0
	cmp r5, r0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r1, _0230C8BC ; =ov00_0231BE7C
	mov r0, r4
	bl value_for_key_safe
	bl atoi
	mov r6, r0
	ldr r1, _0230C8C0 ; =ov00_0231BE84
	mov r0, r4
	bl strstr
	cmp r0, #0
	ldreq r3, _0230C8C4 ; =ov00_0231BE48
	moveq r6, #0
	addne r3, r0, #6
	mov r0, r5
	mov r1, r7
	mov r2, r8
	str r6, [sp]
	bl CallReqCallback
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0230C8AC: .word ov00_0231BE6C
_0230C8B0: .word ov00_0231BE58
_0230C8B4: .word ov00_0231BE74
_0230C8B8: .word ov00_0231BE78
_0230C8BC: .word ov00_0231BE7C
_0230C8C0: .word ov00_0231BE84
_0230C8C4: .word ov00_0231BE48
	arm_func_end ProcessGetData

	arm_func_start ProcessSetData
ProcessSetData: ; 0x0230C8C8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _0230C950 ; =ov00_0231BE8C
	mov r7, r0
	bl value_for_key_safe
	bl atoi
	mov r6, r0
	ldr r1, _0230C954 ; =ov00_0231BE74
	mov r0, r7
	bl value_for_key_safe
	bl atoi
	mov r5, r0
	ldr r1, _0230C958 ; =ov00_0231BE58
	mov r0, r7
	bl value_for_key_safe
	bl atoi
	mov r4, r0
	ldr r1, _0230C95C ; =ov00_0231BE78
	mov r0, r7
	bl value_for_key_safe
	bl atoi
	mov r1, r4
	mov r4, r0
	mov r2, r5
	mov r0, #2
	bl FindRequest
	mvn r1, #0
	cmp r0, r1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r3, #0
	mov r1, r6
	mov r2, r4
	str r3, [sp]
	bl CallReqCallback
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0230C950: .word ov00_0231BE8C
_0230C954: .word ov00_0231BE74
_0230C958: .word ov00_0231BE58
_0230C95C: .word ov00_0231BE78
	arm_func_end ProcessSetData

	arm_func_start ProcessStatement
ProcessStatement: ; 0x0230C960
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	ldr r1, _0230CA38 ; =ov00_0231BE94
	mov r5, r0
	mov r3, #0
	mov r2, #8
	strb r3, [r5, r4]
	bl strncmp
	cmp r0, #0
	bne _0230C998
	mov r0, r5
	mov r1, r4
	bl ProcessPlayerAuth
	ldmia sp!, {r3, r4, r5, pc}
_0230C998:
	ldr r1, _0230CA3C ; =ov00_0231BEA0
	mov r0, r5
	mov r2, #9
	bl strncmp
	cmp r0, #0
	bne _0230C9C0
	mov r0, r5
	mov r1, r4
	bl ProcessGetPid
	ldmia sp!, {r3, r4, r5, pc}
_0230C9C0:
	ldr r1, _0230CA3C ; =ov00_0231BEA0
	mov r0, r5
	mov r2, #9
	bl strncmp
	cmp r0, #0
	bne _0230C9E8
	mov r0, r5
	mov r1, r4
	bl ProcessGetPid
	ldmia sp!, {r3, r4, r5, pc}
_0230C9E8:
	ldr r1, _0230CA40 ; =ov00_0231BEAC
	mov r0, r5
	mov r2, #8
	bl strncmp
	cmp r0, #0
	bne _0230CA10
	mov r0, r5
	mov r1, r4
	bl ProcessGetData
	ldmia sp!, {r3, r4, r5, pc}
_0230CA10:
	ldr r1, _0230CA44 ; =ov00_0231BEB8
	mov r0, r5
	mov r2, #8
	bl strncmp
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, r5
	mov r1, r4
	bl ProcessSetData
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0230CA38: .word ov00_0231BE94
_0230CA3C: .word ov00_0231BEA0
_0230CA40: .word ov00_0231BEAC
_0230CA44: .word ov00_0231BEB8
	arm_func_end ProcessStatement

	arm_func_start ProcessInBuffer
ProcessInBuffer: ; 0x0230CA48
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov sb, r1
	mov sl, r0
	mov r7, sb
	bl FindFinal
	mov r6, r0
	ldr r5, _0230CAC8 ; =ov00_0231BE28
	ldr r4, _0230CACC ; =ov00_0231BDDC
	b _0230CAB0
_0230CA6C:
	sub r8, r6, sl
	mov r0, sl
	mov r1, r8
	str r5, [r4]
	bl xcode_buf
	mov r0, sl
	mov r1, r8
	bl ProcessStatement
	add r0, r8, #7
	sub sb, sb, r0
	cmp sb, #0
	add sl, r6, #7
	ble _0230CAB0
	mov r0, sl
	mov r1, sb
	bl FindFinal
	mov r6, r0
_0230CAB0:
	cmp sb, #0
	ble _0230CAC0
	cmp r6, #0
	bne _0230CA6C
_0230CAC0:
	sub r0, r7, sb
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0230CAC8: .word ov00_0231BE28
_0230CACC: .word ov00_0231BDDC
	arm_func_end ProcessInBuffer

	arm_func_start CallReqCallback
CallReqCallback: ; 0x0230CAD0
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x14
	movs r7, r0
	mov r6, r1
	mov r5, r2
	mov r4, r3
	addmi sp, sp, #0x14
	ldmmiia sp!, {r4, r5, r6, r7, pc}
	ldr r0, _0230CBD0 ; =ov00_023289E8
	ldr r0, [r0, #0x14]
	bl ArrayLength
	cmp r7, r0
	addge sp, sp, #0x14
	ldmgeia sp!, {r4, r5, r6, r7, pc}
	ldr r0, _0230CBD0 ; =ov00_023289E8
	mov r1, r7
	ldr r0, [r0, #0x14]
	bl ArrayNth_Gsi
	mov r3, r0
	ldr ip, [r3, #0x18]
	cmp ip, #0
	beq _0230CBB8
	ldr r0, [r3]
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _0230CBB8
_0230CB38: ; jump table
	b _0230CB48 ; case 0
	b _0230CB64 ; case 1
	b _0230CB8C ; case 2
	b _0230CBA8 ; case 3
_0230CB48:
	ldr r0, [r3, #0x14]
	mov r2, r6
	str r0, [sp]
	ldmib r3, {r0, r1}
	mov r3, r4
	blx ip
	b _0230CBB8
_0230CB64:
	str r6, [sp]
	str r5, [sp, #4]
	ldr r0, [sp, #0x28]
	str r4, [sp, #8]
	str r0, [sp, #0xc]
	ldr r0, [r3, #0x14]
	str r0, [sp, #0x10]
	ldmib r3, {r0, r1, r2, r3}
	blx ip
	b _0230CBB8
_0230CB8C:
	str r6, [sp]
	str r5, [sp, #4]
	ldr r0, [r3, #0x14]
	str r0, [sp, #8]
	ldmib r3, {r0, r1, r2, r3}
	blx ip
	b _0230CBB8
_0230CBA8:
	ldmib r3, {r0, r1}
	ldr r3, [r3, #0x14]
	mov r2, r6
	blx ip
_0230CBB8:
	ldr r0, _0230CBD0 ; =ov00_023289E8
	mov r1, r7
	ldr r0, [r0, #0x14]
	bl ArrayDeleteAt_Gsi
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0230CBD0: .word ov00_023289E8
	arm_func_end CallReqCallback

	arm_func_start ClosePendingCallbacks
ClosePendingCallbacks: ; 0x0230CBD4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x24
	ldr r0, _0230CCB8 ; =ov00_023289E8
	ldr r0, [r0, #0x14]
	cmp r0, #0
	addeq sp, sp, #0x24
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	bl ArrayLength
	subs r4, r0, #1
	bmi _0230CC98
	ldr r5, _0230CCBC ; =ov00_023184D0
	add r3, sp, #4
	mov r2, #8
_0230CC08:
	ldrb r1, [r5]
	ldrb r0, [r5, #1]
	add r5, r5, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _0230CC08
	ldr sb, _0230CCC0 ; =ov00_0231BE38
	ldr r5, _0230CCC4 ; =ov00_0231BDDC
	add r8, sp, #0x14
	mov r7, #0xf
	mov r6, #0
_0230CC3C:
	add ip, sp, #4
	add r3, sp, #0x14
	mov r2, #8
_0230CC48:
	ldrb r1, [ip]
	ldrb r0, [ip, #1]
	add ip, ip, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _0230CC48
	mov r0, r8
	mov r1, r7
	str sb, [r5]
	bl xcode_buf
	mov r0, r4
	mov r1, r6
	mov r2, r6
	mov r3, r8
	str r6, [sp]
	bl CallReqCallback
	subs r4, r4, #1
	bpl _0230CC3C
_0230CC98:
	ldr r0, _0230CCB8 ; =ov00_023289E8
	ldr r0, [r0, #0x14]
	bl ArrayFree_Gsi
	ldr r0, _0230CCB8 ; =ov00_023289E8
	mov r1, #0
	str r1, [r0, #0x14]
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_0230CCB8: .word ov00_023289E8
_0230CCBC: .word ov00_023184D0
_0230CCC0: .word ov00_0231BE38
_0230CCC4: .word ov00_0231BDDC
	arm_func_end ClosePendingCallbacks

	arm_func_start GetTeamIndex_Gsi
GetTeamIndex_Gsi: ; 0x0230CCC8
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldreq r0, _0230CCF4 ; =ov00_023289E8
	ldreq r0, [r0, #0xc]
	cmp r0, #0
	moveq r0, r1
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0, #0x20]
	bl ArrayNth_Gsi
	ldr r0, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0230CCF4: .word ov00_023289E8
	arm_func_end GetTeamIndex_Gsi

	arm_func_start GetPlayerIndex_Gsi
GetPlayerIndex_Gsi: ; 0x0230CCF8
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldreq r0, _0230CD24 ; =ov00_023289E8
	ldreq r0, [r0, #0xc]
	cmp r0, #0
	moveq r0, r1
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0, #0x1c]
	bl ArrayNth_Gsi
	ldr r0, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0230CD24: .word ov00_023289E8
	arm_func_end GetPlayerIndex_Gsi

	arm_func_start ServerOpInt
ServerOpInt: ; 0x0230CD28
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	ldreq r0, _0230CD8C ; =ov00_023289E8
	mov r4, r1
	ldreq r5, [r0, #0xc]
	mov r3, r2
	cmp r5, #0
	addeq r0, sp, #0x1c
	beq _0230CD7C
	ldr r0, [r5, #0xc]
	add r2, sp, #0x1c
	mov r1, r4
	blx r3
	cmp r0, #0
	bne _0230CD7C
	ldr r0, [r5, #0xc]
	add r3, sp, #0x1c
	mov r1, r4
	mov r2, #0
	bl BucketNew
_0230CD7C:
	ldr r0, [r0]
	ldmia sp!, {r3, r4, r5, lr}
	add sp, sp, #0x10
	bx lr
	.align 2, 0
_0230CD8C: .word ov00_023289E8
	arm_func_end ServerOpInt

	arm_func_start ServerOpFloat
ServerOpFloat: ; 0x0230CD90
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	ldreq r0, _0230CDFC ; =ov00_023289E8
	mov r4, r1
	ldreq r5, [r0, #0xc]
	mov r3, r2
	cmp r5, #0
	addeq r0, sp, #0x1c
	beq _0230CDE4
	ldr r0, [r5, #0xc]
	add r2, sp, #0x1c
	mov r1, r4
	blx r3
	cmp r0, #0
	bne _0230CDE4
	ldr r0, [r5, #0xc]
	add r3, sp, #0x1c
	mov r1, r4
	mov r2, #1
	bl BucketNew
_0230CDE4:
	ldr r2, [r0]
	ldr r1, [r0, #4]
	mov r0, r2
	ldmia sp!, {r3, r4, r5, lr}
	add sp, sp, #0x10
	bx lr
	.align 2, 0
_0230CDFC: .word ov00_023289E8
	arm_func_end ServerOpFloat

	arm_func_start ServerOpString
ServerOpString: ; 0x0230CE00
	stmdb sp!, {r4, r5, r6, lr}
	movs r6, r0
	ldreq r0, _0230CE58 ; =ov00_023289E8
	mov r5, r1
	ldreq r6, [r0, #0xc]
	mov r4, r3
	cmp r6, #0
	mov ip, r2
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, [r6, #0xc]
	mov r1, r5
	mov r2, r4
	blx ip
	cmp r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r0, [r6, #0xc]
	mov r1, r5
	mov r3, r4
	mov r2, #2
	bl BucketNew
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0230CE58: .word ov00_023289E8
	arm_func_end ServerOpString

	arm_func_start TeamOpInt
TeamOpInt: ; 0x0230CE5C
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x44
	mov r6, r1
	ldr r1, [sp, #0x58]
	mov r7, r0
	mov r5, r2
	mov r4, r3
	bl GetTeamIndex_Gsi
	mov r3, r0
	ldr r1, _0230CEB4 ; =ov00_0231BEC4
	add r0, sp, #4
	mov r2, r6
	bl OS_SPrintf
	ldr ip, [sp, #0x58]
	mov r0, r7
	mov r2, r5
	mov r3, r4
	add r1, sp, #4
	str ip, [sp]
	bl ServerOpInt
	add sp, sp, #0x44
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0230CEB4: .word ov00_0231BEC4
	arm_func_end TeamOpInt

	arm_func_start TeamOpFloat
TeamOpFloat: ; 0x0230CEB8
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x48
	mov r7, r1
	ldr r1, [sp, #0x64]
	mov r8, r0
	mov r6, r2
	mov r5, r3
	ldr r4, [sp, #0x60]
	bl GetTeamIndex_Gsi
	mov r3, r0
	ldr r1, _0230CF14 ; =ov00_0231BEC4
	add r0, sp, #8
	mov r2, r7
	bl OS_SPrintf
	ldr ip, [sp, #0x64]
	mov r3, r5
	mov r0, r8
	mov r2, r6
	add r1, sp, #8
	stmia sp, {r4, ip}
	bl ServerOpFloat
	add sp, sp, #0x48
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0230CF14: .word ov00_0231BEC4
	arm_func_end TeamOpFloat

	arm_func_start TeamOpString
TeamOpString: ; 0x0230CF18
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x44
	mov r6, r1
	ldr r1, [sp, #0x58]
	mov r7, r0
	mov r5, r2
	mov r4, r3
	bl GetTeamIndex_Gsi
	mov r3, r0
	ldr r1, _0230CF70 ; =ov00_0231BEC4
	add r0, sp, #4
	mov r2, r6
	bl OS_SPrintf
	ldr ip, [sp, #0x58]
	mov r0, r7
	mov r2, r5
	mov r3, r4
	add r1, sp, #4
	str ip, [sp]
	bl ServerOpString
	add sp, sp, #0x44
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0230CF70: .word ov00_0231BEC4
	arm_func_end TeamOpString

	arm_func_start PlayerOpInt
PlayerOpInt: ; 0x0230CF74
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x44
	mov r6, r1
	ldr r1, [sp, #0x58]
	mov r7, r0
	mov r5, r2
	mov r4, r3
	bl GetPlayerIndex_Gsi
	mov r3, r0
	ldr r1, _0230CFCC ; =ov00_0231BECC
	add r0, sp, #4
	mov r2, r6
	bl OS_SPrintf
	ldr ip, [sp, #0x58]
	mov r0, r7
	mov r2, r5
	mov r3, r4
	add r1, sp, #4
	str ip, [sp]
	bl ServerOpInt
	add sp, sp, #0x44
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0230CFCC: .word ov00_0231BECC
	arm_func_end PlayerOpInt

	arm_func_start PlayerOpFloat
PlayerOpFloat: ; 0x0230CFD0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x48
	mov r7, r1
	ldr r1, [sp, #0x64]
	mov r8, r0
	mov r6, r2
	mov r5, r3
	ldr r4, [sp, #0x60]
	bl GetPlayerIndex_Gsi
	mov r3, r0
	ldr r1, _0230D02C ; =ov00_0231BECC
	add r0, sp, #8
	arm_func_end PlayerOpFloat

	arm_func_start ov00_0230D000
ov00_0230D000: ; 0x0230D000
	mov r2, r7
	bl OS_SPrintf
	ldr ip, [sp, #0x64]
	mov r3, r5
	mov r0, r8
	mov r2, r6
	add r1, sp, #8
	stmia sp, {r4, ip}
	bl ServerOpFloat
	add sp, sp, #0x48
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0230D02C: .word ov00_0231BECC
	arm_func_end ov00_0230D000

	arm_func_start PlayerOpString
PlayerOpString: ; 0x0230D030
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x44
	mov r6, r1
	ldr r1, [sp, #0x58]
	mov r7, r0
	mov r5, r2
	mov r4, r3
	bl GetPlayerIndex_Gsi
	mov r3, r0
	ldr r1, _0230D088 ; =ov00_0231BECC
	add r0, sp, #4
	mov r2, r6
	bl OS_SPrintf
	ldr ip, [sp, #0x58]
	mov r0, r7
	mov r2, r5
	mov r3, r4
	add r1, sp, #4
	str ip, [sp]
	bl ServerOpString
	add sp, sp, #0x44
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0230D088: .word ov00_0231BECC
	arm_func_end PlayerOpString

	arm_func_start gti2VerifyChallenge
gti2VerifyChallenge: ; 0x0230D08C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldrb r5, [r0]
	mov lr, #0
	mov r4, #1
	and r6, r5, #1
	mov r3, lr
	mov ip, r4
	mov r1, lr
	mov r2, r4
_0230D0B0:
	add r7, r0, r4
	ldrb sl, [r7, #-1]
	cmp sl, r5
	eor sl, r4, sl
	movlo r8, ip
	and sl, sl, #1
	movhs r8, r3
	cmp r5, #0x4f
	movlo sb, r2
	eor sl, lr, sl
	movhs sb, r1
	eor sl, r6, sl
	eor sb, sl, sb
	eors lr, sb, r8
	beq _0230D0F8
	ldrb r8, [r7]
	tst r8, #1
	beq _0230D10C
_0230D0F8:
	cmp lr, #0
	ldreqb r7, [r7]
	andeq r7, r7, #1
	cmpeq r7, #1
	bne _0230D114
_0230D10C:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0230D114:
	add r4, r4, #1
	cmp r4, #0x20
	blt _0230D0B0
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end gti2VerifyChallenge

	arm_func_start Gti2GetChallenge
Gti2GetChallenge: ; 0x0230D128
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	bl current_time_gsi
	bl srand
	bl rand
	ldr r5, _0230D21C ; =0x2C0B02C1
	mov r1, r0, lsr #0x1f
	smull r2, r4, r5, r0
	mov r8, #0
	mov r7, #1
	add r4, r1, r4, asr #4
	mov r3, #0x5d
	smull r1, r2, r3, r4
	sub r4, r0, r1
	add r0, r4, #0x21
	strb r0, [sl]
	mov fp, r8
	mov r6, r7
	mov r4, r3
_0230D174:
	add sb, sl, r7
	ldrb r3, [sb, #-1]
	ldrb r0, [sl]
	cmp r3, r0
	eor r3, r7, r3
	movlo r1, r6
	and r3, r3, #1
	movhs r1, fp
	cmp r0, #0x4f
	movlo r2, #1
	and r0, r0, #1
	eor r3, r8, r3
	movhs r2, #0
	eor r0, r0, r3
	eor r0, r0, r2
	eor r8, r0, r1
	bl rand
	smull r2, r3, r5, r0
	mov r1, r0, lsr #0x1f
	add r3, r1, r3, asr #4
	smull r1, r2, r4, r3
	sub r3, r0, r1
	add r0, r3, #0x21
	cmp r8, #0
	strb r0, [sb]
	beq _0230D1E8
	ldrb r0, [sb]
	tst r0, #1
	beq _0230D1FC
_0230D1E8:
	cmp r8, #0
	ldreqb r0, [sb]
	andeq r0, r0, #1
	cmpeq r0, #1
	bne _0230D208
_0230D1FC:
	ldrb r0, [sb]
	add r0, r0, #1
	strb r0, [sb]
_0230D208:
	add r7, r7, #1
	cmp r7, #0x20
	blt _0230D174
	mov r0, sl
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0230D21C: .word 0x2C0B02C1
	arm_func_end Gti2GetChallenge

	arm_func_start gti2GetResponse
gti2GetResponse: ; 0x0230D220
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r5, r0
	ldr r0, _0230D320 ; =ov00_0231BED4
	mov r4, r1
	bl strlen
	mov r7, r0
	mov r0, r4
	bl gti2VerifyChallenge
	mov sl, #0
	mov fp, r0
	mov r8, sl
_0230D24C:
	cmp fp, #0
	cmpne sl, #0
	cmpne sl, #0xd
	bne _0230D284
	bl rand
	ldr r1, _0230D324 ; =0x2C0B02C1
	mov r2, r0, lsr #0x1f
	smull r3, r6, r1, r0
	add r6, r2, r6, asr #4
	mov r1, #0x5d
	smull r2, r3, r1, r6
	sub r6, r0, r2
	add r0, r6, #0x21
	b _0230D300
_0230D284:
	cmp sl, #1
	cmpne sl, #0xe
	ldreqsb r6, [r4, sl]
	addne r0, r4, sl
	ldrb sb, [r4, sl]
	ldrnesb r6, [r0, #-1]
	mov r1, r7
	add r0, sl, sb
	bl _s32_div_f
	mul r0, r6, r8
	mov r6, r1
	mov r1, r7
	bl _s32_div_f
	ldr r0, _0230D320 ; =ov00_0231BED4
	ldrsb r3, [r0, r6]
	ldrsb r2, [r0, r1]
	mla r0, sl, sb, r3
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #27
	add r0, r1, r0, ror #27
	ldrb r0, [r4, r0]
	eor r0, r0, r2
	bl abs
	ldr r1, _0230D324 ; =0x2C0B02C1
	smull r2, r3, r1, r0
	mov r1, r0, lsr #0x1f
	add r3, r1, r3, asr #4
	mov r1, #0x5d
	smull r2, r3, r1, r3
	sub r3, r0, r2
	add r0, r3, #0x21
_0230D300:
	strb r0, [r5, sl]
	add r0, r8, #0x47
	add sl, sl, #1
	cmp sl, #0x20
	add r8, r0, #0x4600
	blt _0230D24C
	mov r0, r5
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0230D320: .word ov00_0231BED4
_0230D324: .word 0x2C0B02C1
	arm_func_end gti2GetResponse

	arm_func_start gti2CheckResponse
gti2CheckResponse: ; 0x0230D328
	mov ip, #0
_0230D32C:
	cmp ip, #0
	cmpne ip, #0xd
	ldrneb r3, [r0, ip]
	ldrneb r2, [r1, ip]
	cmpne r3, r2
	movne r0, #0
	bxne lr
	add ip, ip, #1
	cmp ip, #0x20
	blt _0230D32C
	mov r0, #1
	bx lr
	arm_func_end gti2CheckResponse

	arm_func_start gti2AllocateBuffer
gti2AllocateBuffer: ; 0x0230D35C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	mov r0, r4
	bl gsimalloc
	str r0, [r5]
	cmp r0, #0
	moveq r0, #0
	strne r4, [r5, #4]
	movne r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gti2AllocateBuffer
