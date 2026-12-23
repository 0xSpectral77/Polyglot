#ifndef CORE_H
#define CORE_H

#include <netinet/in.h>

void modify_socketstruct_params(char server_ip[], int server_port, struct sockaddr_in *server_address);
int config_socket(struct sockaddr_in *server_address);
void run_server(char ip[], int *port,struct sockaddr_in *server_address);

#endif