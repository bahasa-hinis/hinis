# crt0 — bare-metal / freestanding (tanpa OS)

crt0 adalah runtime startup untuk program Hinis yang berjalan TANPA OS:
- entry dari reset vector (bukan kernel) — alamat ditentukan linker.ld
- inisialisasi UART serial (debug output)
- salin .data dari LMA ke VMA, nolkan .bss
- utama() tidak pernah kembali (loop halt)

Konten (per arsitektur):
- `__hinis_crt0.s` — entry: serial_init → salin .data → nol .bss → utama → halt
- `__hinis_serial.s` — driver UART (COM1 untuk x86_64; PL011 untuk aarch64/riscv64)
- `__hinis_runtime_bare.s` — bump heap + ARC header + bounds_check
- `__hinis_luar_stubs.s` — stub Win32 FFI (legacy, return 0)
- `linker.ld` — skrip linker: alamat 0x1000, simbol _sdata/_edata/_sbss/_ebss

TIDAK ada folder per-OS: crt0 bersifat tanpa OS. lrt0 (hosted) yang
per-OS: pustaka/internal/lrt0/<os>/<arch>/.
