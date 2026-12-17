#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>

#define BUFFER_SIZE 80

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <filename>\n", argv[0]);
        return EXIT_FAILURE;
    }

    int fd = open(argv[1], O_RDONLY);
    if (fd == -1) {
        perror("Error opening file");
        return EXIT_FAILURE;
    }

    off_t position = lseek(fd, 0, SEEK_CUR);
    printf("You are now positioned at byte %lld (enter a negative number to exit)\n", (long long)position);

    while (1) {
        printf("What position do you want to go to? ");
        int new_position;
        scanf("%d", &new_position);

        if (new_position < 0) {
            break;
        }

        position = lseek(fd, new_position, SEEK_SET);
        if (position == -1) {
            perror("Error seeking");
            close(fd);
            return EXIT_FAILURE;
        }

        printf("You are now positioned at byte %lld\n", (long long)position);
        printf("How many bytes do you want to read (enter up to 80)? ");
        int num_bytes;
        scanf("%d", &num_bytes);

        if (num_bytes > BUFFER_SIZE) {
            num_bytes = BUFFER_SIZE;
        }

        char buffer[BUFFER_SIZE + 1];
        ssize_t bytes_read = read(fd, buffer, num_bytes);
        if (bytes_read == -1) {
            perror("Error reading file");
            close(fd);
            return EXIT_FAILURE;
        }

        buffer[bytes_read] = '\0';
        printf("%zd bytes read\nRead:\n%s\n\n", bytes_read, buffer);
        lseek(fd, 0, SEEK_SET);
        printf("You are now positioned at byte 0 (enter a negative number to exit)\n");
    }

    close(fd);
    return EXIT_SUCCESS;
}
