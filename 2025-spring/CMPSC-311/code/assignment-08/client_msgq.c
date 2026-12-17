#include <stdio.h>
#include <stdlib.h>
#include <sys/ipc.h>
#include <sys/msg.h>
#include <string.h>

#define MSG_SIZE 2048

struct msg_struct {
    long mtype;
    char buffer[MSG_SIZE];
};

int main() {
    key_t key = ftok("msgq.key", 65);
    if (key == -1) {
        perror("ftok");
        exit(1);
    }

    int queue_id = msgget(key, 0);
    if (queue_id == -1) {
        perror("msgget");
        exit(1);
    }

    struct msg_struct message;

    while (msgrcv(queue_id, &message, sizeof(message.buffer), 1, IPC_NOWAIT) != -1) {
        printf("Client: Received message: %s\n", message.buffer);
    }

    printf("Client: All messages received.\n");
    return 0;
}
