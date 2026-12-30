# lrt0 — Linux AArch64

Entry hosted + tepi tanpa libc untuk Linux aarch64 (asm-generic syscalls).

- `__hinis_lrt0.s` — entry A64: kernel → x0=argc, x1=argv → utama() → exit
- `__hinis_exit.s` / `__hinis_exit_sys.s` / `__hinis_exit_zero.s` — penutup
- `__hinis_memops.s` — memset/memcpy A64 (tanpa libc)
- `__hinis_clone.s` — clone (SYS 220) + trampoline thread
- `__hinis_args.hi` / `__hinis_host.hi` / `__hinis_stdmemori_mmap.hi` — sumber
  (dikompilasi codegen aarch64 → .o)

Status: SEMUA objek tersedia (.o + opsional.a = clone+memops+args).
Diverifikasi end-to-end qemu-aarch64 (Tahap 6): program dengan std/stdio
cetak + exit 42.
