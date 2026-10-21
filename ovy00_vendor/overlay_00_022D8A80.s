	.include "asm/macros.inc"
	.include "include/overlay_00_022D8A80.inc"

	.text

	arm_func_start DWCi_AC_CloseNetwork
DWCi_AC_CloseNetwork: ; 0x022D8A80
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrb r0, [r4]
	cmp r0, #0xa
	bhi _022D8ACC
	bl DisConnectAP
	cmp r0, #1
	bne _022D8AB0
	mov r0, #0
	strb r0, [r4]
	mov r0, #1
	ldmia sp!, {r4, pc}
_022D8AB0:
	mvn r1, #0
	cmp r0, r1
	bne _022D8B00
	mov r0, #0x12
	strb r0, [r4]
	mov r0, #1
	ldmia sp!, {r4, pc}
_022D8ACC:
	cmp r0, #0xe
	bne _022D8AE8
	bl DWC_Netcheck_Abort
	bl DWC_Netcheck_Destroy
	mov r0, #0xc
	strb r0, [r4]
	b _022D8B00
_022D8AE8:
	cmp r0, #0x12
	bhs _022D8B00
	bl CloseSocket_Dwc
	cmp r0, #1
	moveq r0, #0xa
	streqb r0, [r4]
_022D8B00:
	mov r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_AC_CloseNetwork

	arm_func_start DisConnectAP
DisConnectAP: ; 0x022D8B08
	stmdb sp!, {r3, lr}
	bl WCM_GetPhase
	cmp r0, #0xc
	addls pc, pc, r0, lsl #2
	b _022D8B90
_022D8B1C: ; jump table
	b _022D8B50 ; case 0
	b _022D8B58 ; case 1
	b _022D8B90 ; case 2
	b _022D8B60 ; case 3
	b _022D8B90 ; case 4
	b _022D8B90 ; case 5
	b _022D8B68 ; case 6
	b _022D8B90 ; case 7
	b _022D8B90 ; case 8
	b _022D8B70 ; case 9
	b _022D8B90 ; case 10
	b _022D8B80 ; case 11
	b _022D8B78 ; case 12
_022D8B50:
	mov r0, #1
	ldmia sp!, {r3, pc}
_022D8B58:
	bl WCM_Finish
	b _022D8B90
_022D8B60:
	bl WCM_CleanupAsync
	b _022D8B90
_022D8B68:
	bl WCM_EndSearchAsync
	b _022D8B90
_022D8B70:
	bl WCM_DisconnectAsync
	b _022D8B90
_022D8B78:
	bl WCM_TerminateAsync
	b _022D8B90
_022D8B80:
	mov r0, #0
	bl DWCi_AC_SetError
	mvn r0, #0
	ldmia sp!, {r3, pc}
_022D8B90:
	mov r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end DisConnectAP

	arm_func_start CloseSocket_Dwc
CloseSocket_Dwc: ; 0x022D8B98
	stmdb sp!, {r3, lr}
	ldr r0, _022D8BDC ; =ov00_02318868
	ldr r0, [r0]
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl SOCL_CalmDown
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	bl ov00_022CF7E8
	cmp r0, #0
	mvnne r1, #0x26
	cmpne r0, r1
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D8BDC: .word ov00_02318868
	arm_func_end CloseSocket_Dwc

