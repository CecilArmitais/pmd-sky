	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_string.inc"

	.text

	arm_func_start DWCi_Ndi_strToInt
DWCi_Ndi_strToInt: ; 0x022F1190
	ldr ip, _022F1198 ; =NHTTPi_strToInt
	bx ip
	.align 2, 0
_022F1198: .word NHTTPi_strToInt
	arm_func_end DWCi_Ndi_strToInt

	arm_func_start DWCi_Ndi_intToStr
DWCi_Ndi_intToStr: ; 0x022F119C
	ldr ip, _022F11A4 ; =NHTTPi_intToStr
	bx ip
	.align 2, 0
_022F11A4: .word NHTTPi_intToStr
	arm_func_end DWCi_Ndi_intToStr

	arm_func_start DWCi_Ndi_intToStrFigure
DWCi_Ndi_intToStrFigure: ; 0x022F11A8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r8, r2
	ldr r4, _022F1274 ; =0x01634578
	ldr r2, _022F1278 ; =0x5D8A0000
	mov sb, r1
	cmp r8, r4
	mov sl, r0
	mov fp, r3
	mov r5, #0
	cmpeq sb, r2
	subhs r0, r5, #1
	ldmhsia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r4, r5
	mov r0, r5
_022F11E0:
	ldr r1, _022F127C ; =rdx
	add r1, r1, r4, lsl #3
	ldr r6, [r1, #4]
	ldr r1, _022F127C ; =rdx
	cmp r8, r6
	ldr r7, [r1, r4, lsl #3]
	cmpeq sb, r7
	blo _022F1238
	mov r0, sb
	mov r1, r8
	mov r2, r7
	mov r3, r6
	bl _ll_udiv
	umull r3, r2, r0, r7
	mla r2, r0, r6, r2
	add r0, r0, #0x30
	strb r0, [sl, r5]
	subs sb, sb, r3
	sbc r8, r8, r2
	mov r0, #1
	add r5, r5, #1
	b _022F1258
_022F1238:
	cmp r0, #0
	bne _022F124C
	rsb r1, r4, #0x11
	cmp r1, fp
	bgt _022F1258
_022F124C:
	mov r1, #0x30
	strb r1, [sl, r5]
	add r5, r5, #1
_022F1258:
	add r4, r4, #1
	cmp r4, #0x10
	blt _022F11E0
	adds r0, sb, #0x30
	strb r0, [sl, r5]
	add r0, r5, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F1274: .word 0x01634578
_022F1278: .word 0x5D8A0000
_022F127C: .word rdx
	arm_func_end DWCi_Ndi_intToStrFigure

	arm_func_start DWCi_Ndi_hexToStrFigure
DWCi_Ndi_hexToStrFigure: ; 0x022F1280
	stmdb sp!, {r3, lr}
	mov lr, #0
	cmp r2, #8
	subgt r0, lr, #1
	ldmgtia sp!, {r3, pc}
	cmp r2, #1
	mov ip, #1
	blt _022F12D0
_022F12A0:
	sub r3, r2, ip
	mov r3, r3, lsl #2
	mov r3, r1, lsr r3
	and r3, r3, #0xf
	cmp r3, #0xa
	addlo r3, r3, #0x30
	addhs r3, r3, #0x57
	add ip, ip, #1
	strb r3, [r0, lr]
	add lr, lr, #1
	cmp ip, r2
	ble _022F12A0
_022F12D0:
	mov r0, lr
	ldmia sp!, {r3, pc}
	arm_func_end DWCi_Ndi_hexToStrFigure

	.rodata
rdx:
	.byte 0x00, 0x00, 0xc1, 0x6f, 0xf2, 0x86, 0x23, 0x00, 0x00, 0x80, 0xc6, 0xa4, 0x7e, 0x8d, 0x03, 0x00
	.byte 0x00, 0x40, 0x7a, 0x10, 0xf3, 0x5a, 0x00, 0x00, 0x00, 0xa0, 0x72, 0x4e, 0x18, 0x09, 0x00, 0x00
	.byte 0x00, 0x10, 0xa5, 0xd4, 0xe8, 0x00, 0x00, 0x00, 0x00, 0xe8, 0x76, 0x48, 0x17, 0x00, 0x00, 0x00
	.byte 0x00, 0xe4, 0x0b, 0x54, 0x02, 0x00, 0x00, 0x00, 0x00, 0xca, 0x9a, 0x3b, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0xe1, 0xf5, 0x05, 0x00, 0x00, 0x00, 0x00, 0x80, 0x96, 0x98, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x40, 0x42, 0x0f, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x86, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x10, 0x27, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe8, 0x03, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x64, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0a, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
