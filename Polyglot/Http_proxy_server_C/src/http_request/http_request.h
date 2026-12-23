#ifndef HTTP_REQUEST_H
#define HTTP_REQUEST_H

#include <arpa/inet.h>
#include <stdbool.h>
#include <stddef.h>

typedef struct HttpRequest {
    struct sockaddr_in src_addr;
    struct sockaddr_in dest_addr;
    char *buffer;
    size_t headers_length;
    size_t body_length;
    bool dropped;

} HttpRequest;


#endif