#include <stdio.h>
#include <stdlib.h>
#include <sys/ipc.h>
#include <sys/shm.h>
#include <unistd.h>
#include <sys/wait.h>
#include <string.h>

#define SHM_SIZE 2048

int main() {
    FILE *keyfile = fopen("shm.key", "w");
    fclose(keyfile);

    key_t key = ftok("shm.key", 75);
    if (key == -1) {
        perror("ftok");
        exit(1);
    }

    int shmid = shmget(key, SHM_SIZE, IPC_CREAT | 0644);
    if (shmid == -1) {
        perror("shmget");
        exit(1);
    }

    char *shared = (char *) shmat(shmid, NULL, 0);
    if (shared == (char *)(-1)) {
        perror("shmat");
        exit(1);
    }

    strncpy(shared, "Shared memory says hello!", SHM_SIZE);
    printf("Server: Wrote to shared memory: %s\n", shared);

    pid_t pid = fork();
    if (pid == 0) {
        execl("./client_shm", "client_shm", NULL);
        perror("execl");
        exit(1);
    } else {
        wait(NULL);
        shmdt(shared);
        shmctl(shmid, IPC_RMID, NULL);
    }

    return 0;
}
