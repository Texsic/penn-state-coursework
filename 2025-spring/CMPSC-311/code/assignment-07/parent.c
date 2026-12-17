#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>
#include <signal.h>
#include <string.h>

extern char **environ;

void sigchld_handler(int signo) {
    printf("Parent received child death signal %d\n", signo);
}

void sigusr1_handler(int signo) {
    printf("Parent received child user signal %d\n", signo);
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <number_of_children>\n", argv[0]);
        exit(1);
    }

    int num_children = atoi(argv[1]);

    signal(SIGCHLD, sigchld_handler);
    signal(SIGUSR1, sigusr1_handler);

    char cwd[1024];
    if (getcwd(cwd, sizeof(cwd)) == NULL) {
        perror("getcwd");
        exit(1);
    }

    char child_path[1024];
    snprintf(child_path, sizeof(child_path), "%s/child", cwd);

    for (int i = 1; i <= num_children; i++) {
        pid_t pid = fork();
        if (pid == 0) {
            char num_str[2];
            snprintf(num_str, sizeof(num_str), "%d", i);
            char *child_argv[] = {child_path, num_str, NULL};
            execve(child_path, child_argv, environ);
            perror("execve");
            exit(1);
        } else {
            printf("Parent forks child %d (pid %d)\n", i, pid);
        }
    }

    for (int i = 0; i < num_children * 2; i++) {
        pause();
    }

    return 0;
}
