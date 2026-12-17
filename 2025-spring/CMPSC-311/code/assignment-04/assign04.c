#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <time.h>

#define MAX_CHILDREN 10

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <number of children (1-10)>\n", argv[0]);
        exit(3);
    }

    int n = atoi(argv[1]);
    if (n < 1 || n > 10) {
        fprintf(stderr, "Error: The number of children must be between 1 and 10.\n");
        exit(3);
    }

    pid_t pids[MAX_CHILDREN];

    for (int i = 0; i < n; i++) {
        pid_t pid = fork();

        if (pid < 0) {
            perror("fork");
            exit(3);
        }

        if (pid == 0) {
            time_t t = time(NULL);
            srandom((unsigned int)(t * getpid()));
            int sleep_time = (random() % 10) + 1;
            time_t current_time = time(NULL);
            printf("Child: pid %d executing with sleep %d at %s", getpid(), sleep_time, ctime(&current_time));
            sleep(sleep_time);
            exit(sleep_time);
        } else {
            time_t current_time = time(NULL);
            printf("Parent: pid %d forked\n", getpid());
            printf("Parent: child number %d with pid %d exec'd at %s", i, pid, ctime(&current_time));
            pids[i] = pid;
        }
    }

    for (int i = 0; i < n; i++) {
        int status;
        pid_t child_pid = waitpid(pids[i], &status, 0);
        if (child_pid < 0) {
            perror("waitpid");
            exit(3);
        }

        if (WIFEXITED(status)) {
            int exit_status = WEXITSTATUS(status);
            time_t current_time = time(NULL);
            printf("Parent: child pid %d exited normally with status %d at %s", child_pid, exit_status, ctime(&current_time));
        } else {
            time_t current_time = time(NULL);
            printf("Parent: child pid %d did not exit normally at %s", child_pid, ctime(&current_time));
        }
    }

    return 0;
}
