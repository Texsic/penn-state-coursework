#include <stdio.h>
#include <stdlib.h>
#include <sys/ipc.h>
#include <sys/shm.h>

#define SHM_SIZE 2048

int main() {
    key_t key = ftok("shm.key", 75);
    if (key == -1) {
        perror("ftok");
        exit(1);
    }

    int shmid = shmget(key, SHM_SIZE, 0);
    if (shmid == -1) {
        perror("shmget");
        exit(1);
    }

    char *shared = (char *) shmat(shmid, NULL, 0);
    if (shared == (char *)(-1)) {
        perror("shmat");
        exit(1);
    }

    printf("Client: Read from shared memory: %s\n", shared);
    shmdt(shared);
    return 0;
}
