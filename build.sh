gcc -m32 -c ./src/head.S -o ./build/head.o
ld -m elf_i386 -T ./linker.ld -o ./isodir/boot/kernel ./build/head.o
grub-mkrescue -o bos.iso isodir
