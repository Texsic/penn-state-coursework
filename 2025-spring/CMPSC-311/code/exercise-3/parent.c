#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <signal.h>
#include <string.h>

extern char **environ;

void sigchld_handler(int sig) {
    printf("Parent received child death signal %d\n", sig);
}

void sigusr1_handler(int sig) {
    printf("Parent received child user signal %d\n", sig);
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <number of children>\n", argv[0]);
        exit(EXIT_FAILURE);
    }
    
    int num_children = atoi(argv[1]);
    if (num_children <= 0) {
        fprintf(stderr, "Invalid number of children.\n");
        exit(EXIT_FAILURE);
    }
    
    signal(SIGCHLD, sigchld_handler);
    signal(SIGUSR1, sigusr1_handler);
    
    char child_path[256];
    getcwd(child_path, sizeof(child_path));
    strcat(child_path, "/child");

    for (int i = 0; i < num_children; i++) {
        pid_t pid = fork();
        if (pid < 0) {
            perror("fork failed");
            exit(EXIT_FAILURE);
        }
        if (pid == 0) {
            char num_str[10];
            sprintf(num_str, "%d", i + 1);
            char *args[] = {"child", num_str, NULL};
            execve(child_path, args, environ);
            perror("execve failed");
            exit(EXIT_FAILURE);
        } else {
            printf("Parent forks child %d (pid %d)\n", i + 1, pid);
        }
    }
    
    for (int i = 0; i < num_children * 2; i++) {
        pause();
    }
    
    return 0;
}
