	.include "asm/macros.inc"
	.include "include/main_02075600.inc"

	.text

	arm_func_start sub_02075600
sub_02075600: ; 0x02075600
	ldr r0, _0207561C ; =_022B9208
	mov r2, #0
	strb r2, [r0, #4]
	mov r1, #1
	str r1, [r0]
	strb r2, [r0, #8]
	bx lr
	.align 2, 0
_0207561C: .word _022B9208
	arm_func_end sub_02075600

	arm_func_start sub_02075620
sub_02075620: ; 0x02075620
	stmdb sp!, {r4, lr}
	ldr r0, _020756E4 ; =_022B9208
	ldr r0, [r0, #0x1cc]
	cmp r0, #0
	beq _02075648
_02075634:
	ldr r4, [r0, #0x500]
	bl DseMem_Free
	mov r0, r4
	cmp r4, #0
	bne _02075634
_02075648:
	ldr r0, _020756E4 ; =_022B9208
	mov r1, #0
	str r1, [r0, #0x1cc]
	ldr r0, [r0, #0xec]
	cmp r0, #0
	beq _02075664
	bl DseMem_Free
_02075664:
	ldr r0, _020756E4 ; =_022B9208
	mov r1, #0
	str r1, [r0, #0xec]
	ldr r0, [r0, #0x1b8]
	cmp r0, #0
	beq _02075680
	bl DseMem_Free
_02075680:
	ldr r0, _020756E4 ; =_022B9208
	mov r1, #0
	str r1, [r0, #0x1b8]
	ldr r0, [r0, #0x24]
	cmp r0, #0
	beq _0207569C
	bl sub_0206FD88
_0207569C:
	ldr r0, _020756E4 ; =_022B9208
	mov r1, #0
	str r1, [r0, #0x24]
	ldr r0, [r0, #0x18]
	cmp r0, #0
	beq _020756B8
	bl sub_0206FD88
_020756B8:
	ldr r0, _020756E4 ; =_022B9208
	mov r1, #0
	str r1, [r0, #0x18]
	ldr r0, [r0, #0x1c]
	cmp r0, #0
	beq _020756D4
	bl sub_0206FD88
_020756D4:
	ldr r0, _020756E4 ; =_022B9208
	mov r1, #0
	str r1, [r0, #0x1c]
	ldmia sp!, {r4, pc}
	.align 2, 0
_020756E4: .word _022B9208
	arm_func_end sub_02075620

	arm_func_start sub_020756E8
sub_020756E8: ; 0x020756E8
	stmdb sp!, {r3, lr}
	ldr r0, _0207571C ; =_022B9208
	ldrsb r0, [r0, #4]
	cmp r0, #0
	mvneq r0, #0x59
	ldmeqia sp!, {r3, pc}
	bl sub_0206F808
	bl sub_0206FDE0
	bl sub_02075620
	ldr r1, _0207571C ; =_022B9208
	mov r0, #0
	strb r0, [r1, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0207571C: .word _022B9208
	arm_func_end sub_020756E8
