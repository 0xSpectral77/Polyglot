#include "../include/text_utils.h"
#include <string.h>
#include <errno.h>
#include <stdlib.h>

int obtain_content_length(char buffer[], size_t buffer_size) {
    char line[4096];
    size_t j = 0;
    int content_length = 0;

    for(size_t i = 0; i < buffer_size; i++) {
        if (buffer[i] == '\n') {
            line[j] = '\0';
            if(memcmp(line, "Content-Length: ", 16) == 0) {
                size_t numbersize = j - 16;
                char numstr[128];
                int index = 16;
                size_t o = 0;
                for(; o < numbersize; o++) {
                    numstr[o] = line[index];
                    index++;
                }
                numstr[o] = '\0';
                content_length = convert_str_to_int(numstr);
                break;
            }
            j = 0;
            continue;
        } else if (buffer[i] == '\r') {
            continue;
            
        }
        line[j] = buffer[i];
        j++;
        }
    return content_length;
    
}


int convert_str_to_int(char buffer[]) {
    char *endptr;
    errno = 0;
    long result = strtol(buffer, &endptr, 10);

    return (int)result;
}