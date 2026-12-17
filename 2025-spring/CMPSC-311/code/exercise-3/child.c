#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>
#include <fcntl.h>
#include <string.h>

void sigalrm_handler(int sig) {
    pid_t parent_pid = getppid();
    printf("Child (pid %d) received timer signal %d\n", getpid(), sig);
    kill(parent_pid, SIGUSR1);
    exit(0);
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <number of 5-second intervals>\n", argv[0]);
        exit(EXIT_FAILURE);
    }
    
    int num_seconds = atoi(argv[1]) * 5;
    if (num_seconds <= 0) {
        fprintf(stderr, "Invalid number of intervals.\n");
        exit(EXIT_FAILURE);
    }
    
    char filename[20];
    sprintf(filename, "out.%d", getpid());
    int fd = open(filename, O_CREAT | O_WRONLY, 0644);
    if (fd < 0) {
        perror("open failed");
        exit(EXIT_FAILURE);
    }
    
    dup2(fd, STDOUT_FILENO);
    close(fd);
    
    printf("Child (pid %d) starts alarm timer for %d seconds\n", getpid(), num_seconds);
    signal(SIGALRM, sigalrm_handler);
    alarm(num_seconds);
    pause();
    
    printf("Child (pid %d) exiting\n", getpid());
    return 0;
}
