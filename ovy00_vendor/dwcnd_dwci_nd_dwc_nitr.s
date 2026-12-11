	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_dwc_nitr.inc"

	.text

	arm_func_start DWCi_Ndi_getApInfo
DWCi_Ndi_getApInfo: ; 0x022EFED8
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	ldr ip, _022EFFC8 ; =ov00_023182EC
	add r3, sp, #0
	mov r4, r0
	mov r2, #6
_022EFEF0:
	ldrb r1, [ip]
	ldrb r0, [ip, #1]
	add ip, ip, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _022EFEF0
	ldrb r1, [ip]
	ldr r0, _022EFFCC ; =ap
	strb r1, [r3]
	bl DWC_GetApInfo
	cmp r0, #0
	beq _022EFFBC
	ldr r0, _022EFFD0 ; =ap
	ldr r1, [r0]
	cmp r1, #0
	blt _022EFF48
	cmp r1, #0xa
	addlt r0, r1, #0x30
	strltb r0, [sp, #1]
	blt _022EFF60
_022EFF48:
	cmp r1, #0xa
	blt _022EFF60
	cmp r1, #0x64
	bge _022EFF60
	add r0, sp, #0
	bl DWCi_Ndi_intToStr
_022EFF60:
	ldr r0, _022EFFD0 ; =ap
	ldr r0, [r0]
	cmp r0, #4
	cmpne r0, #8
	bne _022EFFA0
	ldr r0, _022EFFD0 ; =ap
	ldr r0, [r0, #4]
	cmp r0, #0
	blt _022EFF90
	cmp r0, #0xa
	addlt r0, r0, #0x30
	strltb r0, [sp, #3]
_022EFF90:
	ldr r1, _022EFFD4 ; =ap + 0x8
	add r0, sp, #4
	mov r2, #9
	bl DWCi_Ndi_memcpy
_022EFFA0:
	add r1, sp, #0
	mov r0, r4
	mov r2, #0xd
	bl DWCi_Ndi_encodeBASE64
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r4, pc}
_022EFFBC:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EFFC8: .word ov00_023182EC
_022EFFCC: .word ap
_022EFFD0: .word ap
_022EFFD4: .word ap + 0x8
	arm_func_end DWCi_Ndi_getApInfo

	arm_func_start DWCi_Ndi_getDSdesc
DWCi_Ndi_getDSdesc: ; 0x022EFFD8
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x24
	mov r5, r0
	mov r4, r1
	add r0, sp, #0x10
	mov r1, #0x14
	bl DWCi_Ndi_memclr
	add r0, sp, #0x10
	bl DWCi_BM_GetWiFiInfo
	ldr r1, [sp, #0x10]
	ldr r2, [sp, #0x14]
	mov r0, #0
	cmp r2, r0
	cmpeq r1, r0
	addeq sp, sp, #0x24
	ldmeqia sp!, {r4, r5, pc}
	add r0, sp, #0
	mov r3, #0xd
	bl DWCi_Ndi_intToStrFigure
	cmp r0, #0
	addlt sp, sp, #0x24
	movlt r0, #0
	ldmltia sp!, {r4, r5, pc}
	add r1, sp, #0
	mov r0, r4
	mov r2, #0xd
	bl DWCi_Ndi_encodeBASE64
	ldr r1, _022F0060 ; =0x027FFE0C
	mov r0, r5
	mov r2, #4
	bl DWCi_Ndi_encodeBASE64
	mov r0, #1
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_022F0060: .word 0x027FFE0C
	arm_func_end DWCi_Ndi_getDSdesc

	arm_func_start DWCi_Ndi_getUserAgent
DWCi_Ndi_getUserAgent: ; 0x022F0064
	stmdb sp!, {r3, lr}
	ldr r2, _022F0084 ; =ov00_0231A534
	mov ip, #1
	mov r1, #0x21
	mov r3, #3
	str ip, [sp]
	bl OS_SNPrintf
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F0084: .word ov00_0231A534
	arm_func_end DWCi_Ndi_getUserAgent

	.rodata
ov00_023182EC:
	.byte 0x30, 0x30, 0x3a, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x2d, 0x30, 0x30, 0x00, 0x00, 0x00

	.data
ov00_0231A534:
	.byte 0x4e, 0x69, 0x74, 0x72, 0x6f, 0x20, 0x57, 0x69, 0x46, 0x69, 0x20, 0x53, 0x44, 0x4b, 0x2f, 0x25
	.byte 0x64, 0x2e, 0x25, 0x64, 0x00, 0x00, 0x00, 0x00

	.bss

ap:
	.space 0x3C
