#include <stdlib.h>
#include <stdio.h>


void display__main_menu(void) {

    print_banner();

    puts("\n============= Selecciona una opción =============\n");
    puts("[1] Manipular las cabeceras HTTP");
    puts("[2] Manipular el cuerpo de la petición");
    puts("[3] Dejar que la petición siga su curso");
    puts("[4] Desechar la petición");
    puts("[0] Salir del programa");
}

void main_loop(void) {

    int opt = -1;
    size_t size = 16;
    char option[16];

    while (1) {

        clear_screen();
        display__main_menu();

        ask_for_buffer(option, size);

        opt = convert_str_to_int(option);

        switch (opt) {

            case 0:
                clear_screen();
                puts("[+] Cerrando PR0X! SERVER...");
                exit(EXIT_SUCCESS);

            case 1:
                manipulate_headers_menu(option, size);
                break;

            case 2:
                manipulate_body_menu(option, size);
                break;

            case 3:
                clear_screen();
                puts("[+] Dejando continuar la petición...");
                break;

            case 4:
                clear_screen();
                puts("[!] Petición descartada");
                break;

            default:
                clear_screen();
                puts("[!] Opción no válida");
                break;
        }
    }
}