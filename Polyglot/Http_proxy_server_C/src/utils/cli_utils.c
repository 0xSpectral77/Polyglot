#include <stdlib.h>
#include <stdio.h>


void print_banner(void) {
    system("figlet -f slant 'PR0X! SERVER'");
    puts("                 Creado por 0xSpectral77");
}

void ask_for_buffer(char buffer[], size_t size) {

    if (size == 0) {
        return;
    }
    do {
        printf("\n> ");
        fflush(stdout);

        if (fgets(buffer, size, stdin) == NULL) {
            buffer[0] = '\0';
            return;
        }
        size_t length = strlen(buffer);

        if (length > 0 && buffer[length - 1] == '\n') {
            buffer[length - 1] = '\0';
        } else {
            int ch;

            while ((ch = getchar()) != '\n' && ch != EOF) {
            
            }
        }
    } while (buffer[0] == '\0');
}

void clear_screen(void) {
    printf("\033[3J\033[2J\033[H");
    fflush(stdout);
}