.PHONY: all run

all:
	mkdir -p build
	$(MAKE) -C boot
	$(MAKE) -C kernel
	cat ./build/boot.bin ./build/main.bin > ./build/os-image.bin

run: all
	qemu-system-i386 -cpu 486 -fda ./build/os-image.bin