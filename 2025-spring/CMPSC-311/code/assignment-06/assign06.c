#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>
#include <time.h>
#include <errno.h>

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <n>\n", argv[0]);
        fflush(stderr);
        exit(EXIT_FAILURE);
    }

    int n = atoi(argv[1]);
    if (n < 1 || n > 10) {
        fprintf(stderr, "Error: n must be between 1 and 10\n");
        fflush(stderr);
        exit(EXIT_FAILURE);
    }

    pid_t pids[n];
    for (int i = 0; i < n; i++) {
        pid_t pid = fork();
        if (pid < 0) {
            perror("fork failed");
            fflush(stderr);
            exit(EXIT_FAILURE);
        }

        if (pid == 0) {
            pid_t cpid = getpid();
            time_t t = time(NULL);
            srandom((int)(t * cpid));
            int sleep_time = (random() % 10) + 1;
            fprintf(stdout, "Child: pid %d executing with sleep %d at %s", cpid, sleep_time, ctime(&t));
            fflush(stdout);
            sleep(sleep_time);
            exit(sleep_time);
        } else {
            time_t t = time(NULL);
            fprintf(stdout, "Parent: pid %d forked\n", pid);
            fprintf(stdout, "Parent: child number %d with pid %d exec'd at %s", i, pid, ctime(&t));
            fflush(stdout);
            pids[i] = pid;
        }
    }

    for (int i = 0; i < n; i++) {
        int status;
        pid_t wpid = waitpid(pids[i], &status, 0);
        if (wpid == -1) {
            perror("waitpid failed");
            fflush(stderr);
            exit(EXIT_FAILURE);
        }
        if (WIFEXITED(status)) {
            time_t t = time(NULL);
            fprintf(stdout, "Parent: child pid %d exited normally with status %d at %s", wpid, WEXITSTATUS(status), ctime(&t));
            fflush(stdout);
        }
    }

    return 0;
}
