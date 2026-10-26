	.include "asm/macros.inc"
	.include "include/gsCrypt.inc"

	.text

	arm_func_start gsiCryptRSAGeneratePad
gsiCryptRSAGeneratePad: ; 0x022F5EF0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r1
	mov r8, r0
	bl current_time
	bl Util_RandSeed
	mov r6, #0
	cmp r7, #0
	ldmlsia sp!, {r4, r5, r6, r7, r8, pc}
	mov r5, r6
	mov r4, #0xff
_022F5F18:
	mov r0, r5
	mov r1, r4
	bl Util_RandInt
	add r0, r0, #1
	strb r0, [r8, r6]
	add r6, r6, #1
	cmp r6, r7
	blo _022F5F18
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end gsiCryptRSAGeneratePad

	arm_func_start gsCryptRSAEncryptBuffer
gsCryptRSAEncryptBuffer: ; 0x022F5F3C
	ldr ip, _022F5F44 ; =gsCryptRSAPKCS1EncryptBuffer
	bx ip
	.align 2, 0
_022F5F44: .word gsCryptRSAPKCS1EncryptBuffer
	arm_func_end gsCryptRSAEncryptBuffer

	arm_func_start gsCryptRSAPKCS1EncryptBuffer
gsCryptRSAPKCS1EncryptBuffer: ; 0x022F5F48
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x184
	mov r7, r2
	mov sb, r0
	cmp r7, #0x75
	add r4, sp, #0x104
	mov r8, r1
	mov r6, r3
	addhi sp, sp, #0x184
	mvnhi r0, #0
	ldmhiia sp!, {r4, r5, r6, r7, r8, sb, pc}
	rsb r5, r7, #0x7d
	mov r3, #0
	mov r2, #2
	mov r1, r5
	add r0, r4, #2
	strb r3, [r4]
	strb r2, [r4, #1]
	bl gsiCryptRSAGeneratePad
	add r3, r4, #2
	rsb r0, r7, #0x7e
	add r4, r4, r5
	mov r5, #0
	mov r1, r8
	mov r2, r7
	add r0, r3, r0
	strb r5, [r4, #2]
	bl memcpy
	add r0, sp, #0
	add r1, sp, #0x104
	mov r2, #0x80
	bl gsLargeIntSetFromMemoryStream
	cmp r0, #0
	beq _022F6000
	add r0, sp, #0
	mov r2, sb
	mov r3, r0
	add r1, sb, #0x104
	bl gsLargeIntPowerMod
	cmp r0, #0
	beq _022F6000
	add r0, sp, #0
	mov r1, r6
	bl gsLargeIntWriteToMemoryStream
	cmp r0, #0
	bne _022F600C
_022F6000:
	add sp, sp, #0x184
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_022F600C:
	mov r0, r5
	add sp, sp, #0x184
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	arm_func_end gsCryptRSAPKCS1EncryptBuffer
