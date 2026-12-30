/* Driver UART COM1 (0x3F8) — debug serial bare-metal x86_64 */
.section .text
.global __internal_hinis_serial_init
.global serial_init
.global __internal_hinis_serial_write_char
.global __internal_hinis_serial_write_string

serial_init:
__internal_hinis_serial_init:
    mov $0x3F8 + 1, %dx
    mov $0x00, %al
    out %al, %dx

    mov $0x3F8 + 3, %dx
    mov $0x80, %al
    out %al, %dx

    mov $0x3F8 + 0, %dx
    mov $0x03, %al
    out %al, %dx

    mov $0x3F8 + 1, %dx
    mov $0x00, %al
    out %al, %dx

    mov $0x3F8 + 3, %dx
    mov $0x03, %al
    out %al, %dx

    mov $0x3F8 + 2, %dx
    mov $0xC7, %al
    out %al, %dx

    mov $0x3F8 + 4, %dx
    mov $0x0B, %al
    out %al, %dx
    ret

serial_wait:
    mov $0x3F8 + 5, %dx
.wait:
    in %dx, %al
    test $0x20, %al
    jz .wait
    ret

/* %dil = char (argumen System V pertama).
 * serial_wait memakai %al/%dx, jadi simpan char di %cl dulu. */
__internal_hinis_serial_write_char:
    mov %dil, %cl
    call serial_wait
    mov %cl, %al
    mov $0x3F8, %dx
    out %al, %dx
    ret

.global __internal_hinis_serial_write_string
.global sis_bare__serial_write_string
.global serial_write_string
serial_write_string:
sis_bare__serial_write_string:
__internal_hinis_serial_write_string:
    /* %rdi = pointer string. Pindah ke %rsi agar %dil bebas
     * dipakai sebagai slot argumen char untuk write_char. */
    mov %rdi, %rsi
.loop:
    mov (%rsi), %dil
    test %dil, %dil
    je .done
    call __internal_hinis_serial_write_char
    inc %rsi
    jmp .loop
.done:
    ret

.section .note.GNU-stack,"",@progbits
