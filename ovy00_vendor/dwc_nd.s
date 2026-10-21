	.include "asm/macros.inc"
	.include "include/dwc_nd.inc"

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
	bl DWCi_NdGetFileListNumAsync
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
	bl DWCi_NdGetFileListAsync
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

