	.include "asm/macros.inc"
	.include "include/dwcac_retry.inc"

	.text

	arm_func_start DWCi_AC_ConnectRetryAP
DWCi_AC_ConnectRetryAP: ; 0x022D91D4
	stmdb sp!, {r3, r4, r5, lr}
	mov r0, #0x10
	bl DWCi_AC_GetMemPtr
	mov r4, r0
	mov r5, #9
	bl WCM_GetPhase
	cmp r0, #0xc
	addls pc, pc, r0, lsl #2
	b _022D92A8
_022D91F8: ; jump table
	b _022D92A8 ; case 0
	b _022D92A8 ; case 1
	b _022D92A8 ; case 2
	b _022D922C ; case 3
	b _022D92A8 ; case 4
	b _022D92A8 ; case 5
	b _022D9278 ; case 6
	b _022D92A8 ; case 7
	b _022D92A8 ; case 8
	b _022D9280 ; case 9
	b _022D92A8 ; case 10
	b _022D929C ; case 11
	b _022D9288 ; case 12
_022D922C:
	ldrb r0, [r4, #0xd0c]
	ldrb r5, [r4, #0xd0e]
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x1e
	cmp r0, #1
	bne _022D925C
	ldrb r0, [r4, #0xd13]
	mov r1, #0
	mov r5, #7
	add r0, r4, r0, lsl #2
	strb r1, [r0, #0x444]
	b _022D92A8
_022D925C:
	cmp r5, #3
	blo _022D92A8
	cmp r5, #5
	bhi _022D92A8
	mov r0, r5
	bl DWCi_AC_SearchReStart
	b _022D92A8
_022D9278:
	bl WCM_EndSearchAsync
	b _022D92A8
_022D9280:
	bl WCM_DisconnectAsync
	b _022D92A8
_022D9288:
	bl WCM_TerminateAsync
	mov r0, #4
	bl DWCi_AC_SetError
	mov r5, #0x11
	b _022D92A8
_022D929C:
	mov r0, #0
	bl DWCi_AC_SetError
	mov r5, #0x11
_022D92A8:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_AC_ConnectRetryAP

