	.include "asm/macros.inc"
	.include "include/overlay_00_022E0E54.inc"

	.text

	arm_func_start DWCi_NdAlloc
DWCi_NdAlloc: ; 0x022E0E54
	ldr ip, _022E0E68 ; =DWC_AllocEx
	mov r2, r1
	mov r1, r0
	mov r0, #6
	bx ip
	.align 2, 0
_022E0E68: .word DWC_AllocEx
	arm_func_end DWCi_NdAlloc

	arm_func_start DWCi_NdFree
DWCi_NdFree: ; 0x022E0E6C
	ldr ip, _022E0E80 ; =DWC_Free
	mov r1, r0
	mov r0, #6
	mov r2, #0
	bx ip
	.align 2, 0
_022E0E80: .word DWC_Free
	arm_func_end DWCi_NdFree

	arm_func_start DWCi_NdCallback
DWCi_NdCallback: ; 0x022E0E84
	stmdb sp!, {r4, r5, r6, lr}
	movs r5, r1
	mov r6, r0
	mov r4, r2
	bne _022E0EAC
	ldr r3, _022E0F64 ; =ov00_02326D84
	ldr r3, [r3]
	ldr r3, [r3]
	blx r3
	ldmia sp!, {r4, r5, r6, pc}
_022E0EAC:
	cmp r5, #8
	addls pc, pc, r5, lsl #2
	b _022E0F40
_022E0EB8: ; jump table
	b _022E0F40 ; case 0
	b _022E0EDC ; case 1
	b _022E0EEC ; case 2
	b _022E0EF4 ; case 3
	b _022E0F04 ; case 4
	b _022E0F14 ; case 5
	b _022E0F44 ; case 6
	b _022E0F28 ; case 7
	b _022E0F30 ; case 8
_022E0EDC:
	ldr r1, _022E0F68 ; =0xFFFF86E7
	mov r0, #9
	bl DWCi_SetError
	b _022E0F44
_022E0EEC:
	bl OS_Terminate
	b _022E0F44
_022E0EF4:
	ldr r1, _022E0F6C ; =0xFFFF86D4
	mov r0, #0xf
	bl DWCi_SetError
	b _022E0F44
_022E0F04:
	ldr r1, _022E0F70 ; =0xFFFF86CA
	mov r0, #0xe
	bl DWCi_SetError
	b _022E0F44
_022E0F14:
	ldr r1, _022E0F74 ; =0xFFFF86E8
	mov r0, #0xe
	sub r1, r1, r4
	bl DWCi_SetError
	b _022E0F44
_022E0F28:
	bl OS_Terminate
	b _022E0F44
_022E0F30:
	ldr r1, _022E0F78 ; =0xFFFF86DF
	mov r0, #9
	bl DWCi_SetError
	b _022E0F44
_022E0F40:
	bl OS_Terminate
_022E0F44:
	ldr r1, _022E0F64 ; =ov00_02326D84
	mov r0, r6
	ldr r2, [r1]
	mov r1, r5
	ldr r3, [r2]
	mov r2, r4
	blx r3
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E0F64: .word ov00_02326D84
_022E0F68: .word 0xFFFF86E7
_022E0F6C: .word 0xFFFF86D4
_022E0F70: .word 0xFFFF86CA
_022E0F74: .word 0xFFFF86E8
_022E0F78: .word 0xFFFF86DF
	arm_func_end DWCi_NdCallback

	arm_func_start DWCi_NdCleanupCallback
