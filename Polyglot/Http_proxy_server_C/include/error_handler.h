#ifndef ERROR_HANDLER_H
#define ERROR_HANDLER_H

int handle_serversocket_errors(int *socket_fd);
int handle_clientsocket_errors(int *client_fd);

#endif