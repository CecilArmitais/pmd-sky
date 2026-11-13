	.include "asm/macros.inc"
	.include "overlay_02_obj.inc"

	.text

	arm_func_start DWCi_OBJlInit
DWCi_OBJlInit: ; 0x0234F190
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r0, _0234F220 ; =0x0000080C
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	mov r1, r0
	ldr r3, _0234F224 ; =MemObj
	mov r0, #0x200
	mov r2, #0x800
	str r1, [r3]
	bl MIi_CpuClearFast
	mov r5, #0
	ldr r7, _0234F224 ; =MemObj
	mov r6, r5
	mov r4, #0x40
	mov r8, #8
_0234F1CC:
	ldr r1, [r7]
	mov r0, r4
	mov r2, r8
	add r1, r1, r6
	bl DWCi_QUElFormEx
	ldr r1, [r7]
	add r6, r6, #0x400
	add r1, r1, r5, lsl #2
	add r5, r5, #1
	str r0, [r1, #0x800]
	cmp r5, #2
	blt _0234F1CC
	ldr r1, _0234F228 ; =taskTransfer
	mov r0, #1
	mov r2, #0
	mov r3, #0xc8
	bl DWCi_TSKlForm
	ldr r1, _0234F224 ; =MemObj
	ldr r1, [r1]
	str r0, [r1, #0x808]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0234F220: .word 0x0000080C
_0234F224: .word MemObj
_0234F228: .word taskTransfer
	arm_func_end DWCi_OBJlInit

	arm_func_start taskTransfer
taskTransfer: ; 0x0234F22C
	stmdb sp!, {r3, lr}
	ldr r0, _0234F270 ; =MemObj
	mov r1, #0x800
	ldr r0, [r0]
	bl DC_FlushRange
	ldr r0, _0234F270 ; =MemObj
	mov r1, #0
	ldr r0, [r0]
	mov r2, #0x400
	bl GX_LoadOAM
	ldr r0, _0234F270 ; =MemObj
	mov r1, #0
	ldr r0, [r0]
	mov r2, #0x400
	add r0, r0, #0x400
	bl GXS_LoadOAM
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234F270: .word MemObj
	arm_func_end taskTransfer

	arm_func_start DWCi_OBJlEnd
DWCi_OBJlEnd: ; 0x0234F274
	stmdb sp!, {r3, lr}
	ldr r1, _0234F298 ; =MemObj
	mov r0, #1
	ldr r1, [r1]
	ldr r1, [r1, #0x808]
	bl DWCi_TSKlDeleteEx
	ldr r0, _0234F29C ; =MemObj
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234F298: .word MemObj
_0234F29C: .word MemObj
	arm_func_end DWCi_OBJlEnd

	arm_func_start DWCi_OBJlFormGx
DWCi_OBJlFormGx: ; 0x0234F2A0
	ldr r1, _0234F2B8 ; =MemObj
	ldr ip, _0234F2BC ; =DWCi_QUElPopBack
	ldr r1, [r1]
	add r0, r1, r0, lsl #2
	ldr r0, [r0, #0x800]
	bx ip
	.align 2, 0
_0234F2B8: .word MemObj
_0234F2BC: .word DWCi_QUElPopBack
	arm_func_end DWCi_OBJlFormGx

	arm_func_start DWCi_OBJlDelete
DWCi_OBJlDelete: ; 0x0234F2C0
	mov r1, r0
	ldr r3, [r1]
	ldr r0, _0234F300 ; =0xC1FFFCFF
	ldr r2, _0234F304 ; =MemObj
	and r0, r3, r0
	orr r0, r0, #0x200
	str r0, [r1]
	ldr r3, [r2]
	mov r2, #0
	add r0, r3, #0x400
	cmp r1, r0
	movhs r2, #1
	add r0, r3, r2, lsl #2
	ldr ip, _0234F308 ; =DWCi_QUElPushBack
	ldr r0, [r0, #0x800]
	bx ip
	.align 2, 0
_0234F300: .word 0xC1FFFCFF
_0234F304: .word MemObj
_0234F308: .word DWCi_QUElPushBack
	arm_func_end DWCi_OBJlDelete

	arm_func_start DWCi_OBJlGetOam
DWCi_OBJlGetOam: ; 0x0234F30C
	ldr r2, _0234F320 ; =MemObj
	ldr r2, [r2]
	add r0, r2, r0, lsl #10
	add r0, r0, r1, lsl #3
	bx lr
	.align 2, 0
_0234F320: .word MemObj
	arm_func_end DWCi_OBJlGetOam
