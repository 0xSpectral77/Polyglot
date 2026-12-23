#ifndef CLI_H
#define CLI_H

#include <stddef.h>

void print_banner(void);
void ask_for_buffer(char buffer[], size_t size);
void clear_screen(void);

void display__main_menu(void);
void diplay_headers_menu(char buffer[]);
void diplay_headers_body(char buffer[]);

void manipulate_headers_menu(char option[], size_t size);
void manipulate_body_menu(char option[], size_t size);

void main_loop(void);
void run_cli(void);

#endif