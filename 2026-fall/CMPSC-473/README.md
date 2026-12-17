# CMPSC 473: Operating Systems
*Fall 2026*

How an operating system manages processes, CPU scheduling, memory, concurrency and file systems, with all programming in C.

| Project | What Mohammad built | Tools |
|---|---|---|
| PA 4: Concurrent file system | The inode and file system layers of vsfs (`open`, `read`, `write`, `stat`, `readdir`, `close`, `unlink`), with per-file reader-writer locks, a fixed lock order and no global lock. | C, pthreads |
| PA 3: Memory allocator | `malloc`, `free` and `realloc` built up to segregated free lists with splitting, coalescing and the footer optimization, plus a heap consistency checker. | C |
| PA 2: CPU scheduling simulator | A generic sorted linked list and four schedulers: FCFS, LCFS, SJF and a preemptive multi-level feedback queue. | C, Valgrind |
| PA 1: Systems programming lab | A Makefile, memory bug fixes found with GDB and Valgrind, and `fork` and `exec` experiments on copy-on-write. | C, GDB, Valgrind, strace |

Notes: the course provided starter code for each PA (not included); PA 2 to PA 4 were group repositories, but Mohammad worked alone.
