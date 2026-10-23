	.include "asm/macros.inc"
	.include "include/dwcac_search.inc"

	.text

	arm_func_start DWCi_AC_SearchAP
DWCi_AC_SearchAP: ; 0x022D92B0
	stmdb sp!, {r3, r4, r5, lr}
	mov r0, #0x10
	bl DWCi_AC_GetMemPtr
	mov r4, r0
	bl DWCi_AC_GetPhase
	mov r5, r0
	bl WCM_GetPhase
	cmp r5, #2
	cmpeq r0, #3
	bne _022D92E8
	mov r0, r4
	bl SearchStart
	mov r5, r0
	b _022D936C
_022D92E8:
	cmp r5, #6
	bne _022D9304
	mov r0, r4
	mov r1, r5
	bl SearchEndCheck
	mov r5, r0
	b _022D936C
_022D9304:
	cmp r0, #3
	cmpne r0, #6
	bne _022D936C
	mov r0, r4
	mov r1, r5
	bl SearchEndCheck
	mov r5, r0
	cmp r5, #7
	beq _022D936C
	cmp r5, #3
	bne _022D9340
	mov r0, r4
	bl SearchAround
	mov r5, r0
	b _022D936C
_022D9340:
	cmp r5, #4
	bne _022D9358
	mov r0, r4
	bl SearchDifferChannel
	mov r5, r0
	b _022D936C
_022D9358:
	cmp r5, #5
	bne _022D936C
	mov r0, r4
	bl SearchStealth
	mov r5, r0
_022D936C:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_AC_SearchAP

	arm_func_start DWCi_AC_SetStealthChannel
