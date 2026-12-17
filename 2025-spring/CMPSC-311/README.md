# CMPSC 311: Introduction to Systems Programming
*Spring 2025*

Systems programming in C on Linux: file I/O, processes, signals, interprocess communication, POSIX threads and sockets.

| Project | What Mohammad built | Tools |
|---|---|---|
| Group project: TCP file copy | A client and server that copy files in either direction over TCP with typed message structs, plus a design document and a manual page. | C, sockets |
| Exercise 4: Queue simulation | A customer queue simulation on a System V message queue that reports customers served, queue lengths and average wait. | C, `msgget` |
| Assignment 8: IPC | Server and client pairs that pass data through System V shared memory and a message queue. | C, `shmget`, `msgsnd` |
| Assignment 10: Deadlock | Threads that take two mutexes in opposite order to force a deadlock, detected with `pthread_mutex_trylock`. | C, pthreads |
| Dogs database | A menu driven program that adds, changes, deletes and searches records in a binary file with `lseek`. | C, POSIX I/O |

**Code:** [code/](code/) has his individual C programs (processes, signals, message queues, shared memory, sockets). The group project is not included.

Notes: the group project was done by a team of four.
