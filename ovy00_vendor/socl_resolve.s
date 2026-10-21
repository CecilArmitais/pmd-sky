	.include "asm/macros.inc"
	.include "include/socl_resolve.inc"

	.text

	arm_func_start SOCL_Resolve
SOCL_Resolve: ; 0x022CEDE0
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x64
	movs r5, r0
	addeq sp, sp, #0x64
	moveq r0, #0
	ldmeqia sp!, {r4, r5, pc}
	ldr r1, _022CEE84 ; =ov00_02318868
	mov r0, #0xfd0
	ldr r1, [r1]
	ldr r1, [r1, #0x18]
	blx r1
	movs r4, r0
	addeq sp, sp, #0x64
	moveq r0, #0
	ldmeqia sp!, {r4, r5, pc}
	add r0, sp, #0
	mov r1, #0
	mov r2, #0x64
	bl MI_CpuFill8
	add r0, r4, #0x368
	add r2, r0, #0x800
	ldr r3, _022CEE88 ; =0x00000B68
	ldr r1, _022CEE8C ; =0x00000466
	add r0, sp, #0
	str r4, [sp, #0x40]
	str r3, [sp, #0x3c]
	str r2, [sp, #0x4c]
	str r1, [sp, #0x48]
	bl CPS_SocRegister
	mov r0, r5
	bl CPS_Resolve
	mov r5, r0
	bl CPS_SocUnRegister
	ldr r1, _022CEE84 ; =ov00_02318868
	mov r0, r4
	ldr r1, [r1]
	ldr r1, [r1, #0x1c]
	blx r1
	mov r0, r5
	add sp, sp, #0x64
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_022CEE84: .word ov00_02318868
_022CEE88: .word 0x00000B68
_022CEE8C: .word 0x00000466
	arm_func_end SOCL_Resolve

	arm_func_start SOCL_InetAtoH
SOCL_InetAtoH: ; 0x022CEE90
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	bl OS_DisableInterrupts
	ldr r1, _022CEED8 ; =ov00_023250D8
	mov r5, r0
	ldmia r1, {r6, r7}
	mov r2, #0
	str r2, [r1]
	mov r0, r4
	str r2, [r1, #4]
	bl CPS_Resolve
	ldr r1, _022CEED8 ; =ov00_023250D8
	mov r4, r0
	mov r0, r5
	stmia r1, {r6, r7}
	bl OS_RestoreInterrupts
	mov r0, r4
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022CEED8: .word ov00_023250D8
	arm_func_end SOCL_InetAtoH

	arm_func_start SOCL_SetResolver
SOCL_SetResolver: ; 0x022CEEDC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl SOCL_GetHostID
	cmp r0, #0
	mvneq r0, #0x26
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, _022CEF0C ; =ov00_023250D8
	mov r0, #0
	str r5, [r1]
	str r4, [r1, #4]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022CEF0C: .word ov00_023250D8
	arm_func_end SOCL_SetResolver

	arm_func_start SOCL_GetHostID
SOCL_GetHostID: ; 0x022CEF10
	stmdb sp!, {r3, lr}
	ldr r0, _022CEF6C ; =ov00_023250C8
	ldr r2, [r0]
	cmp r2, #0
	bne _022CEF50
	ldr r0, _022CEF70 ; =ov00_023268C8
	ldr r0, [r0]
	and r0, r0, #3
	cmp r0, #1
	bne _022CEF60
	bl OS_GetProcMode
	cmp r0, #0x12
	beq _022CEF60
	mov r0, #0xa
	bl OS_Sleep
	b _022CEF60
_022CEF50:
	ldr r0, _022CEF74 ; =ov00_023268C4
	ldr r1, [r0]
	cmp r1, #0
	streq r2, [r0]
_022CEF60:
	ldr r0, _022CEF6C ; =ov00_023250C8
	ldr r0, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CEF6C: .word ov00_023250C8
_022CEF70: .word ov00_023268C8
_022CEF74: .word ov00_023268C4
	arm_func_end SOCL_GetHostID

