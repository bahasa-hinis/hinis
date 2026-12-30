/* Driver UART PL011 (0x3F201000, Raspberry Pi 1-3) — debug serial bare-metal RV64.
 * Ganti UART_BASE untuk board lain.
 */
.equ UART_BASE, 0x3F201000
.equ UART_DR,   0x000
.equ UART_FR,   0x018
.equ UART_IBRD, 0x024
.equ UART_FBRD, 0x028
.equ UART_LCRH, 0x02C
.equ UART_CR,   0x030

.section .text
.global __internal_hinis_serial_init
.global serial_init
.global __internal_hinis_serial_write_char
.global __internal_hinis_serial_write_string

serial_init:
__internal_hinis_serial_init:
    li a0, 0
    lla a1, UART_BASE
    sw a0, UART_CR(a1)         /* disable */
    li a2, 8
    sw a2, UART_IBRD(a1)
    li a2, 11
    sw a2, UART_FBRD(a1)
    li a2, 0x70
    sw a2, UART_LCRH(a1)       /* 8N1 + FIFO */
    li a2, 0x301
    sw a2, UART_CR(a1)         /* enable TX/RX */
    ret

/* a0 = char */
__internal_hinis_serial_write_char:
    lla a1, UART_BASE
1:
    lw a2, UART_FR(a1)
    andi a2, a2, 0x20          /* TXFF */
    bnez a2, 1b
    sw a0, UART_DR(a1)
    ret

.global sis_bare__serial_write_string
.global serial_write_string
serial_write_string:
sis_bare__serial_write_string:
__internal_hinis_serial_write_string:
    mv a2, a0
1:
    lbu a0, 0(a2)
    beqz a0, 2f
    call __internal_hinis_serial_write_char
    addi a2, a2, 1
    j 1b
2:
    ret

.section .note.GNU-stack,"",@progbits
