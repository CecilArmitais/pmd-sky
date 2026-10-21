	.include "asm/macros.inc"
	.include "include/gpiPeer.inc"

	.text

	arm_func_start gpiFreeMessage
gpiFreeMessage: ; 0x02307FD8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4]
	ldmia sp!, {r4, pc}
	arm_func_end gpiFreeMessage

