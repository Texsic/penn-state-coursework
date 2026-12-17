#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern char **environ;

int count_env_vars() {
    int count = 0;
    while (environ[count] != NULL) {
        count++;
    }
    return count;
}

void split_env_var(const char *env_var, char **name, char **value) {
    char *equal_sign = strchr(env_var, '=');
    if (equal_sign == NULL) {
        *name = strdup(env_var);
        *value = strdup("");
        return;
    }

    size_t name_len = equal_sign - env_var;
    *name = (char *)malloc(name_len + 1);
    strncpy(*name, env_var, name_len);
    (*name)[name_len] = '\0';

    *value = strdup(equal_sign + 1);
}

void bubble_sort(char **env_copy, int count) {
    int swapped;
    do {
        swapped = 0;
        for (int i = 0; i < count - 1; i++) {
            if (strcmp(env_copy[i], env_copy[i + 1]) > 0) {
                char *temp = env_copy[i];
                env_copy[i] = env_copy[i + 1];
                env_copy[i + 1] = temp;
                swapped = 1;
            }
        }
    } while (swapped);
}

int main() {
    int env_count = count_env_vars();
    
    char **env_copy = (char **)malloc(env_count * sizeof(char *));
    if (env_copy == NULL) {
        perror("malloc failed");
        return 1;
    }

    for (int i = 0; i < env_count; i++) {
        env_copy[i] = strdup(environ[i]);
    }

    bubble_sort(env_copy, env_count);

    char *format = getenv("FORMAT");
    int reverse = (format != NULL && strcmp(format, "REVERSE") == 0);

    for (int i = 0; i < env_count; i++) {
        char *name, *value;
        split_env_var(env_copy[i], &name, &value);

        if (reverse) {
            printf("value: %-32s , name: %s\n", value, name);
        } else {
            printf("name: %-32s , value: %s\n", name, value);
        }

        free(name);
        free(value);
    }

    for (int i = 0; i < env_count; i++) {
        free(env_copy[i]);
    }
    free(env_copy);

    return 0;
}
