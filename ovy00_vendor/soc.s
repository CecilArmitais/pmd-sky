	.include "asm/macros.inc"
	.include "include/soc.inc"

	.text

	arm_func_start SOC_Socket
SOC_Socket: ; 0x022CF1AC
	stmdb sp!, {r3, lr}
	cmp r1, #1
	bne _022CF1C4
	ldr r0, _022CF1D0 ; =ov00_02318888
	bl SOCL_CreateSocket
	ldmia sp!, {r3, pc}
_022CF1C4:
	ldr r0, _022CF1D4 ; =ov00_02318870
	bl SOCL_CreateSocket
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CF1D0: .word ov00_02318888
_022CF1D4: .word ov00_02318870
	arm_func_end SOC_Socket

	arm_func_start SOC_Bind
SOC_Bind: ; 0x022CF1D8
	ldrh r1, [r1, #2]
	ldr ip, _022CF200 ; =SOCL_Bind
	mov r2, r1, asr #8
	mov r1, r1, lsl #8
	and r2, r2, #0xff
	and r1, r1, #0xff00
	orr r1, r2, r1
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	bx ip
	.align 2, 0
_022CF200: .word SOCL_Bind
	arm_func_end SOC_Bind

	arm_func_start SOC_Connect
SOC_Connect: ; 0x022CF204
	stmdb sp!, {r4, lr}
	ldrh r2, [r1, #2]
	ldr lr, [r1, #4]
	mov r4, r2, asr #8
	mov r1, r2, lsl #8
	mov r3, lr, lsr #0x18
	mov r2, lr, lsr #8
	mov ip, lr, lsl #8
	mov lr, lr, lsl #0x18
	and r4, r4, #0xff
	and r1, r1, #0xff00
	orr r1, r4, r1
	mov r1, r1, lsl #0x10
	and r3, r3, #0xff
	and r2, r2, #0xff00
	and ip, ip, #0xff0000
	orr r2, r3, r2
	and r3, lr, #0xff000000
	orr r2, ip, r2
	mov r1, r1, lsr #0x10
	orr r2, r3, r2
	bl SOCL_Connect
	ldmia sp!, {r4, pc}
	arm_func_end SOC_Connect

	arm_func_start SOC_Recv
SOC_Recv: ; 0x022CF260
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	mov ip, #0
	str ip, [sp]
	str r3, [sp, #4]
	mov r3, ip
	bl SOCL_ReadFrom
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	arm_func_end SOC_Recv

	arm_func_start SOC_RecvFrom
SOC_RecvFrom: ; 0x022CF284
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x10
	add ip, sp, #0xc
	str ip, [sp]
	str r3, [sp, #4]
	add r3, sp, #8
	bl SOCL_ReadFrom
	cmp r0, #0
	addlt sp, sp, #0x10
	ldmltia sp!, {r3, pc}
	ldr r1, [sp, #0x18]
	cmp r1, #0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r3, pc}
	ldrh r2, [sp, #8]
	mov r3, r2, asr #8
	mov r2, r2, lsl #8
	and r3, r3, #0xff
	and r2, r2, #0xff00
	orr r2, r3, r2
	strh r2, [r1, #2]
	ldr lr, [sp, #0xc]
	mov r3, lr, lsr #0x18
	mov r2, lr, lsr #8
	mov ip, lr, lsl #8
	mov lr, lr, lsl #0x18
	and r3, r3, #0xff
	and r2, r2, #0xff00
	and ip, ip, #0xff0000
	orr r2, r3, r2
	and r3, lr, #0xff000000
	orr r2, ip, r2
	orr r2, r3, r2
	str r2, [r1, #4]
	add sp, sp, #0x10
	ldmia sp!, {r3, pc}
	arm_func_end SOC_RecvFrom

	arm_func_start SOC_Send
SOC_Send: ; 0x022CF314
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	mov ip, #0
	str ip, [sp]
	str r3, [sp, #4]
	mov r3, ip
	bl SOCL_WriteTo
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	arm_func_end SOC_Send

	arm_func_start SOC_SendTo
SOC_SendTo: ; 0x022CF338
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r5, [sp, #0x20]
	cmp r5, #0
	moveq r5, #0
	moveq r4, r5
	beq _022CF3A4
	ldrh r4, [r5, #2]
	ldr r6, [r5, #4]
	mov r7, r4, asr #8
	mov ip, r4, lsl #8
	mov r4, r6, lsr #0x18
	mov lr, r6, lsr #8
	mov r5, r6, lsl #8
	mov r6, r6, lsl #0x18
	and r7, r7, #0xff
	and ip, ip, #0xff00
	orr r7, r7, ip
	and r4, r4, #0xff
	and lr, lr, #0xff00
	and r5, r5, #0xff0000
	orr r4, r4, lr
	mov ip, r7, lsl #0x10
	orr r4, r5, r4
	and r6, r6, #0xff000000
	mov r5, ip, lsr #0x10
	orr r4, r6, r4
_022CF3A4:
	str r4, [sp]
	str r3, [sp, #4]
	mov r3, r5
	bl SOCL_WriteTo
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end SOC_SendTo

	arm_func_start SOC_Shutdown
SOC_Shutdown: ; 0x022CF3BC
	ldr ip, _022CF3C4 ; =SOCL_Shutdown
	bx ip
	.align 2, 0
_022CF3C4: .word SOCL_Shutdown
	arm_func_end SOC_Shutdown

	arm_func_start SOC_Close
SOC_Close: ; 0x022CF3C8
	ldr ip, _022CF3D0 ; =SOCL_Close
	bx ip
	.align 2, 0
_022CF3D0: .word SOCL_Close
	arm_func_end SOC_Close

	arm_func_start SOC_GetHostByName
SOC_GetHostByName: ; 0x022CF3D4
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl SOCL_Resolve
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, _022CF47C ; =ov00_023269BC
	ldr r2, _022CF480 ; =0x00000101
	mov r1, #0
	bl MI_CpuFill8
	ldr r0, _022CF47C ; =ov00_023269BC
	ldr r2, _022CF480 ; =0x00000101
	mov r1, r5
	bl STD_CopyLString
	mov r3, r4, lsr #0x18
	mov r2, r4, lsr #8
	mov ip, r4, lsl #8
	mov lr, r4, lsl #0x18
	ldr r4, _022CF47C ; =ov00_023269BC
	ldr r1, _022CF484 ; =ov00_02326934
	mov r0, #0
	str r4, [r1, #0x20]
	str r0, [r1, #0x24]
	mov r4, #2
	strh r4, [r1, #0x28]
	mov r4, #4
	ldr r5, _022CF488 ; =ov00_0232694C
	strh r4, [r1, #0x2a]
	and r3, r3, #0xff
	and r2, r2, #0xff00
	ldr r4, _022CF48C ; =ov00_02326934
	str r5, [r1, #0x2c]
	str r4, [r1, #0x18]
	and ip, ip, #0xff0000
	orr r2, r3, r2
	and r3, lr, #0xff000000
	orr r2, ip, r2
	str r0, [r1, #0x1c]
	orr r2, r3, r2
	ldr r0, _022CF490 ; =ov00_02326954
	str r2, [r1]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022CF47C: .word ov00_023269BC
_022CF480: .word 0x00000101
_022CF484: .word ov00_02326934
_022CF488: .word ov00_0232694C
_022CF48C: .word ov00_02326934
_022CF490: .word ov00_02326954
	arm_func_end SOC_GetHostByName

	arm_func_start SOC_GetSockName
SOC_GetSockName: ; 0x022CF494
	stmdb sp!, {r4, r5, r6, lr}
	movs r5, r0
	mov r4, r1
	mvneq r0, #0x26
	ldmeqia sp!, {r4, r5, r6, pc}
	bl SOCL_GetHostID
	cmp r5, #0
	ldrneh r1, [r5, #0x74]
	mov r2, r0, lsr #0x18
	mov r6, #8
	moveq r1, #0
	cmp r0, #0
	moveq r1, #0
	mov r1, r1, lsl #0x10
	mov r3, r1, lsr #0x10
	mov r5, r3, asr #8
	mov lr, r3, lsl #8
	strb r6, [r4]
	mov r6, #2
	mov r1, r0, lsr #8
	mov r3, r0, lsl #8
	mov ip, r0, lsl #0x18
	and r0, r1, #0xff00
	and r2, r2, #0xff
	orr r0, r2, r0
	and r1, r3, #0xff0000
	and r5, r5, #0xff
	and lr, lr, #0xff00
	strb r6, [r4, #1]
	orr r3, r5, lr
	and r2, ip, #0xff000000
	orr r0, r1, r0
	strh r3, [r4, #2]
	orr r0, r2, r0
	str r0, [r4, #4]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end SOC_GetSockName

	arm_func_start SOC_GetHostID
SOC_GetHostID: ; 0x022CF528
	stmdb sp!, {r3, lr}
	bl SOCL_GetHostID
	mov r2, r0, lsr #0x18
	mov r1, r0, lsr #8
	mov r3, r0, lsl #8
	mov ip, r0, lsl #0x18
	and r2, r2, #0xff
	and r0, r1, #0xff00
	and r1, r3, #0xff0000
	orr r0, r2, r0
	and r2, ip, #0xff000000
	orr r0, r1, r0
	orr r0, r2, r0
	ldmia sp!, {r3, pc}
	arm_func_end SOC_GetHostID

	arm_func_start SOC_SetResolver
SOC_SetResolver: ; 0x022CF560
	stmdb sp!, {r3, r4, r5, lr}
	ldr ip, [r1]
	ldr r0, [r0]
	mov r2, ip, lsr #0x18
	mov r4, r0, lsr #0x18
	mov lr, r0, lsr #8
	mov r1, ip, lsr #8
	mov r5, r0, lsl #8
	mov r3, ip, lsl #8
	mov r0, r0, lsl #0x18
	mov ip, ip, lsl #0x18
	and r4, r4, #0xff
	and lr, lr, #0xff00
	and r2, r2, #0xff
	and r1, r1, #0xff00
	and r5, r5, #0xff0000
	orr r4, r4, lr
	and r3, r3, #0xff0000
	orr r1, r2, r1
	and lr, r0, #0xff000000
	orr r0, r5, r4
	and r2, ip, #0xff000000
	orr r1, r3, r1
	orr r0, lr, r0
	orr r1, r2, r1
	bl SOCL_SetResolver
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SOC_SetResolver

	arm_func_start SOC_Fcntl
SOC_Fcntl: ; 0x022CF5CC
	cmp r0, #0
	mvneq r0, #0
	bxeq lr
	cmp r1, #3
	beq _022CF5EC
	cmp r1, #4
	beq _022CF600
	b _022CF614
_022CF5EC:
	ldrsb r0, [r0, #0x72]
	cmp r0, #1
	moveq r0, #0
	movne r0, #4
	bx lr
_022CF600:
	tst r2, #4
	movne r1, #0
	strneb r1, [r0, #0x72]
	moveq r1, #1
	streqb r1, [r0, #0x72]
_022CF614:
	mov r0, #0
	bx lr
	arm_func_end SOC_Fcntl

	arm_func_start AllocFunc_SOCL
AllocFunc_SOCL: ; 0x022CF61C
	stmdb sp!, {r4, lr}
	ldr r1, _022CF644 ; =ov00_02326934
	add r4, r0, #4
	ldr r2, [r1, #0xc]
	mov r1, r4
	mov r0, #0
	blx r2
	cmp r0, #0
	strne r4, [r0], #4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022CF644: .word ov00_02326934
	arm_func_end AllocFunc_SOCL

	arm_func_start FreeFunc_SOCL
FreeFunc_SOCL: ; 0x022CF648
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r1, _022CF670 ; =ov00_02326934
	ldr r2, [r0, #-4]
	ldr r3, [r1, #4]
	sub r1, r0, #4
	mov r0, #0
	blx r3
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CF670: .word ov00_02326934
	arm_func_end FreeFunc_SOCL

	arm_func_start SOC_Startup
SOC_Startup: ; 0x022CF674
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, [r0, #0xc]
	ldr ip, _022CF7D8 ; =AllocFunc_SOCL
	cmp r1, #1
	moveq r2, #1
	ldr r1, _022CF7DC ; =ov00_02326934
	movne r2, #0
	str r2, [r1, #0x40]
	ldr r6, [r0, #0x10]
	ldr r3, _022CF7E0 ; =FreeFunc_SOCL
	mov r4, r6, lsr #0x18
	mov r2, r6, lsr #8
	mov r5, r6, lsl #8
	and r4, r4, #0xff
	and r2, r2, #0xff00
	mov r6, r6, lsl #0x18
	orr r2, r4, r2
	and r5, r5, #0xff0000
	and r4, r6, #0xff000000
	orr r2, r5, r2
	orr r2, r4, r2
	str r2, [r1, #0x44]
	ldr lr, [r0, #0x14]
	mov r2, #0x40
	mov r5, lr, lsr #0x18
	mov r4, lr, lsr #8
	mov r6, lr, lsl #8
	and r5, r5, #0xff
	and r4, r4, #0xff00
	mov lr, lr, lsl #0x18
	orr r4, r5, r4
	and r6, r6, #0xff0000
	and r5, lr, #0xff000000
	orr r4, r6, r4
	orr r4, r5, r4
	str r4, [r1, #0x48]
	ldr lr, [r0, #0x18]
	mov r5, lr, lsr #0x18
	mov r4, lr, lsr #8
	mov r6, lr, lsl #8
	and r5, r5, #0xff
	and r4, r4, #0xff00
	mov lr, lr, lsl #0x18
	orr r4, r5, r4
	and r6, r6, #0xff0000
	and r5, lr, #0xff000000
	orr r4, r6, r4
	orr r4, r5, r4
	str r4, [r1, #0x4c]
	ldr lr, [r0, #0x1c]
	mov r5, lr, lsr #0x18
	mov r4, lr, lsr #8
	mov r6, lr, lsl #8
	and r5, r5, #0xff
	and r4, r4, #0xff00
	mov lr, lr, lsl #0x18
	orr r4, r5, r4
	and r6, r6, #0xff0000
	and r5, lr, #0xff000000
	orr r4, r6, r4
	orr r4, r5, r4
	str r4, [r1, #0x50]
	ldr r6, [r0, #0x20]
	mov r4, r6, lsr #0x18
	mov lr, r6, lsr #8
	mov r5, r6, lsl #8
	mov r6, r6, lsl #0x18
	and r4, r4, #0xff
	and lr, lr, #0xff00
	and r5, r5, #0xff0000
	orr r4, r4, lr
	and r6, r6, #0xff000000
	orr r4, r5, r4
	orr r4, r6, r4
	str r4, [r1, #0x54]
	str ip, [r1, #0x58]
	str r3, [r1, #0x5c]
	ldr r3, [r0, #4]
	str r3, [r1, #0xc]
	ldr r3, [r0, #8]
	str r3, [r1, #4]
	str r2, [r1, #0x60]
	ldr r2, [r0, #0x2c]
	str r2, [r1, #0x70]
	ldr r2, [r0, #0x30]
	ldr r0, _022CF7E4 ; =ov00_02326974
	str r2, [r1, #0x74]
	bl SOCL_Startup
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022CF7D8: .word AllocFunc_SOCL
_022CF7DC: .word ov00_02326934
_022CF7E0: .word FreeFunc_SOCL
_022CF7E4: .word ov00_02326974
	arm_func_end SOC_Startup

	arm_func_start ov00_022CF7E8
ov00_022CF7E8: ; 0x022CF7E8
	ldr ip, _022CF7F0 ; =SOCL_Cleanup
	bx ip
	.align 2, 0
_022CF7F0: .word SOCL_Cleanup
	arm_func_end ov00_022CF7E8

	arm_func_start SOC_InetNtoA
SOC_InetNtoA: ; 0x022CF7F4
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, lr}
	ldr r2, _022CF820 ; =ov00_023269AC
	add r1, sp, #8
	mov r0, #2
	mov r3, #0x10
	bl SOC_InetNtoP
	ldr r0, _022CF820 ; =ov00_023269AC
	ldmia sp!, {r3, lr}
	add sp, sp, #0x10
	bx lr
	.align 2, 0
_022CF820: .word ov00_023269AC
	arm_func_end SOC_InetNtoA

	arm_func_start SOC_InetAtoN
SOC_InetAtoN: ; 0x022CF824
	stmdb sp!, {r4, lr}
	mov r4, r1
	bl SOCL_InetAtoH
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	mov r2, r0, lsr #0x18
	mov r1, r0, lsr #8
	mov r3, r0, lsl #8
	mov ip, r0, lsl #0x18
	and r2, r2, #0xff
	and r0, r1, #0xff00
	and r1, r3, #0xff0000
	orr r0, r2, r0
	and r2, ip, #0xff000000
	orr r0, r1, r0
	orr r0, r2, r0
	str r0, [r4]
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end SOC_InetAtoN

	arm_func_start SOC_InetNtoP
SOC_InetNtoP: ; 0x022CF874
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	cmp r0, #2
	mov r4, r2
	addne sp, sp, #0x14
	movne r0, #0
	ldmneia sp!, {r3, r4, pc}
	cmp r3, #0x10
	addlo sp, sp, #0x14
	movlo r0, #0
	ldmloia sp!, {r3, r4, pc}
	mov r0, r1
	add r1, sp, #0x10
	mov r2, #4
	bl MI_CpuCopy8
	ldr r0, [sp, #0x10]
	add r1, sp, #0xc
	bl SOC_U32to4U8
	ldrb r1, [sp, #0xe]
	ldr r2, _022CF8F4 ; =ov00_023188B8
	mov r0, r4
	str r1, [sp]
	ldrb r3, [sp, #0xd]
	mov r1, #0x10
	str r3, [sp, #4]
	ldrb r3, [sp, #0xc]
	str r3, [sp, #8]
	ldrb r3, [sp, #0xf]
	bl OS_SNPrintf
	mov r0, r4
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022CF8F4: .word ov00_023188B8
	arm_func_end SOC_InetNtoP

	arm_func_start SOC_U32to4U8
SOC_U32to4U8: ; 0x022CF8F8
	mov r2, r0, lsr #0x18
	strb r2, [r1]
	mov r2, r0, lsr #0x10
	strb r2, [r1, #1]
	mov r2, r0, lsr #8
	strb r2, [r1, #2]
	strb r0, [r1, #3]
	bx lr
	arm_func_end SOC_U32to4U8

	arm_func_start SOC_Poll
SOC_Poll: ; 0x022CF918
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sb, r2
	mov r8, r3
	mvn r2, #0
	cmp r8, r2
	cmpeq sb, r2
	movne fp, #1
	str r0, [sp]
	mov sl, r1
	moveq fp, #0
_022CF940:
	mov r6, #0
	ldr r4, [sp]
	mov r5, r6
	cmp sl, #0
	bls _022CF980
_022CF954:
	ldrsh r1, [r4, #4]
	ldr r0, [r4]
	orr r7, r1, #0xe0
	bl SOCL_GetStatus
	ands r0, r7, r0
	strh r0, [r4, #6]
	add r5, r5, #1
	addne r6, r6, #1
	add r4, r4, #8
	cmp r5, sl
	blo _022CF954
_022CF980:
	cmp r6, #0
	bgt _022CF9C0
	cmp fp, #0
	beq _022CF9A4
	mov r0, #0
	subs r0, r0, sb
	mov r0, #0
	sbcs r0, r0, r8
	bge _022CF9C0
_022CF9A4:
	mov r0, #1
	bl OS_Sleep
	ldr r0, _022CF9C8 ; =0x0000020B
	subs sb, sb, r0
	mov r0, #0
	sbc r8, r8, r0
	b _022CF940
_022CF9C0:
	mov r0, r6
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022CF9C8: .word 0x0000020B
	arm_func_end SOC_Poll