DWCi_AC_SetStealthChannel: ; 0x022D9374
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x10
	bl DWCi_AC_GetMemPtr
	add r0, r0, #0xd00
	cmp r4, #0xd
	movhi r4, #0xd
	ldrh r3, [r0, #0x16]
	sub r1, r4, #1
	mov r2, #1
	orr r1, r3, r2, lsl r1
	strh r1, [r0, #0x16]
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_AC_SetStealthChannel

	arm_func_start DWCi_AC_GetStealthChannel
DWCi_AC_GetStealthChannel: ; 0x022D93A8
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x10
	bl DWCi_AC_GetMemPtr
	add r0, r0, #0xd00
	ldrh ip, [r0, #0x16]
	cmp ip, #0
	mvneq r0, #0
	ldmeqia sp!, {r4, pc}
	mov r2, #0
	mov r3, r2
	mov r1, #1
_022D93D8:
	tst ip, r1, lsl r2
	beq _022D93F8
	cmp r3, r4
	moveq r0, r2, lsl #0x18
	moveq r0, r0, asr #0x18
	ldmeqia sp!, {r4, pc}
	add r0, r3, #1
	and r3, r0, #0xff
_022D93F8:
	add r0, r2, #1
	and r2, r0, #0xff
	cmp r2, #0xd
	blo _022D93D8
	mvn r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_AC_GetStealthChannel

	arm_func_start DWCi_AC_SearchRestart
DWCi_AC_SearchRestart: ; 0x022D9410
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #0x10
	bl DWCi_AC_GetMemPtr
	mov r4, r0
	cmp r5, #3
	beq _022D9440
	cmp r5, #4
	beq _022D9468
	cmp r5, #5
	beq _022D94B4
	ldmia sp!, {r3, r4, r5, pc}
_022D9440:
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	add r0, r4, #0xd00
	ldrsb r2, [r0, #0x11]
	ldr r0, _022D94E8 ; =WCM_Bssid_Any
	ldr r1, _022D94EC ; =WCM_Essid_Any
	mov r3, #0x200000
	bl ScanStart
	ldmia sp!, {r3, r4, r5, pc}
_022D9468:
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	ldrb r2, [r4, #0xd0f]
	mov r0, #0xc0
	add r1, r4, #0x74
	smulbb ip, r2, r0
	add r0, r4, ip
	add r0, r0, #0x400
	ldrh r2, [r0, #0xa6]
	add r0, r4, #0x7c
	add r3, r1, #0x400
	add r1, r0, #0x400
	add r0, r3, ip
	add r1, r1, ip
	sub r2, r2, #1
	mov r3, #0x300000
	bl ScanStart
	ldmia sp!, {r3, r4, r5, pc}
_022D94B4:
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	ldrb r3, [r4, #0xd0f]
	add r1, r4, #0x304
	mov r0, #0x24
	add r2, r4, #0xd00
	mla r1, r3, r0, r1
	ldrsb r2, [r2, #0x11]
	ldr r0, _022D94E8 ; =WCM_Bssid_Any
	mov r3, #0x300000
	bl ScanStart
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D94E8: .word WCM_Bssid_Any
_022D94EC: .word WCM_Essid_Any
	arm_func_end DWCi_AC_SearchRestart

	arm_func_start SearchStart
SearchStart: ; 0x022D94F0
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	mov r0, #0
	strb r0, [r4, #0xd11]
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	add r0, r4, #0xd00
	ldrsb r2, [r0, #0x11]
	ldr r0, _022D9538 ; =WCM_Bssid_Any
	ldr r1, _022D953C ; =WCM_Essid_Any
	mov r3, #0x200000
	bl ScanStart
	mov r0, #3
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D9538: .word WCM_Bssid_Any
_022D953C: .word WCM_Essid_Any
	arm_func_end SearchStart

	arm_func_start SearchAround
SearchAround: ; 0x022D9540
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_GetTick
	ldr r3, [r4, #0xcb0]
	ldr r2, [r4, #0xcb4]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022D95D8 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	cmpeq r0, #0x12c
	blo _022D95D0
	add r0, r4, #0xd00
	ldrsb r1, [r0, #0x11]
	add r1, r1, #2
	strb r1, [r4, #0xd11]
	ldrsb r0, [r0, #0x11]
	cmp r0, #0xd
	blt _022D95AC
	mov r0, r4
	mov r1, #3
	bl NextSearchCheck
	ldmia sp!, {r4, pc}
_022D95AC:
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	add r0, r4, #0xd00
	ldrsb r2, [r0, #0x11]
	ldr r0, _022D95DC ; =WCM_Bssid_Any
	ldr r1, _022D95E0 ; =WCM_Essid_Any
	mov r3, #0x200000
	bl ScanStart
_022D95D0:
	mov r0, #3
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D95D8: .word 0x000082EA
_022D95DC: .word WCM_Bssid_Any
_022D95E0: .word WCM_Essid_Any
	arm_func_end SearchAround

	arm_func_start SearchAround2ndLap
SearchAround2ndLap: ; 0x022D95E4
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0
	strb r0, [r4, #0xd15]
	ldrb r2, [r4, #0xd0b]
	mov r1, r2, lsl #0x18
	mov r1, r1, lsr #0x1c
	add r1, r1, #1
	and r1, r1, #0xff
	bic r2, r2, #0xf0
	mov r1, r1, lsl #0x1c
	orr r1, r2, r1, lsr #24
	strb r1, [r4, #0xd0b]
	bl DWCi_AC_MakeSearchList
	mov r0, #1
	strb r0, [r4, #0xd11]
	mov r0, #3
	ldmia sp!, {r4, pc}
	arm_func_end SearchAround2ndLap

	arm_func_start SearchDifferChannel
SearchDifferChannel: ; 0x022D962C
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_GetTick
	ldr r3, [r4, #0xcb0]
	ldr r2, [r4, #0xcb4]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022D9750 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	cmpeq r0, #0x96
	bhs _022D9688
	ldrb r0, [r4, #0xd0f]
	add r0, r4, r0, lsl #2
	ldrb r0, [r0, #0x447]
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x1f
	cmp r0, #1
	bne _022D9748
_022D9688:
	ldrb r1, [r4, #0xd0f]
	add r0, r4, #0x47
	add r2, r0, #0x400
	ldrb r0, [r2, r1, lsl #2]
	orr r0, r0, #0x80
	strb r0, [r2, r1, lsl #2]
	ldrb r2, [r4, #0xd12]
	ldrb r1, [r4, #0xd0f]
	cmp r1, r2
	bhs _022D96E0
_022D96B0:
	add r0, r4, r1, lsl #2
	ldrb r0, [r0, #0x447]
	mov r0, r0, lsl #0x18
	movs r0, r0, lsr #0x1f
	beq _022D96E0
	ldrb r0, [r4, #0xd0f]
	add r0, r0, #1
	strb r0, [r4, #0xd0f]
	ldrb r2, [r4, #0xd12]
	and r1, r0, #0xff
	cmp r1, r2
	blo _022D96B0
_022D96E0:
	cmp r2, r1
	bhi _022D9700
	mov r2, #0
	mov r0, r4
	mov r1, #4
	strb r2, [r4, #0xd0f]
	bl NextSearchCheck
	ldmia sp!, {r4, pc}
_022D9700:
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	ldrb r2, [r4, #0xd0f]
	mov r0, #0xc0
	add r1, r4, #0x74
	smulbb ip, r2, r0
	add r0, r4, ip
	add r0, r0, #0x400
	ldrh r2, [r0, #0xa6]
	add r0, r4, #0x7c
	add r3, r1, #0x400
	add r1, r0, #0x400
	add r0, r3, ip
	add r1, r1, ip
	sub r2, r2, #1
	mov r3, #0x300000
	bl ScanStart
_022D9748:
	mov r0, #4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D9750: .word 0x000082EA
	arm_func_end SearchDifferChannel

	arm_func_start SearchStealth
SearchStealth: ; 0x022D9754
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_GetTick
	ldr r3, [r4, #0xcb0]
	ldr r2, [r4, #0xcb4]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022D986C ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	cmpeq r0, #0x96
	bhs _022D97B4
	ldrb r1, [r4, #0xd0f]
	mov r0, #0x24
	mla r0, r1, r0, r4
	ldrb r0, [r0, #0x300]
	mov r0, r0, lsl #0x1c
	mov r0, r0, lsr #0x1c
	cmp r0, #1
	bne _022D9864
_022D97B4:
	ldrb r1, [r4, #0xd0f]
	mov r0, #0x24
	add r2, r4, #0x300
	smulbb r1, r1, r0
	ldrb r0, [r2, r1]
	bic r0, r0, #0xf
	strb r0, [r2, r1]
	ldrb r0, [r4, #0xd0f]
	add r0, r0, #1
	strb r0, [r4, #0xd0f]
	ldrb r1, [r4, #0xd10]
	and r0, r0, #0xff
	cmp r1, r0
	bhi _022D980C
	ldrb r1, [r4, #0xd15]
	mov r0, #0
	add r1, r1, #1
	strb r1, [r4, #0xd15]
	strb r0, [r4, #0xd0f]
	ldrb r0, [r4, #0xd15]
	bl DWCi_AC_GetStealthChannel
	strb r0, [r4, #0xd11]
_022D980C:
	add r0, r4, #0xd00
	ldrsb r0, [r0, #0x11]
	cmp r0, #0
	bge _022D9834
	mov r2, #0
	mov r0, r4
	mov r1, #5
	strb r2, [r4, #0xd15]
	bl NextSearchCheck
	ldmia sp!, {r4, pc}
_022D9834:
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	ldrb r3, [r4, #0xd0f]
	add r1, r4, #0x304
	mov r0, #0x24
	add r2, r4, #0xd00
	mla r1, r3, r0, r1
	ldrsb r2, [r2, #0x11]
	ldr r0, _022D9870 ; =WCM_Bssid_Any
	mov r3, #0x300000
	bl ScanStart
_022D9864:
	mov r0, #5
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D986C: .word 0x000082EA
_022D9870: .word WCM_Bssid_Any
	arm_func_end SearchStealth

	arm_func_start NextSearchCheck
NextSearchCheck: ; 0x022D9874
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	cmp r4, #3
	beq _022D989C
	cmp r4, #4
	beq _022D98FC
	cmp r4, #5
	beq _022D9908
	b _022D9928
_022D989C:
	ldrb r1, [r5, #0xd12]
	cmp r1, #0
	addeq r1, r5, #0xd00
	ldreqh r1, [r1, #0x16]
	cmpeq r1, #0
	beq _022D98D8
	mov r0, #1
	bl DWCi_AC_MakeSearchList
	cmp r0, #0
	movne r4, #4
	bne _022D9928
	mov r0, r5
	bl CheckStartStealthSearch
	mov r4, r0
	b _022D9928
_022D98D8:
	ldrb r1, [r5, #0xd0b]
	mov r1, r1, lsl #0x18
	mov r1, r1, lsr #0x1c
	cmp r1, #1
	movhs r4, #6
	bhs _022D9928
	bl SearchAround2ndLap
	mov r4, r0
	b _022D9928
_022D98FC:
	bl CheckStartStealthSearch
	mov r4, r0
	b _022D9928
_022D9908:
	ldrb r1, [r5, #0xd0b]
	mov r1, r1, lsl #0x18
	mov r1, r1, lsr #0x1c
	cmp r1, #1
	movhs r4, #6
	bhs _022D9928
	bl SearchAround2ndLap
	mov r4, r0
_022D9928:
	mov r0, r4
	bl DWCi_AC_SearchRestart
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end NextSearchCheck

	arm_func_start SearchEndCheck
SearchEndCheck: ; 0x022D9938
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	cmp r4, #0x11
	moveq r0, r4
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrb r2, [r5, #0xd12]
	mov r1, #0
	cmp r2, #0
	bls _022D9980
_022D9960:
	add r0, r5, r1, lsl #2
	ldrb r0, [r0, #0x444]
	cmp r0, #0
	beq _022D9980
	add r0, r1, #1
	and r1, r0, #0xff
	cmp r1, r2
	blo _022D9960
_022D9980:
	cmp r4, #6
	bne _022D99B4
	cmp r2, r1
	bne _022D99E0
	cmp r1, #0
	bne _022D99A4
	mov r0, #5
	bl DWCi_AC_SetError
	b _022D99AC
_022D99A4:
	mov r0, #6
	bl DWCi_AC_SetError
_022D99AC:
	mov r0, #0x11
	ldmia sp!, {r3, r4, r5, pc}
_022D99B4:
	cmp r2, #0
	moveq r0, r4
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r2, r1
	moveq r0, r4
	ldmeqia sp!, {r3, r4, r5, pc}
	add r0, r5, r1, lsl #2
	ldrb r0, [r0, #0x446]
	cmp r0, #0x14
	movlo r0, r4
	ldmloia sp!, {r3, r4, r5, pc}
_022D99E0:
	strb r1, [r5, #0xd13]
	bl WCM_EndSearchAsync
	cmp r0, #1
	strneb r4, [r5, #0xd0e]
	movne r4, #7
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SearchEndCheck

	arm_func_start CheckStartStealthSearch
CheckStartStealthSearch: ; 0x022D99FC
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #0xd00
	ldrh r0, [r0, #0x16]
	cmp r0, #0
	beq _022D9A38
	mov r0, #2
	bl DWCi_AC_MakeSearchList
	cmp r0, #0
	beq _022D9A38
	mov r0, #0
	bl DWCi_AC_GetStealthChannel
	strb r0, [r4, #0xd11]
	mov r0, #5
	ldmia sp!, {r4, pc}
_022D9A38:
	ldrb r0, [r4, #0xd0b]
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x1c
	cmp r0, #1
	movhs r0, #6
	ldmhsia sp!, {r4, pc}
	mov r0, r4
	bl SearchAround2ndLap
	ldmia sp!, {r4, pc}
	arm_func_end CheckStartStealthSearch

	arm_func_start ScanStart
ScanStart: ; 0x022D9A5C
	stmdb sp!, {r3, lr}
	ldr ip, _022D9A7C ; =ov00_0231819C
	cmp r2, #0xc
	movgt r2, #0xc
	ldr r2, [ip, r2, lsl #2]
	orr r2, r3, r2
	bl WCM_SearchAsync
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D9A7C: .word ov00_0231819C
	arm_func_end ScanStart

