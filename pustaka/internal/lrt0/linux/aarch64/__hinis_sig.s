/* hinis_sig_aarch64.s — graceful shutdown (port Fase 2 webserver)
 *
 * Cermin __hinis_sig.s x86_64: SIGINT/SIGTERM → penangan asm menyalakan
 * bendera (memori .data), lalu ret; kernel melompat ke
 * __hinis_sigreturn_stub (SA_RESTORER) yang menjalankan rt_sigreturn
 * (nr 139). Hinis membaca bendera lewat __hinis_sigflag_hentikan() dan
 * memasang penangan lewat __hinis_sig_pasang(sig) — struct
 * kernel_sigaction generik disusun di sini (handler, SA_RESTORER,
 * restorer, mask=0), syscall rt_sigaction nr 134.
 */

.global __hinis_sig_pasang
.global __hinis_sigflag_hentikan
.global __hinis_penangan_sig_henti
.global __hinis_sigreturn_stub

.text

/* penangan sinyal: cukup nyalakan bendera lalu kembali (async-signal-safe). */
__hinis_penangan_sig_henti:
    adrp x1, __hinis_sig_bendera
    add x1, x1, :lo12:__hinis_sig_bendera
    mov w0, #1
    str w0, [x1]
    ret

/* restorer wajib utk rt_sigaction (SA_RESTORER). */
__hinis_sigreturn_stub:
    mov x8, #139            /* __NR_rt_sigreturn */
    svc #0

/* b64 __hinis_sigflag_hentikan() — baca bendera. */
__hinis_sigflag_hentikan:
    adrp x0, __hinis_sig_bendera
    add x0, x0, :lo12:__hinis_sig_bendera
    ldr x0, [x0]
    ret

/* b64 __hinis_sig_pasang(sig) — pasang penangan utk satu sinyal. */
__hinis_sig_pasang:
    stp x29, x30, [sp, #-64]!
    mov x29, sp
    str x0, [sp, #48]       /* simpan sig */
    /* struct kernel_sigaction generik di sp+16: handler, flags, restorer, mask */
    adrp x0, __hinis_penangan_sig_henti
    add x0, x0, :lo12:__hinis_penangan_sig_henti
    str x0, [sp, #16]       /* handler  */
    movz x0, #0x400, lsl #16 /* SA_RESTORER = 0x04000000 */
    str x0, [sp, #24]       /* flags    */
    adrp x0, __hinis_sigreturn_stub
    add x0, x0, :lo12:__hinis_sigreturn_stub
    str x0, [sp, #32]       /* restorer */
    mov x0, #0
    str x0, [sp, #40]       /* mask = kosong */
    /* syscall4(134, sig, act, 0, 8) — x0=sig sudah di tempat */
    ldr x0, [sp, #48]       /* sig */
    add x1, sp, #16         /* act */
    mov x2, #0              /* lama = nihil */
    mov x3, #8              /* sigsetsize */
    mov x8, #134            /* __NR_rt_sigaction */
    svc #0
    ldp x29, x30, [sp], #64
    ret

.data
.globl __hinis_sig_bendera
__hinis_sig_bendera:
    .quad 0