DWCi_NdCleanupCallback: ; 0x022E0F7C
	stmdb sp!, {r4, lr}
	ldr r0, _022E0FBC ; =ov00_02326D84
	ldr r0, [r0]
	add r0, r0, #0x9c0
	bl OS_JoinThread
	ldr r0, _022E0FBC ; =ov00_02326D84
	ldr r0, [r0]
	ldr r4, [r0, #4]
	bl DWCi_NdFree
	ldr r0, _022E0FBC ; =ov00_02326D84
	mov r1, #0
	str r1, [r0]
	cmp r4, #0
	ldmeqia sp!, {r4, pc}
	blx r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E0FBC: .word ov00_02326D84
	arm_func_end DWCi_NdCleanupCallback

	arm_func_start Dwci_SvlTokenWaitThread
Dwci_SvlTokenWaitThread: ; 0x022E0FC0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x2a0
	mov r7, #0
	mov r6, #6
	mvn r5, #0
	mov r4, #0x64
_022E0FD8:
	bl DWC_SVLProcess
	cmp r0, #3
	bne _022E10F4
	ldr r0, _022E1160 ; =ov00_02326D84
	ldr r5, [r0]
	add r0, r5, #0x50
	bl strlen
	mov r4, r0
	ldr r0, _022E1164 ; =ov00_0231A154
	bl strlen
	add r0, r4, r0
	cmp r0, #0xff
	bls _022E1024
	mov r1, #8
	sub r2, r1, #9
	mov r0, #0
	bl DWCi_NdCallback
	add sp, sp, #0x2a0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E1024:
	ldr r2, _022E1168 ; =ov00_0231A168
	add r0, sp, #0x1a0
	add r3, r5, #0x50
	mov r1, #0x100
	bl OS_SNPrintf
	ldr r0, _022E1160 ; =ov00_02326D84
	ldr r4, [r0]
	add r0, r4, #0x91
	bl strlen
	mov r1, r0
	add r2, sp, #0x10
	add r0, r4, #0x91
	mov r3, #0x190
	bl DWC_Auth_Base64Encode
	cmp r0, #0
	bge _022E107C
	mov r1, #8
	sub r2, r1, #9
	mov r0, #0
	bl DWCi_NdCallback
	add sp, sp, #0x2a0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E107C:
	ldr r0, _022E1160 ; =ov00_02326D84
	ldr r4, _022E116C ; =DWCi_NdCallback
	ldr r2, [r0]
	ldr r0, _022E1170 ; =DWCi_NdAlloc
	add r1, r2, #8
	str r1, [sp]
	add r1, r2, #0x28
	str r1, [sp, #4]
	ldr r1, _022E1174 ; =DWCi_NdFree
	add r2, sp, #0x1a0
	add r3, sp, #0x10
	str r4, [sp, #8]
	bl DWCi_NdStartup
	cmp r0, #0
	mov r0, #0
	bne _022E10D0
	mov r1, #8
	sub r2, r1, #9
	bl DWCi_NdCallback
	add sp, sp, #0x2a0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E10D0:
	ldr r1, _022E1160 ; =ov00_02326D84
	mov r4, #1
	ldr r3, [r1]
	mov r1, r0
	sub r2, r0, #1
	str r4, [r3, #0x48]
	bl DWCi_NdCallback
	add sp, sp, #0x2a0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E10F4:
	cmp r0, #4
	bne _022E1134
	add r0, sp, #0xc
	bl DWC_GetLastError
	ldr r1, [sp, #0xc]
	mov r0, #0xe
	bl DWCi_SetError
	ldr r0, _022E1160 ; =ov00_02326D84
	mov r1, #3
	ldr r0, [r0]
	sub r2, r1, #4
	ldr r3, [r0]
	mov r0, #0
	blx r3
	add sp, sp, #0x2a0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E1134:
	cmp r0, #5
	bne _022E114C
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl DWCi_NdCallback
_022E114C:
	mov r0, r4
	bl OS_Sleep
	b _022E0FD8
_022E1158:
	add sp, sp, #0x2a0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022E1160: .word ov00_02326D84
_022E1164: .word ov00_0231A154
_022E1168: .word ov00_0231A168
_022E116C: .word DWCi_NdCallback
_022E1170: .word DWCi_NdAlloc
_022E1174: .word DWCi_NdFree
	arm_func_end Dwci_SvlTokenWaitThread

	arm_func_start DWC_NdInitAsync
DWC_NdInitAsync: ; 0x022E1178
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl DWCi_IsError
	cmp r0, #0
	addne sp, sp, #8
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, #0xa80
	mov r1, #0x20
	bl DWCi_NdAlloc
	ldr r2, _022E1284 ; =ov00_02326D84
	mov r1, #0
	str r0, [r2]
	str r1, [r0, #0x48]
	ldr r0, [r2]
	mov r2, #0xa80
	bl MI_CpuFill8
	ldr r0, _022E1284 ; =ov00_02326D84
	mov r1, r5
	ldr r3, [r0]
	mov r2, #0x1f
	str r6, [r3]
	ldr r0, [r0]
	add r0, r0, #8
	bl strncpy
	ldr r0, _022E1284 ; =ov00_02326D84
	mov r1, r4
	ldr r0, [r0]
	mov r2, #0x1f
	add r0, r0, #0x28
	bl strncpy
	ldr r1, _022E1284 ; =ov00_02326D84
	ldr r0, _022E1288 ; =ov00_0231A17C
	ldr r1, [r1]
	add r1, r1, #0x4c
	bl DWC_SVLGetTokenAsync
	cmp r0, #0
	bne _022E123C
	ldr r0, _022E1284 ; =ov00_02326D84
	ldr r0, [r0]
	bl DWCi_NdFree
	ldr r1, _022E1284 ; =ov00_02326D84
	mov r0, #0
	str r0, [r1]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
_022E123C:
	ldr r0, _022E1284 ; =ov00_02326D84
	mov r2, #0x800
	ldr r3, [r0]
	ldr r1, _022E128C ; =Dwci_SvlTokenWaitThread
	str r2, [sp]
	mov ip, #0x10
	add r0, r3, #0x9c0
	add r3, r3, #0x9c0
	mov r2, #0
	str ip, [sp, #4]
	bl OS_CreateThread
	ldr r0, _022E1284 ; =ov00_02326D84
	ldr r0, [r0]
	add r0, r0, #0x9c0
	bl OS_WakeupThreadDirect
	mov r0, #1
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E1284: .word ov00_02326D84
_022E1288: .word ov00_0231A17C
_022E128C: .word Dwci_SvlTokenWaitThread
	arm_func_end DWC_NdInitAsync

	arm_func_start DWC_NdCleanupAsync
DWC_NdCleanupAsync: ; 0x022E1290
	stmdb sp!, {r3, lr}
	ldr r1, _022E12D4 ; =ov00_02326D84
	ldr r2, [r1]
	cmp r2, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	str r0, [r2, #4]
	ldr r0, [r1]
	ldr r0, [r0, #0x48]
	cmp r0, #0
	bne _022E12C4
	bl DWCi_NdCleanupCallback
	b _022E12CC
_022E12C4:
	ldr r0, _022E12D8 ; =DWCi_NdCleanupCallback
	bl DWCi_NdCleanupAsync
_022E12CC:
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E12D4: .word ov00_02326D84
_022E12D8: .word DWCi_NdCleanupCallback
	arm_func_end DWC_NdCleanupAsync

	arm_func_start DWC_NdSetAttr
DWC_NdSetAttr: ; 0x022E12DC
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl DWCi_IsError
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl DWCi_NdSetAttr
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWC_NdSetAttr

	arm_func_start DWC_NdGetFileListNumAsync
DWC_NdGetFileListNumAsync: ; 0x022E1310
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl DWCi_IsError
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r4, pc}
	mov r0, r4
	bl Dwci_NdGetFileListNumAsync
	ldmia sp!, {r4, pc}
	arm_func_end DWC_NdGetFileListNumAsync

	arm_func_start DWC_NdGetFileListAsync
DWC_NdGetFileListAsync: ; 0x022E1334
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl DWCi_IsError
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, #0xb0
	mul r2, r4, r0
	mov r0, r6
	mov r1, #0
	bl MI_CpuFill8
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl Dwci_NdGetFileListAsync
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWC_NdGetFileListAsync

	arm_func_start Dwc_NdGetFileAsync
Dwc_NdGetFileAsync: ; 0x022E137C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl DWCi_IsError
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r1, r5
	mov r2, r4
	mov r3, #0
	bl Dwci_NdGetFileAsync
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end Dwc_NdGetFileAsync

	arm_func_start DWC_NdCancelAsync
DWC_NdCancelAsync: ; 0x022E13B4
	stmdb sp!, {r3, lr}
	bl DWCi_IsError
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_NdCancelAsync
	ldmia sp!, {r3, pc}
	arm_func_end DWC_NdCancelAsync

	arm_func_start DWC_SetCommonKeyValueString
DWC_SetCommonKeyValueString: ; 0x022E13D0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0xc
	stmia sp, {r0, r3}
	mov r4, r2
	str r1, [sp, #8]
	ldr r2, _022E1404 ; =ov00_0231A184
	mov r0, r4
	mov r1, #0x1000
	bl OS_SNPrintf
	mov r0, r4
	bl strlen
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022E1404: .word ov00_0231A184
	arm_func_end DWC_SetCommonKeyValueString

	arm_func_start DWC_AddCommonKeyValueString
DWC_AddCommonKeyValueString: ; 0x022E1408
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r2
	mov r7, r0
	mov r6, r1
	mov r4, r3
	mov r0, r5
	mov r1, #0
	bl strchr
	mov r2, r0
	mov r0, r7
	mov r1, r6
	mov r3, r4
	bl DWC_SetCommonKeyValueString
	mov r0, r5
	bl strlen
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end DWC_AddCommonKeyValueString

	arm_func_start Dwc_GetCommonValueString
Dwc_GetCommonValueString: ; 0x022E1448
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r4, r1
	mov r7, r0
	mov r6, r3
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r2
	mov r1, r6
	bl strchr
	movs r5, r0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022E1478:
	mov r0, r7
	bl strlen
	mov r2, r0
	mov r1, r7
	add r0, r5, #1
	bl strncmp
	cmp r0, #0
	bne _022E14B0
	mov r0, r7
	bl strlen
	add r0, r0, r5
	ldrsb r0, [r0, #1]
	cmp r6, r0
	beq _022E14E4
_022E14B0:
	mov r1, r6
	add r0, r5, #1
	bl strchr
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r1, r6
	add r0, r0, #1
	bl strchr
	movs r5, r0
	bne _022E1478
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022E14E4:
	mov r1, r6
	add r0, r5, #1
	bl strchr
	movs r5, r0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r1, r6
	add r0, r5, #1
	bl strchr
	cmp r0, #0
	addne r1, r5, #1
	subne r6, r0, r1
	bne _022E1524
	add r0, r5, #1
	bl strlen
	mov r6, r0
_022E1524:
	mov r0, r4
	mov r2, r6
	add r1, r5, #1
	bl strncpy
	mov r1, #0
	mov r0, r6
	strb r1, [r4, r6]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end Dwc_GetCommonValueString

	arm_func_start Dwci_GetMathRand32
Dwci_GetMathRand32: ; 0x022E1544
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _022E1650 ; =ov00_02326D88
	mov r4, r0
	ldr r0, [r1, #4]
	ldr r2, [r1]
	cmp r0, #0
	cmpeq r2, #0
	mov r0, #0
	bne _022E1608
	ldr r2, [r1, #0xc]
	ldr r3, [r1, #8]
	cmp r2, r0
	cmpeq r3, r0
	bne _022E1608
	ldr r2, [r1, #0x14]
	ldr r1, [r1, #0x10]
	cmp r2, r0
	cmpeq r1, r0
	bne _022E1608
	add r0, sp, #0
	bl OS_GetMacAddress
	bl OS_GetTick
	mov r2, r1, lsl #0x18
	ldr ip, [sp]
	ldr r3, [sp, #4]
	mov lr, ip, lsr #0x18
	orr lr, lr, r3, lsl #8
	mvn r1, #0xff000000
	and r1, lr, r1
	orr lr, r1, r0, lsl #24
	mov ip, #0
	orr r2, r2, r0, lsr #8
	and r1, ip, r3, lsr #24
	orr r2, r1, r2
	ldr r0, _022E1654 ; =ov00_02326D88
	add r1, sp, #0
	str lr, [sp]
	str r2, [sp, #4]
	ldmia r1, {r2, r3}
	stmia r0, {r2, r3}
	ldr r1, _022E1658 ; =0x6C078965
	ldr r0, _022E1650 ; =ov00_02326D88
	ldr r2, _022E165C ; =0x5D588B65
	str r1, [r0, #8]
	ldr r1, _022E1660 ; =0x00269EC3
	str r2, [r0, #0xc]
	str r1, [r0, #0x10]
	str ip, [r0, #0x14]
_022E1608:
	ldr r1, _022E1650 ; =ov00_02326D88
	ldr r2, [r1]
	ldmib r1, {r0, r3}
	umull lr, ip, r3, r2
	mla ip, r3, r0, ip
	ldr r0, [r1, #0xc]
	ldr r3, [r1, #0x10]
	mla ip, r0, r2, ip
	ldr r0, [r1, #0x14]
	adds r2, r3, lr
	adc r0, r0, ip
	str r2, [r1]
	str r0, [r1, #4]
	cmp r4, #0
	umullne r2, r1, r0, r4
	movne r0, r1
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E1650: .word ov00_02326D88
_022E1654: .word ov00_02326D88
_022E1658: .word 0x6C078965
_022E165C: .word 0x5D588B65
_022E1660: .word 0x00269EC3
	arm_func_end Dwci_GetMathRand32

	arm_func_start DWCi_WStrLen
DWCi_WStrLen: ; 0x022E1664
	ldrh r1, [r0]
	mov r2, #0
	cmp r1, #0
	beq _022E1688
_022E1674:
	add r2, r2, #1
	mov r1, r2, lsl #1
	ldrh r1, [r0, r1]
	cmp r1, #0
	bne _022E1674
_022E1688:
	mov r0, r2
	bx lr
	arm_func_end DWCi_WStrLen

	arm_func_start Dwc_InitFriendsMatch
Dwc_InitFriendsMatch: ; 0x022E1690
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x10
	ldr ip, _022E18F4 ; =ov00_02326DA0
	mov r6, r1
	mov r5, r2
	mov r4, r3
	str r0, [ip]
	bl DWC_ClearError
	ldr r0, _022E18F4 ; =ov00_02326DA0
	mov r2, #0
	ldr r1, [r0]
	ldr r3, _022E18F8 ; =DWCi_GT2ConnectedCallback
	str r2, [r1]
	ldr r1, [r0]
	ldr r2, _022E18FC ; =Dwci_GT2ReceivedCallback
	str r3, [r1, #4]
	ldr r1, [r0]
	ldr ip, [sp, #0x24]
	str r2, [r1, #8]
	cmp ip, #0
	ldr r2, [r0]
	ldr r3, _022E1900 ; =Dwci_GT2ClosedCallback
	ldr r1, _022E1904 ; =Dwci_GT2PingCallback
	str r3, [r2, #0xc]
	ldr r0, [r0]
	ldr r3, [sp, #0x28]
	str r1, [r0, #0x10]
	ldr r0, _022E18F4 ; =ov00_02326DA0
	moveq ip, #0x2000
	ldr r0, [r0]
	cmp r3, #0
	str ip, [r0, #0x14]
	moveq r3, #0x2000
	ldr r1, _022E18F4 ; =ov00_02326DA0
	mov r0, #0
	ldr r2, [r1]
	ldr ip, _022E1908 ; =ov00_02328A18
	str r3, [r2, #0x18]
	ldr r2, [r1]
	ldr r3, _022E190C ; =ov00_02328B18
	str r0, [r2, #0x1c]
	ldr r2, [r1]
	str r6, [r2, #0x20]
	ldr r2, [r1]
	str r0, [r2, #0x24]
	ldr r2, [r1]
	str r0, [r2, #0x28]
	ldr r2, [r1]
	strb r0, [r2, #0x2c]
	ldr r2, [r1]
	strb r0, [r2, #0x2d]
	ldr r2, [r1]
	str r0, [r2, #0x64]
	ldr r2, [r1]
	str ip, [r2, #0x68]
	ldr r2, [r1]
	str r3, [r2, #0x6c]
	ldr r2, [r1]
	str r0, [r2, #0x70]
	ldr r2, [r1]
	str r0, [r2, #0x74]
	ldr r2, [r1]
	str r0, [r2, #0x78]
	ldr r2, [r1]
	str r0, [r2, #0x7c]
	ldr r2, [r1]
	str r0, [r2, #0x80]
	ldr r2, [r1]
	str r0, [r2, #0x84]
	ldr r2, [r1]
	str r0, [r2, #0x88]
	ldr r2, [r1]
	str r0, [r2, #0x8c]
	ldr r2, [r1]
	str r0, [r2, #0x90]
	ldr r1, [r1]
	str r0, [r1, #0x94]
	bl Dwci_ClearGT2ConnectionList
	ldr r0, _022E18F4 ; =ov00_02326DA0
	ldr r1, [r6, #0x24]
	ldr r2, [r0]
	ldr r0, _022E1910 ; =Dwci_LoginCallback
	str r1, [sp]
	add r1, r2, #0x2e
	str r1, [sp, #4]
	mov r1, r6
	mov r3, r5
	str r0, [sp, #8]
	mov r5, #0
	add r0, r2, #0x98
	add r2, r2, #0x1c
	str r5, [sp, #0xc]
	bl DWCi_LoginInit
	ldr r0, _022E18F4 ; =ov00_02326DA0
	ldr r2, [sp, #0x30]
	ldr r5, [r0]
	ldr r3, [sp, #0x2c]
	add r0, r5, #0x318
	add r1, r5, #0x1c
	str r2, [sp]
	add r2, r5, #0x2e
	bl Dwci_FriendInit
	ldr r0, _022E18F4 ; =ov00_02326DA0
	ldr r1, _022E1908 ; =ov00_02328A18
	ldr r2, [r0]
	ldr r0, _022E190C ; =ov00_02328B18
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [sp, #0x2c]
	ldr r0, [sp, #0x30]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	add r0, r2, #0x378
	add r1, r2, #0x1c
	add r3, r2, #4
	bl DWCi_MatchInit
	ldr r0, _022E18F4 ; =ov00_02326DA0
	ldr r0, [r0]
	add r0, r0, #0x3fc
	add r0, r0, #0x400
	bl Dwci_InitTransport
	mov r0, r4
	bl strlen
	cmp r0, #0x100
	movhs r5, #0xff
	bhs _022E1894
	mov r0, r4
	bl strlen
	mov r5, r0
_022E1894:
	ldr r1, _022E1908 ; =ov00_02328A18
	mov r0, r4
	mov r2, r5
	bl MI_CpuCopy8
	ldr r0, [sp, #0x20]
	ldr r1, _022E1908 ; =ov00_02328A18
	mov r2, #0
	strb r2, [r1, r5]
	bl strlen
	cmp r0, #0x100
	movhs r4, #0xff
	bhs _022E18D0
	ldr r0, [sp, #0x20]
	bl strlen
	mov r4, r0
_022E18D0:
	ldr r0, [sp, #0x20]
	ldr r1, _022E190C ; =ov00_02328B18
	mov r2, r4
	bl MI_CpuCopy8
	ldr r0, _022E190C ; =ov00_02328B18
	mov r1, #0
	strb r1, [r0, r4]
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E18F4: .word ov00_02326DA0
_022E18F8: .word DWCi_GT2ConnectedCallback
_022E18FC: .word Dwci_GT2ReceivedCallback
_022E1900: .word Dwci_GT2ClosedCallback
_022E1904: .word Dwci_GT2PingCallback
_022E1908: .word ov00_02328A18
_022E190C: .word ov00_02328B18
_022E1910: .word Dwci_LoginCallback
	arm_func_end Dwc_InitFriendsMatch

	arm_func_start Dwc_ShutdownFriendsMatch
Dwc_ShutdownFriendsMatch: ; 0x022E1914
	stmdb sp!, {r3, lr}
	ldr r0, _022E1A80 ; =ov00_02326DA0
	ldr r0, [r0]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0, #0x388]
	cmp r0, #0
	beq _022E1948
	bl qr2_shutdown
	ldr r0, _022E1A80 ; =ov00_02326DA0
	mov r1, #0
	ldr r0, [r0]
	str r1, [r0, #0x388]
_022E1948:
	ldr r0, _022E1A80 ; =ov00_02326DA0
	mov r2, #0
	ldr r1, [r0]
	strb r2, [r1, #0x390]
	ldr r0, [r0]
	ldr r0, [r0, #0x45c]
	cmp r0, #0
	beq _022E197C
	bl ServerBrowserFree
	ldr r0, _022E1A80 ; =ov00_02326DA0
	mov r1, #0
	ldr r0, [r0]
	str r1, [r0, #0x45c]
_022E197C:
	bl DWCi_NNFreeNegotiateList
	bl Dwci_BeginCloseStatsConnection
	bl CloseStatsConnection
	bl Dwci_EndCloseStatsConnection
	ldr r0, _022E1A80 ; =ov00_02326DA0
	ldr ip, [r0]
	ldr r0, [ip, #0x1c]
	cmp r0, #0
	beq _022E1A38
	mov r1, #0
	mov r2, r1
	mov r3, r1
	add r0, ip, #0x1c
	bl GpSetCallback
	ldr r0, _022E1A80 ; =ov00_02326DA0
	mov r2, #0
	ldr r0, [r0]
	mov r3, r2
	add r0, r0, #0x1c
	mov r1, #3
	bl GpSetCallback
	ldr r0, _022E1A80 ; =ov00_02326DA0
	mov r2, #0
	ldr r0, [r0]
	mov r3, r2
	add r0, r0, #0x1c
	mov r1, #1
	bl GpSetCallback
	ldr r0, _022E1A80 ; =ov00_02326DA0
	mov r2, #0
	ldr r0, [r0]
	mov r1, #2
	add r0, r0, #0x1c
	mov r3, r2
	bl GpSetCallback
	ldr r0, _022E1A80 ; =ov00_02326DA0
	ldr r0, [r0]
	add r0, r0, #0x1c
	bl gpProcess
	ldr r0, _022E1A80 ; =ov00_02326DA0
	ldr r0, [r0]
	add r0, r0, #0x1c
	bl gpDestroy
	mov r1, #0
	ldr r0, _022E1A80 ; =ov00_02326DA0
	ldr r0, [r0]
	str r1, [r0, #0x1c]
_022E1A38:
	bl DWCi_ShutdownLogin
	bl Dwci_ShutdownFriend
	bl DWCi_ShutdownMatch
	bl Dwci_ShutdownTransport
	ldr r0, _022E1A80 ; =ov00_02326DA0
	ldr r0, [r0]
	ldr r0, [r0]
	cmp r0, #0
	beq _022E1A70
	bl gt2CloseSocket
	ldr r0, _022E1A80 ; =ov00_02326DA0
	mov r1, #0
	ldr r0, [r0]
	str r1, [r0]
_022E1A70:
	ldr r0, _022E1A80 ; =ov00_02326DA0
	mov r1, #0
	str r1, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E1A80: .word ov00_02326DA0
	arm_func_end Dwc_ShutdownFriendsMatch

	arm_func_start Dwc_ProcessFriendsMatch
Dwc_ProcessFriendsMatch: ; 0x022E1A84
	stmdb sp!, {r3, lr}
	bl DWC_UpdateConnection
	cmp r0, #0
	beq _022E1A98
	bl Dwcs_ForceShutdown
_022E1A98:
	ldr r0, _022E1CE4 ; =ov00_02326DA0
	ldr r0, [r0]
	cmp r0, #0
	ldrne r0, [r0, #0x24]
	cmpne r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWCi_IsError
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _022E1CE4 ; =ov00_02326DA0
	ldr r0, [r0]
	ldr r0, [r0, #0x24]
	cmp r0, #6
	addls pc, pc, r0, lsl #2
	b _022E1C9C
_022E1AD4: ; jump table
	b _022E1C9C ; case 0
	b _022E1AF0 ; case 1
	b _022E1C30 ; case 2
	b _022E1C38 ; case 3
	b _022E1C38 ; case 4
	b _022E1C48 ; case 5
	b _022E1C58 ; case 6
_022E1AF0:
	bl GsiAvailableCheckThink
	cmp r0, #1
	beq _022E1B10
	cmp r0, #2
	beq _022E1C10
	cmp r0, #3
	beq _022E1C20
	b _022E1C9C
_022E1B10:
	ldr r0, _022E1CE4 ; =ov00_02326DA0
	mov r2, #0x10
	ldr r0, [r0]
	mov r3, #0xb
	ldr r1, [r0, #0xa0]
	add r0, r0, #0x1c
	bl GpInitialize
	bl Dwci_HandleGpError_Common
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _022E1CE4 ; =ov00_02326DA0
	mov r1, #0
	ldr r0, [r0]
	ldr r2, _022E1CE8 ; =Dwci_GpErrorCallback
	mov r3, r1
	add r0, r0, #0x1c
	bl GpSetCallback
	bl Dwci_HandleGpError_Common
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _022E1CE4 ; =ov00_02326DA0
	ldr r2, _022E1CEC ; =Dwci_GpRecvBuddyMessageCallback
	ldr r0, [r0]
	mov r1, #3
	add r0, r0, #0x1c
	mov r3, #0
	bl GpSetCallback
	bl Dwci_HandleGpError_Common
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _022E1CE4 ; =ov00_02326DA0
	ldr r2, _022E1CF0 ; =Dwci_GpRecvBuddyAuthCallback
	ldr r0, [r0]
	mov r1, #7
	add r0, r0, #0x1c
	mov r3, #0
	bl GpSetCallback
	bl Dwci_HandleGpError_Common
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _022E1CE4 ; =ov00_02326DA0
	ldr r2, _022E1CF4 ; =Dwci_GpRecvBuddyRequestCallback
	ldr r0, [r0]
	mov r1, #1
	add r0, r0, #0x1c
	mov r3, #0
	bl GpSetCallback
	bl Dwci_HandleGpError_Common
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _022E1CE4 ; =ov00_02326DA0
	ldr r2, _022E1CF8 ; =Dwci_GpRecvBuddyStatusCallback
	ldr r0, [r0]
	mov r1, #2
	add r0, r0, #0x1c
	mov r3, #0
	bl GpSetCallback
	bl Dwci_HandleGpError_Common
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #2
	bl Dwci_SetState
	bl DWCi_LoginAsync
	b _022E1C9C
_022E1C10:
	ldr r1, _022E1CFC ; =0xFFFFB172
	mov r0, #3
	bl DWCi_StopLogin
	ldmia sp!, {r3, pc}
_022E1C20:
	ldr r1, _022E1D00 ; =0xFFFFB17B
	mov r0, #4
	bl DWCi_StopLogin
	ldmia sp!, {r3, pc}
_022E1C30:
	bl DWCi_LoginProcess
	b _022E1C9C
_022E1C38:
	bl Dwci_FriendProcess
	mov r0, #0
	bl DWCi_MatchProcess
	b _022E1C9C
_022E1C48:
	mov r0, #1
	bl DWCi_MatchProcess
	bl Dwci_FriendProcess
	b _022E1C9C
_022E1C58:
	bl Dwci_TransportProcess
	bl Dwci_FriendProcess
	ldr r0, _022E1CE4 ; =ov00_02326DA0
	ldr r1, [r0]
	ldrb r0, [r1, #0x38d]
	cmp r0, #2
	ldrneb r0, [r1, #0x38d]
	cmpne r0, #3
	bne _022E1C88
	mov r0, #1
	bl DWCi_MatchProcess
	b _022E1C9C
_022E1C88:
	ldr r0, [r1]
	cmp r0, #0
	beq _022E1C9C
	mov r0, #0
	bl DWCi_MatchProcess
_022E1C9C:
	ldr r0, _022E1CE4 ; =ov00_02326DA0
	ldr r1, [r0]
	ldrb r0, [r1, #0x390]
	cmp r0, #1
	ldmneia sp!, {r3, pc}
	ldr r0, [r1, #0x388]
	cmp r0, #0
	beq _022E1CD0
	bl qr2_shutdown
	ldr r0, _022E1CE4 ; =ov00_02326DA0
	mov r1, #0
	ldr r0, [r0]
	str r1, [r0, #0x388]
_022E1CD0:
	ldr r0, _022E1CE4 ; =ov00_02326DA0
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x390]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E1CE4: .word ov00_02326DA0
_022E1CE8: .word Dwci_GpErrorCallback
_022E1CEC: .word Dwci_GpRecvBuddyMessageCallback
_022E1CF0: .word Dwci_GpRecvBuddyAuthCallback
_022E1CF4: .word Dwci_GpRecvBuddyRequestCallback
_022E1CF8: .word Dwci_GpRecvBuddyStatusCallback
_022E1CFC: .word 0xFFFFB172
_022E1D00: .word 0xFFFFB17B
	arm_func_end Dwc_ProcessFriendsMatch

	arm_func_start Dwc_LoginAsync
Dwc_LoginAsync: ; 0x022E1D04
	stmdb sp!, {r4, r5, r6, lr}
	movs r4, r0
	mov r6, r2
	mov r5, r3
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	bl DWCi_IsError
	cmp r0, #0
	bne _022E1D3C
	ldr r0, _022E1E04 ; =ov00_02326DA0
	ldr r2, [r0]
	ldr r1, [r2, #0x24]
	cmp r1, #0
	beq _022E1D44
_022E1D3C:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022E1D44:
	str r6, [r2, #0x70]
	ldr r1, [r0]
	cmp r4, #0
	str r5, [r1, #0x74]
	ldrneh r1, [r4]
	cmpne r1, #0
	moveq r5, #0
	beq _022E1DB0
	ldr r1, [r0]
	mov r0, #0
	add r1, r1, #0x2e
	mov r2, #0x34
	bl MIi_CpuClear16
	mov r0, r4
	bl DWCi_WStrLen
	cmp r0, #0x19
	movhi r5, #0x19
	bhi _022E1D98
	mov r0, r4
	bl DWCi_WStrLen
	mov r5, r0
_022E1D98:
	ldr r1, _022E1E04 ; =ov00_02326DA0
	mov r0, r4
	ldr r1, [r1]
	mov r2, r5, lsl #1
	add r1, r1, #0x2e
	bl MIi_CpuCopy16
_022E1DB0:
	ldr r0, _022E1E04 ; =ov00_02326DA0
	mov r1, #0
	ldr r0, [r0]
	add r0, r0, r5, lsl #1
	strh r1, [r0, #0x2e]
	bl Dwc_GetInetStatus
	cmp r0, #4
	beq _022E1DE4
	ldr r1, _022E1E08 ; =0xFFFF1596
	mov r0, #2
	bl DWCi_StopLogin
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022E1DE4:
	mov r0, #1
	bl Dwci_SetState
	ldr r0, _022E1E04 ; =ov00_02326DA0
	ldr r0, [r0]
	ldr r0, [r0, #0x68]
	bl ResolveAvailableNintendoWifi
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E1E04: .word ov00_02326DA0
_022E1E08: .word 0xFFFF1596
	arm_func_end Dwc_LoginAsync

	arm_func_start Dwc_UpdateServersAsync
Dwc_UpdateServersAsync: ; 0x022E1E0C
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x10
	mov r6, r1
	mov r5, r2
	mov r4, r3
	bl DWCi_IsError
	cmp r0, #0
	bne _022E1E48
	ldr r0, _022E1EAC ; =ov00_02326DA0
	ldr r2, [r0]
	ldr r1, [r2, #0x24]
	cmp r1, #3
	blt _022E1E48
	cmp r1, #4
	bne _022E1E54
_022E1E48:
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022E1E54:
	str r6, [r2, #0x78]
	ldr r1, [r0]
	mov r0, #4
	str r5, [r1, #0x7c]
	bl Dwci_SetState
	ldr r0, _022E1EAC ; =ov00_02326DA0
	ldr r1, [sp, #0x20]
	ldr r3, [r0]
	ldr r0, [sp, #0x24]
	str r4, [sp]
	str r1, [sp, #4]
	ldr r4, [sp, #0x28]
	str r0, [sp, #8]
	ldr r2, _022E1EB0 ; =Dwci_UpdateServersCallback
	add r0, r3, #0xe0
	add r1, r3, #0x1e0
	mov r3, #0
	str r4, [sp, #0xc]
	bl Dwci_UpdateServersAsync
	mov r0, #1
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E1EAC: .word ov00_02326DA0
_022E1EB0: .word Dwci_UpdateServersCallback
	arm_func_end Dwc_UpdateServersAsync

	arm_func_start Dwc_CloseConnectionHard
Dwc_CloseConnectionHard: ; 0x022E1EB4
	stmdb sp!, {r4, lr}
	ldr r1, _022E1F18 ; =ov00_02326DA0
	mov r4, r0
	ldr r0, [r1]
	cmp r0, #0
	beq _022E1EF0
	bl DWCi_IsError
	cmp r0, #0
	bne _022E1EF0
	ldr r0, _022E1F18 ; =ov00_02326DA0
	ldr r0, [r0]
	ldr r0, [r0, #0x24]
	cmp r0, #5
	cmpne r0, #6
	beq _022E1EF8
_022E1EF0:
	mvn r0, #0
	ldmia sp!, {r4, pc}
_022E1EF8:
	mov r0, r4
	bl Dwci_GetGT2Connection
	cmp r0, #0
	mvneq r0, #1
	ldmeqia sp!, {r4, pc}
	bl gt2CloseConnectionHard
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E1F18: .word ov00_02326DA0
	arm_func_end Dwc_CloseConnectionHard

	arm_func_start Dwc_GetMyAid
Dwc_GetMyAid: ; 0x022E1F1C
	ldr r0, _022E1F34 ; =ov00_02326DA0
	ldr r0, [r0]
	cmp r0, #0
	ldrneb r0, [r0, #0x2c]
	moveq r0, #0
	bx lr
	.align 2, 0
_022E1F34: .word ov00_02326DA0
	arm_func_end Dwc_GetMyAid

	arm_func_start Dwc_GetAidList
Dwc_GetAidList: ; 0x022E1F38
	stmdb sp!, {r3, lr}
	ldr r2, _022E1F84 ; =ov00_02326DA0
	ldr r1, [r2]
	cmp r1, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	add r1, r1, #0x248
	add r1, r1, #0x400
	str r1, [r0]
	ldr r2, [r2]
	ldrb r1, [r2, #0x38d]
	cmp r1, #2
	ldrneb r1, [r2, #0x38d]
	cmpne r1, #3
	bne _022E1F7C
	bl DWCi_GetValidAIDList
	ldmia sp!, {r3, pc}
_022E1F7C:
	bl DWCi_GetAllAIDList
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E1F84: .word ov00_02326DA0
	arm_func_end Dwc_GetAidList

	arm_func_start Dwc_IsValidAid
Dwc_IsValidAid: ; 0x022E1F88
	stmdb sp!, {r3, lr}
	ldr r1, _022E1FBC ; =ov00_02326DA0
	ldr r1, [r1]
	cmp r1, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r2, [r1, #0x668]
	mov r1, #1
	tst r2, r1, lsl r0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	bl Dwci_IsValidAid
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E1FBC: .word ov00_02326DA0
	arm_func_end Dwc_IsValidAid

	arm_func_start Dwc_GetState
Dwc_GetState: ; 0x022E1FC0
	ldr r0, _022E1FD8 ; =ov00_02326DA0
	ldr r0, [r0]
	cmp r0, #0
	ldrne r0, [r0, #0x24]
	moveq r0, #0
	bx lr
	.align 2, 0
_022E1FD8: .word ov00_02326DA0
	arm_func_end Dwc_GetState

	arm_func_start Dwci_GT2Startup
Dwci_GT2Startup: ; 0x022E1FDC
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r0, _022E2094 ; =ov00_02326DA0
	ldr r0, [r0]
	ldr r0, [r0]
	cmp r0, #0
	addne sp, sp, #4
	movne r0, #0
	ldmneia sp!, {r3, r4, pc}
	mov r0, #0x4000
	bl Dwci_GetMathRand32
	add r0, r0, #0xc000
	mov r1, r0, lsl #0x10
	ldr r3, _022E2094 ; =ov00_02326DA0
	mov r0, #0
	mov r2, r0
	mov r1, r1, lsr #0x10
	ldr r4, [r3]
	bl Gt2AddressToString
	ldr r1, _022E2098 ; =Dwci_GT2SocketErrorCallback
	ldr r2, _022E2094 ; =ov00_02326DA0
	str r1, [sp]
	mov r1, r0
	ldr r0, [r2]
	ldr r2, [r4, #0x14]
	ldr r3, [r4, #0x18]
	bl Gt2CreateSocket
	mov r4, r0
	bl Dwci_HandleGT2Error
	cmp r0, #0
	addne sp, sp, #4
	movne r0, r4
	ldmneia sp!, {r3, r4, pc}
	ldr r0, _022E2094 ; =ov00_02326DA0
	ldr r1, _022E209C ; =DWCi_GT2ConnectAttemptCallback
	ldr r0, [r0]
	ldr r0, [r0]
	bl gt2Listen
	ldr r0, _022E2094 ; =ov00_02326DA0
	ldr r1, _022E20A0 ; =Dwci_GT2UnrecognizedMessageCallback
	ldr r0, [r0]
	ldr r0, [r0]
	bl gt2SetUnrecognizedMessageCallback
	mov r0, r4
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022E2094: .word ov00_02326DA0
_022E2098: .word Dwci_GT2SocketErrorCallback
_022E209C: .word DWCi_GT2ConnectAttemptCallback
_022E20A0: .word Dwci_GT2UnrecognizedMessageCallback
	arm_func_end Dwci_GT2Startup

	arm_func_start Dwci_GetGT2Connection
Dwci_GetGT2Connection: ; 0x022E20A4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _022E2100 ; =ov00_02326DA0
	mov r6, r0
	ldr r0, [r1]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r4, _022E2104 ; =ov00_02326DA8
	mov r5, #0
_022E20C8:
	ldr r0, [r4, r5, lsl #2]
	cmp r0, #0
	beq _022E20EC
	bl Gt2GetConnectionData
	ldrb r0, [r0, #1]
	cmp r6, r0
	ldreq r0, _022E2104 ; =ov00_02326DA8
	ldreq r0, [r0, r5, lsl #2]
	ldmeqia sp!, {r4, r5, r6, pc}
_022E20EC:
	add r5, r5, #1
	cmp r5, #0x20
	blt _022E20C8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E2100: .word ov00_02326DA0
_022E2104: .word ov00_02326DA8
	arm_func_end Dwci_GetGT2Connection

	arm_func_start Dwci_GetConnectionAid
Dwci_GetConnectionAid: ; 0x022E2108
	stmdb sp!, {r3, lr}
	bl Gt2GetConnectionData
	ldrb r0, [r0, #1]
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_GetConnectionAid

	arm_func_start Dwci_GetConnectionIndex
Dwci_GetConnectionIndex: ; 0x022E2118
	stmdb sp!, {r3, lr}
	bl Gt2GetConnectionData
	ldrb r0, [r0]
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_GetConnectionIndex

	arm_func_start Dwci_GT2GetConnectionListIdx
Dwci_GT2GetConnectionListIdx: ; 0x022E2128
	ldr r2, _022E2150 ; =ov00_02326DA8
	mov r0, #0
_022E2130:
	ldr r1, [r2, r0, lsl #2]
	cmp r1, #0
	bxeq lr
	add r0, r0, #1
	cmp r0, #0x20
	blt _022E2130
	mvn r0, #0
	bx lr
	.align 2, 0
_022E2150: .word ov00_02326DA8
	arm_func_end Dwci_GT2GetConnectionListIdx

	arm_func_start Dwci_ClearGT2ConnectionList
Dwci_ClearGT2ConnectionList: ; 0x022E2154
	stmdb sp!, {r3, lr}
	ldr r1, _022E217C ; =ov00_02326DA8
	mov r0, #0
	mov r2, #0x80
	bl MIi_CpuClear32
	ldr r1, _022E2180 ; =ov00_02326E28
	mov r0, #0
	mov r2, #0x100
	bl MIi_CpuClear32
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E217C: .word ov00_02326DA8
_022E2180: .word ov00_02326E28
	arm_func_end Dwci_ClearGT2ConnectionList

	arm_func_start Dwci_GetGT2ConnectionByIdx
Dwci_GetGT2ConnectionByIdx: ; 0x022E2184
	ldr r1, _022E2190 ; =ov00_02326DA8
	add r0, r1, r0, lsl #2
	bx lr
	.align 2, 0
_022E2190: .word ov00_02326DA8
	arm_func_end Dwci_GetGT2ConnectionByIdx

	arm_func_start Dwci_GetGT2ConnectionByProfileID
Dwci_GetGT2ConnectionByProfileID: ; 0x022E2194
	stmdb sp!, {r3, lr}
	cmp r1, #0
	mov r3, #0
	ble _022E21CC
	ldr r2, _022E21F8 ; =ov00_02326DA0
	ldr ip, [r2]
_022E21AC:
	add r2, ip, r3, lsl #2
	ldr r2, [r2, #0x46c]
	cmp r0, r2
	beq _022E21CC
	add r2, r3, #1
	and r3, r2, #0xff
	cmp r3, r1
	blt _022E21AC
_022E21CC:
	cmp r3, r1
	movge r0, #0
	ldmgeia sp!, {r3, pc}
	ldr r0, _022E21F8 ; =ov00_02326DA0
	ldr r0, [r0]
	add r0, r0, r3
	ldrb r0, [r0, #0x648]
	bl Dwci_GetGT2Connection
	bl Dwci_GetConnectionIndex
	bl Dwci_GetGT2ConnectionByIdx
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E21F8: .word ov00_02326DA0
	arm_func_end Dwci_GetGT2ConnectionByProfileID

	arm_func_start Dwci_GetConnectionInfoByIdx
Dwci_GetConnectionInfoByIdx: ; 0x022E21FC
	ldr r1, _022E2208 ; =ov00_02326E28
	add r0, r1, r0, lsl #3
	bx lr
	.align 2, 0
_022E2208: .word ov00_02326E28
	arm_func_end Dwci_GetConnectionInfoByIdx

	arm_func_start Dwci_IsValidAid
Dwci_IsValidAid: ; 0x022E220C
	stmdb sp!, {r4, r5, r6, lr}
	ldr r4, _022E2250 ; =ov00_02326DA8
	mov r6, r0
	mov r5, #0
_022E221C:
	ldr r0, [r4, r5, lsl #2]
	cmp r0, #0
	beq _022E223C
	bl Gt2GetConnectionData
	ldrb r0, [r0, #1]
	cmp r6, r0
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, pc}
_022E223C:
	add r5, r5, #1
	cmp r5, #0x20
	blt _022E221C
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E2250: .word ov00_02326DA8
	arm_func_end Dwci_IsValidAid

	arm_func_start Dwci_ResetMyAid
Dwci_ResetMyAid: ; 0x022E2254
	ldr r0, _022E2268 ; =ov00_02326DA0
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x2c]
	bx lr
	.align 2, 0
_022E2268: .word ov00_02326DA0
	arm_func_end Dwci_ResetMyAid

	arm_func_start Dwcs_ForceShutdown
Dwcs_ForceShutdown: ; 0x022E226C
	bx lr
	arm_func_end Dwcs_ForceShutdown

	arm_func_start Dwci_SetState
Dwci_SetState: ; 0x022E2270
	ldr r1, _022E228C ; =ov00_02326DA0
	ldr r3, [r1]
	ldr r2, [r3, #0x24]
	str r2, [r3, #0x28]
	ldr r1, [r1]
	str r0, [r1, #0x24]
	bx lr
	.align 2, 0
_022E228C: .word ov00_02326DA0
	arm_func_end Dwci_SetState

	arm_func_start Dwci_DeleteAid
Dwci_DeleteAid: ; 0x022E2290
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	add r0, sp, #0
	bl DWCi_GetAllAIDList
	mov r1, r0
	cmp r1, #0
	mov r0, #0
	ble _022E22D4
	ldr r3, [sp]
_022E22B8:
	ldrb r2, [r3]
	cmp r4, r2
	beq _022E22D4
	add r0, r0, #1
	cmp r0, r1
	add r3, r3, #1
	blt _022E22B8
_022E22D4:
	cmp r0, r1
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, pc}
	bl DWCi_DeleteHostByIndex
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end Dwci_DeleteAid

	arm_func_start Dwci_HandleGpError_Common
Dwci_HandleGpError_Common: ; 0x022E22F0
	stmdb sp!, {r4, r5, r6, lr}
	movs r6, r0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	cmp r6, #4
	addls pc, pc, r6, lsl #2
	b _022E234C
_022E230C: ; jump table
	b _022E234C ; case 0
	b _022E2320 ; case 1
	b _022E232C ; case 2
	b _022E2338 ; case 3
	b _022E2344 ; case 4
_022E2320:
	mov r5, #9
	sub r4, r5, #0xa
	b _022E234C
_022E232C:
	mov r5, #9
	sub r4, r5, #0xb
	b _022E234C
_022E2338:
	mov r5, #6
	sub r4, r5, #0x10
	b _022E234C
_022E2344:
	mov r5, #6
	sub r4, r5, #0x1a
_022E234C:
	ldr r0, _022E23F8 ; =ov00_02326DA0
	ldr r1, [r0]
	ldr r0, [r1, #0x24]
	cmp r0, #5
	addls pc, pc, r0, lsl #2
	b _022E23DC
_022E2364: ; jump table
	b _022E23DC ; case 0
	b _022E237C ; case 1
	b _022E2394 ; case 2
	b _022E23DC ; case 3
	b _022E23D0 ; case 4
	b _022E23B8 ; case 5
_022E237C:
	ldr r1, _022E23FC ; =0xFFFF11B8
	mov r0, r5
	add r4, r4, r1
	mov r1, r4
	bl DWCi_StopLogin
	b _022E23E4
_022E2394:
	ldr r1, [r1, #0x9c]
	ldr r0, _022E23FC ; =0xFFFF11B8
	cmp r1, #1
	add r4, r4, r0
	bge _022E23E4
	mov r0, r5
	mov r1, r4
	bl DWCi_StopLogin
	b _022E23E4
_022E23B8:
	ldr r1, _022E2400 ; =0xFFFEC398
	mov r0, r5
	add r4, r4, r1
	mov r1, r4
	bl DWCi_StopMatching
	b _022E23E4
_022E23D0:
	ldr r0, _022E2404 ; =0xFFFEEAA8
	add r4, r4, r0
	b _022E23E4
_022E23DC:
	ldr r0, _022E2408 ; =0xFFFE9C88
	add r4, r4, r0
_022E23E4:
	mov r0, r5
	mov r1, r4
	bl Dwci_StopFriendProcess
	mov r0, r6
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022E23F8: .word ov00_02326DA0
_022E23FC: .word 0xFFFF11B8
_022E2400: .word 0xFFFEC398
_022E2404: .word 0xFFFEEAA8
_022E2408: .word 0xFFFE9C88
	arm_func_end Dwci_HandleGpError_Common

	arm_func_start Dwci_HandleGT2Error
Dwci_HandleGT2Error: ; 0x022E240C
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r4, #7
	addls pc, pc, r4, lsl #2
	b _022E2490
_022E2428: ; jump table
	b _022E2490 ; case 0
	b _022E2448 ; case 1
	b _022E2454 ; case 2
	b _022E2464 ; case 3
	b _022E2470 ; case 4
	b _022E2454 ; case 5
	b _022E247C ; case 6
	b _022E2488 ; case 7
_022E2448:
	mov r0, #9
	sub r2, r0, #0xa
	b _022E2490
_022E2454:
	mov r0, #0
	mov r2, r0
	mov r4, r0
	b _022E2490
_022E2464:
	mov r0, #6
	sub r2, r0, #0x10
	b _022E2490
_022E2470:
	mov r0, #6
	sub r2, r0, #0x24
	b _022E2490
_022E247C:
	mov r0, #6
	sub r2, r0, #0x4c
	b _022E2490
_022E2488:
	mov r0, #6
	sub r2, r0, #0x56
_022E2490:
	cmp r0, #0
	beq _022E24A4
	ldr r1, _022E24AC ; =0xFFFEFA48
	add r1, r2, r1
	bl DWCi_StopLogin
_022E24A4:
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E24AC: .word 0xFFFEFA48
	arm_func_end Dwci_HandleGT2Error

	arm_func_start Dwci_LoginCallback
Dwci_LoginCallback: ; 0x022E24B0
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	mov r4, r1
	bne _022E24DC
	ldr r1, _022E250C ; =ov00_02326DA0
	mov r0, #3
	ldr r1, [r1]
	str r4, [r1, #0x64]
	bl Dwci_SetState
	bl Dwci_InitGpProcessCount
	b _022E24E4
_022E24DC:
	mov r0, #0
	bl Dwci_SetState
_022E24E4:
	ldr r0, _022E250C ; =ov00_02326DA0
	ldr r0, [r0]
	ldr r3, [r0, #0x70]
	cmp r3, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r2, [r0, #0x74]
	mov r0, r5
	mov r1, r4
	blx r3
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E250C: .word ov00_02326DA0
	arm_func_end Dwci_LoginCallback

	arm_func_start Dwci_UpdateServersCallback
Dwci_UpdateServersCallback: ; 0x022E2510
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _022E2554 ; =ov00_02326DA0
	mov r5, r0
	ldr r0, [r2]
	mov r4, r1
	ldr r0, [r0, #0x28]
	cmp r0, #4
	beq _022E2534
	bl Dwci_SetState
_022E2534:
	ldr r1, _022E2554 ; =ov00_02326DA0
	mov r0, r5
	ldr r3, [r1]
	mov r1, r4
	ldr r2, [r3, #0x7c]
	ldr r3, [r3, #0x78]
	blx r3
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E2554: .word ov00_02326DA0
	arm_func_end Dwci_UpdateServersCallback

	arm_func_start Dwci_GpErrorCallback
Dwci_GpErrorCallback: ; 0x022E2558
	stmdb sp!, {r3, lr}
	ldr r1, [r1, #4]
	ldr r0, _022E2588 ; =0x00000603
	cmp r1, r0
	ldrne r0, _022E258C ; =0x00000901
	cmpne r1, r0
	addne r0, r0, #0x200
	cmpne r1, r0
	ldmeqia sp!, {r3, pc}
	mov r0, #3
	bl Dwci_HandleGpError_Common
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E2588: .word 0x00000603
_022E258C: .word 0x00000901
	arm_func_end Dwci_GpErrorCallback

	arm_func_start Dwci_GpRecvBuddyMessageCallback
Dwci_GpRecvBuddyMessageCallback: ; 0x022E2590
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0xc
	add r3, sp, #0
	mov r2, #0
	mov r6, r0
	mov r5, r1
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	strb r2, [r3, #4]
	strb r2, [r3, #5]
	strb r2, [r3, #6]
	strb r2, [r3, #7]
	strb r2, [r3, #8]
	strb r2, [r3, #9]
	strb r2, [r3, #0xa]
	strb r2, [r3, #0xb]
	ldr r0, _022E26DC ; =ov00_0231A194
	ldr r4, [r5, #8]
	bl strlen
	mov r2, r0
	ldr r1, _022E26DC ; =ov00_0231A194
	mov r0, r4
	bl memcmp
	cmp r0, #0
	addne sp, sp, #0xc
	ldmneia sp!, {r4, r5, r6, r7, pc}
	ldr r0, _022E26DC ; =ov00_0231A194
	bl strlen
	add r4, r4, r0
	mov r0, r4
	mov r1, #0x76
	bl strchr
	sub r7, r0, r4
	add r0, sp, #0
	mov r1, r4
	mov r2, r7
	bl strncpy
	cmp r7, #0xa
	addhi sp, sp, #0xc
	ldmhiia sp!, {r4, r5, r6, r7, pc}
	add r0, sp, #0
	mov r1, #0
	mov r2, #0xa
	bl strtoul
	cmp r0, #3
	addne sp, sp, #0xc
	ldmneia sp!, {r4, r5, r6, r7, pc}
	ldr r0, _022E26E0 ; =ov00_0231A19C
	add r1, r7, #1
	add r4, r4, r1
	bl strlen
	mov r2, r0
	ldr r1, _022E26E0 ; =ov00_0231A19C
	mov r0, r4
	bl memcmp
	cmp r0, #0
	addne sp, sp, #0xc
	ldmneia sp!, {r4, r5, r6, r7, pc}
	ldr r0, _022E26E4 ; =ov00_02326DA0
	ldr r1, [r0]
	ldr r0, [r1, #0x24]
	cmp r0, #5
	beq _022E26B8
	cmp r0, #6
	addne sp, sp, #0xc
	ldmneia sp!, {r4, r5, r6, r7, pc}
	ldrb r0, [r1, #0x38d]
	cmp r0, #2
	ldrneb r0, [r1, #0x38d]
	cmpne r0, #3
	addne sp, sp, #0xc
	ldmneia sp!, {r4, r5, r6, r7, pc}
_022E26B8:
	ldr r0, _022E26E0 ; =ov00_0231A19C
	bl strlen
	mov r2, r0
	ldr r1, [r5]
	mov r0, r6
	add r2, r4, r2
	bl DWCi_MatchGPRecvBuddyMsgCallback
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_022E26DC: .word ov00_0231A194
_022E26E0: .word ov00_0231A19C
_022E26E4: .word ov00_02326DA0
	arm_func_end Dwci_GpRecvBuddyMessageCallback

	arm_func_start Dwci_GT2ReceivedCallback
Dwci_GT2ReceivedCallback: ; 0x022E26E8
	ldr ip, _022E26F0 ; =DWCi_RecvCallback
	bx ip
	.align 2, 0
_022E26F0: .word DWCi_RecvCallback
	arm_func_end Dwci_GT2ReceivedCallback

	arm_func_start Dwci_GT2ClosedCallback
Dwci_GT2ClosedCallback: ; 0x022E26F4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov r5, #0
	mov fp, r0
	mov sb, r1
	mov sl, r5
	bl DWCi_IsShutdownMatch
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp sb, #4
	addls pc, pc, sb, lsl #2
	b _022E2758
_022E2728: ; jump table
	b _022E273C ; case 0
	b _022E273C ; case 1
	b _022E2744 ; case 2
	b _022E2744 ; case 3
	b _022E2750 ; case 4
_022E273C:
	mov r8, r5
	b _022E2758
_022E2744:
	mov r8, #6
	ldr r6, _022E2A44 ; =0xFFFFE250
	b _022E2758
_022E2750:
	ldr r6, _022E2A48 ; =0xFFFFE24F
	mov r8, #9
_022E2758:
	cmp r8, #0
	bne _022E2814
	mov r0, fp
	bl Gt2GetConnectionData
	movs r5, r0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, _022E2A4C ; =ov00_02326DA0
	ldrb r4, [r5, #1]
	ldr r0, [r0]
	mov r7, #1
	ldr r0, [r0, #0x668]
	tst r0, r7, lsl r4
	mov r0, r4
	moveq r7, #0
	bl Dwci_ClearTransConnection
	ldr r0, _022E2A4C ; =ov00_02326DA0
	ldr r1, [r0]
	ldrb r0, [r1, #0x38d]
	cmp r0, #2
	cmpeq sb, #0
	beq _022E27C0
	ldrb r0, [r1, #0x38d]
	cmp r0, #3
	cmpeq r4, #0
	bne _022E27C4
_022E27C0:
	mov sl, #1
_022E27C4:
	mov r0, r4
	bl Dwci_DeleteAid
	ldr r1, _022E2A4C ; =ov00_02326DA0
	ldrb r5, [r5]
	ldr r3, _022E2A50 ; =ov00_02326DA8
	mov fp, #0
	str fp, [r3, r5, lsl #2]
	ldr r2, [r1]
	mov r5, r0
	ldrb r1, [r2, #0x385]
	cmp r1, #0
	subne r0, r1, #1
	strneb r0, [r2, #0x385]
	ldr r0, _022E2A4C ; =ov00_02326DA0
	ldr r1, [r0]
	ldrb r0, [r1, #0x38c]
	cmp r0, #0
	ldrneb r0, [r1, #0x38c]
	subne r0, r0, #1
	strneb r0, [r1, #0x38c]
_022E2814:
	ldr r0, _022E2A4C ; =ov00_02326DA0
	ldr r1, [r0]
	ldrb r0, [r1, #0x2d]
	cmp r0, #0
	ldreq r0, [r1, #0x24]
	cmpeq r0, #6
	cmpeq r7, #0
	bne _022E285C
	ldrb r0, [r1, #0x38d]
	cmp r0, #2
	cmpeq r8, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	bl DWCi_GPSetServerStatus
	mov r0, r5
	bl DWCi_ProcessMatchSCClosing
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022E285C:
	mov r0, r8
	mov r1, r6
	mov r2, r5
	bl DWCi_ProcessMatchClosing
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r8, #0
	beq _022E2898
	ldr r1, _022E2A54 ; =0xFFFEC780
	mov r0, r8
	add r1, r6, r1
	bl DWCi_SetError
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022E2898:
	ldr r0, _022E2A4C ; =ov00_02326DA0
	ldr r1, [r0]
	ldrb r0, [r1, #0x2d]
	cmp r0, #0
	bne _022E2908
	ldrb r0, [r1, #0x38d]
	cmp r0, #2
	ldrneb r0, [r1, #0x38d]
	cmpne r0, #3
	bne _022E2908
	ldr r2, _022E2A4C ; =ov00_02326DA0
	ldr r1, [r2]
	ldrb r0, [r1, #0x385]
	add r6, r0, #2
	add r3, r1, r6, lsl #2
	ldr r3, [r3, #0x46c]
	cmp r3, #0
	beq _022E2908
	add r3, r1, r6
	ldrb r3, [r3, #0x648]
	add r0, r0, #1
	add r0, r1, r0
	strb r3, [r0, #0x648]
	ldr r0, [r2]
	ldrb r1, [r0, #0x385]
	add r0, r1, #1
	add r1, r1, #3
	bl DWCi_DeleteHostByIndex
_022E2908:
	ldr r0, _022E2A4C ; =ov00_02326DA0
	ldr r1, [r0]
	ldrb r0, [r1, #0x38d]
	cmp r0, #2
	bne _022E2950
	ldrb r0, [r1, #0x2d]
	cmp r0, #0
	bne _022E2930
	bl DWCi_GPSetServerStatus
	b _022E296C
_022E2930:
	ldrb r0, [r1, #0x385]
	cmp r0, #0
	bne _022E296C
	ldr r1, _022E2A58 ; =ov00_0231A190
	mov r0, #1
	mov r2, #0
	bl Dwci_SetGpStatus
	b _022E296C
_022E2950:
	ldrb r0, [r1, #0x385]
	cmp r0, #0
	bne _022E296C
	ldr r1, _022E2A58 ; =ov00_0231A190
	mov r0, #1
	mov r2, #0
	bl Dwci_SetGpStatus
_022E296C:
	ldr r0, _022E2A4C ; =ov00_02326DA0
	ldr r1, [r0]
	ldrb r0, [r1, #0x38d]
	cmp r0, #0
	ldrneb r0, [r1, #0x38d]
	cmpne r0, #1
	bne _022E29A4
	ldr r0, _022E2A4C ; =ov00_02326DA0
	ldr r2, [r0]
	ldrb r1, [r2, #0x38c]
	strb r1, [r2, #0x38e]
	ldr r0, [r0]
	ldr r0, [r0, #0x388]
	bl qr2_send_statechanged
_022E29A4:
	ldr r0, _022E2A4C ; =ov00_02326DA0
	ldr r6, [r0]
	ldr r0, [r6, #0x90]
	cmp r0, #0
	cmpne r7, #0
	beq _022E29FC
	cmp sb, #0
	moveq r7, #1
	mov r0, r5
	movne r7, #0
	bl Dwci_GetFriendListIndex
	str r0, [sp]
	ldr r1, [r6, #0x94]
	ldr r0, _022E2A4C ; =ov00_02326DA0
	str r1, [sp, #4]
	ldr r1, [r0]
	mov r0, r8
	ldr r5, [r1, #0x90]
	mov r1, r7
	mov r2, sl
	mov r3, r4
	blx r5
_022E29FC:
	ldr r0, _022E2A4C ; =ov00_02326DA0
	ldr r1, [r0]
	ldrb r0, [r1, #0x2d]
	cmp r0, #0
	ldreqb r0, [r1, #0x38d]
	cmpeq r0, #2
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r0, [r1, #0x385]
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	bl DWCi_NNFreeNegotiateList
	bl DWCi_ClearQR2Key
	mov r0, #3
	bl Dwci_SetState
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022E2A44: .word 0xFFFFE250
_022E2A48: .word 0xFFFFE24F
_022E2A4C: .word ov00_02326DA0
_022E2A50: .word ov00_02326DA8
_022E2A54: .word 0xFFFEC780
_022E2A58: .word ov00_0231A190
	arm_func_end Dwci_GT2ClosedCallback

	arm_func_start Dwci_GT2PingCallback
Dwci_GT2PingCallback: ; 0x022E2A5C
	ldr ip, _022E2A64 ; =DWCi_PingCallback
	bx ip
	.align 2, 0
_022E2A64: .word DWCi_PingCallback
	arm_func_end Dwci_GT2PingCallback

	arm_func_start Dwci_GT2SocketErrorCallback
Dwci_GT2SocketErrorCallback: ; 0x022E2A68
	stmdb sp!, {r3, lr}
	bl gt2GetSocketSOCKET
	bl GOAGetLastError
	ldr r2, _022E2A9C ; =ov00_02326DA0
	ldr r1, _022E2AA0 ; =0xFFFE8515
	str r0, [r2, #4]
	mov r0, #9
	bl DWCi_SetError
	ldr r0, _022E2A9C ; =ov00_02326DA0
	mov r1, #0
	ldr r0, [r0]
	str r1, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022E2A9C: .word ov00_02326DA0
_022E2AA0: .word 0xFFFE8515
	arm_func_end Dwci_GT2SocketErrorCallback

