# nostdlib_stubs.s -- RISC-V RV64 (riscv64-linux-gnu)
# Stub nostdlib: lrt0 + stubs + user.o -> exe statis tanpa libc.
# ABI RV64: a0-a7 = arg, a0 = nilai balik, a7 = syscall nr.
# Assembled: clang --target=riscv64-linux-gnu -march=rv64i -mabi=lp64 -c

# Data global argumen
.section .bss
.align 3
.global __internal_hinis_g_argc
__internal_hinis_g_argc:
    .zero 8
.global __internal_hinis_g_argv
__internal_hinis_g_argv:
    .zero 8
.global __internal_hinis_g_envp
__internal_hinis_g_envp:
    .zero 8

# __internal_hinis_set_args(argc: b64, argv: ptr) := kosong
# a0 = argc, a1 = argv (Linux RISC-V ABI).
# envp = argv + (argc+1)*8, atau nihil bila argv==0||argc<0
.section .text
.align 1
.global __internal_hinis_set_args
__internal_hinis_set_args:
    la      t0, __internal_hinis_g_argc
    sd      a0, 0(t0)
    la      t0, __internal_hinis_g_argv
    sd      a1, 0(t0)
    beqz    a1, .L_setargs_envp_null
    bltz    a0, .L_setargs_envp_null
    addi    a0, a0, 1
    slli    a0, a0, 3
    add     a0, a1, a0
    j       .L_setargs_envp_store
.L_setargs_envp_null:
    li      a0, 0
.L_setargs_envp_store:
    la      t0, __internal_hinis_g_envp
    sd      a0, 0(t0)
    ret

# __internal_hinis_get_argc/argv/envp
.align 1
.global __internal_hinis_get_argc
__internal_hinis_get_argc:
    la      t0, __internal_hinis_g_argc
    ld      a0, 0(t0)
    ret

.align 1
.global __internal_hinis_get_argv
__internal_hinis_get_argv:
    la      t0, __internal_hinis_g_argv
    ld      a0, 0(t0)
    ret

.align 1
.global __internal_hinis_get_envp
__internal_hinis_get_envp:
    la      t0, __internal_hinis_g_envp
    ld      a0, 0(t0)
    ret

# __internal_hinis_run_atexit -- weak fallback (override dari runtime.hi)
.align 1
.weak   __internal_hinis_run_atexit
__internal_hinis_run_atexit:
    ret

# __internal_hinis_exit(code: b64) := kosong
# a0 = exit code (dari utama). Panggil run_atexit, lalu exit_group(94).
.align 1
.global __internal_hinis_exit
__internal_hinis_exit:
    mv      s0, a0
    addi    sp, sp, -16
    sd      ra, 0(sp)
    call    __internal_hinis_run_atexit
    ld      ra, 0(sp)
    addi    sp, sp, 16
    mv      a0, s0
    li      a7, 94
    ecall
    li      a7, 93
    ecall
    j       .

# memset / memcpy -- isi/salin memori (dari __hinis_memops.s)
# ABI: a0=dst, a1=src/c, a2=n. Nilai balik a0 = dst.
.align 1
.global __internal_hinis_memset
.global memset
__internal_hinis_memset:
memset:
    mv      t0, a0
    beqz    a2, .L_memset_exit
.L_memset_loop:
    sb      a1, 0(a0)
    addi    a0, a0, 1
    addi    a2, a2, -1
    bnez    a2, .L_memset_loop
.L_memset_exit:
    mv      a0, t0
    ret

.align 1
.global __internal_hinis_memcpy
.global memcpy
__internal_hinis_memcpy:
memcpy:
    mv      t0, a0
    beqz    a2, .L_memcpy_exit
.L_memcpy_loop:
    lb      t1, 0(a1)
    sb      t1, 0(a0)
    addi    a1, a1, 1
    addi    a0, a0, 1
    addi    a2, a2, -1
    bnez    a2, .L_memcpy_loop
.L_memcpy_exit:
    mv      a0, t0
    ret

.section .note.GNU-stack,"",@progbits

