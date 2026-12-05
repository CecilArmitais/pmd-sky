	.include "asm/macros.inc"
	.include "include/semihosted_conso.inc"

	.text

	arm_func_start sub_020907F4
sub_020907F4: ; 0x020907F4
	str lr, [sp, #-4]!
	mov r1, r0
	mov r0, #3
	swi 0x123456
	ldr pc, [sp], #4
	arm_func_end sub_020907F4

	arm_func_start sub_02090808
sub_02090808: ; 0x02090808
	str lr, [sp, #-4]!
	mov r1, #0
	mov r0, #7
	swi 0x123456
	ldr pc, [sp], #4
	arm_func_end sub_02090808

	arm_func_start sub_0209081C
sub_0209081C: ; 0x0209081C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r2
	ldr r5, [r6]
	mov r7, r1
	cmp r5, #0
	mov r4, #0
	bls _02090864
_02090838:
	bl sub_02090808
	and r1, r0, #0xff
	cmp r1, #0xd
	strb r0, [r7, r4]
	cmpne r1, #0xa
	addeq r0, r4, #1
	streq r0, [r6]
	beq _02090864
	add r4, r4, #1
	cmp r4, r5
	blo _02090838
_02090864:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end sub_0209081C

	arm_func_start sub_0209086C
sub_0209086C: ; 0x0209086C
	stmdb sp!, {r4, r5, r6, lr}
	ldr r5, [r2]
	mov r6, r1
	cmp r5, #0
	mov r4, #0
	bls _02090898
_02090884:
	add r0, r6, r4
	bl sub_020907F4
	add r4, r4, #1
	cmp r4, r5
	blo _02090884
_02090898:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end sub_0209086C

	arm_func_start sub_020908A0
sub_020908A0: ; 0x020908A0
	mov r0, #0
	bx lr
	arm_func_end sub_020908A0
