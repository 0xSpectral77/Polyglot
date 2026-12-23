#include <stdlib.h>
#include <sys/socket.h>
#include "error_handler.h"
#include <sys/socket.h>
#include <arpa/inet.h>


int accept_client(int *socket_fd, int *client_fd, struct sockaddr_in *client_address) {
    socklen_t addrlen = sizeof(*client_address);
    *client_fd = accept(*socket_fd,(struct sockaddr *)client_address, &addrlen);
    int client_error = handle_clientsocket_errors(client_fd);
    if (client_error != 0) {
         return -1;
        }
    return 0;
}

int send_all(int socket_fd, const char *buffer, size_t length)
{
    size_t total_sent = 0;

    while (total_sent < length) {
        ssize_t sent = send(socket_fd,buffer+total_sent,length-total_sent,0);
        total_sent += (size_t)sent;
    }

    return 0;
}