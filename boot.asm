	bits 16
	org 0x7c00

	xor ax, ax
	mov ds, ax
	cld

	mov si, message

print:
	lodsb
	test al, al
	jz halt

	mov ah, 0x0e
	xor bx, bx
	int 0x10
	jmp print

halt:
	cli
	hlt
	jmp halt

message:
	db "Hello, kernel!", 0

	times 510 - ($ - $$) db 0
	dw 0xaa55
