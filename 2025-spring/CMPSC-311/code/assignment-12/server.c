#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <getopt.h>
#include <arpa/inet.h>
#include <sys/socket.h>

#define BUFFER_SIZE 1024

int main(int argc, char *argv[]) {
    if (argc != 4) {
        fprintf(stderr, "Usage: %s <UDP|TCP> <IP address> <Port>\n", argv[0]);
        exit(EXIT_FAILURE);
    }

    int sockfd;
    char *protocol = argv[1];
    char *ip = argv[2];
    int port = atoi(argv[3]);

    struct sockaddr_in server_addr, client_addr;
    socklen_t addr_len = sizeof(client_addr);
    char buffer[BUFFER_SIZE];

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

    if (bind(sockfd, (struct sockaddr *)&server_addr, sizeof(server_addr)) < 0) {
        perror("bind");
        exit(EXIT_FAILURE);
    }

    if (strcmp(protocol, "UDP") == 0) {
        printf("Server: waiting for UDP message\n");
        int bytes_received = recvfrom(sockfd, buffer, BUFFER_SIZE - 1, 0,
                                      (struct sockaddr *)&client_addr, &addr_len);
        if (bytes_received < 0) {
            perror("recvfrom");
            exit(EXIT_FAILURE);
        }
        buffer[bytes_received] = '\0';

        printf("Server: Received from %s, port %d:\n%s\n",
               inet_ntoa(client_addr.sin_addr), ntohs(client_addr.sin_port), buffer);
    } else {
        printf("Server: waiting for TCP connection\n");
        listen(sockfd, 1);
        int new_sock = accept(sockfd, (struct sockaddr *)&client_addr, &addr_len);
        if (new_sock < 0) {
            perror("accept");
            exit(EXIT_FAILURE);
        }
        int bytes_received = recv(new_sock, buffer, BUFFER_SIZE - 1, 0);
        if (bytes_received < 0) {
            perror("recv");
            exit(EXIT_FAILURE);
        }
        buffer[bytes_received] = '\0';
        printf("Server: Received from %s, port %d:\n%s\n",
               inet_ntoa(client_addr.sin_addr), ntohs(client_addr.sin_port), buffer);
        close(new_sock);
    }

    close(sockfd);
    return 0;
}
