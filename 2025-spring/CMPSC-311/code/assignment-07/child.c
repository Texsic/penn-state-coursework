#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>
#include <fcntl.h>

void sigalrm_handler(int sig) {
    dprintf(STDOUT_FILENO, "Child pid %d received timer signal %d\n", getpid(), sig);
    // kill(getppid(), SIGUSR1);
    exit(0);
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <number of 5-second intervals>\n", argv[0]);
        exit(1);
    }

    int num_seconds = atoi(argv[1]) * 5;
    pid_t pid = getpid();
    char filename[256];
    snprintf(filename, sizeof(filename), "out.%d", pid);

    int fd = open(filename, O_CREAT | O_WRONLY, 0644);
    if (fd == -1) {
        perror("open");
        exit(1);
    }

    dprintf(fd, "Child (pid %d) starts alarm timer %d seconds long\n", pid, num_seconds);

    signal(SIGALRM, sigalrm_handler);
    alarm(num_seconds);

    pause();
    close(fd);

    return 0;
}

