/* Driver UART PL011 (0x3F201000, Raspberry Pi 1-3) — debug serial bare-metal A64.
 * Ganti UART_BASE untuk board lain (mis. 0x09000000 pada RPi 4).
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
    mov x0, #0
    ldr x1, =UART_BASE
    /* Disable UART */
    str w0, [x1, #UART_CR]
    /* Bauds: 115200 (16MHz) → IBRD=8, FBRD=11 */
    mov w2, #8
    str w2, [x1, #UART_IBRD]
    mov w2, #11
    str w2, [x1, #UART_FBRD]
    /* LCRH: 8N1, enable FIFO */
    mov w2, #0x70
    str w2, [x1, #UART_LCRH]
    /* Enable TX, RX, UART */
    mov w2, #0x301
    str w2, [x1, #UART_CR]
    ret

/* w0 = char */
__internal_hinis_serial_write_char:
    ldr x1, =UART_BASE
1:
    ldr w2, [x1, #UART_FR]
    tst w2, #0x20          /* TXFF: buffer penuh */
    b.ne 1b
    str w0, [x1, #UART_DR]
    ret

.global sis_bare__serial_write_string
.global serial_write_string
serial_write_string:
sis_bare__serial_write_string:
__internal_hinis_serial_write_string:
    /* x0 = string */
    mov x2, x0
1:
    ldrb w0, [x2], #1
    cbz w0, 2f
    bl __internal_hinis_serial_write_char
    b 1b
2:
    ret

.section .note.GNU-stack,"",@progbits
