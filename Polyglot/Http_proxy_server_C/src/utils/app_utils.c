#include <string.h>
#include <regex.h>
#include <stdio.h>
#include "cli_utils.h"

int check_for_args(int *argc, int *port, char ip[]) {
    if (*argc < 2) {
        fprintf(stderr, "Usage: ./server-proxy <IP> <PORT>");
        return -1;
    }

    int result;
    regex_t regex;

    const char *pattern = "^((25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])\\.){3}(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])$";

    result = regcomp(&regex, pattern, REG_EXTENDED);

    if (result != 0) {
        fprintf(stderr, "Error compiling regex");
        return -1;
    }

    result = regexec(&regex, ip, 0, NULL, 0);

    if (result != 0) {
        fprintf(stderr, "Not a valid IP, valid range: 0.0.0.0 - 255.255.255.255");
        return -1;
    }

    if (*port < 0 || *port > 65535) {
        fprintf(stderr, "Port has to be between 1 and 65535");
        return -1;
    }

    regfree(&regex);

    return 0;
}

