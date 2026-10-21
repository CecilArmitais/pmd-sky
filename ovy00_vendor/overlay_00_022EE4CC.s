	.include "asm/macros.inc"
	.include "include/overlay_00_022EE4CC.inc"

	.text

	arm_func_start DWCi_Util_WiFiId_scrambleUid
DWCi_Util_WiFiId_scrambleUid: ; 0x022EE4CC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	ldr r4, _022EE644 ; =0x0000FFFF
	mov lr, #0
	and ip, lr, #0
	add r5, r4, #0xff0000
	and r2, r2, #1
	mov r6, ip, lsl #2
	and r3, r3, #3
	and r5, r1, r5
	orr r1, r3, r2, lsl #2
	orr r6, r6, r2, lsr #30
	mov r7, ip, lsl #3
	and r2, r0, r4
	orr r0, r1, r5, lsl #3
	orr r1, r0, r2, lsl #27
	mov r3, ip, lsl #0x1b
	orr r3, r3, r2, lsr #5
	orr r7, r7, r5, lsr #29
	orr r0, ip, r6
	orr r0, r7, r0
	orr r0, r3, r0
	add r2, sp, #8
	str r1, [sp, #8]
	str r0, [sp, #0xc]
_022EE530:
	ldrb r0, [r2]
	add lr, lr, #1
	cmp lr, #6
	eor r0, r0, #0xd6
	strb r0, [r2], #1
	blt _022EE530
	ldr r2, _022EE648 ; =ov00_02318274
	add r4, sp, #8
	mov r5, #0
_022EE554:
	ldrb r3, [r4]
	add r5, r5, #1
	cmp r5, #5
	mov r0, r3, asr #4
	and r1, r0, #0xf
	and r0, r3, #0xf
	ldrb r1, [r2, r1]
	ldrb r0, [r2, r0]
	orr r0, r0, r1, lsl #4
	strb r0, [r4], #1
	blt _022EE554
	add r0, sp, #8
	add r1, sp, #0
	mov r2, #8
	bl MI_CpuCopy8
	ldr r4, _022EE64C ; =ov00_0231826C
	add r3, sp, #0
	mov r5, #0
	add r0, sp, #8
_022EE5A0:
	ldrb r2, [r3], #1
	ldrb r1, [r4], #1
	add r5, r5, #1
	cmp r5, #5
	strb r2, [r0, r1]
	blt _022EE5A0
	ldrb r2, [sp, #0xd]
	mov r1, #0
	ldr r3, [sp, #8]
	and r2, r2, #7
	strb r1, [sp, #0xf]
	strb r1, [sp, #0xe]
	strb r2, [sp, #0xd]
	ldr r2, [sp, #0xc]
	mov r4, r3, lsl #1
	mov r2, r2, lsl #1
	orr r2, r2, r3, lsr #31
	str r2, [sp, #0xc]
	ldrb r2, [sp, #0xd]
	str r4, [sp, #8]
	ldrb r3, [sp, #8]
	mov r2, r2, asr #3
	and r2, r2, #1
	orr r2, r3, r2
	strb r2, [sp, #8]
_022EE604:
	ldrb r2, [r0]
	add r1, r1, #1
	cmp r1, #6
	eor r2, r2, #0x67
	strb r2, [r0], #1
	blt _022EE604
	ldrb r0, [sp, #0xd]
	mov r1, #0
	strb r1, [sp, #0xf]
	and r0, r0, #7
	strb r1, [sp, #0xe]
	strb r0, [sp, #0xd]
	ldr r0, [sp, #8]
	ldr r1, [sp, #0xc]
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EE644: .word 0x0000FFFF
_022EE648: .word ov00_02318274
_022EE64C: .word ov00_0231826C
	arm_func_end DWCi_Util_WiFiId_scrambleUid

	arm_func_start Dwci_Auth_GetNewWiFiInfo
Dwci_Auth_GetNewWiFiInfo: ; 0x022EE650
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x24
	mov sl, r0
	bl DWCi_BM_GetWiFiInfo
	bl RTC_Init
	add r0, sp, #0x14
	bl RTC_GetDate
	cmp r0, #0
	addne sp, sp, #0x24
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #8
	bl RTC_GetTime
	cmp r0, #0
	addne sp, sp, #0x24
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x14
	add r1, sp, #8
	bl RTC_ConvertDateTimeToSecond
	mov r4, r0
	mov r0, #0
	subs r2, r4, r0
	sbcs r2, r1, r0
	addlt sp, sp, #0x24
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	bl OS_IsTickAvailable
	cmp r0, #0
	beq _022EE6CC
	ldr r0, _022EE81C ; =OS_GetTick
	adds r4, r4, r0
_022EE6CC:
	add r0, sp, #0
	bl OS_GetMacAddress
	ldrb r0, [sp, #1]
	ldr r5, _022EE820 ; =0x5D588B65
	ldr r6, _022EE824 ; =0x00269EC3
	ldrb r1, [sp]
	mla sb, r4, r5, r6
	mov r0, r0, lsl #8
	orr r1, r0, r1, lsl #16
	ldrb r2, [sp, #2]
	ldr r0, _022EE828 ; =0x000009BF
	ldrb r7, [sp, #4]
	orr r1, r2, r1
	cmp r1, r0
	mov r2, sb, lsr #0x10
	mov r0, #0x3e8
	mul r3, r2, r0
	mov r2, r3, lsr #0x10
	movne r1, #1
	ldrb r0, [sp, #5]
	ldrb r4, [sp, #3]
	mov r3, r7, lsl #8
	moveq r1, #0
	orr r4, r3, r4, lsl #16
	strh r2, [sl, #0x10]
	mov r3, #0
	str r3, [sl]
	str r3, [sl, #4]
	ldrh r2, [sl, #0x12]
	and r7, r1, #0xff
	orr r8, r0, r4
	str r3, [sl, #8]
	cmp r2, #0
	str r3, [sl, #0xc]
	bne _022EE7BC
	ldr r0, [sl, #8]
	cmp r3, r3
	cmpeq r0, r3
	bne _022EE810
	mov fp, r3
	mov r4, r3
_022EE770:
	mul r0, sb, r5
	adds sb, r0, r6
	bne _022EE788
_022EE77C:
	mul r0, sb, r5
	adds sb, r0, r6
	beq _022EE77C
_022EE788:
	strh sb, [sl, #0x12]
	ldrh r0, [sl, #0x12]
	mov r1, r8
	mov r2, r7
	mov r3, #0
	bl DWCi_Util_WiFiId_scrambleUid
	str r0, [sl, #8]
	str r1, [sl, #0xc]
	ldr r0, [sl, #8]
	cmp r1, fp
	cmpeq r0, r4
	beq _022EE770
	b _022EE810
_022EE7BC:
	ldr r0, [sl, #8]
	cmp r3, r3
	cmpeq r0, r3
	bne _022EE810
	mov r6, r3
	mov r5, r3
	mov r4, r3
_022EE7D8:
	ldrh r0, [sl, #0x12]
	mov r1, r8
	mov r2, r7
	add r0, r0, #1
	strh r0, [sl, #0x12]
	ldrh r0, [sl, #0x12]
	mov r3, r6
	bl DWCi_Util_WiFiId_scrambleUid
	str r0, [sl, #8]
	str r1, [sl, #0xc]
	ldr r0, [sl, #8]
	cmp r1, r5
	cmpeq r0, r4
	beq _022EE7D8
_022EE810:
	mov r0, #1
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022EE81C: .word OS_GetTick
_022EE820: .word 0x5D588B65
_022EE824: .word 0x00269EC3
_022EE828: .word 0x000009BF
	arm_func_end Dwci_Auth_GetNewWiFiInfo

	arm_func_start DWCi_AUTH_MakeWiFiID
DWCi_AUTH_MakeWiFiID: ; 0x022EE82C
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	mov r4, r0
	add r0, sp, #0
	bl Dwci_Auth_GetNewWiFiInfo
	cmp r0, #0
	addeq sp, sp, #0x14
	moveq r0, #0
	ldmeqia sp!, {r3, r4, pc}
	add r0, sp, #0
	mov r1, r4
	bl DWCi_BM_SetWiFiInfo
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	arm_func_end DWCi_AUTH_MakeWiFiID

	arm_func_start DWCi_AUTH_UpDateWiFiID
DWCi_AUTH_UpDateWiFiID: ; 0x022EE870
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x14
	mov r5, r0
	add r0, sp, #0
	mov r4, r1
	bl DWCi_BM_GetWiFiInfo
	add ip, r5, #8
	ldmia ip, {r2, r3}
	stmia r5, {r2, r3}
	add r1, sp, #8
	ldmia r1, {r2, r3}
	mov r0, r5
	mov r1, r4
	stmia ip, {r2, r3}
	bl DWCi_BM_SetWiFiInfo
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, pc}
	arm_func_end DWCi_AUTH_UpDateWiFiID

	arm_func_start Dwci_Auth_RemakeWiFiID
Dwci_Auth_RemakeWiFiID: ; 0x022EE8C0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x24
	add r2, sp, #0
	mov r1, #0
	mov sl, r0
	strb r1, [r2]
	strb r1, [r2, #1]
	strb r1, [r2, #2]
	strb r1, [r2, #3]
	strb r1, [r2, #4]
	strb r1, [r2, #5]
	bl DWCi_BM_GetWiFiInfo
	bl RTC_Init
	add r0, sp, #0x14
	bl RTC_GetDate
	cmp r0, #0
	addne sp, sp, #0x24
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #8
	bl RTC_GetTime
	cmp r0, #0
	addne sp, sp, #0x24
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x14
	add r1, sp, #8
	bl RTC_ConvertDateTimeToSecond
	mov r4, r0
	mov r0, #0
	subs r2, r4, r0
	sbcs r2, r1, r0
	addlt sp, sp, #0x24
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	bl OS_IsTickAvailable
	cmp r0, #0
	beq _022EE95C
	ldr r0, _022EEA50 ; =OS_GetTick
	adds r4, r4, r0
_022EE95C:
	add r0, sp, #0
	bl OS_GetMacAddress
	ldrb r0, [sp, #1]
	ldr r5, _022EEA54 ; =0x5D588B65
	ldr r6, _022EEA58 ; =0x00269EC3
	ldrb r1, [sp]
	mov r0, r0, lsl #8
	mla sb, r4, r5, r6
	orr r1, r0, r1, lsl #16
	ldrb r2, [sp, #2]
	ldr r0, _022EEA5C ; =0x000009BF
	ldrb r7, [sp, #4]
	orr r1, r2, r1
	cmp r1, r0
	movne r1, #1
	mov r2, sb, lsr #0x10
	mov r0, #0x3e8
	mul r4, r2, r0
	mov r2, r4, lsr #0x10
	ldrb r0, [sp, #5]
	ldrb r8, [sp, #3]
	mov r4, r7, lsl #8
	moveq r1, #0
	mov r3, #0
	strh r2, [sl, #0x10]
	str r3, [sl, #8]
	str r3, [sl, #0xc]
	orr r4, r4, r8, lsl #16
	ldr r2, [sl, #8]
	cmp r3, #0
	cmpeq r2, #0
	and r7, r1, #0xff
	orr r8, r0, r4
	bne _022EEA44
	mov fp, r3
	mov r4, r3
_022EE9EC:
	mla sb, r5, sb, r6
	b _022EE9F8
_022EE9F4:
	mla sb, r5, sb, r6
_022EE9F8:
	cmp sb, #0
	beq _022EE9F4
	ldrh r2, [sl, #0x12]
	mov r0, sb, lsl #0x10
	mov r1, r0, lsr #0x10
	cmp r2, r0, lsr #16
	beq _022EE9F4
	strh r1, [sl, #0x12]
	ldrh r0, [sl, #0x12]
	mov r1, r8
	mov r2, r7
	mov r3, #0
	bl DWCi_Util_WiFiId_scrambleUid
	str r0, [sl, #8]
	str r1, [sl, #0xc]
	ldr r0, [sl, #8]
	cmp r1, fp
	cmpeq r0, r4
	beq _022EE9EC
_022EEA44:
	mov r0, #1
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022EEA50: .word OS_GetTick
_022EEA54: .word 0x5D588B65
_022EEA58: .word 0x00269EC3
_022EEA5C: .word 0x000009BF
	arm_func_end Dwci_Auth_RemakeWiFiID

	arm_func_start DWC_Auth_GetId
DWC_Auth_GetId: ; 0x022EEA60
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	mov r4, r0
	add r0, sp, #0
	bl DWCi_BM_GetWiFiInfo
	add r0, sp, #0
	ldmia r0, {r2, r3}
	stmia r4, {r2, r3}
	add r1, sp, #8
	add r0, r4, #8
	ldmia r1, {r2, r3}
	stmia r0, {r2, r3}
	ldr r0, [sp, #4]
	ldr r1, [sp]
	cmp r0, #0
	mov r0, #0
	cmpeq r1, #0
	movne r0, #1
	str r0, [r4, #0x10]
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	arm_func_end DWC_Auth_GetId

	arm_func_start DWC_Auth_CheckWiFiIDNeedCreate
DWC_Auth_CheckWiFiIDNeedCreate: ; 0x022EEAB4
	stmdb sp!, {lr}
	sub sp, sp, #0x14
	add r0, sp, #0
	bl DWCi_BM_GetWiFiInfo
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	cmp r0, #0
	cmpeq r1, #0
	mov r0, #0
	bne _022EEAF8
	ldr r1, [sp, #4]
	ldr r2, [sp]
	cmp r1, r0
	cmpeq r2, r0
	addeq sp, sp, #0x14
	moveq r0, #1
	ldmeqia sp!, {pc}
_022EEAF8:
	mov r0, #0
	add sp, sp, #0x14
	ldmia sp!, {pc}
	arm_func_end DWC_Auth_CheckWiFiIDNeedCreate

	arm_func_start b64size
b64size: ; 0x022EEB04
	ldr r1, _022EEB38 ; =0xAAAAAAAB
	mov r3, #3
	umull r1, r2, r0, r1
	mov r2, r2, lsr #1
	umull r1, r2, r3, r2
	subs r2, r0, r1
	ldr r1, _022EEB38 ; =0xAAAAAAAB
	movne r3, #1
	umull r1, r2, r0, r1
	moveq r3, #0
	add r0, r3, r2, lsr #1
	mov r0, r0, lsl #2
	bx lr
	.align 2, 0
_022EEB38: .word 0xAAAAAAAB
	arm_func_end b64size

	arm_func_start my_randinit
my_randinit: ; 0x022EEB3C
	ldr r1, _022EEB4C ; =ov00_02327720
	orr r0, r0, r0, lsl #16
	str r0, [r1]
	bx lr
	.align 2, 0
_022EEB4C: .word ov00_02327720
	arm_func_end my_randinit

	arm_func_start my_rand
my_rand: ; 0x022EEB50
	stmdb sp!, {r3, lr}
	ldr r1, _022EEB88 ; =ov00_0231A2C4
	ldr r0, _022EEB8C ; =ov00_02327720
	ldr r3, [r1, #0x4c]
	ldr r2, [r1, #0x48]
	ldr r0, [r0]
	ldr r1, [r1, #0x50]
	mla r0, r2, r0, r3
	bl _u32_div_f
	ldr r0, _022EEB8C ; =ov00_02327720
	mov r2, r1, asr #0x10
	str r1, [r0]
	and r0, r2, #0xff
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EEB88: .word ov00_0231A2C4
_022EEB8C: .word ov00_02327720
	arm_func_end my_rand

	arm_func_start Dwci_RankingValidateKey
Dwci_RankingValidateKey: ; 0x022EEB90
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r4, _022EEC80 ; =ov00_0231A2C4
	mov ip, #0
	str ip, [r4, #0x10]
	ldr r4, [sp, #0x18]
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl strlen
	cmp r0, #0x20
	movhs r0, #0
	ldmhsia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r7
	bl strlen
	cmp r0, #0x14
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	sub r0, r6, #5
	tst r0, #7
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	tst r5, #1
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r2, #0
	mov r1, r2
_022EEBFC:
	mov r0, r4, lsr r1
	and r0, r0, #1
	cmp r0, #1
	add r1, r1, #1
	addeq r2, r2, #1
	cmp r1, #0x20
	blt _022EEBFC
	cmp r2, #1
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, _022EEC84 ; =ov00_0231A2D8
	mov r1, r8
	mov r2, #0x20
	bl strncpy
	ldr r3, _022EEC88 ; =ov00_0231A2F8
	mov r2, #0xa
_022EEC3C:
	ldrb r1, [r7]
	ldrb r0, [r7, #1]
	add r7, r7, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022EEC3C
	ldr r1, _022EEC80 ; =ov00_0231A2C4
	ldr r0, [sp, #0x1c]
	str r6, [r1, #0x48]
	str r5, [r1, #0x4c]
	str r4, [r1, #0x50]
	str r0, [r1, #0x54]
	mov r0, #1
	str r0, [r1, #0x10]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022EEC80: .word ov00_0231A2C4
_022EEC84: .word ov00_0231A2D8
_022EEC88: .word ov00_0231A2F8
	arm_func_end Dwci_RankingValidateKey

	arm_func_start Dwci_RankingSessionCompleteCallback_Helper
Dwci_RankingSessionCompleteCallback_Helper: ; 0x022EEC8C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x50
	ldr r4, _022EEE30 ; =ov00_02318284
	add r3, sp, #0
	mov r6, r0
	mov r5, r1
	mov r2, #8
_022EECA8:
	ldrb r1, [r4]
	ldrb r0, [r4, #1]
	add r4, r4, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _022EECA8
	ldrb r0, [r4]
	cmp r5, #0x28
	addle sp, sp, #0x50
	strb r0, [r3]
	movle r0, #0
	ldmleia sp!, {r4, r5, r6, r7, r8, pc}
	sub r4, r5, #0x28
	mov r0, r4
	bl b64size
	add r1, r0, #0x29
	mov r0, #7
	bl DWC_Alloc
	movs r7, r0
	addeq sp, sp, #0x50
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r8, _022EEE34 ; =ov00_0231A2F8
	mov r3, r7
	mov r2, #0xa
_022EED14:
	ldrb r1, [r8]
	ldrb r0, [r8, #1]
	add r8, r8, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022EED14
	mov r0, r6
	mov r2, r4
	add r1, r7, #0x14
	mov r3, #2
	bl B64Encode
	mov r0, r4
	bl b64size
	add r1, r7, #0x14
	ldr r3, _022EEE34 ; =ov00_0231A2F8
	add r8, r1, r0
	mov r2, #0xa
_022EED60:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r8]
	strb r0, [r8, #1]
	add r8, r8, #2
	bne _022EED60
	mov r0, r4
	bl b64size
	mov r2, r0
	add r0, sp, #0x11
	mov r1, r7
	add r2, r2, #0x28
	bl MATH_CalcSHA1
	mov r1, r7
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	mov r2, #0
	add r3, sp, #0x11
	mov r7, r2
	add r1, sp, #0x25
	add r8, sp, #0
_022EEDC0:
	ldrb ip, [r3], #1
	add r2, r2, #1
	add r0, r1, r7
	mov lr, ip, asr #4
	and ip, ip, #0xf
	ldrsb lr, [r8, lr]
	ldrsb ip, [r8, ip]
	cmp r2, #0x14
	strb lr, [r1, r7]
	strb ip, [r0, #1]
	add r7, r7, #2
	blt _022EEDC0
	sub r0, r5, #0x28
	mov r3, #0
	add r0, r6, r0
	mov r2, #0x28
	strb r3, [sp, #0x4d]
	bl strncmp
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r1, _022EEE38 ; =ov00_0231A2C4
	mov r0, #1
	str r6, [r1, #0x6c]
	str r4, [r1, #0x70]
	add sp, sp, #0x50
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022EEE30: .word ov00_02318284
_022EEE34: .word ov00_0231A2F8
_022EEE38: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionCompleteCallback_Helper

	arm_func_start DWCi_RankingSessionProgressCallback
DWCi_RankingSessionProgressCallback: ; 0x022EEE3C
	bx lr
	arm_func_end DWCi_RankingSessionProgressCallback

	arm_func_start Dwci_RankingSessionCompleteCallback
Dwci_RankingSessionCompleteCallback: ; 0x022EEE40
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x48
	ldr r3, _022EF0B0 ; =ov00_0231A2C4
	mvn r4, #0
	str r4, [r3, #0xc]
	ldr ip, [r3, #4]
	mov r5, r0
	cmp ip, #1
	mov r4, r1
	addeq sp, sp, #0x48
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r2, #0
	bne _022EF0A0
	cmp ip, #5
	beq _022EEE8C
	cmp ip, #7
	beq _022EEFB8
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EEE8C:
	cmp r4, #0x20
	bne _022EEFA0
	ldr r0, [r3, #0x5c]
	ldr r3, _022EF0B4 ; =ov00_02318295
	add lr, sp, #0
	add r4, r0, #0x14
	mov r2, #8
_022EEEA8:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [lr]
	strb r0, [lr, #1]
	add lr, lr, #2
	subs r2, r2, #1
	bne _022EEEA8
	ldrb r0, [r3]
	ldr r3, _022EF0B8 ; =ov00_0231A2F8
	add ip, sp, #0x11
	strb r0, [lr]
	mov r2, #0xa
_022EEEDC:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	subs r2, r2, #1
	bne _022EEEDC
	add r0, sp, #0x25
	mov r1, r5
	mov r2, #0x20
	bl memcpy
	add r1, sp, #0x11
	mov r0, r4
	mov r2, #0x34
	bl MATH_CalcSHA1
	mov r0, #0
	ldr r2, _022EF0B0 ; =ov00_0231A2C4
	mov r1, r0
	add lr, sp, #0
_022EEF2C:
	ldrb ip, [r4, r0]
	ldr r3, [r2, #0x5c]
	mov ip, ip, asr #4
	ldrsb ip, [lr, ip]
	strb ip, [r3, r1]
	ldrb ip, [r4, r0]
	ldr r3, [r2, #0x5c]
	add r0, r0, #1
	and ip, ip, #0xf
	ldrsb ip, [lr, ip]
	add r3, r3, r1
	cmp r0, #0x14
	strb ip, [r3, #1]
	add r1, r1, #2
	blt _022EEF2C
	ldr r0, _022EF0BC ; =ov00_0231A368
	bl strlen
	ldr r1, _022EF0B0 ; =ov00_0231A2C4
	mov r4, #0x26
	ldr r3, [r1, #0x5c]
	mov r2, #0x29
	strb r4, [r3, -r0]
	ldr r1, [r1, #0x5c]
	ldr r0, _022EF0C0 ; =ov00_0231A33C
	bl strncpy
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	mov r1, #6
	str r1, [r0, #4]
	b _022EEFA8
_022EEFA0:
	mov r0, #1
	str r0, [r3, #4]
_022EEFA8:
	mov r0, r5
	bl DWCi_GsFree
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EEFB8:
	ldr r0, _022EF0C4 ; =ov00_0231A370
	bl strlen
	mov r2, r0
	ldr r1, _022EF0C4 ; =ov00_0231A370
	mov r0, r5
	bl strncmp
	cmp r0, #0
	bne _022EEFF4
	mov r0, r5
	bl DWCi_GsFree
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	mov r1, #1
	str r1, [r0, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EEFF4:
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	ldr r0, [r0, #0x64]
	cmp r0, #0
	beq _022EF014
	bl DWCi_GsFree
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	mov r1, #0
	str r1, [r0, #0x64]
_022EF014:
	mov r0, r5
	mov r1, r4
	bl Dwci_RankingSessionCompleteCallback_Helper
	cmp r0, #0
	bne _022EF044
	mov r0, r5
	bl DWCi_GsFree
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	mov r1, #1
	str r1, [r0, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EF044:
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	ldr r2, [r0, #0x74]
	cmp r2, #0
	beq _022EF084
	mov r0, r5
	mov r1, r4
	blx r2
	cmp r0, #0
	bne _022EF084
	mov r0, r5
	bl DWCi_GsFree
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	mov r1, #1
	str r1, [r0, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EF084:
	ldr r0, _022EF0B0 ; =ov00_0231A2C4
	mov r1, #8
	str r5, [r0, #0x64]
	str r4, [r0, #0x68]
	str r1, [r0, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
_022EF0A0:
	mov r0, #1
	str r0, [r3, #4]
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022EF0B0: .word ov00_0231A2C4
_022EF0B4: .word ov00_02318295
_022EF0B8: .word ov00_0231A2F8
_022EF0BC: .word ov00_0231A368
_022EF0C0: .word ov00_0231A33C
_022EF0C4: .word ov00_0231A370
	arm_func_end Dwci_RankingSessionCompleteCallback

	arm_func_start Dwci_RankingSessionEncrypt
Dwci_RankingSessionEncrypt: ; 0x022EF0C8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r4, [sp, #0x20]
	mov sb, r2
	add r7, r4, sb
	mov r4, r0
	mov sl, r1
	add r1, r7, #4
	mov r0, #7
	mov r8, r3
	mov r6, #0
	bl DWC_Alloc
	movs r5, r0
	moveq r0, #2
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	cmp sb, #0
	mov r2, r6
	ble _022EF124
_022EF10C:
	ldrb r1, [sl, r2]
	add r0, r5, r2
	add r2, r2, #1
	strb r1, [r0, #4]
	cmp r2, sb
	blt _022EF10C
_022EF124:
	ldr r3, [sp, #0x20]
	mov sl, #0
	cmp r3, #0
	ble _022EF150
	add r2, r5, sb
_022EF138:
	ldrb r1, [r8, sl]
	add r0, r2, sl
	add sl, sl, #1
	strb r1, [r0, #4]
	cmp sl, r3
	blt _022EF138
_022EF150:
	cmp r7, #0
	mov r1, #0
	ble _022EF174
_022EF15C:
	add r0, r5, r1
	ldrb r0, [r0, #4]
	add r1, r1, #1
	cmp r1, r7
	add r6, r6, r0
	blt _022EF15C
_022EF174:
	mov r0, r6
	bl my_randinit
	cmp r7, #0
	mov r8, #0
	ble _022EF1A8
_022EF188:
	bl my_rand
	add r2, r5, r8
	ldrb r1, [r2, #4]
	add r8, r8, #1
	cmp r8, r7
	eor r0, r1, r0
	strb r0, [r2, #4]
	blt _022EF188
_022EF1A8:
	ldr r1, _022EF20C ; =ov00_0231A2C4
	mov r0, r5
	ldr r2, [r1, #0x54]
	mov r1, r4
	eor r6, r6, r2
	mov r2, r6, lsr #0x18
	strb r2, [r5]
	mov r2, r6, lsr #0x10
	strb r2, [r5, #1]
	mov r2, r6, lsr #8
	strb r2, [r5, #2]
	add r2, r7, #4
	mov r3, #2
	strb r6, [r5, #3]
	bl B64Encode
	mov r1, r5
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	add r0, r7, #4
	bl b64size
	mov r1, #0
	strb r1, [r4, r0]
	mov r0, r1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022EF20C: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionEncrypt

	arm_func_start Dwci_RankingSessionInitialize
Dwci_RankingSessionInitialize: ; 0x022EF210
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x28
	mov r5, #0
	add r4, sp, #8
	ldr r2, _022EF370 ; =ov00_0231A2C4
	sub r3, r5, #1
	strb r5, [r4]
	strb r5, [r4, #1]
	strb r5, [r4, #2]
	strb r5, [r4, #3]
	strb r5, [r4, #4]
	strb r5, [r4, #5]
	strb r5, [r4, #6]
	strb r5, [r4, #7]
	strb r5, [r4, #8]
	str r3, [r2, #0xc]
	str r5, [r2, #0x58]
	str r5, [r2, #0x5c]
	str r5, [r2, #0x60]
	str r5, [r2, #0x64]
	mov r4, r1
	str r5, [r2, #0x68]
	cmp r0, #0
	beq _022EF288
	cmp r0, #1
	beq _022EF294
	cmp r0, #2
	ldreq r0, _022EF374 ; =ov00_0231A3C4
	streq r0, [r2]
	b _022EF29C
_022EF288:
	ldr r0, _022EF378 ; =ov00_0231A378
	str r0, [r2]
	b _022EF29C
_022EF294:
	ldr r0, _022EF37C ; =ov00_0231A3A0
	str r0, [r2]
_022EF29C:
	add r0, sp, #0x11
	mov r1, r4
	mov r2, #0x14
	bl strncpy
	mov r3, #0
	add r0, sp, #8
	add r1, r4, #0x14
	mov r2, #8
	strb r3, [sp, #0x25]
	bl strncpy
	mov r1, #0
	mov r2, #0x10
	bl strtoul
	mov r7, r0
	add r0, sp, #8
	add r1, r4, #0x1c
	mov r2, #8
	bl strncpy
	mov r1, #0
	mov r2, #0x10
	bl strtoul
	mov r6, r0
	add r0, sp, #8
	add r1, r4, #0x24
	mov r2, #8
	bl strncpy
	mov r1, #0
	mov r2, #0x10
	bl strtoul
	mov r5, r0
	add r0, sp, #8
	add r1, r4, #0x2c
	mov r2, #8
	bl strncpy
	mov r1, #0
	mov r2, #0x10
	bl strtoul
	str r5, [sp]
	str r0, [sp, #4]
	mov r2, r7
	mov r3, r6
	add r0, r4, #0x34
	add r1, sp, #0x11
	bl Dwci_RankingValidateKey
	mov r0, #0
	bl DWC_InitGHTTP
	ldr r0, _022EF370 ; =ov00_0231A2C4
	mov r2, #3
	mov r1, #1
	str r2, [r0, #4]
	str r1, [r0, #8]
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EF370: .word ov00_0231A2C4
_022EF374: .word ov00_0231A3C4
_022EF378: .word ov00_0231A378
_022EF37C: .word ov00_0231A3A0
	arm_func_end Dwci_RankingSessionInitialize

	arm_func_start Dwci_RankingSessionProcess
Dwci_RankingSessionProcess: ; 0x022EF380
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r0, _022EF49C ; =ov00_0231A2C4
	ldr r1, [r0, #4]
	cmp r1, #8
	addls pc, pc, r1, lsl #2
	b _022EF48C
_022EF39C: ; jump table
	b _022EF48C ; case 0
	b _022EF3C0 ; case 1
	b _022EF48C ; case 2
	b _022EF48C ; case 3
	b _022EF3DC ; case 4
	b _022EF41C ; case 5
	b _022EF438 ; case 6
	b _022EF478 ; case 7
	b _022EF48C ; case 8
_022EF3C0:
	bl DWCi_IsError
	cmp r0, #0
	bne _022EF48C
	ldr r1, _022EF4A0 ; =0xFFFEA048
	mov r0, #6
	bl DWCi_SetError
	b _022EF48C
_022EF3DC:
	ldr r2, _022EF4A4 ; =Dwci_RankingSessionCompleteCallback
	mov r1, #0
	str r2, [sp]
	str r1, [sp, #4]
	ldr r0, [r0, #0x58]
	ldr r3, _022EF4A8 ; =DWCi_RankingSessionProgressCallback
	mov r2, r1
	bl DWC_GetGHTTPDataEx
	ldr r1, _022EF49C ; =ov00_0231A2C4
	cmp r0, #0
	str r0, [r1, #0xc]
	movge r0, #5
	strge r0, [r1, #4]
	movlt r0, #1
	strlt r0, [r1, #4]
	b _022EF48C
_022EF41C:
	bl DWC_ProcessGHTTP
	cmp r0, #0
	bne _022EF48C
	ldr r0, _022EF49C ; =ov00_0231A2C4
	mov r1, #1
	str r1, [r0, #4]
	b _022EF48C
_022EF438:
	ldr r2, _022EF4A4 ; =Dwci_RankingSessionCompleteCallback
	mov r1, #0
	str r2, [sp]
	str r1, [sp, #4]
	ldr r0, [r0, #0x58]
	ldr r3, _022EF4A8 ; =DWCi_RankingSessionProgressCallback
	mov r2, r1
	bl DWC_GetGHTTPDataEx
	ldr r1, _022EF49C ; =ov00_0231A2C4
	cmp r0, #0
	str r0, [r1, #0xc]
	movge r0, #7
	strge r0, [r1, #4]
	movlt r0, #1
	strlt r0, [r1, #4]
	b _022EF48C
_022EF478:
	bl DWC_ProcessGHTTP
	cmp r0, #0
	ldreq r0, _022EF49C ; =ov00_0231A2C4
	moveq r1, #1
	streq r1, [r0, #4]
_022EF48C:
	ldr r0, _022EF49C ; =ov00_0231A2C4
	ldr r0, [r0, #4]
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EF49C: .word ov00_0231A2C4
_022EF4A0: .word 0xFFFEA048
_022EF4A4: .word Dwci_RankingSessionCompleteCallback
_022EF4A8: .word DWCi_RankingSessionProgressCallback
	arm_func_end Dwci_RankingSessionProcess

	arm_func_start Dwci_RankingSessionCancel
Dwci_RankingSessionCancel: ; 0x022EF4AC
	stmdb sp!, {r3, lr}
	ldr r0, _022EF4D4 ; =ov00_0231A2C4
	ldr r0, [r0, #0xc]
	cmp r0, #0
	blt _022EF4C4
	bl DWC_CancelGHTTPRequest
_022EF4C4:
	ldr r0, _022EF4D4 ; =ov00_0231A2C4
	mov r1, #0
	str r1, [r0, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EF4D4: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionCancel

	arm_func_start Dwci_RankingSessionShutdown
Dwci_RankingSessionShutdown: ; 0x022EF4D8
	stmdb sp!, {r3, lr}
	ldr r0, _022EF544 ; =ov00_0231A2C4
	ldr r1, [r0, #0x58]
	cmp r1, #0
	beq _022EF504
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	ldr r0, _022EF544 ; =ov00_0231A2C4
	mov r1, #0
	str r1, [r0, #0x58]
_022EF504:
	ldr r0, _022EF544 ; =ov00_0231A2C4
	ldr r0, [r0, #0x64]
	cmp r0, #0
	beq _022EF528
	bl DWCi_GsFree
	ldr r0, _022EF544 ; =ov00_0231A2C4
	mov r1, #0
	str r1, [r0, #0x68]
	str r1, [r0, #0x64]
_022EF528:
	bl DWC_ShutdownGHTTP
	ldr r0, _022EF544 ; =ov00_0231A2C4
	mov r1, #2
	str r1, [r0, #4]
	mov r1, #0
	str r1, [r0, #8]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EF544: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionShutdown

	arm_func_start Dwci_RankingSessionGetResponse
Dwci_RankingSessionGetResponse: ; 0x022EF548
	ldr r1, _022EF55C ; =ov00_0231A2C4
	ldr r2, [r1, #0x70]
	str r2, [r0]
	ldr r0, [r1, #0x6c]
	bx lr
	.align 2, 0
_022EF55C: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionGetResponse

	arm_func_start Dwci_RankingSessionPutAsync
Dwci_RankingSessionPutAsync: ; 0x022EF560
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x34
	ldr r4, _022EF784 ; =ov00_0231A2C4
	mov sl, r0
	ldr r0, [r4, #0x10]
	mov sb, r1
	cmp r0, #1
	str r2, [sp, #0x10]
	mov r8, r3
	addne sp, sp, #0x34
	movne r0, #3
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x58]
	cmp r1, #0
	beq _022EF5B4
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	mov r0, r4
	mov r1, #0
	str r1, [r0, #0x58]
_022EF5B4:
	add r0, r8, #0xc
	bl b64size
	mov r7, r0
	ldr r0, _022EF788 ; =ov00_0231A3EC
	bl strlen
	mov r6, r0
	ldr r0, _022EF78C ; =ov00_0231A368
	bl strlen
	mov r5, r0
	ldr r2, _022EF790 ; =ov00_0231A3F4
	add r0, sp, #0x24
	mov r1, #0x10
	mov r3, sb
	bl snprintf
	mov fp, r0
	ldr r0, _022EF794 ; =ov00_0231A3F8
	bl strlen
	str r0, [sp, #0x14]
	mov r0, sl
	bl strlen
	str r0, [sp, #0x18]
	ldr r0, _022EF784 ; =ov00_0231A2C4
	ldr r0, [r0]
	bl strlen
	mov r4, r0
	ldr r0, _022EF798 ; =ov00_0231A2D8
	bl strlen
	add r1, r4, r0
	ldr r0, [sp, #0x18]
	add r1, r0, r1
	ldr r0, [sp, #0x14]
	add r0, r0, r1
	add r0, fp, r0
	add r0, r5, r0
	add r0, r0, #0x29
	add r0, r6, r0
	add r1, r7, r0
	mov r0, #7
	bl DWC_Alloc
	ldr r1, _022EF784 ; =ov00_0231A2C4
	cmp r0, #0
	str r0, [r1, #0x58]
	addeq sp, sp, #0x34
	moveq r0, #2
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	str sl, [sp]
	ldr r3, _022EF79C ; =ov00_0231A41C
	str sb, [sp, #4]
	str r3, [sp, #8]
	ldr r2, _022EF7A0 ; =ov00_0231A448
	ldr r3, _022EF798 ; =ov00_0231A2D8
	str r2, [sp, #0xc]
	ldr r2, [r1]
	ldr r1, _022EF7A4 ; =ov00_0231A400
	bl sprintf
	ldr r0, _022EF784 ; =ov00_0231A2C4
	ldr r4, [r0, #0x58]
	mov r0, r4
	bl strlen
	add r2, r4, r0
	ldr r1, _022EF784 ; =ov00_0231A2C4
	ldr r0, _022EF788 ; =ov00_0231A3EC
	str r2, [r1, #0x60]
	bl strlen
	ldr r4, _022EF784 ; =ov00_0231A2C4
	ldr r3, [sp, #0x10]
	ldr r5, [r4, #0x60]
	add r1, sp, #0x1c
	sub r0, r5, r0
	sub r0, r0, #0x28
	str r0, [r4, #0x5c]
	str sb, [sp, #0x1c]
	str r8, [sp, #0x20]
	str r8, [sp]
	ldr r0, [r4, #0x60]
	mov r2, #8
	bl Dwci_RankingSessionEncrypt
	cmp r0, #2
	bne _022EF71C
	mov r1, r4
	ldr r1, [r1, #0x58]
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	mov r0, r4
	mov r1, #0
	str r1, [r0, #0x58]
	add sp, sp, #0x34
	mov r0, #2
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022EF71C:
	ldr r0, [sp, #0x5c]
	cmp r0, #0
	beq _022EF74C
	mov r0, r4
	ldr r1, _022EF7A8 ; =ov00_0231A33C
	ldr r0, [r0, #0x5c]
	mov r2, #0x28
	bl memcpy
	mov r0, r4
	mov r1, #6
	str r1, [r0, #4]
	b _022EF76C
_022EF74C:
	ldr r0, _022EF78C ; =ov00_0231A368
	bl strlen
	mov r1, r4
	ldr r3, [r1, #0x5c]
	mov r4, #0
	mov r2, #4
	strb r4, [r3, -r0]
	str r2, [r1, #4]
_022EF76C:
	ldr r2, [sp, #0x58]
	ldr r1, _022EF784 ; =ov00_0231A2C4
	mov r0, #0
	str r2, [r1, #0x74]
	add sp, sp, #0x34
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022EF784: .word ov00_0231A2C4
_022EF788: .word ov00_0231A3EC
_022EF78C: .word ov00_0231A368
_022EF790: .word ov00_0231A3F4
_022EF794: .word ov00_0231A3F8
_022EF798: .word ov00_0231A2D8
_022EF79C: .word ov00_0231A41C
_022EF7A0: .word ov00_0231A448
_022EF7A4: .word ov00_0231A400
_022EF7A8: .word ov00_0231A33C
	arm_func_end Dwci_RankingSessionPutAsync

	arm_func_start Dwci_RankingSessionGetAsync
Dwci_RankingSessionGetAsync: ; 0x022EF7AC
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr lr, [sp, #0x10]
	mov ip, #0
	str lr, [sp]
	str ip, [sp, #4]
	bl Dwci_RankingSessionPutAsync
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_RankingSessionGetAsync

