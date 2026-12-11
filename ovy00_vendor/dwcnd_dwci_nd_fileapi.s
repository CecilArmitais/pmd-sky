	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_fileapi.inc"

	.text

	arm_local_func_start req_callback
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
	ldr r1, _022F03AC ; =DWCi_Ndi_free
	ldr r1, [r1]
	blx r1
_022F02EC:
	ldr r0, [sb, #0x1c]
	cmp r0, #0
	beq _022F0304
	ldr r1, _022F03AC ; =DWCi_Ndi_free
	ldr r1, [r1]
	blx r1
_022F0304:
	ldr r1, _022F03AC ; =DWCi_Ndi_free
	ldr r0, [sb, #0x18]
	ldr r1, [r1]
	blx r1
	b _022F0328
_022F0318:
	ldr r1, _022F03AC ; =DWCi_Ndi_free
	ldr r0, [sb, #0x10]
	ldr r1, [r1]
	blx r1
_022F0328:
	bl DWCi_Ndi_lockGlobal
	ldr r0, _022F03B0 ; =DWCi_Ndi_nhttpid
	mvn r1, #0
	str r1, [r0]
	bl DWCi_Ndi_unlockGlobal
	mov r0, sl
	bl NHTTP_DestroyResponse
	ldr r1, _022F03AC ; =DWCi_Ndi_free
	mov r0, sb
	ldr r1, [r1]
	blx r1
	bl DWCi_Ndi_unprepareHttpCallback
	cmp r4, #0
	ldrne r0, _022F03B4 ; =DWCi_Ndi_error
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
_022F03AC: .word DWCi_Ndi_free
_022F03B0: .word DWCi_Ndi_nhttpid
_022F03B4: .word DWCi_Ndi_error
	arm_func_end req_callback

	arm_local_func_start freeHttp
freeHttp: ; 0x022F03B8
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, r1
	bl NHTTP_DestroyRequest
	bl DWCi_Ndi_unprepareHttpCallback
	ldr r1, _022F03E0 ; =DWCi_Ndi_free
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F03E0: .word DWCi_Ndi_free
	arm_func_end freeHttp

	arm_local_func_start setupHttp
setupHttp: ; 0x022F03E4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	mov r8, r0
	mov r7, r1
	ldr r0, _022F0710 ; =rhgamecode
	ldr r1, _022F0714 ; =userid
	mov r6, r2
	mov r5, r3
	bl DWCi_Ndi_getDSdesc
	cmp r0, #0
	bne _022F0428
	ldr r0, _022F0718 ; =DWCi_Ndi_error
	mov r1, #8
	str r1, [r0]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F0428:
	ldr r1, _022F071C ; =DWCi_Ndi_alloc
	mov r0, #0x24
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs r4, r0
	bne _022F045C
	ldr r0, _022F0718 ; =DWCi_Ndi_error
	mov r1, #1
	str r1, [r0]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F045C:
	ldr r0, _022F0720 ; =DWCi_Ndi_dlcallback
	mov r1, #0
	ldr r0, [r0]
	str r0, [r4, #8]
	str r1, [r4, #0xc]
	bl DWCi_Ndi_prepareHttpCallback
	cmp r0, #0
	bne _022F04A4
	ldr r1, _022F0724 ; =DWCi_Ndi_free
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0718 ; =DWCi_Ndi_error
	mov r1, #2
	str r1, [r0]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F04A4:
	ldr r1, _022F0728 ; =req_callback
	ldr r0, _022F072C ; =DWCi_Ndi_serverURL
	stmia sp, {r1, r4}
	ldr r0, [r0]
	ldr r3, [sp, #0x20]
	mov r2, r5
	mov r1, #1
	bl NHTTP_CreateRequest
	movs r5, r0
	bne _022F04F8
	bl DWCi_Ndi_unprepareHttpCallback
	ldr r1, _022F0724 ; =DWCi_Ndi_free
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0718 ; =DWCi_Ndi_error
	mov r1, #3
	str r1, [r0]
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F04F8:
	ldr r1, _022F0730 ; =ca_array
	str r4, [r8]
	mov r2, #1
	str r5, [r7]
	bl NHTTP_SetCAChain
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0734 ; =ov00_0231A56C
	ldr r2, _022F0738 ; =DWCi_Ndi_userAgent
	mov r0, r5
	bl NHTTP_AddHeaderField
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F073C ; =ov00_0231A578
	ldr r2, _022F0740 ; =DWCi_Ndi_dwcgamecd
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0744 ; =ov00_0231A580
	ldr r2, _022F0710 ; =rhgamecode
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0748 ; =ov00_0231A58C
	ldr r2, _022F074C ; =DWCi_Ndi_password
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r0, _022F0750 ; =DWCi_Ndi_authtoken
	ldr r1, _022F0754 ; =ov00_0231A594
	ldr r2, [r0]
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F0758 ; =ov00_0231A59C
	ldr r2, _022F0714 ; =userid
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
	ldr r1, _022F075C ; =ov00_0231A5A4
	ldr r2, _022F0760 ; =DWCi_Ndi_macaddr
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
	ldr r0, _022F0768 ; =DWCi_Ndi_dlattr
	ldr r2, [r0]
	cmp r2, #0
	beq _022F05FC
	ldr r1, _022F076C ; =ov00_0231A5B4
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F05FC:
	ldr r0, _022F0768 ; =DWCi_Ndi_dlattr
	ldr r2, [r0, #4]
	cmp r2, #0
	beq _022F0620
	ldr r1, _022F0770 ; =ov00_0231A5BC
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F0620:
	ldr r0, _022F0768 ; =DWCi_Ndi_dlattr
	ldr r2, [r0, #8]
	cmp r2, #0
	beq _022F0644
	ldr r1, _022F0774 ; =ov00_0231A5C4
	mov r0, r5
	bl NHTTP_AddPostDataAscii
	cmp r0, #0
	beq _022F06EC
_022F0644:
	ldr r0, _022F0778 ; =DWCi_Ndi_isExistApinfo
	ldr r0, [r0]
	cmp r0, #0
	beq _022F066C
	ldr r1, _022F077C ; =ov00_0231A5CC
	ldr r2, _022F0780 ; =DWCi_Ndi_strApinfo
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
	ldr r2, _022F0718 ; =DWCi_Ndi_error
	mov r3, #7
	mov r0, r4
	mov r1, r5
	str r3, [r2]
	bl freeHttp
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F06AC:
	ldr r0, _022F0784 ; =optionaldatabuf
	mov r1, #0x59
	bl DWCi_Ndi_memclr
	ldr r1, [sp, #0x24]
	ldr r0, _022F0784 ; =optionaldatabuf
	mov r2, r6
	bl DWCi_Ndi_encodeBASE64
	ldr r1, _022F0788 ; =ov00_0231A5D4
	ldr r2, _022F0784 ; =optionaldatabuf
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
	ldr r0, _022F0718 ; =DWCi_Ndi_error
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022F0710: .word rhgamecode
_022F0714: .word userid
_022F0718: .word DWCi_Ndi_error
_022F071C: .word DWCi_Ndi_alloc
_022F0720: .word DWCi_Ndi_dlcallback
_022F0724: .word DWCi_Ndi_free
_022F0728: .word req_callback
_022F072C: .word DWCi_Ndi_serverURL
_022F0730: .word ca_array
_022F0734: .word ov00_0231A56C
_022F0738: .word DWCi_Ndi_userAgent
_022F073C: .word ov00_0231A578
_022F0740: .word DWCi_Ndi_dwcgamecd
_022F0744: .word ov00_0231A580
_022F0748: .word ov00_0231A58C
_022F074C: .word DWCi_Ndi_password
_022F0750: .word DWCi_Ndi_authtoken
_022F0754: .word ov00_0231A594
_022F0758: .word ov00_0231A59C
_022F075C: .word ov00_0231A5A4
_022F0760: .word DWCi_Ndi_macaddr
_022F0764: .word ov00_0231A5AC
_022F0768: .word DWCi_Ndi_dlattr
_022F076C: .word ov00_0231A5B4
_022F0770: .word ov00_0231A5BC
_022F0774: .word ov00_0231A5C4
_022F0778: .word DWCi_Ndi_isExistApinfo
_022F077C: .word ov00_0231A5CC
_022F0780: .word DWCi_Ndi_strApinfo
_022F0784: .word optionaldatabuf
_022F0788: .word ov00_0231A5D4
	arm_func_end setupHttp

	arm_local_func_start runHttp
runHttp: ; 0x022F078C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	bl DWCi_Ndi_lockGlobal
	mov r0, r4
	bl NHTTP_SendRequestAsync
	ldr r1, _022F07E4 ; =DWCi_Ndi_nhttpid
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
	ldr r0, _022F07E8 ; =DWCi_Ndi_error
	mov r1, #3
	str r1, [r0]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F07E4: .word DWCi_Ndi_nhttpid
_022F07E8: .word DWCi_Ndi_error
	arm_func_end runHttp

	arm_func_start DWCi_NdGetFileListNumAsync
DWCi_NdGetFileListNumAsync: ; 0x022F07EC
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	mov ip, #0x80
	mov r4, r0
	str ip, [sp]
	mov ip, #0
	ldr r2, _022F0860 ; =DWCiNd_action_count
	ldr r3, _022F0864 ; =listnumRecvbuf
	add r0, sp, #0xc
	add r1, sp, #8
	str ip, [sp, #4]
	bl setupHttp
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
_022F0860: .word DWCiNd_action_count
_022F0864: .word listnumRecvbuf
	arm_func_end DWCi_NdGetFileListNumAsync

	arm_func_start DWCi_NdGetFileListAsync
DWCi_NdGetFileListAsync: ; 0x022F0868
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x1c
	mov r4, r2
	mov r6, r1
	ldr r1, _022F0B14 ; =DWCi_Ndi_alloc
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
	ldr r0, _022F0B18 ; =DWCi_Ndi_error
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
	ldr r1, _022F0B14 ; =DWCi_Ndi_alloc
	add r0, r0, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs sb, r0
	bne _022F0914
	ldr r1, _022F0B1C ; =DWCi_Ndi_free
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0B18 ; =DWCi_Ndi_error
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
	ldr r1, _022F0B14 ; =DWCi_Ndi_alloc
	add r0, r0, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs sl, r0
	bne _022F0990
	ldr r1, _022F0B1C ; =DWCi_Ndi_free
	mov r0, sb
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =DWCi_Ndi_free
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0B18 ; =DWCi_Ndi_error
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
	ldr r2, _022F0B20 ; =DWCiNd_action_list
	add r0, sp, #0xc
	add r1, sp, #8
	mov r3, r8
	str r6, [sp, #4]
	bl setupHttp
	cmp r0, #0
	bne _022F0A04
	ldr r1, _022F0B1C ; =DWCi_Ndi_free
	mov r0, sl
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =DWCi_Ndi_free
	mov r0, sb
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =DWCi_Ndi_free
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
	ldr r1, _022F0B1C ; =DWCi_Ndi_free
	mov r0, sl
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =DWCi_Ndi_free
	mov r0, sb
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =DWCi_Ndi_free
	mov r0, r8
	ldr r1, [r1]
	blx r1
	add sp, sp, #0x1c
	mov r0, r6
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F0AC0:
	ldr r1, _022F0B1C ; =DWCi_Ndi_free
	mov r0, sl
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =DWCi_Ndi_free
	mov r0, sb
	ldr r1, [r1]
	blx r1
	ldr r1, _022F0B1C ; =DWCi_Ndi_free
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	bl freeHttp
	ldr r0, _022F0B18 ; =DWCi_Ndi_error
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F0B14: .word DWCi_Ndi_alloc
_022F0B18: .word DWCi_Ndi_error
_022F0B1C: .word DWCi_Ndi_free
_022F0B20: .word DWCiNd_action_list
_022F0B24: .word ov00_0231A5E4
_022F0B28: .word ov00_0231A5EC
	arm_func_end DWCi_NdGetFileListAsync

	arm_func_start DWCi_NdGetFileAsync
DWCi_NdGetFileAsync: ; 0x022F0B2C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x10
	mov sb, r0
	ldr r4, [sb, #0xac]
	mov r8, r1
	mov r7, r3
	cmp r2, r4
	bhs _022F0B64
	ldr r0, _022F0CDC ; =DWCi_Ndi_error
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
	ldr r0, _022F0CDC ; =DWCi_Ndi_error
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
	ldr r1, _022F0CE0 ; =DWCi_Ndi_alloc
	add r0, r6, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs r5, r0
	bne _022F0BD4
	ldr r0, _022F0CDC ; =DWCi_Ndi_error
	mov r1, #1
	str r1, [r0]
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F0BD4:
	ldr r1, [sb, #0xac]
	ldr r2, _022F0CE4 ; =DWCiNd_action_contents
	str r1, [sp]
	add r0, sp, #0xc
	add r1, sp, #8
	mov r3, r8
	str r7, [sp, #4]
	bl setupHttp
	cmp r0, #0
	bne _022F0C18
	ldr r1, _022F0CE8 ; =DWCi_Ndi_free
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
	ldr r1, _022F0CE8 ; =DWCi_Ndi_free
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
	ldr r1, _022F0CE8 ; =DWCi_Ndi_free
	mov r0, r5
	ldr r1, [r1]
	blx r1
	ldr r0, _022F0CDC ; =DWCi_Ndi_error
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022F0CDC: .word DWCi_Ndi_error
_022F0CE0: .word DWCi_Ndi_alloc
_022F0CE4: .word DWCiNd_action_contents
_022F0CE8: .word DWCi_Ndi_free
_022F0CEC: .word ov00_0231A5F0
	arm_func_end DWCi_NdGetFileAsync

	.rodata
DWCiNd_action_count:
	.byte 0x59, 0x32, 0x39, 0x31, 0x62, 0x6e, 0x51, 0x2a, 0x00, 0x00, 0x00, 0x00
DWCiNd_action_list:
	.byte 0x62, 0x47, 0x6c, 0x7a, 0x64, 0x41, 0x2a, 0x2a, 0x00, 0x00, 0x00, 0x00
DWCiNd_action_contents:
	.byte 0x59, 0x32, 0x39, 0x75, 0x64, 0x47, 0x56, 0x75, 0x64, 0x48, 0x4d, 0x2a, 0x00, 0x00, 0x00, 0x00

	.data
	.global ca_array
ca_array:
	.word dwci_nd_ca_nasself
ov00_0231A550:
	.byte 0x48, 0x54, 0x54, 0x50, 0x53, 0x54, 0x41, 0x54, 0x55, 0x53, 0x43, 0x4f, 0x44, 0x45, 0x00, 0x00
ov00_0231A560:
	.byte 0x72, 0x65, 0x74, 0x75, 0x72, 0x6e, 0x63, 0x64, 0x00, 0x00, 0x00, 0x00
ov00_0231A56C:
	.byte 0x55, 0x73, 0x65, 0x72, 0x2d, 0x41, 0x67, 0x65, 0x6e, 0x74, 0x00, 0x00
ov00_0231A578:
	.byte 0x67, 0x61, 0x6d, 0x65, 0x63, 0x64, 0x00, 0x00
ov00_0231A580:
	.byte 0x72, 0x68, 0x67, 0x61, 0x6d, 0x65, 0x63, 0x64, 0x00, 0x00, 0x00, 0x00
ov00_0231A58C:
	.byte 0x70, 0x61, 0x73, 0x73, 0x77, 0x64, 0x00, 0x00
ov00_0231A594:
	.byte 0x74, 0x6f, 0x6b, 0x65, 0x6e, 0x00, 0x00, 0x00
ov00_0231A59C:
	.byte 0x75, 0x73, 0x65, 0x72, 0x69, 0x64, 0x00, 0x00
ov00_0231A5A4:
	.byte 0x6d, 0x61, 0x63, 0x61, 0x64, 0x72, 0x00, 0x00
ov00_0231A5AC:
	.byte 0x61, 0x63, 0x74, 0x69, 0x6f, 0x6e, 0x00, 0x00
ov00_0231A5B4:
	.byte 0x61, 0x74, 0x74, 0x72, 0x31, 0x00, 0x00, 0x00
ov00_0231A5BC:
	.byte 0x61, 0x74, 0x74, 0x72, 0x32, 0x00, 0x00, 0x00
ov00_0231A5C4:
	.byte 0x61, 0x74, 0x74, 0x72, 0x33, 0x00, 0x00, 0x00
ov00_0231A5CC:
	.byte 0x61, 0x70, 0x69, 0x6e, 0x66, 0x6f, 0x00, 0x00
ov00_0231A5D4:
	.byte 0x6f, 0x70, 0x74, 0x69, 0x6f, 0x6e, 0x61, 0x6c, 0x6c, 0x6f, 0x67, 0x64, 0x61, 0x74, 0x61, 0x00
ov00_0231A5E4:
	.byte 0x6f, 0x66, 0x66, 0x73, 0x65, 0x74, 0x00, 0x00
ov00_0231A5EC:
	.byte 0x6e, 0x75, 0x6d, 0x00
ov00_0231A5F0:
	.byte 0x63, 0x6f, 0x6e, 0x74, 0x65, 0x6e, 0x74, 0x73, 0x00, 0x00, 0x00, 0x00

	.bss

rhgamecode:
	.space 0xC
userid:
	.space 0x18
optionaldatabuf:
	.space 0x5C
listnumRecvbuf:
	.space 0x80
