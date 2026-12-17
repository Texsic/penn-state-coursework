#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>

#define SZ_NAME 32
#define SZ_BREED 32
#define SZ_COLOR 32
#define REC_SIZE 100

struct dog_entry {
    char name[SZ_NAME];
    char breed[SZ_BREED];
    char color[SZ_COLOR];
    unsigned short weight;
    unsigned char age;
    char sex;
};

void read_input(char *buffer, size_t size) {
    fgets(buffer, size, stdin);
    buffer[strcspn(buffer, "\n")] = 0;
    if (strlen(buffer) >= size - 1) {
        while (getchar() != '\n');
    }
}

unsigned char pr_menu(void) {
    unsigned char choice;
    do {
        printf("1. Add Dog\n2. Change Dog\n3. Delete Dog\n4. View Dogs\n5. Search Dog\n6. Exit\nEnter choice: ");
        scanf("%hhu", &choice);
        while (getchar() != '\n');
    } while (choice < 1 || choice > 6);
    return choice;
}

void add_dog(int fd) {
    struct dog_entry dog;
    char buffer[128];

    printf("Enter name: ");
    read_input(dog.name, SZ_NAME);

    printf("Enter breed: ");
    read_input(dog.breed, SZ_BREED);

    printf("Enter color: ");
    read_input(dog.color, SZ_COLOR);

    printf("Enter weight: ");
    read_input(buffer, sizeof(buffer));
    dog.weight = (unsigned short) atoi(buffer);

    printf("Enter age: ");
    read_input(buffer, sizeof(buffer));
    dog.age = (unsigned char) atoi(buffer);

    printf("Enter sex (M/F): ");
    read_input(buffer, sizeof(buffer));
    dog.sex = buffer[0];

    write(fd, &dog, REC_SIZE);
}

off_t find_dog(int fd, const char *name) {
    struct dog_entry dog;
    off_t offset = 0;
    lseek(fd, 0, SEEK_SET);
    while (read(fd, &dog, REC_SIZE) > 0) {
        if (strcmp(dog.name, name) == 0) {
            return offset;
        }
        offset += REC_SIZE;
    }
    return -1;
}

void view_dogs(int fd) {
    struct dog_entry dog;
    lseek(fd, 0, SEEK_SET);
    while (read(fd, &dog, REC_SIZE) > 0) {
        printf("Name: %s, Breed: %s, Color: %s, Weight: %hu, Age: %hhu, Sex: %c\n",
               dog.name, dog.breed, dog.color, dog.weight, dog.age, dog.sex);
    }
}

void change_dog(int fd) {
    char name[SZ_NAME];
    printf("Enter name to change: ");
    read_input(name, SZ_NAME);
    off_t offset = find_dog(fd, name);
    if (offset != -1) {
        lseek(fd, offset, SEEK_SET);
        add_dog(fd);
    } else {
        printf("Dog not found\n");
    }
}

int del_dog(int fd, off_t offset) {
    struct dog_entry dog;
    int temp_fd = open("temp.dog", O_WRONLY | O_CREAT | O_TRUNC, 0644);
    lseek(fd, 0, SEEK_SET);
    off_t current_offset = 0;
    while (read(fd, &dog, REC_SIZE) > 0) {
        if (current_offset != offset) {
            write(temp_fd, &dog, REC_SIZE);
        }
        current_offset += REC_SIZE;
    }
    close(fd);
    close(temp_fd);
    rename("temp.dog", "database.dog");
    return open("database.dog", O_RDWR | O_CREAT, 0644);
}

int main() {
    int fd = open("database.dog", O_RDWR | O_CREAT, 0644);
    int choice;
    char name[SZ_NAME];
    while (1) {
        choice = pr_menu();
        switch (choice) {
            case 1:
                add_dog(fd);
                break;
            case 2:
                change_dog(fd);
                break;
            case 3:
                printf("Enter name to delete: ");
                read_input(name, SZ_NAME);
                off_t offset = find_dog(fd, name);
                if (offset != -1) {
                    fd = del_dog(fd, offset);
                    printf("Dog deleted\n");
                } else {
                    printf("Dog not found\n");
                }
                break;
            case 4:
                view_dogs(fd);
                break;
            case 5:
                printf("Enter name to find: ");
                read_input(name, SZ_NAME);
                off_t offset_search = find_dog(fd, name);
                if (offset_search != -1) {
                    printf("Dog found at offset %ld\n", offset_search);
                } else {
                    printf("Dog not found\n");
                }
                break;
            case 6:
                close(fd);
                exit(0);
        }
    }
    return 0;
}
