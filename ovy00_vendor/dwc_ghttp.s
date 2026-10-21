	.include "asm/macros.inc"
	.include "include/dwc_ghttp.inc"

	.text

	arm_func_start DWC_InitGHTTP
DWC_InitGHTTP: ; 0x022ECDF0
	stmdb sp!, {r3, lr}
	bl ghttpStartup
	ldr r1, _022ECE10 ; =ov00_023276CC
	mov r0, #1
	ldr r2, [r1, #4]
	add r2, r2, #1
	str r2, [r1, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022ECE10: .word ov00_023276CC
	arm_func_end DWC_InitGHTTP

	arm_func_start DWC_ShutdownGHTTP
DWC_ShutdownGHTTP: ; 0x022ECE14
	stmdb sp!, {r3, lr}
	ldr r0, _022ECE50 ; =ov00_023276CC
	ldr r0, [r0, #4]
	cmp r0, #0
	movle r0, #1
	ldmleia sp!, {r3, pc}
	bl ghttpCleanup
	ldr r0, _022ECE50 ; =ov00_023276CC
	ldr r1, [r0, #4]
	subs r1, r1, #1
	str r1, [r0, #4]
	bne _022ECE48
	bl DWCi_RemoveAllDWCGHTTPParamEntry
_022ECE48:
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022ECE50: .word ov00_023276CC
	arm_func_end DWC_ShutdownGHTTP

	arm_func_start DWC_ProcessGHTTP
DWC_ProcessGHTTP: ; 0x022ECE54
	stmdb sp!, {r3, lr}
	bl DWCi_IsError
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	bl ghttpThink
	mov r0, #1
	ldmia sp!, {r3, pc}
	arm_func_end DWC_ProcessGHTTP

	arm_func_start GHTTPCompletedCallback
GHTTPCompletedCallback: ; 0x022ECE74
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r4, [sp, #0x18]
	mov r7, r1
	ldr r5, [r4, #4]
	ldr r6, [r4, #0xc]
	cmp r5, #0
	beq _022ECECC
	cmp r7, #0
	bne _022ECEB0
	mov r1, r3
	mov r0, r2
	ldr r3, [r4]
	mov r2, r7
	blx r5
	b _022ECECC
_022ECEB0:
	mov r0, r7
	bl DWCi_HandleGHTTPError
	mov r0, #0
	ldr r3, [r4]
	mov r1, r0
	mov r2, r7
	blx r5
_022ECECC:
	cmp r7, #0
	bne _022ECEDC
	cmp r6, #1
	bne _022ECEF8
_022ECEDC:
	ldr r1, [r4, #0x10]
	cmp r1, #0
	moveq r6, #1
	beq _022ECEF8
	mov r0, #4
	mov r2, #0
	bl DWC_Free
_022ECEF8:
	mov r0, r4
	bl DWCi_RemoveDWCGHTTPParamEntry
	cmp r6, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GHTTPCompletedCallback

	arm_func_start GHTTPProgressCallback
GHTTPProgressCallback: ; 0x022ECF10
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r4, [sp, #0x18]
	ldr lr, [r4, #8]
	cmp lr, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	ldr ip, [sp, #0x14]
	mov r0, r1
	str ip, [sp]
	mov r1, r2
	mov r2, r3
	ldr ip, [r4]
	ldr r3, [sp, #0x10]
	str ip, [sp, #4]
	blx lr
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end GHTTPProgressCallback

	arm_func_start DWCi_GHTTPGetEx
DWCi_GHTTPGetEx: ; 0x022ECF58
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x28
	ldr sb, [sp, #0x4c]
	ldr r8, [sp, #0x50]
	mov r5, r0
	mov r4, r1
	mov r7, r2
	mov sl, r3
	mov r6, #0
	bl DWCi_IsError
	cmp r0, #0
	addne sp, sp, #0x28
	mvnne r0, #7
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [sp, #0x48]
	add r0, sp, #0x18
	str r8, [sp, #0x18]
	str sb, [sp, #0x1c]
	str r1, [sp, #0x20]
	str r7, [sp, #0x24]
	bl DWCi_AppendDWCGHTTPParam
	movs r7, r0
	bne _022ECFDC
	mvn r0, #4
	bl DWCi_HandleGHTTPError
	mov r0, r6
	mov r1, r0
	mov r3, r8
	sub r2, r0, #5
	blx sb
	add sp, sp, #0x28
	mvn r0, #4
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022ECFDC:
	cmp r4, #0
	ble _022ED02C
	mov r1, r4
	mov r0, #4
	bl DWC_Alloc
	movs r6, r0
	bne _022ED028
	mvn r0, #4
	bl DWCi_HandleGHTTPError
	mov r0, #0
	mov r1, r0
	mov r3, r8
	sub r2, r0, #5
	blx sb
	mov r0, r7
	bl DWCi_RemoveDWCGHTTPParamEntry
	add sp, sp, #0x28
	mvn r0, #4
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022ED028:
	str r6, [r7, #0x10]
_022ED02C:
	cmp sl, #0
	mov r1, #0
	beq _022ED06C
	ldr r0, [sl]
	ldr r2, _022ED0F4 ; =GHTTPProgressCallback
	stmia sp, {r0, r1}
	str r1, [sp, #8]
	str r2, [sp, #0xc]
	ldr r0, _022ED0F8 ; =GHTTPCompletedCallback
	mov r2, r6
	str r0, [sp, #0x10]
	mov r0, r5
	mov r3, r4
	str r7, [sp, #0x14]
	bl ghttpGetExA
	b _022ED09C
_022ED06C:
	str r1, [sp]
	str r1, [sp, #4]
	ldr r2, _022ED0F4 ; =GHTTPProgressCallback
	str r1, [sp, #8]
	str r2, [sp, #0xc]
	ldr r0, _022ED0F8 ; =GHTTPCompletedCallback
	mov r2, r6
	str r0, [sp, #0x10]
	mov r0, r5
	mov r3, r4
	str r7, [sp, #0x14]
	bl ghttpGetExA
_022ED09C:
	mov r4, r0
	cmp r4, #0
	bge _022ED0E4
	mov r0, r4
	bl DWCi_HandleGHTTPError
	mov r0, #0
	mov r1, r0
	mov r2, r4
	mov r3, r8
	blx sb
	ldr r1, [r7, #0x10]
	cmp r1, #0
	beq _022ED0DC
	mov r0, #4
	mov r2, #0
	bl DWC_Free
_022ED0DC:
	mov r0, r7
	bl DWCi_RemoveDWCGHTTPParamEntry
_022ED0E4:
	mov r0, r4
	str r4, [r7, #0x14]
	add sp, sp, #0x28
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022ED0F4: .word GHTTPProgressCallback
_022ED0F8: .word GHTTPCompletedCallback
	arm_func_end DWCi_GHTTPGetEx

	arm_func_start DWC_GetGHTTPDataEx
DWC_GetGHTTPDataEx: ; 0x022ED0FC
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	ldr lr, [sp, #0x10]
	ldr ip, [sp, #0x14]
	stmia sp, {r3, lr}
	mov r3, #0
	str ip, [sp, #8]
	bl DWCi_GHTTPGetEx
	add sp, sp, #0xc
	ldmia sp!, {pc}
	arm_func_end DWC_GetGHTTPDataEx

	arm_func_start DWC_CancelGHTTPRequest
DWC_CancelGHTTPRequest: ; 0x022ED124
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl ghttpCancelRequest
	mov r0, r4
	bl DWCi_FindDWCGHTTPParamEntryByReq
	movs r4, r0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #0x10]
	cmp r1, #0
	beq _022ED158
	mov r0, #4
	mov r2, #0
	bl DWC_Free
_022ED158:
	mov r0, r4
	bl DWCi_RemoveDWCGHTTPParamEntry
	ldmia sp!, {r4, pc}
	arm_func_end DWC_CancelGHTTPRequest

	arm_func_start DWCi_HandleGHTTPError
DWCi_HandleGHTTPError: ; 0x022ED164
	stmdb sp!, {r4, lr}
	movs r4, r0
	mov r0, #7
	ldr r1, _022ED2A4 ; =0xFFFE8130
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	add r2, r4, #7
	cmp r2, #0x1a
	addls pc, pc, r2, lsl #2
	b _022ED298
_022ED18C: ; jump table
	b _022ED1F8 ; case 0
	b _022ED200 ; case 1
	b _022ED20C ; case 2
	b _022ED214 ; case 3
	b _022ED214 ; case 4
	b _022ED214 ; case 5
	b _022ED21C ; case 6
	b _022ED298 ; case 7
	b _022ED228 ; case 8
	b _022ED234 ; case 9
	b _022ED23C ; case 10
	b _022ED248 ; case 11
	b _022ED250 ; case 12
	b _022ED258 ; case 13
	b _022ED260 ; case 14
	b _022ED268 ; case 15
	b _022ED268 ; case 16
	b _022ED268 ; case 17
	b _022ED258 ; case 18
	b _022ED258 ; case 19
	b _022ED274 ; case 20
	b _022ED274 ; case 21
	b _022ED27C ; case 22
	b _022ED288 ; case 23
	b _022ED290 ; case 24
	b _022ED298 ; case 25
	b _022ED228 ; case 26
_022ED1F8:
	sub r1, r1, #0x320
	b _022ED298
_022ED200:
	ldr r2, _022ED2A8 ; =0xFFFFFCD6
	add r1, r1, r2
	b _022ED298
_022ED20C:
	sub r1, r1, #0x348
	b _022ED298
_022ED214:
	sub r1, r1, #0x334
	b _022ED298
_022ED21C:
	ldr r2, _022ED2AC ; =0xFFFFFCC2
	add r1, r1, r2
	b _022ED298
_022ED228:
	sub r1, r1, #1
	mov r0, #9
	b _022ED298
_022ED234:
	sub r1, r1, #0x348
	b _022ED298
_022ED23C:
	ldr r2, _022ED2B0 ; =0xFFFFFCAE
	add r1, r1, r2
	b _022ED298
_022ED248:
	sub r1, r1, #0x1e
	b _022ED298
_022ED250:
	sub r1, r1, #0x32
	b _022ED298
_022ED258:
	sub r1, r1, #0x14
	b _022ED298
_022ED260:
	sub r1, r1, #0x35c
	b _022ED298
_022ED268:
	ldr r2, _022ED2B4 ; =0xFFFFFC9A
	add r1, r1, r2
	b _022ED298
_022ED274:
	sub r1, r1, #0x370
	b _022ED298
_022ED27C:
	ldr r2, _022ED2B8 ; =0xFFFFFC86
	add r1, r1, r2
	b _022ED298
_022ED288:
	sub r1, r1, #0x384
	b _022ED298
_022ED290:
	ldr r2, _022ED2BC ; =0xFFFFFC72
	add r1, r1, r2
_022ED298:
	bl DWCi_SetError
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022ED2A4: .word 0xFFFE8130
_022ED2A8: .word 0xFFFFFCD6
_022ED2AC: .word 0xFFFFFCC2
_022ED2B0: .word 0xFFFFFCAE
_022ED2B4: .word 0xFFFFFC9A
_022ED2B8: .word 0xFFFFFC86
_022ED2BC: .word 0xFFFFFC72
	arm_func_end DWCi_HandleGHTTPError

	arm_func_start DWCi_AppendDWCGHTTPParam
DWCi_AppendDWCGHTTPParam: ; 0x022ED2C0
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #4
	mov r1, #0x1c
	bl DWC_Alloc
	movs ip, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldmia r4, {r0, r1, r2, r3}
	stmia ip, {r0, r1, r2, r3}
	mov r0, #0
	str r0, [ip, #0x18]
	ldr r1, _022ED318 ; =ov00_023276CC
	str r0, [ip, #0x10]
	ldr r0, [r1]
	cmp r0, #0
	moveq r0, ip
	streq ip, [r1]
	strne r0, [ip, #0x18]
	movne r0, ip
	strne ip, [r1]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022ED318: .word ov00_023276CC
	arm_func_end DWCi_AppendDWCGHTTPParam

	arm_func_start DWCi_RemoveDWCGHTTPParamEntry
DWCi_RemoveDWCGHTTPParamEntry: ; 0x022ED31C
	stmdb sp!, {r4, lr}
	ldr r1, _022ED39C ; =ov00_023276CC
	ldr r1, [r1]
	cmp r1, #0
	ldmeqia sp!, {r4, pc}
	cmp r1, r0
	bne _022ED354
	mov r0, #4
	mov r2, #0
	ldr r4, [r1, #0x18]
	bl DWC_Free
	ldr r0, _022ED39C ; =ov00_023276CC
	str r4, [r0]
	ldmia sp!, {r4, pc}
_022ED354:
	ldr r2, [r1, #0x18]
	cmp r2, #0
	ldmeqia sp!, {r4, pc}
_022ED360:
	cmp r2, r0
	movne r1, r2
	bne _022ED38C
	ldr ip, [r1, #0x18]
	mov r0, #4
	ldr r3, [ip, #0x18]
	mov r2, #0
	str r3, [r1, #0x18]
	mov r1, ip
	bl DWC_Free
	ldmia sp!, {r4, pc}
_022ED38C:
	ldr r2, [r2, #0x18]
	cmp r2, #0
	bne _022ED360
	ldmia sp!, {r4, pc}
	.align 2, 0
_022ED39C: .word ov00_023276CC
	arm_func_end DWCi_RemoveDWCGHTTPParamEntry

	arm_func_start DWCi_FindDWCGHTTPParamEntryByReq
DWCi_FindDWCGHTTPParamEntryByReq: ; 0x022ED3A0
	ldr r1, _022ED3C8 ; =ov00_023276CC
	ldr r2, [r1]
	b _022ED3B0
_022ED3AC:
	ldr r2, [r2, #0x18]
_022ED3B0:
	cmp r2, #0
	ldrne r1, [r2, #0x14]
	cmpne r1, r0
	bne _022ED3AC
	mov r0, r2
	bx lr
	.align 2, 0
_022ED3C8: .word ov00_023276CC
	arm_func_end DWCi_FindDWCGHTTPParamEntryByReq

	arm_func_start DWCi_RemoveAllDWCGHTTPParamEntry
DWCi_RemoveAllDWCGHTTPParamEntry: ; 0x022ED3CC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r0, _022ED438 ; =ov00_023276CC
	ldr r8, [r0]
	cmp r8, #0
	beq _022ED428
	mov r7, #4
	mov r6, #0
	mov r5, r7
	mov r4, r6
_022ED3F0:
	mov sb, r8
	ldr r1, [sb, #0x10]
	ldr r8, [r8, #0x18]
	cmp r1, #0
	beq _022ED410
	mov r0, r7
	mov r2, r6
	bl DWC_Free
_022ED410:
	mov r0, r5
	mov r1, sb
	mov r2, r4
	bl DWC_Free
	cmp r8, #0
	bne _022ED3F0
_022ED428:
	ldr r0, _022ED438 ; =ov00_023276CC
	mov r1, #0
	str r1, [r0]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022ED438: .word ov00_023276CC
	arm_func_end DWCi_RemoveAllDWCGHTTPParamEntry

