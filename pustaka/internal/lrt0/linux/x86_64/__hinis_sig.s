/* hinis_sig_x86_64.s — graceful shutdown (Fase 2 webserver)
 *
 * SIGINT/SIGTERM → penangan asm menyalakan bendera (memori .data), lalu
 * ret; kernel melompat ke __hinis_sigreturn_stub (SA_RESTORER) yang
 * menjalankan rt_sigreturn. Hinis membaca bendera lewat
 * __hinis_sigflag_hentikan() dan memasang penangan lewat
 * __hinis_sig_pasang(sig) — struct kernel_sigaction disusun di sini
 * (handler, SA_RESTORER, restorer, mask=0).
 */

.global __hinis_sig_pasang
.global __hinis_sigflag_hentikan
.global __hinis_penangan_sig_henti
.global __hinis_sigreturn_stub

.section .text

/* penangan sinyal: cukup nyalakan bendera lalu kembali (async-signal-safe). */
__hinis_penangan_sig_henti:
    movq $1, __hinis_sig_bendera(%rip)
    ret

/* restorer wajib utk rt_sigaction di x86_64 (SA_RESTORER). */
__hinis_sigreturn_stub:
    movq $15, %rax          /* __NR_rt_sigreturn */
    syscall

/* b64 __hinis_sigflag_hentikan() — baca bendera. */
__hinis_sigflag_hentikan:
    movq __hinis_sig_bendera(%rip), %rax
    ret

/* b64 __hinis_sig_pasang(sig) — pasang penangan utk satu sinyal. */
__hinis_sig_pasang:
    pushq %rbx
    subq $64, %rsp
    /* struct kernel_sigaction x86_64: handler, flags, restorer, mask */
    leaq __hinis_penangan_sig_henti(%rip), %rax
    movq %rax, 0(%rsp)          /* handler  */
    movq $0x04000000, 8(%rsp)   /* SA_RESTORER */
    leaq __hinis_sigreturn_stub(%rip), %rax
    movq %rax, 16(%rsp)         /* restorer */
    movq $0, 24(%rsp)           /* mask = kosong */
    /* syscall4(13, sig, act, 0, 8) — rdi=sig sudah di tempat */
    movq %rdi, %rbx             /* simpan sig (syscall merusak rcx/r11 saja) */
    movq %rsp, %rsi             /* act */
    xorq %rdx, %rdx             /* lama = nihil */
    movq $8, %r10               /* sigsetsize */
    movq $13, %rax              /* __NR_rt_sigaction */
    movq %rbx, %rdi
    syscall
    addq $64, %rsp
    popq %rbx
    ret

.section .data
.globl __hinis_sig_bendera
__hinis_sig_bendera:
    .quad 0
