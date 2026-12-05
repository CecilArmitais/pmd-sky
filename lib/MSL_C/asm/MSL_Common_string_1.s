	.include "asm/macros.inc"
	.include "include/MSL_Common_string_1.inc"

	.text

	arm_func_start strncat
strncat: ; 0x020897DC
	stmdb sp!, {r3, lr}
	mov ip, r0
_020897E4:
	ldrsb r3, [ip], #1
	cmp r3, #0
	bne _020897E4
	cmp r2, #0
	sub ip, ip, #1
	beq _02089820
_020897FC:
	ldrsb r3, [r1], #1
	mov lr, ip
	strb r3, [ip], #1
	ldrsb r3, [lr]
	cmp r3, #0
	subeq ip, ip, #1
	beq _02089820
	subs r2, r2, #1
	bne _020897FC
_02089820:
	mov r1, #0
	strb r1, [ip]
	ldmia sp!, {r3, pc}
	arm_func_end strncat

	arm_func_start strcmp
strcmp: ; 0x0208982C
	stmdb sp!, {r4, lr}
	ldrb r2, [r0]
	ldrb r3, [r1]
	subs r3, r2, r3
	movne r0, r3
	ldmneia sp!, {r4, pc}
	and r4, r0, #3
	and r3, r1, #3
	cmp r3, r4
	bne _02089908
	cmp r4, #0
	beq _020898A0
	cmp r2, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	rsbs r4, r4, #3
	beq _02089898
_02089870:
	ldrb r3, [r0, #1]!
	ldrb r2, [r1, #1]!
	subs r2, r3, r2
	movne r0, r2
	ldmneia sp!, {r4, pc}
	cmp r3, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	subs r4, r4, #1
	bne _02089870
_02089898:
	add r0, r0, #1
	add r1, r1, #1
_020898A0:
	ldr r2, [r0]
	ldr r3, _02089938 ; =0xFEFEFEFF
	mvn r4, r2
	add lr, r2, r3
	ldr ip, _0208993C ; =0x80808080
	and r4, lr, r4
	tst r4, ip
	ldr r4, [r1]
	bne _020898F4
	cmp r2, r4
	bne _020898E8
_020898CC:
	ldr r2, [r0, #4]!
	ldr r4, [r1, #4]!
	add lr, r2, r3
	tst lr, ip
	bne _020898F4
	cmp r2, r4
	beq _020898CC
_020898E8:
	sub r0, r0, #1
	sub r1, r1, #1
	b _02089908
_020898F4:
	ldrb r2, [r0]
	ldrb r3, [r1]
	subs r3, r2, r3
	movne r0, r3
	ldmneia sp!, {r4, pc}
_02089908:
	cmp r2, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
_02089914:
	ldrb r3, [r0, #1]!
	ldrb r2, [r1, #1]!
	subs r2, r3, r2
	movne r0, r2
	ldmneia sp!, {r4, pc}
	cmp r3, #0
	bne _02089914
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_02089938: .word 0xFEFEFEFF
_0208993C: .word 0x80808080
	arm_func_end strcmp

	arm_func_start strncmp
strncmp: ; 0x02089940
	cmp r2, #0
	beq _0208996C
_02089948:
	ldrb ip, [r1], #1
	ldrb r3, [r0], #1
	cmp r3, ip
	subne r0, r3, ip
	bxne lr
	cmp r3, #0
	beq _0208996C
	subs r2, r2, #1
	bne _02089948
_0208996C:
	mov r0, #0
	bx lr
	arm_func_end strncmp

	arm_func_start strchr
strchr: ; 0x02089974
	ldrsb r2, [r0], #1
	mov r1, r1, lsl #0x18
	mov r1, r1, asr #0x18
	cmp r2, #0
	beq _020899A0
_02089988:
	cmp r2, r1
	subeq r0, r0, #1
	bxeq lr
	ldrsb r2, [r0], #1
	cmp r2, #0
	bne _02089988
_020899A0:
	cmp r1, #0
	movne r0, #0
	subeq r0, r0, #1
	bx lr
	arm_func_end strchr

	arm_func_start strcspn
strcspn: ; 0x020899B0
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x20
	add ip, sp, #0
	mov r3, #8
	mov r2, #0
_020899C4:
	strb r2, [ip]
	strb r2, [ip, #1]
	strb r2, [ip, #2]
	strb r2, [ip, #3]
	add ip, ip, #4
	subs r3, r3, #1
	bne _020899C4
	ldrb r3, [r1]
	add r4, r1, #1
	cmp r3, #0
	beq _02089A20
	add lr, sp, #0
	mov r2, #1
_020899F8:
	and ip, r3, #0xff
	and r1, r3, #7
	mov r1, r2, lsl r1
	ldrb r3, [lr, ip, asr #3]
	and r1, r1, #0xff
	orr r1, r3, r1
	strb r1, [lr, ip, asr #3]
	ldrb r3, [r4], #1
	cmp r3, #0
	bne _020899F8
_02089A20:
	ldrb r1, [r0]
	add r4, r0, #1
	cmp r1, #0
	beq _02089A60
	add ip, sp, #0
	mov r2, #1
_02089A38:
	and r3, r1, #0xff
	and r1, r1, #7
	mov r1, r2, lsl r1
	ldrb r3, [ip, r3, asr #3]
	and r1, r1, #0xff
	tst r3, r1
	bne _02089A60
	ldrb r1, [r4], #1
	cmp r1, #0
	bne _02089A38
_02089A60:
	sub r0, r4, r0
	sub r0, r0, #1
	add sp, sp, #0x20
	ldmia sp!, {r4, pc}
	arm_func_end strcspn

; https://decomp.me/scratch/QV4rQ
	arm_func_start strstr
strstr: ; 0x02089A70
	stmdb sp!, {r4, lr}
	cmp r1, #0
	ldrneb r2, [r1]
	cmpne r2, #0
	ldmeqia sp!, {r4, pc}
	ldrb r3, [r0]
	add r4, r0, #1
	cmp r3, #0
	beq _02089AD4
_02089A94:
	cmp r3, r2
	bne _02089AC8
	mov lr, r4
	add ip, r1, #1
_02089AA4:
	ldrb r3, [ip], #1
	ldrb r0, [lr], #1
	cmp r0, r3
	bne _02089ABC
	cmp r0, #0
	bne _02089AA4
_02089ABC:
	cmp r3, #0
	subeq r0, r4, #1
	ldmeqia sp!, {r4, pc}
_02089AC8:
	ldrb r3, [r4], #1
	cmp r3, #0
	bne _02089A94
_02089AD4:
	mov r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end strstr
