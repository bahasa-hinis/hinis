# Backend: freestanding / bare-metal (L3)

**Status:** Fondasi Gelombang 5 ([`ADR_MODULARITAS_OS.md`](../../../docs/ADR_MODULARITAS_OS.md)).

| Komponen | Jalur |
|----------|--------|
| Entry `_start` + linker script | [`pustaka/internal/crt0/<arch>/`](../../../pustaka/internal/crt0/) |
| `luar` serial debug | [`sis_bare.hi`](sis_bare.hi) |
| Dispatch L2 | `osport` `@@jika (target.os == __os_freestanding__)` |

CLI: `--target=freestanding` atau `--target=baremetal` (alias).

Bukan Linux nostdlib (`lrt0`) — itu tetap proses Linux tanpa libc. Bare-metal = tanpa kernel OS.
