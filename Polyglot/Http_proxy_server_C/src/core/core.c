#define _GNU_SOURCE
#include <sys/socket.h>
#include <arpa/inet.h>
#include <stdlib.h>
#include <stdio.h>
#include "error_handler.h"
#include "core.h"
#include "network_utils.h"
#include <unistd.h>
#include <string.h>
#include <stdbool.h>
#include "text_utils.h"



#define FINAL_SERVER_IP "10.129.94.13"
#define FINAL_SERVER_PORT 8080

void modify_socketstruct_params(char server_ip[], int server_port, struct sockaddr_in *server_address) {
    server_address->sin_family = AF_INET;
    server_address->sin_port = htons(server_port);
    server_address->sin_addr.s_addr = inet_addr(server_ip);
}

int config_socket(struct sockaddr_in *server_address) {
    int socket_fd = socket(AF_INET, SOCK_STREAM, 0);
    if (socket_fd == -1) {
        return -1;
    }

    int opt = 1;
    int options = setsockopt(socket_fd, SOL_SOCKET, SO_REUSEADDR, &opt, sizeof(opt));
    if(options == -1) {
        return -2;
    }

    socklen_t addr_len = sizeof(*server_address);
    int bind_fd = bind(socket_fd, (struct sockaddr *)server_address, addr_len);
    if (bind_fd == -1) {     
        return -3;
    }
    
   
    return socket_fd;
}

int connect_socket(struct sockaddr_in *final_server_address) {
    int final_fd = socket(AF_INET, SOCK_STREAM, 0);
    if (final_fd == -1) {
        return -1;
    }

    int connection = connect(final_fd, (struct sockaddr *)final_server_address, sizeof(*final_server_address));
    if (connection == -1) {
        return -1;
    }

    return final_fd;
}

ssize_t detect_headers(char buffer[], size_t buffer_size) {
    if(buffer_size < 4) {
        return -1; 
    }
    for(size_t index = 0; index <= buffer_size - 4; index++) {
        if(memcmp(buffer+index, "\r\n\r\n", 4) == 0) {
            return (ssize_t)(index+4);
        }
    }
    return -1;
}



    














