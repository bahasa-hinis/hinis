/* nostdlib_stubs.s — AArch64 (aarch64-linux-gnu)
 *
 * Stub nostdlib: lrt0 + stubs + user.o → exe statis tanpa libc.
 * Menyediakan:
 *   __internal_hinis_set_args    — dipanggil lrt0 sebelum utama
 *   __internal_hinis_exit        — dipanggil lrt0 setelah utama
 *   __internal_hinis_g_argc/argv/envp — data global argumen
 *   __internal_hinis_get_argc/argv/envp — akses argumen (stdargumen)
 *   __internal_hinis_run_atexit  — weak fallback (override dari runtime.hi)
 *   __internal_hinis_memcpy/memset, memcpy/memset — isi/salin memori
 *
 * ABI A64: x0-x7 = arg, x0 = nilai balik, x8 = syscall nr.
 * Assembled: clang --target=aarch64-linux-gnu -c nostdlib_stubs.s
 */

/* ════════════════════════════════════════════════════════════════════════
 * Data global argumen
 * ════════════════════════════════════════════════════════════════════════ */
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

/* ════════════════════════════════════════════════════════════════════════
 * __internal_hinis_set_args(argc: b64, argv: ptr) := kosong
 *
 * Dipanggil lrt0 _start: x0 = argc, x1 = argv (dari stack Linux).
 * Menyimpan argc/argv/envp ke global.
 *   envp = argv + (argc + 1) * 8   (lewati argv[] + NULL terminator)
 *   envp = nihil bila argv == 0 || argc < 0
 * ════════════════════════════════════════════════════════════════════════ */
.section .text
.align 2
.global __internal_hinis_set_args
__internal_hinis_set_args:
    /* Simpan argc */
    adrp    x2, __internal_hinis_g_argc
    add     x2, x2, :lo12:__internal_hinis_g_argc
    str     x0, [x2]
    /* Simpan argv */
    adrp    x3, __internal_hinis_g_argv
    add     x3, x3, :lo12:__internal_hinis_g_argv
    str     x1, [x3]
    /* envp = argv == 0 ? 0 : argv + (argc + 1) * 8 */
    cbz     x1, .L_setargs_envp_null
    cmp     x0, #0
    b.lt    .L_setargs_envp_null
    add     x0, x0, #1
    lsl     x0, x0, #3
    add     x0, x1, x0
    b       .L_setargs_envp_store
.L_setargs_envp_null:
    mov     x0, xzr
.L_setargs_envp_store:
    adrp    x4, __internal_hinis_g_envp
    add     x4, x4, :lo12:__internal_hinis_g_envp
    str     x0, [x4]
    ret

/* ════════════════════════════════════════════════════════════════════════
 * __internal_hinis_get_argc() := b64
 * __internal_hinis_get_argv() := penunjuk<b8>
 * __internal_hinis_get_envp() := penunjuk<b8>
 * ════════════════════════════════════════════════════════════════════════ */
.align 2
.global __internal_hinis_get_argc
__internal_hinis_get_argc:
    adrp    x0, __internal_hinis_g_argc
    add     x0, x0, :lo12:__internal_hinis_g_argc
    ldr     x0, [x0]
    ret

.align 2
.global __internal_hinis_get_argv
__internal_hinis_get_argv:
    adrp    x0, __internal_hinis_g_argv
    add     x0, x0, :lo12:__internal_hinis_g_argv
    ldr     x0, [x0]
    ret

.align 2
.global __internal_hinis_get_envp
__internal_hinis_get_envp:
    adrp    x0, __internal_hinis_g_envp
    add     x0, x0, :lo12:__internal_hinis_g_envp
    ldr     x0, [x0]
    ret

/* ════════════════════════════════════════════════════════════════════════
 * __internal_hinis_run_atexit() := kosong  (weak fallback)
 *
 * Weak: bila runtime.hi mendefinisikan (user.o), definisi kuat menang.
 * Fallback: no-op (ret).
 * ════════════════════════════════════════════════════════════════════════ */
