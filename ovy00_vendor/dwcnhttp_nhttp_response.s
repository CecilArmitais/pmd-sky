	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_response.inc"

	.text

	arm_func_start NHTTP_DestroyResponse
NHTTP_DestroyResponse: ; 0x022F26E0
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r0
	ldr r0, [r4, #0x1c]
	cmp r0, #0
	beq _022F2710
	ldr r5, _022F2754 ; =NHTTPi_free
_022F26F8:
	ldr r6, [r0]
	ldr r1, [r5]
	blx r1
	movs r0, r6
	str r6, [r4, #0x1c]
	bne _022F26F8
_022F2710:
	ldr r0, [r4, #0x10]
	cmp r0, #0
	beq _022F2728
	ldr r1, _022F2754 ; =NHTTPi_free
	ldr r1, [r1]
	blx r1
_022F2728:
	ldr r0, [r4, #0x14]
	cmp r0, #0
	beq _022F2740
	ldr r1, _022F2754 ; =NHTTPi_free
	ldr r1, [r1]
	blx r1
_022F2740:
	ldr r1, _022F2754 ; =NHTTPi_free
	mov r0, r4
	ldr r1, [r1]
	blx r1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F2754: .word NHTTPi_free
	arm_func_end NHTTP_DestroyResponse

	arm_func_start NHTTPi_getHeaderValue
NHTTPi_getHeaderValue: ; 0x022F2758
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #8
	mov r5, r0
	mov r4, r2
	mov sl, r1
	ldr r2, [r5]
	add r3, sp, #4
	mov r1, #0xc
	bl NHTTPi_findNextLineHdrRecvBuf
	mov r8, r0
	cmp r8, #0
	ble _022F2858
	mov r6, #0
	add r7, sp, #4
_022F2790:
	ldr r2, [r5]
	mov r0, r5
	mov r1, r8
	mov r3, r7
	bl NHTTPi_findNextLineHdrRecvBuf
	ldr r2, [sp, #4]
	mov sb, r0
	cmp r2, #0
	ble _022F284C
	mov r0, r5
	mov r1, r8
	mov r3, sl
	str r6, [sp]
	bl NHTTPi_compareTokenN_HdrRecvBuf
	cmp r0, #0
	bne _022F284C
	ldr r1, [sp, #4]
	ldr r0, [r5]
	add r1, r1, #1
	cmp r1, r0
	bge _022F2840
	ldr r2, [r5]
	mov r0, r5
	mov r3, #0
	bl NHTTPi_findNextLineHdrRecvBuf
	cmp r0, #0
	ldrle r6, [r5]
	ble _022F2814
	cmp r0, #2
	addlt sp, sp, #8
	mvnlt r0, #0
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	sub r6, r0, #2
_022F2814:
	ldr r1, [sp, #4]
	mov r0, r5
	mov r2, r6
	add r1, r1, #1
	bl NHTTPi_skipSpaceHdrRecvBuf
	cmp r0, #0
	movlt r0, r6
	str r0, [r4]
	add sp, sp, #8
	sub r0, r6, r0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022F2840:
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022F284C:
	mov r8, sb
	cmp sb, #0
	bgt _022F2790
_022F2858:
	mvn r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end NHTTPi_getHeaderValue

	arm_func_start NHTTP_GetHeaderField
NHTTP_GetHeaderField: ; 0x022F2864
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	ldr r0, [r7, #8]
	mov r6, r1
	cmp r0, #0
	mov r5, r2
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r7, #0x14]
	cmp r0, #0
	beq _022F28A4
	ldr r1, _022F295C ; =NHTTPi_free
	ldr r1, [r1]
	blx r1
	mov r0, #0
	str r0, [r7, #0x14]
_022F28A4:
	add r2, sp, #0
	mov r0, r7
	mov r1, r6
	bl NHTTPi_getHeaderValue
	movs r4, r0
	bmi _022F2900
	ldr r1, _022F2960 ; =NHTTPi_alloc
	add r0, r4, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	str r0, [r7, #0x14]
	mov r1, #0
	strb r1, [r0, r4]
	ldr r1, [r7, #0x14]
	ldr r2, [sp]
	mov r0, r7
	mov r3, r4
	bl NHTTPi_loadFromHdrRecvBuf
	ldr r1, [r7, #0x14]
	mov r0, r4
	str r1, [r5]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F2900:
	ldr r0, _022F2964 ; =ov00_0231A620
	mov r1, r6
	bl NHTTPi_strcmp
	cmp r0, #0
	mvnne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _022F2960 ; =NHTTPi_alloc
	mov r0, #4
	ldr r2, [r1]
	mov r1, r0
	blx r2
	str r0, [r7, #0x14]
	mov r1, #0
	strb r1, [r0, #3]
	ldr r1, [r7, #0x14]
	mov r0, r7
	mov r2, #9
	mov r3, #3
	bl NHTTPi_loadFromHdrRecvBuf
	ldr r1, [r7, #0x14]
	mov r0, #3
	str r1, [r5]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F295C: .word NHTTPi_free
_022F2960: .word NHTTPi_alloc
_022F2964: .word ov00_0231A620
	arm_func_end NHTTP_GetHeaderField

	arm_func_start NHTTP_GetBodyAll
NHTTP_GetBodyAll: ; 0x022F2968
	ldr r2, [r0, #8]
	cmp r2, #0
	ldrne r2, [r0, #4]
	cmpne r2, #0
	mvneq r0, #0
	ldrne r2, [r0, #0x18]
	strne r2, [r1]
	ldrne r0, [r0, #4]
	bx lr
	arm_func_end NHTTP_GetBodyAll

	.data
ov00_0231A620:
	.byte 0x48, 0x54, 0x54, 0x50, 0x53, 0x54, 0x41, 0x54, 0x55, 0x53, 0x43, 0x4f, 0x44, 0x45, 0x00, 0x00
