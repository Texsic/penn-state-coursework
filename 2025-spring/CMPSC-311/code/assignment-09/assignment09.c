#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>
#include <unistd.h>
#include <sys/types.h>
#include <string.h>

void *thread_func(void *arg) {
    pid_t pid;
    pthread_t tid;
    long index = (long)arg;
    char cmds[10][15] = {
        "echo What", "echo a", "echo beautiful", "echo day",
        "echo for", "echo a", "echo walk", "echo in", "echo the", "echo park."
    };

    pid = getpid();
    tid = pthread_self();
    printf("Thread %ld, pid %d, tid %lu\n", index, pid, (unsigned long)tid);
    system(cmds[index - 1]);
    pthread_exit(arg);
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <number of threads>\n", argv[0]);
        exit(1);
    }

    int num_threads = atoi(argv[1]);
    if (num_threads < 1 || num_threads > 10) {
        fprintf(stderr, "Please use a number from 1 to 10\n");
        exit(1);
    }

    pthread_t threads[10];
    for (long i = 0; i < num_threads; i++) {
        printf("Main: thread %ld created\n", i + 1);
        pthread_create(&threads[i], NULL, thread_func, (void *)(i + 1));
    }

    for (int i = 0; i < num_threads; i++) {
        void *retval;
        pthread_join(threads[i], &retval);
        long *lret = (long *)&retval;
        printf("Main: thread %d returned %ld\n", i + 1, ((long)retval) & 0x7f);
    }

    return 0;
}

