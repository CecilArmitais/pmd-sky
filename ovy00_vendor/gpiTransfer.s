	.include "asm/macros.inc"
	.include "include/gpiTransfer.inc"

	.text

	arm_func_start gpiSendTransferReply
gpiSendTransferReply: ; 0x0230B600
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x20
	ldr ip, [sp, #0x30]
	mov r5, r2
	mov r6, r0
	cmp ip, #0
	ldreq r0, _0230B69C ; =ov00_0231BCF0
	mov lr, r1
	mov r4, r3
	streq r0, [sp, #0x30]
	mov r0, r6
	mov r1, r5
	mov r3, lr
	mov r2, #0xc9
	bl GpiPeerStartTransferMessage
	cmp r0, #0
	addne sp, sp, #0x20
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r1, _0230B6A0 ; =ov00_0231BCF4
	add r0, sp, #0
	mov r3, r4
	mov r2, #1
	bl OS_SPrintf
	add r2, sp, #0
	mov r0, r6
	mov r1, r5
	bl gpiSendOrBufferString
	cmp r0, #0
	addne sp, sp, #0x20
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r2, [sp, #0x30]
	mov r0, r6
	mov r1, r5
	mvn r3, #0
	bl GpiPeerFinishTransferMessage
	cmp r0, #0
	moveq r0, #0
	add sp, sp, #0x20
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0230B69C: .word ov00_0231BCF0
_0230B6A0: .word ov00_0231BCF4
	arm_func_end gpiSendTransferReply

	arm_func_start gpiHandleTransferMessage
gpiHandleTransferMessage: ; 0x0230B6A4
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x50
	mov r4, r1
	mov r5, r0
	mov r0, r3
	ldr r1, _0230B720 ; =ov00_0231BD0C
	add r2, sp, #0x10
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	addeq sp, sp, #0x50
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, _0230B724 ; =ov00_0231BD14
	add ip, sp, #0xc
	add r0, sp, #0x10
	add r2, sp, #4
	add r3, sp, #8
	str ip, [sp]
	bl STD_TSScanf
	cmp r0, #3
	addne sp, sp, #0x50
	ldmneia sp!, {r3, r4, r5, pc}
	mov ip, #0
	add r1, sp, #4
	mov r0, r5
	mov r2, r4
	mov r3, #2
	str ip, [sp]
	bl gpiSendTransferReply
	add sp, sp, #0x50
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0230B720: .word ov00_0231BD0C
_0230B724: .word ov00_0231BD14
	arm_func_end gpiHandleTransferMessage