.align 2
.weak   __internal_hinis_run_atexit
__internal_hinis_run_atexit:
    ret

/* ════════════════════════════════════════════════════════════════════════
 * __internal_hinis_exit(code: b64) := kosong
 *
 * Dipanggil lrt0 setelah utama: x0 = exit code (dari utama).
 *  1. Panggil __internal_hinis_run_atexit (weak → user.o atau fallback)
 *  2. exit_group syscall (94), fallback exit (93)
 * ════════════════════════════════════════════════════════════════════════ */
.align 2
.global __internal_hinis_exit
__internal_hinis_exit:
    mov     x19, x0                     /* simpan exit code (x19 callee-saved) */
    stp     x29, x30, [sp, #-16]!
    bl      __internal_hinis_run_atexit
    ldp     x29, x30, [sp], #16
    mov     x0, x19                     /* pulihkan exit code */
    mov     x8, #94                     /* __NR_exit_group */
    svc     #0
    mov     x8, #93                     /* __NR_exit (fallback) */
    svc     #0
    b       .                           /* halt */

/* ════════════════════════════════════════════════════════════════════════
 * memset / memcpy — isi/salin memori (dari __hinis_memops.s)
 * Dipanggil compiler untuk struct/array/salin blok heap.
 * ABI: x0=dst, x1=src/c, x2=n. Nilai balik x0 = dst.
 * ════════════════════════════════════════════════════════════════════════ */
.align 2
.global __internal_hinis_memset
.global memset
__internal_hinis_memset:
memset:
    mov     x3, x0
    cbz     x2, .L_memset_exit
.L_memset_loop:
    strb    w1, [x0], #1
    subs    x2, x2, #1
    b.ne    .L_memset_loop
.L_memset_exit:
    mov     x0, x3
    ret

.align 2
.global __internal_hinis_memcpy
.global memcpy
__internal_hinis_memcpy:
memcpy:
    mov     x3, x0
    cbz     x2, .L_memcpy_exit
.L_memcpy_loop:
    ldrb    w4, [x1], #1
    strb    w4, [x0], #1
    subs    x2, x2, #1
    b.ne    .L_memcpy_loop
.L_memcpy_exit:
    mov     x0, x3
    ret

/* ════════════════════════════════════════════════════════════════════════
 * __internal_hinis_clone_thread — clone syscall + trampoline thread
 *
 * long __internal_hinis_clone_thread(void *start, void *arg, void *stack_top)
 *   x0=start, x1=arg, x2=stack_top (16-byte aligned; 16B bebas di bawahnya)
 * A64: __NR_clone = 220
 * ════════════════════════════════════════════════════════════════════════ */
.align 2
.global __internal_hinis_clone_thread
__internal_hinis_clone_thread:
    /* Simpan [start][arg] di [top-16]: [x2-16]=start, [x2-8]=arg */
    stp     x0, x1, [x2, #-16]
    movz    x0, #0xf00
    movk    x0, #0x5, lsl #16    /* flags: CLONE_VM|FS|FILES|SIGHAND|THREAD|SYSVSEM */
    sub     x1, x2, #16            /* stack pointer anak (16-aligned) */
    mov     x2, xzr                /* parent_tid */
    mov     x3, xzr                /* tls */
    mov     x4, xzr                /* child_tid */
    mov     x8, #220               /* __NR_clone */
    svc     #0
    cbnz    x0, 1f                 /* parent: kembalikan tid */
    /* child: sp = x1 (stack anak); [sp]=start, [sp+8]=arg */
    ldp     x9, x0, [sp]
    blr     x9
    mov     x8, #93                /* __NR_exit */
    mov     x0, xzr
    svc     #0
1:
    ret

/* ════════════════════════════════════════════════════════════════════════
 * Stack notat — GNU_STACK menandai stack executable (none)
 * ════════════════════════════════════════════════════════════════════════ */
.section .note.GNU-stack,"",@progbits