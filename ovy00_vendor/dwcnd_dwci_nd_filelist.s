	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_filelist.inc"

	.text

	arm_func_start DWCi_Ndi_response_list
DWCi_Ndi_response_list: ; 0x022F0D70
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	ldr r2, [r1, #0x14]
	str r1, [sp]
	mov r1, #0xb0
	mul r1, r2, r1
	mov r4, r0
	ldr r0, [sp]
	mov r2, #0
	ldr r0, [r0, #0x10]
	str r2, [sp, #4]
	bl DWCi_Ndi_memclr
	ldr r1, _022F0FF0 ; =ov00_0231A5FC
	add r2, sp, #0x10
	mov r0, r4
	bl NHTTP_GetHeaderField
	cmp r0, #0
	ble _022F0DD8
	ldr r1, [sp, #0x10]
	ldrsb r0, [r1]
	cmp r0, #0x30
	ldreqsb r0, [r1, #1]
	cmpeq r0, #0
	addeq sp, sp, #0x18
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F0DD8:
	add r1, sp, #0x14
	mov r0, r4
	bl NHTTP_GetBodyAll
	mov r4, r0
	cmp r4, #0
	ble _022F0FE4
	ldr r0, [sp]
	mov r5, #0
	ldr r0, [r0, #0x14]
	str r5, [sp, #0xc]
	cmp r0, #0
	ble _022F0FE4
	str r5, [sp, #8]
_022F0E0C:
	cmp r5, r4
	movge r0, #1
	strge r0, [sp, #4]
	bge _022F0FE4
	ldr r0, [sp]
	mov r6, #0
	ldr r1, [r0, #0x10]
	ldr r0, [sp, #8]
	mov r7, r5
	mov r2, r6
	str r6, [sp, #4]
	cmp r5, r4
	add r8, r1, r0
	bge _022F0FBC
	mov sl, r6
	mov fp, #1
_022F0E4C:
	ldr r3, [sp, #0x14]
	ldrsb r0, [r3, r5]
	cmp r0, #0xd
	moveq r2, fp
	beq _022F0FB0
	cmp r2, #0
	beq _022F0EB8
	cmp r0, #0xa
	bne _022F0FAC
	cmp r6, #5
	bne _022F0E9C
	sub r0, r5, #1
	sub r1, r0, r7
	cmp r1, #8
	bgt _022F0FE4
	add r0, r3, r7
	bl DWCi_Ndi_strToInt
	cmp r0, #0
	blt _022F0FE4
	str r0, [r8, #0xac]
_022F0E9C:
	cmp r6, #5
	movge r0, #1
	strge r0, [sp, #4]
	movlt r0, #0
	add r5, r5, #1
	strlt r0, [sp, #4]
	b _022F0FBC
_022F0EB8:
	cmp r0, #9
	bne _022F0FAC
	cmp r6, #5
	addls pc, pc, r6, lsl #2
	b _022F0FA4
_022F0ECC: ; jump table
	b _022F0EE4 ; case 0
	b _022F0F00 ; case 1
	b _022F0F30 ; case 2
	b _022F0F4C ; case 3
	b _022F0F68 ; case 4
	b _022F0F84 ; case 5
_022F0EE4:
	sub r2, r5, r7
	cmp r2, #0x20
	bhi _022F0FE4
	add r1, r3, r7
	mov r0, r8
	bl DWCi_Ndi_memcpy
	b _022F0FA4
_022F0F00:
	sub sb, r5, r7
	mov r0, sb
	bl DWCi_Ndi_getDecodeLenBASE64
	cmp r0, #0x66
	bhi _022F0FE4
	ldr r0, [sp, #0x14]
	mov r2, sb
	add r1, r0, r7
	add r0, r8, #0x22
	bl DWCi_Ndi_decodeBASE64
	strh sl, [r8, #0x86]
	b _022F0FA4
_022F0F30:
	sub r2, r5, r7
	cmp r2, #0xa
	bhi _022F0FE4
	add r1, r3, r7
	add r0, r8, #0x88
	bl DWCi_Ndi_memcpy
	b _022F0FA4
_022F0F4C:
	sub r2, r5, r7
	cmp r2, #0xa
	bhi _022F0FE4
	add r1, r3, r7
	add r0, r8, #0x93
	bl DWCi_Ndi_memcpy
	b _022F0FA4
_022F0F68:
	sub r2, r5, r7
	cmp r2, #0xa
	bhi _022F0FE4
	add r1, r3, r7
	add r0, r8, #0x9e
	bl DWCi_Ndi_memcpy
	b _022F0FA4
_022F0F84:
	sub r1, r5, r7
	cmp r1, #8
	bgt _022F0FE4
	add r0, r3, r7
	bl DWCi_Ndi_strToInt
	cmp r0, #0
	blt _022F0FE4
	str r0, [r8, #0xac]
_022F0FA4:
	add r6, r6, #1
	add r7, r5, #1
_022F0FAC:
	mov r2, #0
_022F0FB0:
	add r5, r5, #1
	cmp r5, r4
	blt _022F0E4C
_022F0FBC:
	ldr r0, [sp]
	ldr r1, [r0, #0x14]
	ldr r0, [sp, #0xc]
	add r0, r0, #1
	str r0, [sp, #0xc]
	cmp r0, r1
	ldr r0, [sp, #8]
	add r0, r0, #0xb0
	str r0, [sp, #8]
	blt _022F0E0C
_022F0FE4:
	ldr r0, [sp, #4]
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F0FF0: .word ov00_0231A5FC
	arm_func_end DWCi_Ndi_response_list

	.data
ov00_0231A5FC:
	.byte 0x43, 0x6f, 0x6e, 0x74, 0x65, 0x6e, 0x74, 0x2d, 0x4c, 0x65, 0x6e, 0x67, 0x74, 0x68, 0x00, 0x00
