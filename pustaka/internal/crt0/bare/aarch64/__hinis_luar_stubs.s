/* Stub Win32/luar asing — LEGACY (salinan arsitektur).
 * Residual G5: freestanding tidak lagi membutuhkan objek ini; disimpan
 * untuk debug manual. Semua fungsi mengembalikan 0 (A64).
 */
.section .text

.global MultiByteToWideChar
.global CreateFileW
.global WriteFile
.global ReadFile
.global GetStdHandle
.global CloseHandle
.global VirtualAlloc
.global VirtualFree
.global Sleep
.global DeleteFileW
.global MoveFileW
.global CreateDirectoryW
.global SetFilePointer
.global GetSystemTimeAsFileTime
.global ExitProcess
.global write
.global read
.global openat
.global close
.global mmap
.global munmap
.global clock_gettime
.global usleep
.global _exit
.global getentropy

MultiByteToWideChar:
CreateFileW:
WriteFile:
ReadFile:
GetStdHandle:
CloseHandle:
VirtualAlloc:
VirtualFree:
Sleep:
DeleteFileW:
MoveFileW:
CreateDirectoryW:
SetFilePointer:
GetSystemTimeAsFileTime:
ExitProcess:
write:
read:
openat:
close:
mmap:
munmap:
clock_gettime:
usleep:
_exit:
getentropy:
    mov x0, xzr
    ret

.section .note.GNU-stack,"",@progbits
