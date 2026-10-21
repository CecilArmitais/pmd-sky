	.include "asm/macros.inc"
	.include "include/gp.inc"

	.text

	arm_func_start gpDestroy
gpDestroy: ; 0x022FEF58
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne r1, [r0]
	cmpne r1, #0
	ldmeqia sp!, {r3, pc}
	bl gpiDestroy
	ldmia sp!, {r3, pc}
	arm_func_end gpDestroy

	arm_func_start gpProcess
gpProcess: ; 0x022FEF74
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne r1, [r0]
	cmpne r1, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	ldr r1, [r1, #0x108]
	cmp r1, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	mov r1, #0
	bl gpiProcess
	ldmia sp!, {r3, pc}
	arm_func_end gpProcess

	arm_func_start GpSetCallback
GpSetCallback: ; 0x022FEFA8
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne ip, [r0]
	cmpne ip, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	cmp r1, #0
	blt _022FEFD0
	cmp r1, #9
	blt _022FEFE0
_022FEFD0:
	ldr r1, _022FEFF4 ; =ov00_0231AC08
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FEFE0:
	add r0, ip, r1, lsl #3
	str r2, [r0, #0x1a8]
	str r3, [r0, #0x1ac]
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FEFF4: .word ov00_0231AC08
	arm_func_end GpSetCallback

	arm_func_start gpConnectPreAuthenticatedA
gpConnectPreAuthenticatedA: ; 0x022FEFF8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x44
	movs lr, r0
	ldrne ip, [lr]
	cmpne ip, #0
	addeq sp, sp, #0x44
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	cmp r1, #0
	ldrnesb r4, [r1]
	cmpne r4, #0
	addeq sp, sp, #0x44
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	cmp r2, #0
	ldrnesb r4, [r2]
	cmpne r4, #0
	addeq sp, sp, #0x44
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	ldr r4, [sp, #0x54]
	cmp r4, #0
	bne _022FF068
	ldr r1, _022FF0F4 ; =ov00_0231AC18
	bl gpiSetErrorString
	add sp, sp, #0x44
	mov r0, #2
	ldmia sp!, {r3, r4, pc}
_022FF068:
	ldr ip, [ip, #0x108]
	cmp ip, #0
	beq _022FF0B0
	add r3, sp, #0x24
	mov r0, #0
	mov r2, r3
	mov r1, r0
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2, {r0, r1}
	ldr r2, [sp, #0x58]
	mov r0, lr
	mov r1, r3
	blx r4
	add sp, sp, #0x44
	mov r0, #0
	ldmia sp!, {r3, r4, pc}
_022FF0B0:
	ldr lr, _022FF0F8 ; =ov00_0231AC28
	mov ip, #0
	str lr, [sp]
	stmib sp, {r1, r2, ip}
	str r3, [sp, #0x10]
	str ip, [sp, #0x14]
	ldr r1, [sp, #0x50]
	ldr ip, [sp, #0x58]
	str r1, [sp, #0x18]
	str r4, [sp, #0x1c]
	mov r1, lr
	mov r2, lr
	mov r3, lr
	str ip, [sp, #0x20]
	bl GpiConnect
	add sp, sp, #0x44
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022FF0F4: .word ov00_0231AC18
_022FF0F8: .word ov00_0231AC28
	arm_func_end gpConnectPreAuthenticatedA

	arm_func_start gpDisconnect
gpDisconnect: ; 0x022FF0FC
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldrne r1, [r4]
	cmpne r1, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r1, #0x108]
	cmp r1, #0
	ldmneia sp!, {r4, pc}
	mov r1, #1
	bl gpiDisconnect
	mov r0, r4
	bl gpiReset
	ldmia sp!, {r4, pc}
	arm_func_end gpDisconnect

	arm_func_start GpProfileSearchA
GpProfileSearchA: ; 0x022FF130
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x2c
	cmp r0, #0
	ldrne r4, [r0]
	cmpne r4, #0
	addeq sp, sp, #0x2c
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	ldr ip, [sp, #0x48]
	cmp ip, #0
	bne _022FF170
	ldr r1, _022FF1F0 ; =ov00_0231AC18
	bl gpiSetErrorString
	add sp, sp, #0x2c
	mov r0, #2
	ldmia sp!, {r3, r4, pc}
_022FF170:
	ldr r4, [r4, #0x108]
	cmp r4, #0
	beq _022FF1B0
	add r1, sp, #0x1c
	mov r4, #0
	ldr r2, [sp, #0x4c]
	ldr r3, _022FF1F4 ; =0x00000601
	str r4, [r1, #8]
	str r4, [r1]
	str r4, [r1, #4]
	str r4, [r1, #0xc]
	str r3, [sp, #0x24]
	blx ip
	add sp, sp, #0x2c
	mov r0, r4
	ldmia sp!, {r3, r4, pc}
_022FF1B0:
	ldr r4, [sp, #0x38]
	ldr lr, [sp, #0x3c]
	str r4, [sp]
	ldr r4, [sp, #0x40]
	str lr, [sp, #4]
	str r4, [sp, #8]
	mov r4, #0
	ldr lr, [sp, #0x44]
	str r4, [sp, #0xc]
	str lr, [sp, #0x10]
	ldr lr, [sp, #0x4c]
	str ip, [sp, #0x14]
	str lr, [sp, #0x18]
	bl GpiProfileSearch
	add sp, sp, #0x2c
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022FF1F0: .word ov00_0231AC18
_022FF1F4: .word 0x00000601
	arm_func_end GpProfileSearchA

