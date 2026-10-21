	.include "asm/macros.inc"
	.include "include/available.inc"

	.text

	arm_func_start get_sockaddrin
get_sockaddrin: ; 0x022F5B34
	stmdb sp!, {r3, r4, r5, lr}
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	mov r3, r1, asr #8
	mov r1, r1, lsl #8
	mov r4, r2
	mov ip, #2
	and r2, r3, #0xff
	and r1, r1, #0xff00
	strb ip, [r4, #1]
	orr r1, r2, r1
	mov r5, r0
	strh r1, [r4, #2]
	bl inet_addr
	mvn r1, #0
	str r0, [r4, #4]
	cmp r0, r1
	bne _022F5BA0
	mov r0, r5
	bl SOC_GetHostByName
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r0, #0xc]
	ldr r0, [r0]
	ldr r0, [r0]
	str r0, [r4, #4]
_022F5BA0:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end get_sockaddrin

