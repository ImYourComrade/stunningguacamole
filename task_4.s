.section .bss
.globl ram
.lcomm ram, 256    # Reserve 256 bytes of RAM (uninitialized memory)

.section .text
.globl fill_ram     # Make function visible to C program

fill_ram:
    mov $0, %eax
    mov $1, %ebx

add_loop: 
    add %ebx, %eax
    inc %ebx
    cmp $10, %ebx 
    jle add_loop

    mov %eax, ram+0x50

    ret                 # Return control back to C program

.section .note.GNU-stack,"",@progbits
