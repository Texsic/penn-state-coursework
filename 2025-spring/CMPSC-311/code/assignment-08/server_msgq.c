#include <stdio.h>
#include <stdlib.h>
#include <sys/ipc.h>
#include <sys/msg.h>
#include <sys/wait.h>
#include <unistd.h>
#include <string.h>

#define MSG_SIZE 2048
#define NUM_MESSAGES 3

struct msg_struct {
    long mtype;
    char buffer[MSG_SIZE];
};

int main() {
    FILE *keyfile = fopen("msgq.key", "w");
    fclose(keyfile);

    key_t key = ftok("msgq.key", 65);
    if (key == -1) {
        perror("ftok");
        exit(1);
    }

    int queue_id = msgget(key, IPC_CREAT | 0644);
    if (queue_id == -1) {
        perror("msgget");
        exit(1);
    }

    struct msg_struct message;
    message.mtype = 1;

    char *messages[NUM_MESSAGES] = {"Hello", "from", "the server!"};

    for (int i = 0; i < NUM_MESSAGES; i++) {
        strncpy(message.buffer, messages[i], MSG_SIZE);
        if (msgsnd(queue_id, &message, sizeof(message.buffer), IPC_NOWAIT) == -1) {
            perror("msgsnd");
            exit(1);
        }
        printf("Server: Sent message: %s\n", messages[i]);
    }

    printf("Messages enqueued successfully.\n");

    pid_t pid = fork();
    if (pid == 0) {
        execl("./client_msgq", "client_msgq", NULL);
        perror("execl");
        exit(1);
    } else {
        wait(NULL);
        msgctl(queue_id, IPC_RMID, NULL);
    }

    return 0;
}
