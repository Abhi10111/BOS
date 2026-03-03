.section .multiboot
.align 4
.long 0x1BADB002
.long 0x0
.long -(0x1BADB002)

.section .text
.global _start

_start:
    mov $0xB8000, %edi
    mov $0x0243, %ax
    mov %ax, (%edi)
    cli
    hlt
