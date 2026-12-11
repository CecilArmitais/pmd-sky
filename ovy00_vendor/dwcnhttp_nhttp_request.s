	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_request.inc"

	.text

	arm_func_start NHTTP_CreateRequest
NHTTP_CreateRequest: ; 0x022F1E94
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov fp, r0
	movs r0, r1
	cmpne r0, #1
	str r1, [sp]
	mov r5, r2
	mov r4, r3
	mov r7, #0
	cmpne r0, #2
	beq _022F1ECC
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #0xb
	str r1, [r0]
	b _022F2358
_022F1ECC:
	cmp r4, #0
	bne _022F1EE4
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #0xb
	str r1, [r0]
	b _022F2358
_022F1EE4:
	ldr r1, _022F23E0 ; =NHTTPi_alloc
	mov r0, #0x58
	ldr r2, [r1]
	mov r1, #4
	blx r2
	movs r7, r0
	bne _022F1F10
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #1
	str r1, [r0]
	b _022F2358
_022F1F10:
	mov r1, #0x58
	bl NHTTPi_memclr
	ldr r1, _022F23E0 ; =NHTTPi_alloc
	mov r0, #0x420
	ldr r2, [r1]
	mov r1, #4
	blx r2
	str r0, [r7, #0x30]
	cmp r0, #0
	bne _022F1F48
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #1
	str r1, [r0]
	b _022F2358
_022F1F48:
	mov r1, #0x420
	bl NHTTPi_memclr
	ldr r1, [r7, #0x30]
	mov r0, fp
	str r5, [r1, #0x18]
	ldr r1, [r7, #0x30]
	str r4, [r1, #0xc]
	bl NHTTPi_strlen
	mov r4, r0
	cmp r4, #7
	bgt _022F1F84
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #4
	str r1, [r0]
	b _022F2358
_022F1F84:
	mov r8, #7
	mov r3, #0x50
	ldr r1, _022F23E4 ; =ov00_0231A60C
	mov r0, fp
	mov r2, r8
	str r3, [r7, #0x28]
	bl NHTTPi_strnicmp
	cmp r0, #0
	beq _022F1FE4
	ldr r1, _022F23E8 ; =ov00_0231A614
	mov r0, fp
	mov r2, #8
	bl NHTTPi_strnicmp
	cmp r0, #0
	beq _022F1FD0
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #4
	str r1, [r0]
	b _022F2358
_022F1FD0:
	mov r0, #1
	str r0, [r7, #8]
	rsb r0, r0, #0x1bc
	str r0, [r7, #0x28]
	mov r8, #8
_022F1FE4:
	sub r4, r4, r8
	cmp r4, #0
	add r6, fp, r8
	bgt _022F2004
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #4
	str r1, [r0]
	b _022F2358
_022F2004:
	mov r5, #0
	mov sb, r5
	mov sl, r5
	b _022F2078
_022F2014:
	cmp sl, #2
	subeq sl, sl, #1
	beq _022F2074
	cmp sl, #1
	bne _022F2068
	sub r0, r5, #1
	mov r1, #2
	add r0, r6, r0
	bl NHTTPi_strToHex
	mov r0, r0, lsl #0x18
	movs r0, r0, asr #0x18
	sub sl, sl, #1
	bpl _022F2058
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #4
	str r1, [r0]
	b _022F2358
_022F2058:
	cmp r0, #0x2f
	bne _022F2074
	sub sb, sb, #1
	b _022F208C
_022F2068:
	cmp r0, #0x25
	moveq sl, #2
	addeq sb, sb, #1
_022F2074:
	add r5, r5, #1
_022F2078:
	cmp r5, r4
	bge _022F208C
	ldrsb r0, [r6, r5]
	cmp r0, #0x2f
	bne _022F2014
_022F208C:
	cmp sl, #0
	beq _022F20A4
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #4
	str r1, [r0]
	b _022F2358
_022F20A4:
	ldr r0, _022F23E0 ; =NHTTPi_alloc
	add r1, r8, r4
	sub r1, r1, sb, lsl #1
	ldr r2, [r0]
	add r0, r1, #1
	mov r1, #4
	blx r2
	str r0, [r7, #0x24]
	cmp r0, #0
	bne _022F20DC
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #1
	str r1, [r0]
	b _022F2358
_022F20DC:
	mov r1, fp
	mov r2, r8
	bl NHTTPi_memcpy
	mov sb, #0
	mov r5, sb
	mov sl, sb
	mov fp, sb
	cmp r4, #0
	ble _022F2180
_022F2100:
	cmp sl, #2
	subeq sl, sl, #1
	beq _022F2174
	cmp sl, #1
	bne _022F214C
	sub r0, sb, #1
	add r0, r6, r0
	mov r1, #2
	bl NHTTPi_strToHex
	mov r0, r0, lsl #0x18
	mov r1, r0, asr #0x18
	ldr r0, [r7, #0x24]
	cmp r1, #0x2f
	add r0, r8, r0
	add r0, r5, r0
	sub sl, sl, #1
	strb r1, [r0, #-1]
	moveq fp, #1
	b _022F2174
_022F214C:
	ldrsb r1, [r6, sb]
	cmp r1, #0x2f
	moveq fp, #1
	cmp fp, #0
	cmpeq r1, #0x25
	ldrne r0, [r7, #0x24]
	moveq sl, #2
	addne r0, r8, r0
	strneb r1, [r5, r0]
	add r5, r5, #1
_022F2174:
	add sb, sb, #1
	cmp sb, r4
	blt _022F2100
_022F2180:
	ldr r1, [r7, #0x24]
	add r0, r8, r5
	mov r2, #0
	strb r2, [r1, r0]
	ldr r0, [r7, #0x24]
	cmp r5, #0
	add r1, r0, r8
	ble _022F21C4
_022F21A0:
	ldrsb r0, [r1, r2]
	cmp r0, #0x2f
	cmpne r0, #0x3a
	addeq r0, r2, r8
	streq r0, [r7, #0xc]
	beq _022F21C4
	add r2, r2, #1
	cmp r2, r5
	blt _022F21A0
_022F21C4:
	cmp r2, r5
	bne _022F21DC
	add r0, r2, r8
	str r0, [r7, #0xc]
	str r0, [r7, #0x10]
	b _022F2280
_022F21DC:
	ldrsb r0, [r1, r2]
	cmp r0, #0x2f
	ldreq r0, [r7, #0xc]
	streq r0, [r7, #0x10]
	beq _022F2280
	cmp r0, #0x3a
	bne _022F2280
	cmp r2, r5
	bge _022F2220
_022F2200:
	ldrsb r0, [r1, r2]
	cmp r0, #0x2f
	addeq r0, r2, r8
	streq r0, [r7, #0x10]
	beq _022F2220
	add r2, r2, #1
	cmp r2, r5
	blt _022F2200
_022F2220:
	cmp r2, r5
	addeq r0, r2, r8
	streq r0, [r7, #0x10]
	beq _022F2280
	ldr r1, [r7, #0xc]
	ldr r0, [r7, #0x24]
	add r2, r1, #1
	ldr r1, [r7, #0x10]
	add r0, r0, r2
	sub r1, r1, r2
	bl NHTTPi_strtonum
	cmp r0, #0
	ldrlt r0, [r7, #0x28]
	blt _022F2274
	ldr r1, _022F23EC ; =0x0000FFFF
	cmp r0, r1
	ble _022F2274
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #4
	str r1, [r0]
	b _022F2358
_022F2274:
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	str r0, [r7, #0x28]
_022F2280:
	ldr r0, [r7, #8]
	cmp r0, #0
	beq _022F2328
	ldr r0, _022F23E0 ; =NHTTPi_alloc
	ldr r3, [r7, #0xc]
	ldr r2, [r0]
	mov r0, #0x830
	mov r1, #4
	sub r4, r3, r8
	blx r2
	str r0, [r7, #0x20]
	cmp r0, #0
	bne _022F22C4
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #1
	str r1, [r0]
	b _022F2358
_022F22C4:
	mov r1, #0x830
	bl NHTTPi_memclr
	ldr r1, _022F23E0 ; =NHTTPi_alloc
	add r0, r4, #1
	ldr r2, [r1]
	mov r1, #4
	blx r2
	ldr r1, [r7, #0x20]
	str r0, [r1, #0x800]
	ldr r0, [r7, #0x20]
	ldr r0, [r0, #0x800]
	cmp r0, #0
	bne _022F2308
	ldr r0, _022F23DC ; =NHTTPi_error
	mov r1, #1
	str r1, [r0]
	b _022F2358
_022F2308:
	ldr r1, [r7, #0x24]
	mov r2, r4
	add r1, r1, r8
	bl NHTTPi_memcpy
	ldr r0, [r7, #0x20]
	mov r1, #0
	ldr r0, [r0, #0x800]
	strb r1, [r0, r4]
_022F2328:
	ldr r1, _022F23F0 ; =NHTTPi_strMultipartBound
	add r0, r7, #0x44
	mov r2, #0x14
	bl NHTTPi_memcpy
	ldr r0, [sp, #0x2c]
	ldr r1, [sp, #0x28]
	str r0, [r7, #0x2c]
	ldr r0, [sp]
	str r0, [r7, #0x40]
	mov r0, r7
	str r1, [r7, #0x3c]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F2358:
	cmp r7, #0
	beq _022F23D4
	ldr r0, [r7, #0x20]
	cmp r0, #0
	beq _022F2394
	ldr r0, [r0, #0x800]
	cmp r0, #0
	beq _022F2384
	ldr r1, _022F23F4 ; =NHTTPi_free
	ldr r1, [r1]
	blx r1
_022F2384:
	ldr r1, _022F23F4 ; =NHTTPi_free
	ldr r0, [r7, #0x20]
	ldr r1, [r1]
	blx r1
_022F2394:
	ldr r0, [r7, #0x24]
	cmp r0, #0
	beq _022F23AC
	ldr r1, _022F23F4 ; =NHTTPi_free
	ldr r1, [r1]
	blx r1
_022F23AC:
	ldr r0, [r7, #0x30]
	cmp r0, #0
	beq _022F23C4
	ldr r1, _022F23F4 ; =NHTTPi_free
	ldr r1, [r1]
	blx r1
_022F23C4:
	ldr r1, _022F23F4 ; =NHTTPi_free
	mov r0, r7
	ldr r1, [r1]
	blx r1
_022F23D4:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F23DC: .word NHTTPi_error
_022F23E0: .word NHTTPi_alloc
_022F23E4: .word ov00_0231A60C
_022F23E8: .word ov00_0231A614
_022F23EC: .word 0x0000FFFF
_022F23F0: .word NHTTPi_strMultipartBound
_022F23F4: .word NHTTPi_free
	arm_func_end NHTTP_CreateRequest

	arm_func_start NHTTP_DestroyRequest
NHTTP_DestroyRequest: ; 0x022F23F8
	stmdb sp!, {r4, lr}
	ldr r1, _022F241C ; =NHTTPi_free
	mov r4, r0
	ldr r0, [r4, #0x30]
	ldr r1, [r1]
	blx r1
	mov r0, r4
	bl NHTTPi_destroyRequestObject
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F241C: .word NHTTPi_free
	arm_func_end NHTTP_DestroyRequest

	arm_local_func_start deleteStrList
deleteStrList: ; 0x022F2420
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r7, r0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r4, _022F2470 ; =NHTTPi_free
	mov r5, #0
_022F2434:
	ldr r0, [r7]
	cmp r7, r0
	beq _022F2454
	ldr r6, [r0]
	ldr r1, [r4]
	blx r1
	str r6, [r7]
	b _022F2464
_022F2454:
	ldr r1, [r4]
	mov r0, r7
	blx r1
	mov r7, r5
_022F2464:
	cmp r7, #0
	bne _022F2434
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F2470: .word NHTTPi_free
	arm_func_end deleteStrList

	arm_func_start NHTTPi_destroyRequestObject
NHTTPi_destroyRequestObject: ; 0x022F2474
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x34]
	bl deleteStrList
	ldr r0, [r4, #0x38]
	bl deleteStrList
	ldr r0, [r4, #0x20]
	cmp r0, #0
	beq _022F24C0
	ldr r0, [r0, #0x800]
	cmp r0, #0
	beq _022F24B0
	ldr r1, _022F24E8 ; =NHTTPi_free
	ldr r1, [r1]
	blx r1
_022F24B0:
	ldr r1, _022F24E8 ; =NHTTPi_free
	ldr r0, [r4, #0x20]
	ldr r1, [r1]
	blx r1
_022F24C0:
	ldr r1, _022F24E8 ; =NHTTPi_free
	ldr r0, [r4, #0x24]
	ldr r1, [r1]
	blx r1
	ldr r1, _022F24E8 ; =NHTTPi_free
	mov r0, r4
	ldr r1, [r1]
	blx r1
	mov r0, #1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F24E8: .word NHTTPi_free
	arm_func_end NHTTPi_destroyRequestObject

	arm_func_start NHTTP_SendRequestAsync
NHTTP_SendRequestAsync: ; 0x022F24EC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r0, [r5]
	cmp r0, #0
	beq _022F2514
	ldr r0, _022F2574 ; =NHTTPi_error
	mov r1, #0xb
	str r1, [r0]
	sub r0, r1, #0xc
	ldmia sp!, {r3, r4, r5, pc}
_022F2514:
	ldr r0, [r5, #0x40]
	cmp r0, #1
	ldreq r0, [r5, #0x38]
	cmpeq r0, #0
	bne _022F253C
	ldr r0, _022F2574 ; =NHTTPi_error
	mov r1, #0xb
	str r1, [r0]
	sub r0, r1, #0xc
	ldmia sp!, {r3, r4, r5, pc}
_022F253C:
	bl NHTTPi_lockReqList
	mov r0, r5
	bl NHTTPi_setReqQueue
	movs r4, r0
	ldrmi r0, _022F2574 ; =NHTTPi_error
	movmi r1, #1
	strmi r1, [r0]
	bmi _022F2568
	mov r0, #1
	str r0, [r5]
	bl NHTTPi_kickCommThread
_022F2568:
	bl NHTTPi_unlockReqList
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F2574: .word NHTTPi_error
	arm_func_end NHTTP_SendRequestAsync

	arm_func_start NHTTP_CancelRequestAsync
NHTTP_CancelRequestAsync: ; 0x022F2578
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	mov r5, #0
	bl NHTTPi_lockReqList
	ldr r0, _022F25F0 ; =NHTTPi_reqCurrent
	ldr r2, [r0]
	cmp r2, #0
	beq _022F25D0
	ldr r1, [r2, #8]
	cmp r1, r4
	ldreq r1, [r2, #0xc]
	ldreq r1, [r1, #4]
	cmpeq r1, #0
	bne _022F25D0
	ldr r1, [r2, #0xc]
	mov r2, #1
	str r2, [r1, #4]
	ldr r1, [r0]
	ldr r0, [r1, #0xc]
	ldr r1, [r1, #0x10]
	bl NHTTPi_SocCancel
	mov r5, #1
_022F25D0:
	cmp r5, #0
	bne _022F25E4
	mov r0, r4
	bl NHTTPi_freeReqQueue
	mov r5, r0
_022F25E4:
	bl NHTTPi_unlockReqList
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F25F0: .word NHTTPi_reqCurrent
	arm_func_end NHTTP_CancelRequestAsync

	arm_func_start NHTTPi_cancelAllRequests
NHTTPi_cancelAllRequests: ; 0x022F25F4
	stmdb sp!, {r3, lr}
	bl NHTTPi_lockReqList
	ldr r0, _022F2644 ; =NHTTPi_reqCurrent
	ldr r2, [r0]
	cmp r2, #0
	beq _022F2638
	ldr r1, [r2, #0xc]
	ldr r1, [r1, #4]
	cmp r1, #0
	bne _022F2638
	ldr r1, [r2, #0xc]
	mov r2, #1
	str r2, [r1, #4]
	ldr r1, [r0]
	ldr r0, [r1, #0xc]
	ldr r1, [r1, #0x10]
	bl NHTTPi_SocCancel
_022F2638:
	bl NHTTPi_allFreeReqQueue
	bl NHTTPi_unlockReqList
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F2644: .word NHTTPi_reqCurrent
	arm_func_end NHTTPi_cancelAllRequests

	.rodata
	.global NHTTPi_strMultipartBound
NHTTPi_strMultipartBound:
	.byte 0x2d, 0x2d, 0x74, 0x39, 0x53, 0x66, 0x34, 0x79, 0x66, 0x6a, 0x66, 0x31, 0x52, 0x74, 0x76, 0x44
	.byte 0x75, 0x33, 0x41
	.byte 0x41, 0x00, 0x00, 0x00, 0x00

	.data
ov00_0231A60C:
	.byte 0x68, 0x74, 0x74, 0x70, 0x3a, 0x2f, 0x2f, 0x00
ov00_0231A614:
	.byte 0x68, 0x74, 0x74, 0x70, 0x73, 0x3a, 0x2f, 0x2f, 0x00, 0x00, 0x00, 0x00
