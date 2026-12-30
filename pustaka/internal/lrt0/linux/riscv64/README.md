# lrt0 — Linux RISC-V 64

Entry hosted + tepi tanpa libc untuk Linux riscv64 (asm-generic syscalls).

- `__hinis_lrt0.s` — entry RV64: kernel → a0=argc, a1=argv → utama() → exit
- `__hinis_exit.s` / `__hinis_exit_sys.s` / `__hinis_exit_zero.s` — penutup
- `__hinis_memops.s` — memset/memcpy RV64 (tanpa libc)
- `__hinis_clone.s` — clone (SYS 220) + trampoline thread
- `__hinis_args.hi` / `__hinis_host.hi` / `__hinis_stdmemori_mmap.hi` — sumber

Status: objek dari .s sudah ter-assemble (.o + opsional.a = clone+memops).
`args.o` / `host.o` / `mmap.o` MENUNGGU Tahap 4 codegen riscv64.
