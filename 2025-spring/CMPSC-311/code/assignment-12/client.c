#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <getopt.h>
#include <arpa/inet.h>
#include <sys/socket.h>

int main(int argc, char *argv[]) {
    if (argc != 4) {
        fprintf(stderr, "Usage: %s <UDP|TCP> <IP address> <Port>\n", argv[0]);
        exit(EXIT_FAILURE);
    }

    int sockfd;
    char *protocol = argv[1];
    char *ip = argv[2];
    int port = atoi(argv[3]);

    struct sockaddr_in server_addr;
    socklen_t addr_len = sizeof(server_addr);
    char *message = "Hello world!";

    server_addr.sin_family = AF_INET;
    server_addr.sin_port = htons(port);
    server_addr.sin_addr.s_addr = inet_addr(ip);
    memset(server_addr.sin_zero, 0, sizeof(server_addr.sin_zero));

    if (strcmp(protocol, "UDP") == 0) {
        sockfd = socket(AF_INET, SOCK_DGRAM, 0);
    } else if (strcmp(protocol, "TCP") == 0) {
        sockfd = socket(AF_INET, SOCK_STREAM, 0);
    } else {
        fprintf(stderr, "Invalid protocol: choose UDP or TCP\n");
        exit(EXIT_FAILURE);
    }

    if (sockfd < 0) {
        perror("socket");
        exit(EXIT_FAILURE);
    }

    if (strcmp(protocol, "UDP") == 0) {
        printf("Client: sending UDP message to %s, port %d\n", ip, port);
        if (sendto(sockfd, message, strlen(message), 0,
                   (struct sockaddr *)&server_addr, addr_len) < 0) {
            perror("sendto");
            exit(EXIT_FAILURE);
        }
        printf("Client: message sent\n");
    } else {
        if (connect(sockfd, (struct sockaddr *)&server_addr, addr_len) < 0) {
            perror("connect");
            exit(EXIT_FAILURE);
        }
        printf("Client: sending TCP message to %s, port %d\n", ip, port);
        if (send(sockfd, message, strlen(message), 0) < 0) {
            perror("send");
            exit(EXIT_FAILURE);
        }
        printf("Client: message sent\n");
    }

    close(sockfd);
    return 0;
}
