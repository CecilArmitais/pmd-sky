	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_recvbuf.inc"

	.text

	arm_local_func_start setupGetcharFromHdrRecvBuf
setupGetcharFromHdrRecvBuf: ; 0x022F1A14
	stmdb sp!, {r3, lr}
	cmp r1, #0x400
	bge _022F1A30
	mov r0, #0
	str r0, [r2]
	str r1, [r3]
	ldmia sp!, {r3, pc}
_022F1A30:
	sub ip, r1, #0x400
	movs ip, ip, asr #9
	sub lr, ip, #1
	ldr ip, [r0, #0x1c]
	beq _022F1A54
_022F1A44:
	cmp lr, #0
	sub lr, lr, #1
	ldr ip, [ip]
	bne _022F1A44
_022F1A54:
	ldr r0, _022F1A6C ; =0x000001FF
	sub r1, r1, #0x400
	str ip, [r2]
	and r0, r1, r0
	str r0, [r3]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F1A6C: .word 0x000001FF
	arm_func_end setupGetcharFromHdrRecvBuf

	arm_local_func_start getcharFromHdrRecvBuf
getcharFromHdrRecvBuf: ; 0x022F1A70
	ldr r3, [r1]
	cmp r3, #0
	bne _022F1AB0
	ldr r3, [r2]
	cmp r3, #0x400
	bge _022F1A9C
	add r1, r3, #1
	str r1, [r2]
	add r0, r0, r3
	ldrsb r0, [r0, #0x20]
	bx lr
_022F1A9C:
	mov r3, #0
	str r3, [r2]
	ldr r0, [r0, #0x1c]
	str r0, [r1]
	b _022F1AD0
_022F1AB0:
	ldr r0, [r2]
	cmp r0, #0x200
	bne _022F1AD0
	mov r0, #0
	str r0, [r2]
	ldr r0, [r1]
	ldr r0, [r0]
	str r0, [r1]
_022F1AD0:
	ldr r3, [r2]
	add r0, r3, #1
	str r0, [r2]
	ldr r0, [r1]
	add r0, r0, r3
	ldrsb r0, [r0, #4]
	bx lr
	arm_func_end getcharFromHdrRecvBuf

	arm_func_start NHTTPi_findNextLineHdrRecvBuf
NHTTPi_findNextLineHdrRecvBuf: ; 0x022F1AEC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov r6, #0
	movs r7, r3
	mov sl, r0
	subne r0, r6, #1
	mov sb, r1
	mov r8, r2
	strne r0, [r7]
	cmp sb, r8
	bge _022F1BB0
	add r2, sp, #4
	add r3, sp, #0
	mov r0, sl
	mov r1, sb
	bl setupGetcharFromHdrRecvBuf
	cmp sb, r8
	bge _022F1BB0
	mov fp, #1
	add r5, sp, #4
	add r4, sp, #0
_022F1B40:
	mov r0, sl
	mov r1, r5
	mov r2, r4
	bl getcharFromHdrRecvBuf
	cmp r0, #0x3a
	bne _022F1B6C
	cmp r7, #0
	beq _022F1B6C
	ldr r1, [r7]
	cmp r1, #0
	strlt sb, [r7]
_022F1B6C:
	cmp r6, #0
	bne _022F1B80
	cmp r0, #0xd
	moveq r6, fp
	b _022F1BA4
_022F1B80:
	cmp r0, #0xa
	bne _022F1BA0
	sub r0, r8, #1
	cmp sb, r0
	moveq r0, #0
	add sp, sp, #8
	addne r0, sb, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F1BA0:
	mov r6, #0
_022F1BA4:
	add sb, sb, #1
	cmp sb, r8
	blt _022F1B40
_022F1BB0:
	mvn r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end NHTTPi_findNextLineHdrRecvBuf

	arm_func_start NHTTPi_skipSpaceHdrRecvBuf
NHTTPi_skipSpaceHdrRecvBuf: ; 0x022F1BBC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	mov r7, r1
	mov r6, r2
	mov r8, r0
	cmp r7, r6
	bge _022F1C20
	add r2, sp, #4
	add r3, sp, #0
	bl setupGetcharFromHdrRecvBuf
	cmp r7, r6
	bge _022F1C20
	add r5, sp, #4
	add r4, sp, #0
_022F1BF4:
	mov r0, r8
	mov r1, r5
	mov r2, r4
	bl getcharFromHdrRecvBuf
	cmp r0, #0x20
	addne sp, sp, #8
	movne r0, r7
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	add r7, r7, #1
	cmp r7, r6
	blt _022F1BF4
_022F1C20:
	mvn r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end NHTTPi_skipSpaceHdrRecvBuf

	arm_func_start NHTTPi_compareTokenN_HdrRecvBuf
NHTTPi_compareTokenN_HdrRecvBuf: ; 0x022F1C2C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov sb, r1
	mov r4, r2
	mov sl, r0
	mov r8, r3
	cmp sb, r4
	ldr r7, [sp, #0x30]
	bge _022F1CF0
	add r2, sp, #4
	add r3, sp, #0
	bl setupGetcharFromHdrRecvBuf
	add r1, sp, #4
	add r2, sp, #0
	mov r0, sl
	bl getcharFromHdrRecvBuf
	sub r6, r4, #1
	add r5, sp, #4
	add r4, sp, #0
	mov fp, #0
	b _022F1CB4
_022F1C80:
	cmp r2, #0
	cmpne r2, #0x20
	cmpne r2, r7
	cmpne sb, r6
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, sl
	mov r1, r5
	mov r2, r4
	bl getcharFromHdrRecvBuf
	add sb, sb, #1
	add r8, r8, #1
_022F1CB4:
	ldrsb r2, [r8]
	mov r1, fp
	cmp r2, #0x41
	blt _022F1CCC
	cmp r2, #0x5a
	movle r1, #1
_022F1CCC:
	cmp r1, #0
	addne r1, r2, #0x20
	moveq r1, r2
	cmp r0, #0x41
	blt _022F1CE8
	cmp r0, #0x5a
	addle r0, r0, #0x20
_022F1CE8:
	cmp r0, r1
	beq _022F1C80
_022F1CF0:
	mvn r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end NHTTPi_compareTokenN_HdrRecvBuf

	arm_func_start NHTTPi_loadFromHdrRecvBuf
NHTTPi_loadFromHdrRecvBuf: ; 0x022F1CFC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r4, r0
	mov r7, r2
	mov r6, r3
	ldr r0, [r4]
	add r2, r7, r6
	mov r8, r1
	cmp r2, r0
	bgt _022F1DDC
	cmp r6, #0
	beq _022F1DD4
	cmp r7, #0x400
	bge _022F1D5C
	rsb r5, r7, #0x400
	cmp r6, r5
	movle r5, r6
	add r1, r4, #0x20
	mov r0, r8
	mov r2, r5
	add r1, r1, r7
	bl NHTTPi_memcpy
	add r7, r7, r5
	sub r6, r6, r5
	add r8, r8, r5
_022F1D5C:
	cmp r6, #0
	beq _022F1DD4
	sub r2, r7, #0x400
	ldr r0, _022F1DE4 ; =0x000001FF
	movs r1, r2, asr #9
	and r7, r2, r0
	sub r0, r1, #1
	ldr r4, [r4, #0x1c]
	beq _022F1D90
_022F1D80:
	cmp r0, #0
	sub r0, r0, #1
	ldr r4, [r4]
	bne _022F1D80
_022F1D90:
	cmp r6, #0
	beq _022F1DD4
	ldr sb, _022F1DE4 ; =0x000001FF
_022F1D9C:
	rsb r5, r7, #0x200
	cmp r6, r5
	movle r5, r6
	add r1, r4, #4
	mov r0, r8
	mov r2, r5
	add r1, r1, r7
	bl NHTTPi_memcpy
	add r0, r7, r5
	and r7, r0, sb
	subs r6, r6, r5
	add r8, r8, r5
	ldr r4, [r4]
	bne _022F1D9C
_022F1DD4:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F1DDC:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022F1DE4: .word 0x000001FF
	arm_func_end NHTTPi_loadFromHdrRecvBuf

	arm_func_start NHTTPi_isRecvBufFull
NHTTPi_isRecvBufFull: ; 0x022F1DE8
	ldr r0, [r0, #0xc]
	cmp r0, r1
	movls r0, #1
	movhi r0, #0
	bx lr
	arm_func_end NHTTPi_isRecvBufFull

	arm_func_start NHTTPi_RecvBuf
NHTTPi_RecvBuf: ; 0x022F1DFC
	stmdb sp!, {r3, lr}
	ldr ip, [r0, #0x30]
	mov lr, r2
	str r3, [sp]
	ldr r2, [ip, #0x18]
	ldr r3, [ip, #0xc]
	add r2, r2, lr
	sub r3, r3, lr
	bl NHTTPi_SocRecv
	ldmia sp!, {r3, pc}
	arm_func_end NHTTPi_RecvBuf

	arm_func_start NHTTPi_RecvBufN
NHTTPi_RecvBufN: ; 0x022F1E24
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	mov r8, r0
	ldr r4, [r8, #0x30]
	mov r6, r2
	mov r7, r1
	mov r0, r4
	mov r1, r6
	mov r5, r3
	bl NHTTPi_isRecvBufFull
	cmp r0, #0
	addne sp, sp, #4
	ldrne r0, _022F1E90 ; =0xFFFFFC15
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r0, [r4, #0xc]
	ldr r1, [sp, #0x20]
	sub r3, r0, r6
	str r1, [sp]
	ldr r2, [r4, #0x18]
	cmp r5, r3
	movle r3, r5
	mov r0, r8
	mov r1, r7
	add r2, r2, r6
	bl NHTTPi_SocRecv
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022F1E90: .word 0xFFFFFC15
	arm_func_end NHTTPi_RecvBufN
