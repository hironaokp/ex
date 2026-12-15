ASM  = nasm
QEMU = qemu-system-x86_64

.PHONY: all run debug clean

all: boot.img

boot.bin: boot.asm
	$(ASM) -f bin $< -o $@

boot.img: boot.bin
	cat $< > $@
	truncate -s 1440K $@

run: boot.img
	$(QEMU) -drive file=$<,format=raw,if=floppy -boot a -nographic

clean:
	rm -f boot.bin boot.img
