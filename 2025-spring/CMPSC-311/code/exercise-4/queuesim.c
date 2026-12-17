#include <stdio.h>
#include <stdlib.h>
#include <sys/ipc.h>
#include <sys/msg.h>
#include <string.h>
#include <time.h>
#include <unistd.h>

struct customer {
    unsigned int custNo;
    unsigned int arriveTime;
    unsigned int serviceTime;
};

#define CUST_SIZE sizeof(struct customer)

struct msg_struct {
    long mtype;
    struct customer data;
};

int create_message_queue() {
    int qid = msgget(IPC_PRIVATE, IPC_CREAT | 0644);
    if (qid == -1) {
        perror("msgget failed");
        exit(1);
    }
    return qid;
}

void enqueue_customer(int qid, struct customer c) {
    struct msg_struct msg;
    msg.mtype = 1;
    msg.data = c;
    if (msgsnd(qid, &msg, CUST_SIZE, 0) == -1) {
        perror("msgsnd failed");
        exit(1);
    }
}

int dequeue_customer(int qid, struct customer *c) {
    struct msg_struct msg;
    if (msgrcv(qid, &msg, CUST_SIZE, 0, IPC_NOWAIT) == -1) {
        return 0;
    }
    *c = msg.data;
    return 1;
}

int main(int argc, char *argv[]) {
    if (argc != 4) {
        fprintf(stderr, "Usage: %s <num_mins> <max_arr_time> <max_svc_time>\n", argv[0]);
        exit(1);
    }

    int MINUTES = atoi(argv[1]);
    int MAX_ARRIVAL = atoi(argv[2]);
    int MAX_SERVICE = atoi(argv[3]);

    srand(time(NULL));
    FILE *f = fopen("simulation_output.txt", "w");
    if (!f) {
        perror("fopen failed");
        exit(1);
    }

    int qid = create_message_queue();
    int minute = 0;
    int nextArrival = rand() % MAX_ARRIVAL + 1;
    int customerCounter = 0;
    int queueLength = 0;
    int maxQueueLength = 0;
    int totalQueueLength = 0;
    int totalWaitTime = 0;
    int customersServed = 0;
    int serviceTimer = 0;
    struct customer currentCustomer;
    int serving = 0;

    fprintf(f, "Next arrival at %d\n", nextArrival);

    for (minute = 0; minute < MINUTES; minute++) {
        fprintf(f, "Minute: %d\n", minute);

        if (minute == nextArrival) {
            struct customer newCust;
            newCust.custNo = customerCounter++;
            newCust.arriveTime = minute;
            newCust.serviceTime = rand() % MAX_SERVICE + 1;
            enqueue_customer(qid, newCust);
            queueLength++;
            if (queueLength > maxQueueLength)
                maxQueueLength = queueLength;
            fprintf(f, "Enqueue new customer %d with service time %d\n", newCust.custNo, newCust.serviceTime);
            nextArrival = minute + (rand() % MAX_ARRIVAL + 1);
            if (nextArrival < MINUTES)
                fprintf(f, "Next arrival at %d\n", nextArrival);
        }

        if (!serving && queueLength > 0) {
            if (dequeue_customer(qid, &currentCustomer)) {
                serving = 1;
                serviceTimer = currentCustomer.serviceTime;
                queueLength--;
                fprintf(f, "Customer %d at head of queue with service time %d\n", currentCustomer.custNo, serviceTimer);
            }
        } else if (serving) {
            serviceTimer--;
            if (serviceTimer == 0) {
                int waitTime = minute - currentCustomer.arriveTime;
                totalWaitTime += waitTime;
                customersServed++;
                fprintf(f, "Customer %d is done with total wait time %d\n", currentCustomer.custNo, waitTime);
                serving = 0;
            }
        }

        totalQueueLength += queueLength;
        fprintf(f, "Queue length = %d\n", queueLength);
    }

    fprintf(f, "\nTotal customers on queue: %d\n", customerCounter);
    fprintf(f, "Customers serviced: %d\n", customersServed);
    fprintf(f, "Maximum queue length: %d\n", maxQueueLength);
    fprintf(f, "Average queue length: %.2f\n", (double)totalQueueLength / MINUTES);
    fprintf(f, "Average wait time: %.2f minutes\n", (double)totalWaitTime / customersServed);
    fprintf(f, "Customers left on queue: %d\n", queueLength);

    fclose(f);
    printf("Simulation complete. Output written to simulation_output.txt\n");
    msgctl(qid, IPC_RMID, NULL);
    return 0;
}
