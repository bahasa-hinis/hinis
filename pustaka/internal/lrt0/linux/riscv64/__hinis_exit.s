/* hinis_exit_riscv64.s — penutup normal (libc exit) */
.global __internal_hinis_exit
.extern exit

.section .text
__internal_hinis_exit:
    tail exit

.section .note.GNU-stack,"",@progbits
