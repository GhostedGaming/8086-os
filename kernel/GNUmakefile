.PHONY: all clean

all: ../build/main.bin

../build/main.bin: main.asm screen.asm interrupts.asm
	nasm -f bin main.asm -o ../build/main.bin

clean:
	rm -rf ../build