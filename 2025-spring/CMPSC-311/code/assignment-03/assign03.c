#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_LINE 1024

int main(int argc, char *argv[]) {
    if (argc != 4) {
        fprintf(stderr, "Usage: %s <filename> <string1> <string2>\n", argv[0]);
        return 1;
    }

    FILE *file = fopen(argv[1], "r");
    if (!file) {
        perror("Error opening file");
        return 1;
    }

    char *search = argv[2];
    char *replace = argv[3];
    
    if (strlen(search) == 0) {
        fprintf(stderr, "Error: search string cannot be empty.\n");
        fclose(file);
        return 1;
    }

    char line[MAX_LINE];
    int count = 0;

    while (fgets(line, MAX_LINE, file)) {
        char *pos = strstr(line, search);
        if (pos) {
            *pos = '\0';
            printf("%s%s%s", line, replace, pos + strlen(search));
            count++;
        } else {
            printf("%s", line);
        }
        fflush(stdout); 
    }

    fprintf(stderr, "%d substitutions made\n", count);
    fclose(file);
    return 0;
}
