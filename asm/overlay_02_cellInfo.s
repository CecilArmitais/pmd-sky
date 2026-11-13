	.include "asm/macros.inc"
	.include "overlay_02_cellInfo.inc"

	.text

	arm_func_start Dwci_CeinlRead
Dwci_CeinlRead: ; 0x0234D5C0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	mov r0, r1
	add r1, sp, #0
	mov r2, #4
	bl DWCi_ARClReadEx
	ldr r1, _0234D5EC ; =ov02_0235AB78
	str r0, [r1, r4, lsl #2]
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_0234D5EC: .word ov02_0235AB78
	arm_func_end Dwci_CeinlRead

	arm_func_start Dwci_CeinlRelease
Dwci_CeinlRelease: ; 0x0234D5F0
	stmdb sp!, {r4, lr}
	ldr r1, _0234D614 ; =ov02_0235AB78
	mov r4, r0
	ldr r0, [r1, r4, lsl #2]
	bl DWCi_ARClRelease
	ldr r0, _0234D614 ; =ov02_0235AB78
	mov r1, #0
	str r1, [r0, r4, lsl #2]
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234D614: .word ov02_0235AB78
	arm_func_end Dwci_CeinlRelease

	arm_func_start Dwci_CeinlSet
Dwci_CeinlSet: ; 0x0234D618
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #8
	ldr r3, _0234D6A8 ; =ov02_0235AB78
	mov r5, r2
	ldr r6, [r3, r0, lsl #2]
	mov r2, r1, lsl #3
	add r0, r6, r1, lsl #3
	ldr r3, [r0, #4]
	ldrh r4, [r6, r2]
	add r1, sp, #0
	mov r0, #0
	mov r2, #8
	add sb, r6, r3
	bl MIi_CpuClear32
	cmp r4, #0
	mov sl, #0
	addle sp, sp, #8
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add r8, sp, #0
	mov r7, #6
	mov r6, #8
_0234D66C:
	mov r0, sb
	mov r1, r8
	mov r2, r7
	bl MIi_CpuCopy16
	mov r0, r8
	mov r1, r5
	mov r2, r6
	bl MIi_CpuCopy32
	add sl, sl, #1
	cmp sl, r4
	add sb, sb, #6
	add r5, r5, #8
	blt _0234D66C
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0234D6A8: .word ov02_0235AB78
	arm_func_end Dwci_CeinlSet

	arm_func_start Dwci_CeinlSetExObj
Dwci_CeinlSetExObj: ; 0x0234D6AC
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	bl DWCi_OBJlFormGx
	mov r4, r0
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl Dwci_CeinlSet
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end Dwci_CeinlSetExObj

	arm_func_start Dwci_CeinlSetExCell
Dwci_CeinlSetExCell: ; 0x0234D6D8
	stmdb sp!, {r4, r5, r6, lr}
	ldr r3, _0234D71C ; =ov02_0235AB78
	mov r6, r0
	mov r5, r1
	ldr r3, [r3, r6, lsl #2]
	mov r1, r5, lsl #3
	ldrh r1, [r3, r1]
	bl DWCi_CELLlForm
	mov r1, #0
	mov r4, r0
	bl DWCi_CELLlGetObj
	mov r2, r0
	mov r0, r6
	mov r1, r5
	bl Dwci_CeinlSet
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0234D71C: .word ov02_0235AB78
	arm_func_end Dwci_CeinlSetExCell
