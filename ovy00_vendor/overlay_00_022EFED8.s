	.include "asm/macros.inc"
	.include "include/overlay_00_022EFED8.inc"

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
	ldr r0, _022EFFCC ; =ov00_023277D0
	strb r1, [r3]
	bl DWC_GetApInfo
	cmp r0, #0
	beq _022EFFBC
	ldr r0, _022EFFD0 ; =ov00_023277D0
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
	ldr r0, _022EFFD0 ; =ov00_023277D0
	ldr r0, [r0]
	cmp r0, #4
	cmpne r0, #8
	bne _022EFFA0
	ldr r0, _022EFFD0 ; =ov00_023277D0
	ldr r0, [r0, #4]
	cmp r0, #0
	blt _022EFF90
	cmp r0, #0xa
	addlt r0, r0, #0x30
	strltb r0, [sp, #3]
_022EFF90:
	ldr r1, _022EFFD4 ; =ov00_023277D8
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
_022EFFCC: .word ov00_023277D0
_022EFFD0: .word ov00_023277D0
_022EFFD4: .word ov00_023277D8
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

	arm_func_start req_callback
req_callback: ; 0x022F0088
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	mov sb, r2
	mov sl, r1
	ldr r1, [sb, #8]
	cmp r0, #0
	str r1, [sp, #8]
	ldr r1, [sb, #0xc]
	ldr r5, [sb, #4]
	str r1, [sp, #4]
	mvn r1, #0
	str r1, [sp]
	beq _022F00D0
	cmp r0, #6
	beq _022F02AC
	cmp r0, #8
	beq _022F02A4
	b _022F02B4
_022F00D0:
	ldr r1, _022F03A0 ; =ov00_0231A550
	add r2, sp, #0x14
	mov r0, sl
	bl NHTTP_GetHeaderField
	cmp r0, #3
	movne r4, #3
	bne _022F02B8
	ldr r0, [sp, #0x14]
	mov r1, #3
	bl DWCi_Ndi_strToInt
	ldr r1, _022F03A4 ; =0x0000012E
	cmp r0, r1
	bne _022F021C
	add r1, sp, #0x10
	mov r0, sl
	mov r8, #0
	bl NHTTP_GetBodyAll
	movs r6, r0
	movmi r4, #3
	bmi _022F02B8
	cmp r6, #0
	mov r7, r8
	ble _022F0208
	ldr r4, _022F03A8 ; =ov00_0231A560
	mov fp, #8
_022F0134:
	ldr r3, [sp, #0x10]
	mov r1, r7
	add r2, r3, r7
	b _022F014C
_022F0144:
	add r2, r2, #1
	add r7, r7, #1
_022F014C:
	ldrsb r0, [r2]
	cmp r0, #0x3d
	beq _022F0160
	cmp r7, r6
	blt _022F0144
_022F0160:
	sub r0, r7, r1
	cmp r0, #8
	add r7, r7, #1
	bne _022F018C
	add r0, r3, r1
	mov r1, r4
	mov r2, fp
	bl DWCi_Ndi_strncmp
	cmp r0, #0
	moveq r8, #1
	movne r8, #0
_022F018C:
	ldr r1, [sp, #0x10]
	mov r3, r7
	add r2, r1, r7
	b _022F01A4
_022F019C:
	add r2, r2, #1
	add r7, r7, #1
_022F01A4:
	ldrsb r0, [r2]
	cmp r0, #0x26
	cmpne r0, #0xd
	cmpne r0, #0
	beq _022F01C0
	cmp r7, r6
	blt _022F019C
_022F01C0:
	cmp r8, #0
	sub r2, r7, r3
	add r7, r7, #1
	beq _022F0200
	cmp r2, #4
	bne _022F0208
	add r0, sp, #0xc
	add r1, r1, r3
	bl DWCi_Ndi_decodeBASE64
	mov r1, r0
	add r0, sp, #0xc
	mov r2, #0
	strb r2, [r0, r1]
	bl DWCi_Ndi_strToInt
	str r0, [sp]
	b _022F0208
_022F0200:
	cmp r7, r6
	blt _022F0134
_022F0208:
	ldr r0, [sp]
	cmp r0, #0
	movlt r4, #3
	movge r4, #5
	b _022F02B8
_022F021C:
	cmp r0, #0
	ble _022F022C
	cmp r0, #0xc8
	beq _022F0234
_022F022C:
	mov r4, #3
	b _022F02B8
_022F0234:
	cmp r5, #1
	beq _022F0250
	cmp r5, #2
	beq _022F026C
	cmp r5, #3
	beq _022F0288
	b _022F02B8
_022F0250:
	mov r0, sl
	mov r1, sb
	bl DWCi_Ndi_response_count
	cmp r0, #0
	movne r4, #0
	moveq r4, #3
	b _022F02B8
_022F026C:
	mov r0, sl
	mov r1, sb
	bl DWCi_Ndi_response_list
	cmp r0, #0
	movne r4, #0
	moveq r4, #3
	b _022F02B8
_022F0288:
	mov r0, sl
	mov r1, sb
	bl DWCi_Ndi_response_contents
	cmp r0, #0
	movne r4, #0
	moveq r4, #3
	b _022F02B8
_022F02A4:
	mov r4, #6
	b _022F02B8
_022F02AC:
	mov r4, #4
	b _022F02B8
_022F02B4:
	mov r4, #3
_022F02B8:
	cmp r5, #1
	beq _022F0328
	cmp r5, #2
	beq _022F02D4
	cmp r5, #3
	beq _022F0318
	b _022F0328
_022F02D4:
	ldr r0, [sb, #0x20]
	cmp r0, #0
	beq _022F02EC
	ldr r1, _022F03AC ; =ov00_02327744
	ldr r1, [r1]
	blx r1
_022F02EC:
	ldr r0, [sb, #0x1c]
	cmp r0, #0
	beq _022F0304
	ldr r1, _022F03AC ; =ov00_02327744
	ldr r1, [r1]
	blx r1
_022F0304:
	ldr r1, _022F03AC ; =ov00_02327744
	ldr r0, [sb, #0x18]
	ldr r1, [r1]
	blx r1
	b _022F0328
_022F0318:
	ldr r1, _022F03AC ; =ov00_02327744
	ldr r0, [sb, #0x10]
	ldr r1, [r1]
	blx r1
_022F0328:
	bl DWCi_Ndi_lockGlobal
	ldr r0, _022F03B0 ; =ov00_02327748
	mvn r1, #0
	str r1, [r0]
	bl DWCi_Ndi_unlockGlobal
	mov r0, sl
	bl NHTTP_DestroyResponse
	ldr r1, _022F03AC ; =ov00_02327744
	mov r0, sb
	ldr r1, [r1]
	blx r1
	bl DWCi_Ndi_unprepareHttpCallback
	cmp r4, #0
	ldrne r0, _022F03B4 ; =ov00_02327740
	strne r4, [r0]
	ldr r0, [sp, #8]
	cmp r0, #0
	beq _022F0384
	ldr r2, [sp]
	ldr r3, [sp, #8]
	mov r0, r5
	mov r1, r4
	blx r3
_022F0384:
	ldr r0, [sp, #4]
	cmp r0, #0
	addeq sp, sp, #0x18
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	bl DWCi_Ndi_kickThread
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F03A0: .word ov00_0231A550
_022F03A4: .word 0x0000012E
_022F03A8: .word ov00_0231A560
_022F03AC: .word ov00_02327744
_022F03B0: .word ov00_02327748
_022F03B4: .word ov00_02327740
	arm_func_end req_callback

	arm_func_start freeHttp
freeHttp: ; 0x022F03B8
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, r1
	bl NHTTP_DestroyRequest
	bl DWCi_Ndi_unprepareHttpCallback
	ldr r1, _022F03E0 ; =ov00_02327744
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F03E0: .word ov00_02327744
	arm_func_end freeHttp

	arm_func_start SetupHttp
SetupHttp: ; 0x022F03E4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	mov r8, r0
	mov r7, r1
	ldr r0, _022F0710 ; =ov00_0232780C
	ldr r1, _022F0714 ; =ov00_02327818
	mov r6, r2
	mov r5, r3
	bl DWCi_Ndi_getDSdesc
	cmp r0, #0
	bne _022F0428
	ldr r0, _022F0718 ; =ov00_02327740
	mov r1, #8
	str r1, [r0]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F0428:
	ldr r1, _022F071C ; =ov00_02327730
	mov r0, #0x24
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs r4, r0
	bne _022F045C
	ldr r0, _022F0718 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F045C:
	ldr r0, _022F0720 ; =ov00_0232773C
	mov r1, #0
	ldr r0, [r0]
	str r0, [r4, #8]
	str r1, [r4, #0xc]
	bl DWCi_Ndi_prepareHttpCallback
	cmp r0, #0
	bne _022F04A4
	ldr r1, _022F0724 ; =ov00_02327744
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0718 ; =ov00_02327740
	mov r1, #2
	str r1, [r0]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F04A4:
	ldr r1, _022F0728 ; =req_callback
	ldr r0, _022F072C ; =ov00_02327734
	stmia sp, {r1, r4}
	ldr r0, [r0]
	ldr r3, [sp, #0x20]
	mov r2, r5
	mov r1, #1
	bl NHTTP_CreateRequest
	movs r5, r0
	bne _022F04F8
	bl DWCi_Ndi_unprepareHttpCallback
	ldr r1, _022F0724 ; =ov00_02327744
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0718 ; =ov00_02327740
	mov r1, #3
	str r1, [r0]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F04F8:
	ldr r1, _022F0730 ; =ov00_0231A54C
	str r4, [r8]
	mov r2, #1
	str r5, [r7]
	bl NHTTP_SetCAChain
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0734 ; =ov00_0231A56C
	ldr r2, _022F0738 ; =ov00_023277AC
	mov r0, r5
	bl NHTTP_AddHeaderField
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F073C ; =ov00_0231A578
	ldr r2, _022F0740 ; =ov00_02327758
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0744 ; =ov00_0231A580
	ldr r2, _022F0710 ; =ov00_0232780C
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0748 ; =ov00_0231A58C
	ldr r2, _022F074C ; =ov00_02327790
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r0, _022F0750 ; =ov00_0232772C
	ldr r1, _022F0754 ; =ov00_0231A594
	ldr r2, [r0]
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0758 ; =ov00_0231A59C
	ldr r2, _022F0714 ; =ov00_02327818
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F075C ; =ov00_0231A5A4
	ldr r2, _022F0760 ; =ov00_02327764
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0764 ; =ov00_0231A5AC
	mov r0, r5
	mov r2, r6
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r0, _022F0768 ; =ov00_0232774C
	ldr r2, [r0]
	cmp r2, #0
	beq _022F05FC
	ldr r1, _022F076C ; =ov00_0231A5B4
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F05FC:
	ldr r0, _022F0768 ; =ov00_0232774C
	ldr r2, [r0, #4]
	cmp r2, #0
	beq _022F0620
	ldr r1, _022F0770 ; =ov00_0231A5BC
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F0620:
	ldr r0, _022F0768 ; =ov00_0232774C
	ldr r2, [r0, #8]
	cmp r2, #0
	beq _022F0644
	ldr r1, _022F0774 ; =ov00_0231A5C4
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F0644:
	ldr r0, _022F0778 ; =ov00_02327728
	ldr r0, [r0]
	cmp r0, #0
	beq _022F066C
	ldr r1, _022F077C ; =ov00_0231A5CC
	ldr r2, _022F0780 ; =ov00_02327778
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F066C:
	ldr r0, [sp, #0x24]
	cmp r0, #0
	beq _022F06E0
	bl DWCi_Ndi_strlen
	mov r6, r0
	cmp r6, #0x40
	ble _022F06AC
	ldr r2, _022F0718 ; =ov00_02327740
	mov r3, #7
	mov r0, r4
	mov r1, r5
	str r3, [r2]
	bl freeHttp
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F06AC:
	ldr r0, _022F0784 ; =ov00_02327830
	mov r1, #0x59
	bl DWCi_Ndi_memclr
	ldr r1, [sp, #0x24]
	ldr r0, _022F0784 ; =ov00_02327830
	mov r2, r6
	bl DWCi_Ndi_encodeBASE64
	ldr r1, _022F0788 ; =ov00_0231A5D4
	ldr r2, _022F0784 ; =ov00_02327830
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F06E0:
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F06EC:
	mov r0, r4
	mov r1, r5
	bl freeHttp
	ldr r0, _022F0718 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022F0710: .word ov00_0232780C
_022F0714: .word ov00_02327818
_022F0718: .word ov00_02327740
_022F071C: .word ov00_02327730
_022F0720: .word ov00_0232773C
_022F0724: .word ov00_02327744
_022F0728: .word req_callback
_022F072C: .word ov00_02327734
_022F0730: .word ov00_0231A54C
_022F0734: .word ov00_0231A56C
_022F0738: .word ov00_023277AC
_022F073C: .word ov00_0231A578
_022F0740: .word ov00_02327758
_022F0744: .word ov00_0231A580
_022F0748: .word ov00_0231A58C
_022F074C: .word ov00_02327790
_022F0750: .word ov00_0232772C
_022F0754: .word ov00_0231A594
_022F0758: .word ov00_0231A59C
_022F075C: .word ov00_0231A5A4
_022F0760: .word ov00_02327764
_022F0764: .word ov00_0231A5AC
_022F0768: .word ov00_0232774C
_022F076C: .word ov00_0231A5B4
_022F0770: .word ov00_0231A5BC
_022F0774: .word ov00_0231A5C4
_022F0778: .word ov00_02327728
_022F077C: .word ov00_0231A5CC
_022F0780: .word ov00_02327778
_022F0784: .word ov00_02327830
_022F0788: .word ov00_0231A5D4
	arm_func_end SetupHttp

	arm_func_start runHttp
runHttp: ; 0x022F078C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	bl DWCi_Ndi_lockGlobal
	mov r0, r4
	bl NHTTP_SendRequestAsync
	ldr r1, _022F07E4 ; =ov00_02327748
	str r0, [r5]
	str r0, [r1]
	bl DWCi_Ndi_unlockGlobal
	ldr r0, [r5]
	cmp r0, #0
	movge r0, #1
	ldmgeia sp!, {r3, r4, r5, pc}
	mov r0, r5
	mov r1, r4
	bl freeHttp
	ldr r0, _022F07E8 ; =ov00_02327740
	mov r1, #3
	str r1, [r0]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F07E4: .word ov00_02327748
_022F07E8: .word ov00_02327740
	arm_func_end runHttp

	arm_func_start DWCi_NdGetFileListNumAsync
DWCi_NdGetFileListNumAsync: ; 0x022F07EC
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	mov ip, #0x80
	mov r4, r0
	str ip, [sp]
	mov ip, #0
	ldr r2, _022F0860 ; =ov00_023182FC
	ldr r3, _022F0864 ; =ov00_0232788C
	add r0, sp, #0xc
	add r1, sp, #8
	str ip, [sp, #4]
	bl SetupHttp
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [sp, #0xc]
	mov r1, #1
	str r1, [r0, #4]
	ldr r0, [sp, #0xc]
	str r4, [r0, #0x10]
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	bl runHttp
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F0860: .word ov00_023182FC
_022F0864: .word ov00_0232788C
	arm_func_end DWCi_NdGetFileListNumAsync

	arm_func_start DWCi_NdGetFileListAsync
DWCi_NdGetFileListAsync: ; 0x022F0868
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x1c
	mov r4, r2
	mov r6, r1
	ldr r1, _022F0B14 ; =ov00_02327730
	mov r7, r4, lsl #8
	cmp r7, #0x80
	ldr r2, [r1]
	movlt r7, #0x80
	mov r5, r0
	mov r0, r7
	mov r1, #4
	blx r2
	movs r8, r0
	bne _022F08BC
	ldr r0, _022F0B18 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	add sp, sp, #0x1c
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F08BC:
	add r0, sp, #0x10
	mov r1, r6
	bl DWCi_Ndi_intToStr
	mov r6, r0
	bl DWCi_Ndi_getEncodeLenBASE64
	ldr r1, _022F0B14 ; =ov00_02327730
	add r0, r0, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs sb, r0
	bne _022F0914
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0B18 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	add sp, sp, #0x1c
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F0914:
	add r1, sp, #0x10
	mov r2, r6
	bl DWCi_Ndi_encodeBASE64
	mov r1, #0
	strb r1, [sb, r0]
	add r0, sp, #0x10
	mov r1, r4
	bl DWCi_Ndi_intToStr
	mov r6, r0
	bl DWCi_Ndi_getEncodeLenBASE64
	ldr r1, _022F0B14 ; =ov00_02327730
	add r0, r0, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs sl, r0
	bne _022F0990
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sb
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0B18 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	add sp, sp, #0x1c
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F0990:
	add r1, sp, #0x10
	mov r2, r6
	bl DWCi_Ndi_encodeBASE64
	mov r6, #0
	strb r6, [sl, r0]
	str r7, [sp]
	ldr r2, _022F0B20 ; =ov00_02318308
	add r0, sp, #0xc
	add r1, sp, #8
	mov r3, r8
	str r6, [sp, #4]
	bl SetupHttp
	cmp r0, #0
	bne _022F0A04
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sl
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sb
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, r8
	ldr r1, [r1]
	blx r1
	add sp, sp, #0x1c
	mov r0, r6
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F0A04:
	ldr r0, [sp, #8]
	ldr r1, _022F0B24 ; =ov00_0231A5E4
	mov r2, sb
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F0AC0
	ldr r0, [sp, #8]
	ldr r1, _022F0B28 ; =ov00_0231A5EC
	mov r2, sl
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F0AC0
	ldr r0, [sp, #0xc]
	mov r1, #2
	str r1, [r0, #4]
	ldr r0, [sp, #0xc]
	str r5, [r0, #0x10]
	ldr r0, [sp, #0xc]
	str sb, [r0, #0x1c]
	ldr r0, [sp, #0xc]
	str sl, [r0, #0x20]
	ldr r0, [sp, #0xc]
	str r4, [r0, #0x14]
	ldr r0, [sp, #0xc]
	str r8, [r0, #0x18]
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	bl runHttp
	cmp r0, #0
	addne sp, sp, #0x1c
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sl
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sb
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, r8
	ldr r1, [r1]
	blx r1
	add sp, sp, #0x1c
	mov r0, r6
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F0AC0:
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sl
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, sb
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =ov00_02327744
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	bl freeHttp
	ldr r0, _022F0B18 ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F0B14: .word ov00_02327730
_022F0B18: .word ov00_02327740
_022F0B1C: .word ov00_02327744
_022F0B20: .word ov00_02318308
_022F0B24: .word ov00_0231A5E4
_022F0B28: .word ov00_0231A5EC
	arm_func_end DWCi_NdGetFileListAsync

	arm_func_start Dwci_NdGetFileAsync
Dwci_NdGetFileAsync: ; 0x022F0B2C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x10
	mov sb, r0
	ldr r4, [sb, #0xac]
	mov r8, r1
	mov r7, r3
	cmp r2, r4
	bhs _022F0B64
	ldr r0, _022F0CDC ; =ov00_02327740
	mov r1, #7
	str r1, [r0]
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F0B64:
	bl DWCi_Ndi_strlen
	mov r4, r0
	cmp r4, #0x20
	ble _022F0B8C
	ldr r0, _022F0CDC ; =ov00_02327740
	mov r1, #7
	str r1, [r0]
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F0B8C:
	cmp r4, #0
	movle r6, #0
	ble _022F0BA0
	bl DWCi_Ndi_getEncodeLenBASE64
	mov r6, r0
_022F0BA0:
	ldr r1, _022F0CE0 ; =ov00_02327730
	add r0, r6, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs r5, r0
	bne _022F0BD4
	ldr r0, _022F0CDC ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F0BD4:
	ldr r1, [sb, #0xac]
	ldr r2, _022F0CE4 ; =ov00_02318314
	str r1, [sp]
	add r0, sp, #0xc
	add r1, sp, #8
	mov r3, r8
	str r7, [sp, #4]
	bl SetupHttp
	cmp r0, #0
	bne _022F0C18
	ldr r1, _022F0CE8 ; =ov00_02327744
	mov r0, r5
	ldr r1, [r1]
	blx r1
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F0C18:
	cmp r6, #0
	ble _022F0C50
	mov r0, r5
	mov r1, sb
	mov r2, r4
	bl DWCi_Ndi_encodeBASE64
	mov r1, #0
	strb r1, [r5, r0]
	ldr r0, [sp, #8]
	ldr r1, _022F0CEC ; =ov00_0231A5F0
	mov r2, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F0CA8
_022F0C50:
	ldr r0, [sp, #0xc]
	mov r1, #3
	str r1, [r0, #4]
	ldr r0, [sp, #0xc]
	str r5, [r0, #0x10]
	ldr r1, [sb, #0xac]
	ldr r0, [sp, #0xc]
	str r1, [r0, #0x14]
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	bl runHttp
	cmp r0, #0
	addne sp, sp, #0x10
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldr r1, _022F0CE8 ; =ov00_02327744
	mov r0, r5
	ldr r1, [r1]
	blx r1
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F0CA8:
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	bl freeHttp
	ldr r1, _022F0CE8 ; =ov00_02327744
	mov r0, r5
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0CDC ; =ov00_02327740
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022F0CDC: .word ov00_02327740
_022F0CE0: .word ov00_02327730
_022F0CE4: .word ov00_02318314
_022F0CE8: .word ov00_02327744
_022F0CEC: .word ov00_0231A5F0
	arm_func_end Dwci_NdGetFileAsync

