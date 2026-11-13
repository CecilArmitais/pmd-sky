	.include "asm/macros.inc"
	.include "overlay_02_focus.inc"

	.text

	arm_func_start DWCi_FOCUSlInit
DWCi_FOCUSlInit: ; 0x02334FB8
	stmdb sp!, {r3, lr}
	mov r0, #0x10
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r1, _02334FD4 ; =MemFocus
	str r0, [r1]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02334FD4: .word MemFocus
	arm_func_end DWCi_FOCUSlInit

	arm_func_start DWCi_FOCUSlEnd
DWCi_FOCUSlEnd: ; 0x02334FD8
	stmdb sp!, {r3, lr}
	bl DWCi_FOCUSlDelete
	ldr r0, _02334FEC ; =MemFocus
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, pc}
	.align 2, 0
_02334FEC: .word MemFocus
	arm_func_end DWCi_FOCUSlEnd

	arm_func_start DWCi_FOCUSlDisp
DWCi_FOCUSlDisp: ; 0x02334FF0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov r4, r0
	str r1, [sp]
	str r2, [sp, #4]
	mov fp, r3
	bl DWCi_FOCUSlDelete
	ldr r0, _023350A4 ; =Focus_CELL_IDX
	mov sb, #0
	add sl, r0, r4, lsl #1
	mov r7, #1
	ldr r4, _023350A8 ; =MemFocus
	mov r8, sb
	mvn r6, #0
	mov r5, r7
_0233502C:
	ldrb r1, [sl], #1
	mov r0, r8
	mov r2, r7
	bl DWCi_CEINlSetExCell
	ldr r2, [r4]
	mov r1, r6
	str r0, [r2, sb, lsl #2]
	ldr r0, [r4]
	mov r2, r5
	ldr r0, [r0, sb, lsl #2]
	bl DWCi_CELLlSetPriority
	add sb, sb, #1
	cmp sb, #2
	blt _0233502C
	ldr r0, _023350A8 ; =MemFocus
	ldr r2, [sp]
	ldr r0, [r0]
	mov r3, fp
	ldr r0, [r0]
	mvn r1, #0
	bl DWCi_CELLlSetPosition
	ldr r0, _023350A8 ; =MemFocus
	ldr r2, [sp, #4]
	ldr r0, [r0]
	mov r3, fp
	ldr r0, [r0, #4]
	mvn r1, #0
	bl DWCi_CELLlSetPosition
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023350A4: .word Focus_CELL_IDX
_023350A8: .word MemFocus
	arm_func_end DWCi_FOCUSlDisp

	arm_func_start DWCi_FOCUSlDisp4
DWCi_FOCUSlDisp4: ; 0x023350AC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	mov fp, r0
	str r1, [sp]
	str r2, [sp, #4]
	str r3, [sp, #8]
	mov sb, #6
	bl DWCi_FOCUSlDelete
	mov sl, #0
	mov r7, #1
	ldr r4, _02335198 ; =MemFocus
	mov r8, sl
	mvn r6, #0
	mov r5, r7
_023350E4:
	mov r0, r8
	mov r1, sb
	mov r2, r7
	bl DWCi_CEINlSetExCell
	ldr r2, [r4]
	mov r1, r6
	str r0, [r2, sl, lsl #2]
	ldr r0, [r4]
	mov r2, r5
	ldr r0, [r0, sl, lsl #2]
	bl DWCi_CELLlSetPriority
	add sl, sl, #1
	cmp sl, #4
	add sb, sb, #1
	blt _023350E4
	ldr r0, _02335198 ; =MemFocus
	ldr r3, [sp, #4]
	ldr r0, [r0]
	mov r2, fp
	ldr r0, [r0]
	mvn r1, #0
	bl DWCi_CELLlSetPosition
	ldr r0, _02335198 ; =MemFocus
	ldr r2, [sp]
	ldr r0, [r0]
	ldr r3, [sp, #4]
	ldr r0, [r0, #4]
	mvn r1, #0
	bl DWCi_CELLlSetPosition
	ldr r0, _02335198 ; =MemFocus
	ldr r3, [sp, #8]
	ldr r0, [r0]
	mov r2, fp
	ldr r0, [r0, #8]
	mvn r1, #0
	bl DWCi_CELLlSetPosition
	ldr r0, _02335198 ; =MemFocus
	ldr r2, [sp]
	ldr r0, [r0]
	ldr r3, [sp, #8]
	ldr r0, [r0, #0xc]
	mvn r1, #0
	bl DWCi_CELLlSetPosition
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02335198: .word MemFocus
	arm_func_end DWCi_FOCUSlDisp4

	arm_func_start DWCi_FOCUSlDelete
DWCi_FOCUSlDelete: ; 0x0233519C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, #0
	ldr r4, _023351D8 ; =MemFocus
	mov r5, r6
_023351AC:
	ldr r0, [r4]
	ldr r0, [r0, r6, lsl #2]
	cmp r0, #0
	beq _023351C8
	bl DWCi_CELLlDelete
	ldr r0, [r4]
	str r5, [r0, r6, lsl #2]
_023351C8:
	add r6, r6, #1
	cmp r6, #4
	blt _023351AC
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_023351D8: .word MemFocus
	arm_func_end DWCi_FOCUSlDelete
