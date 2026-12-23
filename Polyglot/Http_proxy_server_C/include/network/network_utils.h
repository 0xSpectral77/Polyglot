#ifndef NETWORK_UTILS_H
#define NETWORK_UTILS_H

#include <sys/socket.h>
#include <stdlib.h>

int send_all(int socket_fd, const char *buffer, size_t length);
int accept_client(int *socket_fd, int *client_fd, struct sockaddr_in *client_address);

#endif