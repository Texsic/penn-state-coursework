#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <pthread.h>
#include <errno.h>
#include <sys/types.h>

pthread_mutex_t lock1;
pthread_mutex_t lock2;

void *thread_func(void *arg) {
    long tid = (long)arg;
    pid_t pid = getpid();
    pthread_t ttid = pthread_self();

    printf("Thread %ld, pid %d, tid %lu\n", tid, pid, (unsigned long)ttid);

    if (tid % 2 == 0) {
        if (pthread_mutex_lock(&lock2) != 0) {
            perror("Thread lock2");
            pthread_exit(arg);
        }
        printf("Thread %ld, lock2 locked\n", tid);
        usleep(100000);
        if (pthread_mutex_lock(&lock1) != 0) {
            perror("Thread lock1");
            pthread_exit(arg);
        }
        printf("Thread %ld, lock1 locked\n", tid);
    } else {
        if (pthread_mutex_lock(&lock1) != 0) {
            perror("Thread lock1");
            pthread_exit(arg);
        }
        printf("Thread %ld, lock1 locked\n", tid);
        usleep(100000);
        if (pthread_mutex_lock(&lock2) != 0) {
            perror("Thread lock2");
            pthread_exit(arg);
        }
        printf("Thread %ld, lock2 locked\n", tid);
    }

    sleep((int)tid);

    if (tid % 2 == 0) {
        if (pthread_mutex_unlock(&lock1) != 0)
            perror("Thread unlock lock1");
        if (pthread_mutex_unlock(&lock2) != 0)
            perror("Thread unlock lock2");
    } else {
        if (pthread_mutex_unlock(&lock2) != 0)
            perror("Thread unlock lock2");
        if (pthread_mutex_unlock(&lock1) != 0)
            perror("Thread unlock lock1");
    }

    pthread_exit(arg);
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <number of threads>\n", argv[0]);
        exit(1);
    }

    int n = atoi(argv[1]);
    if (n < 1 || n > 10) {
        fprintf(stderr, "Please provide a number between 1 and 10\n");
        exit(1);
    }

    if (pthread_mutex_init(&lock1, NULL) != 0) {
        perror("mutex_init lock1");
        exit(1);
    }

    if (pthread_mutex_init(&lock2, NULL) != 0) {
        perror("mutex_init lock2");
        exit(1);
    }

    pthread_t threads[10];
    for (long i = 1; i <= n; i++) {
        printf("Main: thread %ld created\n", i);
        if (pthread_create(&threads[i - 1], NULL, thread_func, (void *)i) != 0) {
            perror("pthread_create");
            exit(1);
        }
    }

    sleep(n);

    int failures = 0;
    for (int i = 0; i < n; i++) {
        int result = pthread_mutex_trylock(&lock1);
        if (result == 0) {
            pthread_mutex_unlock(&lock1);
        } else {
            printf("Possible deadlock detected at %d seconds\n", n + i * n);
            failures++;
        }
        sleep(n);
    }

    printf("Trylock attempts that failed: %d\n", failures);
    if (failures >= n) {
        printf("Deadlock detected\n");
    }

    pthread_mutex_destroy(&lock1);
    pthread_mutex_destroy(&lock2);

    return 0;
}
